"""Regression guard for numbered workout ZIP entries after a local removal."""
from pathlib import Path

model = Path("app/smali_classes2/explorer")
ui = Path("app/smali_classes6/explorer")

def method(file, name):
    return file.read_text().split(name, 1)[1].split(".end method", 1)[0]

position = method(model/"MonthIndex.smali", ".method public final archivePosition(")
assert "->sessions:" in position and "->indexOf(" in position and "->getSessions(" not in position
detail = method(model/"WorkoutCache.smali", ".method public final detail(")
assert detail.index("->archivePosition(") < detail.index("->getEntry(")
assert "->getSessions(" not in detail
assert "->visible(" in method(model/"MonthIndex.smali", ".method public final getSessions(")
assert "/archive-position-v2" in (ui/"YearKt$readDays$2.smali").read_text()
sync = (ui/"YearKt$YearScreen$10$1.smali").read_text().split("if-eqz v4, :ordinaryLoad",1)[1]
assert sync.index("->$months:") < sync.index("->contains(") < sync.index("->add(") < sync.index("->$loaded:")
print("Verified raw ZIP lookup, local filtering, summary invalidation and manual refresh wiring")
