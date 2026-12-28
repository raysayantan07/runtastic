"""Compare a supplied baseline APK with the recovered build."""
import struct, sys, zipfile

def classes(data):
    def u(pos):
        return struct.unpack_from('<I', data, pos)[0]
    for i in range(u(96)):
        idx = u(u(100) + 32*i)
        sid = u(u(68) + 4*idx)
        pos = u(u(60) + 4*sid)
        while data[pos] & 128:
            pos += 1
        yield data[pos+1:data.index(b'\0',pos+1)]

a,b = map(zipfile.ZipFile, sys.argv[1:])
skip = {'META-INF/BETA.SF','META-INF/BETA.RSA','META-INF/MANIFEST.MF'}
assert set(a.namelist()) - skip == set(b.namelist()) - {'META-INF/DEBUG.RSA','META-INF/DEBUG.SF','META-INF/MANIFEST.MF'}
for name in b.namelist():
    if name.endswith('.dex'):
        original = set(classes(a.read(name)))
        assert original == set(classes(b.read(name))), name
        print(name,len(original))
    if name.startswith(('assets/', 'lib/')):
        assert a.read(name) == b.read(name), name
print('Entry names, class lists, assets and native libraries match.')
