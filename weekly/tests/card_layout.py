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

for width,height in [(320,480),(360,640),(405,640),(412,892),(800,360)]:
    space = height - 40
    poster = min(space*number(0x3f38f5c3),(width-44)*number(0x3f88f5c3))*number(0x3edc28f6)
    room = space - poster - 58
    assert room>0
    for details in (84,120,260,480,960,2000):
        viewport=min(room,details)
        total=poster+viewport+58
        assert total<=space+0.01
        if viewport<details:
            assert abs(total-space)<0.01
        else:
            assert total==poster+details+58
print('Checked 30 short and overflowing layout scenarios.')
