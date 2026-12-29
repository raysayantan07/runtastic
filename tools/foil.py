"""Bake two domain-warped reflection maps for the Android Canvas shaders."""
from pathlib import Path
import numpy as np
from PIL import Image

def bake(name,colors,seed):
    rng=np.random.default_rng(seed)
    y,x=np.mgrid[-1:1:1024j,-1:1:768j]
    silver=name=="silver"
    u=x.copy()
    v=y.copy()
    for f,a in [(2,.30),(4,.18),(7,.087),(12,.028),(21,.009),(40,.003)]:
        for k in range(3):
            t=rng.uniform(0,6.28)
            wave=np.sin(f*(u*np.cos(t)+v*np.sin(t))+rng.uniform(0,6.28))
            u+=a*wave*np.sin(t)
            v-=a*wave*np.cos(t)
    field=(.75*u+v if silver else v-.44*u)
    dy,dx=np.gradient(field)
    reflection=field*(1.12 if silver else .78)+.18*np.arctan2(dx,.003+np.abs(dy))
    phase=(reflection%1)*len(colors)
    stops=np.array([list(bytes.fromhex(c)) for c in colors+[colors[0]]])
    rgb=np.stack([np.interp(phase,np.arange(len(stops)),s) for s in stops.T],axis=-1)
    # Thin highlights gather on tight folds.
    ridge=(.5+.5*np.cos(90*field))**14
    shimmer=np.stack([np.cos(15*u+i*2.094+13*v) for i in range(3)],axis=-1)
    rgb+=shimmer*(15+22*ridge[...,None])
    rgb+=ridge[...,None]*24 + rng.normal(0,1.3,x.shape)[...,None]
    out=Path(__file__).resolve().parents[1]/"app/assets"/("liquid-"+name+".webp")
    Image.fromarray(np.clip(rgb,0,255).astype('uint8')).save(out,quality=94)
bake('silver','485371 8699bd bdcfe1 e2ffff fffff7 f7c8fa 88bfff a7e9ef e7edfa a8bad1 687898 353d5c 7489b7 d5d2eb fff1cf fffbff a0ebff c1b5ed 788da5'.split(),91)
bake('gold','924338 e77337 ffaf34 ffd644 fffba2 fffff5 f7b2c1 c27c79 e99946 ffbd24 ffe357 ffffac ffe68e fbaa59 de6a58 ae4c73'.split(),54)
