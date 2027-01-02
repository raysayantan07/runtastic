"""Check the day layout contract without requiring Android."""
from pathlib import Path
import struct
base = Path('app/smali_classes6/explorer')
dialog = (base/'DayDialog.smali').read_text()
card = (base/'YearKt$PosterWeek$3.smali').read_text()
assert 'ColumnScope;->weight' in dialog and 'DayDialog;->body' in card
assert 'DayDialog;->frame' in card and 'TicketBridge;->closeCard' in card
assert 'ScrollKt;->verticalScroll' in card
assert '0x41400000' in (base/'TicketBridge.smali').read_text().split('healthPill(')[1].split('.end method')[0]

def number(bits):
    assert hex(bits) in card
    return struct.unpack('!f',bits.to_bytes(4,'big'))[0]

panel=Path("weekly/WorkoutPages.kt").read_text()
assert "dp(260)" not in panel and "pages.getChildAt(index)" in panel
assert "resize.advance" in panel and "resize.finish" in panel
assert "WorkoutPages;->posterLabels" in card and "w.distance>0" in panel
assert "line(w.duration()" not in panel
assert "1.5f * min(h" in Path("weekly/Paper.kt").read_text()
assert "0x3f4ccccd" in dialog and "heightIn-" in dialog
for width,height in [(320,480),(360,640),(405,640),(412,892),(800,360)]:
    space = height - 40
    poster = min(space*number(0x3f38f5c3),(width-44)*number(0x3f88f5c3))*number(0x3edc28f6)
    limit = min(space,space*.8+58)
    room = limit - poster - 58
    assert room>0
    for details in (84,120,260,480,960,2000):
        viewport=min(room,details)
        total=poster+viewport+58
        assert total<=limit+0.01
        if viewport<details:
            assert abs(total-limit)<0.01
        else:
            assert total==poster+details+58
print('Checked 30 short and overflowing layout scenarios.')

# A day shortcut must save via the displayed week, not the Modify-mode draft.
bridge=(base/'TicketBridge.smali').read_text()
shortcut=bridge.split('.method public static editStandalone(')[1].split('.end method')[0]
assert 'move-object v4,p3' in shortcut and 'const/4 v5, 0' in shortcut and 'showEditor' in shortcut
assert '->dayRoute(' in (base/'YearKt$WeeklyPlan$4$1$2.smali').read_text()
year=(base/'YearKt.smali').read_text()
assert 'DayRoute;->week()I' in year and 'DayRoute;->scroll()I' in year
assert 'controls.select(workouts[index])' in panel
player=Path('weekly/StrengthPlayer.kt').read_text()
assert 'IdentityStore' not in player and 'Checkoff' not in player
print('Verified day editor routing, active workout controls and player isolation')

modern=Path("weekly/ModernDay.kt").read_text()
assert 'if-eqz v214,:classic_day' in card and 'WorkoutPages;->modern(' in card
assert 'WorkoutPages;->show(' in card and 'if-nez v14,:classic_day' in card
assert 'selector("modernDay","MODERN","LEGACY",true' in Path("weekly/Settings.kt").read_text()
assert 'getBoolean("modernDay",true)' in panel
assert 'drawDay(index,press,composer)' in modern and 'access$PosterWord(' in bridge
assert 'actions.bind(edit,play,exit)' in modern and 'Expanded.mount(this,date,anchor)' in modern
print("Verified Modern and Legacy routing, poster reuse and shared day controls")
assert '0xffff751f' in modern and 'GradientDrawable.Orientation.TOP_BOTTOM' in modern
for width,height in [(280,400),(320,480),(380,600),(516,760),(560,820)]:
    card_w=max(round(width*.83),min(width,268))
    inset=min(round(card_w*.09),max(0,(card_w-244)//2))
    assert 244<=card_w-2*inset<=card_w<=width
    rail_h=min(int(width*.39)+36,int(height*.265))
    assert height-rail_h-52-min(164,max(60,round(height*.205)))>=80
expanded=Path("weekly/Expanded.kt").read_text()
assert "RadialGradient" not in expanded and "surface(scope).drawColor" in expanded
assert "footer.addView(edit" not in modern
for action in ("edit","play"):
    assert f"addView({action},LayoutParams(size,size,Gravity.START or Gravity.TOP)" in modern
assert Path("app/assets/GridBreak.ttf").read_bytes()[:4]==b"\x00\x01\x00\x00"
assert 'panel.fullHeight(cardWidth-2*inset)' in modern and 'groups.indices.maxOfOrNull' in modern
for content in (260,400,480,660):
    room=720-52-content-16
    selector=min(180,max(80,room-148))
    art=min(148,max(60,room-selector))
    assert selector+art<=room or (selector,art)==(80,60)
assert 'completed=match.checked' in panel and 'onCompletion?.invoke(completed.getOrNull(index)==true)' in panel
assert 'if(complete.visibility==VISIBLE) 76 else 60' in modern
assert 'if(rail!=null) LinkedGlow' in panel and 'spring.advance(dt' in modern
# Modern and Legacy share the tile springs even though they dim the background differently.
shift=expanded.split('fun shift(')[1].split('fun backdrop(')[0]
tile=expanded.split('fun tile(')[1].split('fun motion(')[0]
assert 'val p=readAngle(f.spread)' in shift and 'translateLayer(' in shift
assert 'val opacity=1f-detailOpacity(p)' in tile and 'dayScale(' in tile
assert 'f.modern' not in shift+tile
# Dismissal must drop the header gradient before scheduling motion, even during opening.
travel=expanded.split('fun travel(state:')[1].split('override fun doFrame')[0]
assert travel.index('returning=state!=null') < travel.index('setReturning(returning)') < travel.index('if(!running)')
assert 'day.setReturning(f.returning)' in expanded
assert 'headerFade.visibility=if(returning) INVISIBLE else VISIBLE' in modern
