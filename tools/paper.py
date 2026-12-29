"""Render the short, original dry paper flex used by the milestone deck."""
import math
import random
import struct
import wave
from pathlib import Path

rng = random.Random(154)
rate = 44100
samples = []
# Two overlapping sheets. Filtered, irregular friction with no tonal component.
slow = fast = texture = 0.0
for i in range(int(rate * .185)):
    t = i / rate
    noise = rng.uniform(-1, 1)
    fast += .32 * (noise-fast)
    slow += .074 * (fast-slow)
    texture += .024 * (rng.uniform(.3,1.7)-texture)
    envelope = sum(weight * math.exp(-((t-center)/spread)**2)
                   for center,spread,weight in ((.032,.017,.35),(.056,.008,.65),
                                                (.071,.022,.48),(.103,.015,.23),(.122,.025,.12)))
    samples.append((fast-slow)*texture*envelope)
peak = max(map(abs, samples))
with wave.open(str(Path(__file__).resolve().parents[1]/'app/assets/paper.wav'), 'wb') as out:
    out.setparams((1, 2, rate, 0, 'NONE', 'NONE'))
    out.writeframes(b''.join(struct.pack('<h', round(23600*v/peak)) for v in samples))
