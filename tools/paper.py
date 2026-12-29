"""Render the short, original dry paper flex used by the milestone deck."""
import math
import random
import struct
import wave
from pathlib import Path

rng = random.Random(154)
rate = 44100
samples = []
low = mid = 0
# A flick of the edge followed by a softer rebounding scrape.
for i in range(int(rate * .144)):
    t = i / rate
    noise = rng.uniform(-1, 1)
    mid += .53 * (noise - mid)
    low += .13 * (mid - low)
    flex = 0
    for start, weight in ((.0, .27), (.018, 1), (.041, .4), (.063, .13)):
        u = t - start
        if u < 0:
            continue
        env = weight * math.exp(-u * 59) * (1 - math.exp(-u * 1100))
        flex += env * ((mid-low) + .19*math.sin(2*math.pi*(625*u-2750*u*u))*math.exp(-u*85))
    samples.append(flex)
peak = max(map(abs, samples))
with wave.open(str(Path(__file__).resolve().parents[1]/'app/assets/paper.wav'), 'wb') as out:
    out.setparams((1, 2, rate, 0, 'NONE', 'NONE'))
    out.writeframes(b''.join(struct.pack('<h', round(23600*v/peak)) for v in samples))
