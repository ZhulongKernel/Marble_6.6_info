"""Select the real QSEE listener without changing the compat app APIs."""
from difflib import unified_diff
from pathlib import Path
import sys

root, patch = map(Path, sys.argv[1:])
qsee = "qseecom/qseecom.c"
compat = "smcinvoke/compat/smcinvoke_kernel.c"
name = "int qseecom_process_listener_from_smcinvoke("
export = "EXPORT_SYMBOL_GPL(qseecom_process_listener_from_smcinvoke);\n"
flag = "MARBLE_NATIVE_QSEECOM_LISTENER"
changes = []

for path in (qsee, compat):
    source = root / path
    before = source.read_text()
    start = before.index("\n" + name) + 1
    stop = before.index(export, start) + len(export)
    wrapper = before[start:stop]
    if path == qsee:
        after = before[:start] + before[stop:]
        helper = "\nstatic int __qseecom_process_listener_from_smcinvoke("
        boundary = "\n#if IS_ENABLED(CONFIG_QSEECOM)\n#if IS_ENABLED(CONFIG_QSEECOM_PROXY)"
        assert after.count(helper) == 1 and after.count(boundary) == 1
        after = after.replace(helper, f"\n#endif\n\n#if IS_ENABLED(CONFIG_QSEECOM) || defined({flag})" + helper)
        after = after.replace(boundary, "\n#endif\n\n#if IS_ENABLED(CONFIG_QSEECOM)\n" + boundary)
        anchor = "\nstatic int qseecom_send_resp(void)"
        assert after.count(anchor) == 1
        after = after.replace(anchor,
            f"\n#if (IS_ENABLED(CONFIG_QSEECOM) || defined({flag})) && \\\n"
            "\t!IS_ENABLED(CONFIG_QSEECOM_PROXY)\n"
            + wrapper + "#endif\n" + anchor)
    else:
        after = before[:start] + f"#ifndef {flag}\n" + wrapper + "#endif\n" + before[stop:]
        anchor = "static int __qseecom_process_listener_from_smcinvoke("
        begin = after.index(anchor)
        end = after.index("\n#if IS_ENABLED(CONFIG_QSEECOM_PROXY)", begin)
        after = (after[:begin] +
                 f"#if IS_ENABLED(CONFIG_QSEECOM_PROXY) || !defined({flag})\n" +
                 after[begin:end].rstrip() + "\n#endif\n\n" + after[end+1:])
    changes += unified_diff(before.splitlines(True), after.splitlines(True),
                            "a/" + path, "b/" + path)
    source.write_text(after)

patch.write_text("".join(changes))

