import re,sys
from pathlib import Path
config=Path("app/apktool.yml").read_text()
code=int(re.search(r"versionCode: (\d+)",config)[1])
name=re.search(r"versionName: (\S+)",config)[1]
assert name==f"0.{code}" and code>=141
tag="v"+name
if len(sys.argv)>1: assert sys.argv[1]==tag, "Tag does not match APK version"
assert 'package="dev.running.explorer.beta"' in Path("app/AndroidManifest.xml").read_text()
notes=Path("CHANGELOG.md").read_text().split("## "+name+"\n",1)[1].split("\n## ",1)[0].strip()
assert notes
Path("build").mkdir(exist_ok=True)
Path("build/notes.md").write_text(notes+"\n")
print(tag)
