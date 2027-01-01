"""Check the recovered Compose wiring for ALL and the empty-year Add tile."""
from pathlib import Path

ui = Path("app/smali_classes6/explorer")
book = (ui / "RaceBook.smali").read_text()
year = (ui / "YearKt.smali").read_text()
shelf = year.split(".method private static final RaceShelf-uFdPcIQ(", 1)[1].split(".end method", 1)[0]
assert shelf.index("->allYearsPage:I") < shelf.index("RaceBook;->getYear()I")
assert "->allYearsPage:I" in book.split(".method public final getYear()I")[1].split(".end method")[0]
assert year.count("RaceBook;->workoutYear()I") == 3
assert "onGloballyPositioned(" in shelf
layer = (ui / "YearKt$RaceShelf$2$4$2$1.smali").read_text().split("->setShape(")[1]
assert "const/4 v0, 0x1" in layer.split("->setClip(")[0]
assert "invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setClip(Z)V" in layer
click = (ui / "YearKt$RaceShelf$2$4$3$1.smali").read_text()
assert "YearKt$RaceReel$4$1;-><init>" in click
assert click.index("->access$addRaceGlass()") < click.index("->setLaunchFace(") < click.index("->setOrigin(") < click.index("->setOpen(")
print("Verified race year routing, tile clipping and measured Add Race launch wiring")
