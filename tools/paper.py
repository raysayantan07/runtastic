"""Prepare the dry page turn from a local source WAV. No generated tones."""
import subprocess
import sys
from pathlib import Path
import wave, math, array

pcm=subprocess.check_output(["ffmpeg","-v","error","-i",sys.argv[1],"-ss","0.475","-t","0.255",
    "-af","highpass=f=180,lowpass=f=4200,lowpass=f=4500","-ac","1","-ar","44100","-f","s16le","-"])
samples=array.array("h",pcm)
for i,x in enumerate(samples):
    envelope=min(1,i/950,(len(samples)-1-i)/2400)
    samples[i]=round(5200*math.tanh(x/165)*envelope)
with wave.open(str(Path(__file__).resolve().parents[1]/'app/assets/paper.wav'), 'wb') as out:
    out.setparams((1, 2, 44100, 0, 'NONE', 'NONE'))
    out.writeframes(samples.tobytes())
