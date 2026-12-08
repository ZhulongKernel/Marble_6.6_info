from pathlib import Path
p = Path(r"<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\skyward-sparse-20261117\crates\skyward\src\ui.rs")
s = p.read_text(encoding="utf-8")

pairs = [
# struct field
("    backlight: Backlight,", "    backlight: Option<Backlight>,"),
# draw path use
("""        if self.backlight.level == 0 && panel.is_some() {
            self.surface.settle()?;
        }
        self.backlight.show(panel)?;""",
 """        if let Some(backlight) = self.backlight.as_mut() {
            if backlight.level == 0 && panel.is_some() {
                self.surface.settle()?;
            }
            backlight.show(panel)?;
        }"""),
]
for old, new in pairs:
    n = s.count(old)
    assert n == 1, f"found {n}: {old[:60]!r}"
    s = s.replace(old, new)
p.write_text(s, encoding="utf-8")
print("backlight made optional")
