#!/usr/bin/env python3
"""Apply Binder service-manager autodetection to the r26 Skyward source."""

import sys
from pathlib import Path


def replace(file, before, after):
    text = file.read_text()
    if text.count(before) != 1:
        raise ValueError(f"expected one r26 source anchor in {file.name}")
    file.write_text(text.replace(before, after))


def remove_sdk_dependency(source):
    replace(source / "crates/skyward-binder/Cargo.toml", 'skyward-sys = { path = "../skyward-sys" }\n', '')
    lock = source / "Cargo.lock"
    text = lock.read_text()
    start = text.index('name = "skyward-binder"\n')
    end = text.index('[[package]]', start)
    entry = text[start:end]
    dependency = ' "skyward-sys",\n'
    if entry.count(dependency) != 1:
        raise ValueError("expected one skyward-sys dependency in the skyward-binder lock entry")
    replace(lock, entry, entry.replace(dependency, ''))


def main(source):
    remove_sdk_dependency(source)
    binder = source / "crates/skyward-binder/src"
    parcel = binder / "parcel.rs"
    for kind in ("BINDER_TYPE_HANDLE", "BINDER_TYPE_BINDER"):
        replace(parcel, f"const {kind}: u32", f"pub(crate) const {kind}: u32")

    service = binder / "service.rs"
    replace(service, '''#[cfg(target_os = "android")]
use crate::status;
use anyhow::{Context, Result};''', '''use crate::{parcel::{BINDER_TYPE_BINDER, BINDER_TYPE_HANDLE, Reader}, status};
use anyhow::{Context, Result, bail, ensure};''')
    text = service.read_text()
    start = text.index("/// What the directory numbers")
    end = text.index("/// Every dump priority", start)
    replace(service, text[start:end], '''/// The AOSP service manager has shipped three transaction tables, including
/// across releases with the same SDK. Identify the running implementation by
/// its responses to lookups before using any of the differing operations.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Protocol {
    Legacy,
    WrappedCheck,
    SplitCheck,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
struct Methods {
    check_service: u32,
    add_service: u32,
    list_services: u32,
    is_declared: u32,
}

impl Protocol {
    fn methods(self) -> Methods {
        match self {
            Self::Legacy => Methods { check_service: 2, add_service: 3, list_services: 4, is_declared: 7 },
            Self::WrappedCheck => Methods { check_service: 3, add_service: 4, list_services: 5, is_declared: 8 },
            Self::SplitCheck => Methods { check_service: 3, add_service: 5, list_services: 6, is_declared: 9 },
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum LookupReply {
    Binder(Option<u32>),
    Service(Option<u32>),
    Accessor,
}

fn flat_binder(word: i32) -> bool {
    matches!(word as u32, BINDER_TYPE_BINDER | BINDER_TYPE_HANDLE)
}

fn read_binder(read: &mut Reader<'_>) -> Result<Option<u32>> {
    let offset = read.here();
    ensure!(flat_binder(read.i32()?), "expected a flat Binder object");
    read.go(offset)?;
    read.object()
}

fn read_lookup(bytes: &[u8]) -> Result<LookupReply> {
    let mut read = Reader::new(bytes);
    status::ok(&mut read)?;
    let offset = read.here();
    let first = read.i32()?;
    let answer = if flat_binder(first) {
        read.go(offset)?;
        LookupReply::Binder(read_binder(&mut read)?)
    } else {
        ensure!(first == 1, "unrecognized service lookup reply");
        match read.i32()? {
            // AIDL union Service: the original binder arm, or the later
            // ServiceWithMetadata parcelable at the same tag.
            0 => {
                let offset = read.here();
                let first = read.i32()?;
                read.go(offset)?;
                if flat_binder(first) {
                    LookupReply::Service(read_binder(&mut read)?)
                } else {
                    ensure!(first == 1, "missing ServiceWithMetadata parcelable");
                    let end = read.structure()?;
                    let handle = read_binder(&mut read)?;
                    ensure!(read.here() <= end, "truncated ServiceWithMetadata");
                    read.go(end)?;
                    LookupReply::Service(handle)
                }
            }
            // An accessor is not itself the requested service interface.
            1 => {
                read_binder(&mut read)?;
                LookupReply::Accessor
            }
            tag => bail!("unrecognized Service union tag {tag}"),
        }
    };
    ensure!(read.here() == bytes.len(), "unexpected data after service lookup reply");
    Ok(answer)
}

fn detect(mut probe: impl FnMut(u32) -> Result<LookupReply>) -> Result<Protocol> {
    // Transaction 2 is checkService or getService2. Only after a wrapped
    // reply proves this isn't legacy is it safe to use transaction 3, which
    // is addService on legacy and a lookup on the two wrapped tables.
    match probe(2).context("probe service-manager transaction 2")? {
        LookupReply::Binder(_) => Ok(Protocol::Legacy),
        LookupReply::Service(_) | LookupReply::Accessor => {
            match probe(3).context("probe service-manager transaction 3")? {
                LookupReply::Binder(_) => Ok(Protocol::SplitCheck),
                LookupReply::Service(_) | LookupReply::Accessor => Ok(Protocol::WrappedCheck),
            }
        }
    }
}

#[cfg(target_os = "android")]
fn protocol(directory: &crate::driver::Handle<'_>) -> Result<Protocol> {
    // AOSP's manager registers itself under this name before accepting
    // requests. A null reply still identifies the wire format.
    let mut call = Parcel::call(DIRECTORY);
    call.string("manager");
    detect(|code| read_lookup(directory.transact(code, &call)?.bytes()))
}

''')
    replace(service, '''    let reply = directory.transact(methods()?.check_service, &call).with_context(|| format!("look up {name}"))?;
    let mut read = reply.read();
    status::ok(&mut read).with_context(|| format!("look up {name}"))?;
    match read.object().with_context(|| format!("read what the directory answered for {name}"))? {
        Some(handle) => Ok(Some(crate::driver::Handle::hold(binder, handle)?)),
        None => Ok(None),
    }''', '''    let protocol = protocol(&directory)?;
    let reply = directory.transact(protocol.methods().check_service, &call).with_context(|| format!("look up {name}"))?;
    let answer = read_lookup(reply.bytes()).with_context(|| format!("read what the directory answered for {name}"))?;
    match (protocol, answer) {
        (Protocol::WrappedCheck, LookupReply::Service(handle))
        | (Protocol::Legacy | Protocol::SplitCheck, LookupReply::Binder(handle)) => {
            handle.map(|handle| crate::driver::Handle::hold(binder, handle)).transpose()
        }
        (_, LookupReply::Accessor) => bail!("{name} requires an RPC service accessor"),
        _ => bail!("service-manager protocol changed while looking up {name}"),
    }''')
    for method in ("add_service", "list_services", "is_declared"):
        replace(service, f"methods()?.{method}", f"protocol(&directory)?.methods().{method}")

    text = service.read_text()
    replace(service, text[text.index("#[cfg(test)]\nmod tests"):], '''#[cfg(test)]
mod tests {
    use super::*;
    use crate::parcel::Parcel;

    fn object(reply: &mut Parcel, handle: Option<u32>) {
        reply.i32(handle.map_or(BINDER_TYPE_BINDER, |_| BINDER_TYPE_HANDLE) as i32);
        reply.i32(0);
        reply.i64(handle.unwrap_or(0).into());
        reply.i64(0);
        reply.i32(0);
    }

    fn direct(handle: Option<u32>) -> Parcel {
        let mut reply = status::went_through();
        object(&mut reply, handle);
        reply
    }

    fn wrapped(handle: Option<u32>, metadata: bool) -> Parcel {
        let mut reply = status::went_through();
        reply.i32(1); // Service parcelable is present.
        reply.i32(0); // binder or serviceWithMetadata union tag.
        if metadata {
            reply.i32(1); // ServiceWithMetadata parcelable is present.
            reply.i32(36); // size word, flat binder with stability, and bool.
        }
        object(&mut reply, handle);
        if metadata {
            reply.bool(false);
        }
        reply
    }

    #[test]
    fn legacy_stops_before_the_transaction_that_would_add_a_service() {
        let protocol = detect(|code| {
            assert_eq!(code, 2);
            read_lookup(direct(Some(42)).bytes())
        }).unwrap();
        assert_eq!(protocol.methods(), Methods { check_service: 2, add_service: 3, list_services: 4, is_declared: 7 });
    }

    #[test]
    fn wrapped_check_selects_the_intermediate_table() {
        let mut asked = Vec::new();
        let protocol = detect(|code| {
            asked.push(code);
            read_lookup(wrapped(Some(42), false).bytes())
        }).unwrap();
        assert_eq!(asked, [2, 3]);
        assert_eq!(protocol.methods(), Methods { check_service: 3, add_service: 4, list_services: 5, is_declared: 8 });
    }

    #[test]
    fn split_check_works_even_if_the_lookup_returns_null() {
        let protocol = detect(|code| {
            let reply = if code == 2 { wrapped(None, true) } else { direct(None) };
            read_lookup(reply.bytes())
        }).unwrap();
        assert_eq!(protocol.methods(), Methods { check_service: 3, add_service: 5, list_services: 6, is_declared: 9 });
    }

    #[test]
    fn wrapped_handle_and_absence_are_distinct() {
        for metadata in [false, true] {
            assert_eq!(read_lookup(wrapped(Some(42), metadata).bytes()).unwrap(), LookupReply::Service(Some(42)));
            assert_eq!(read_lookup(wrapped(None, metadata).bytes()).unwrap(), LookupReply::Service(None));
        }
    }

    #[test]
    fn an_accessor_is_not_a_service_handle() {
        let mut reply = status::went_through();
        reply.i32(1);
        reply.i32(1);
        object(&mut reply, Some(42));
        assert_eq!(read_lookup(reply.bytes()).unwrap(), LookupReply::Accessor);
    }

    #[test]
    fn malformed_transport_does_not_select_a_fallback_table() {
        let mut asked = Vec::new();
        let result = detect(|code| {
            asked.push(code);
            read_lookup(&[0; 8])
        });
        assert!(result.is_err());
        assert_eq!(asked, [2]);
        let reply = wrapped(Some(42), true);
        assert!(read_lookup(&reply.bytes()[..reply.bytes().len() - 1]).is_err());
    }
}
''')


if __name__ == "__main__":
    main(Path(sys.argv[1]))
