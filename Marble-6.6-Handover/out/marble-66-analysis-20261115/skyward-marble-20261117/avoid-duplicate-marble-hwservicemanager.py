from pathlib import Path


path = Path('crates/skyward/src/keys.rs')
source = path.read_text()
old = '''            Step::Start(program) => crate::services::start(std::slice::from_ref(program.as_ref()), None)?,'''
new = '''            Step::Start(program) => {
                // Marble has already started this exact hardware directory
                // through init. A second instance cannot own hwbinder.
                if program.service.path == "/mnt/system_ext/bin/hwservicemanager"
                    && skyward_sys::prop("init.svc.hwservicemanager").as_deref() == Some("running")
                    && skyward_sys::prop("hwservicemanager.ready").as_deref() == Some("true")
                {
                    continue;
                }
                crate::services::start(std::slice::from_ref(program.as_ref()), None)?;
            }'''
assert source.count(old) == 1
path.write_text(source.replace(old, new))
