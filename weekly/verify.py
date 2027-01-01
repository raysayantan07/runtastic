"""Check the compiled ticket adapter against actual DEX method descriptors."""
import struct,zipfile,glob
import sys
apk=sys.argv[1] if len(sys.argv)>1 else glob.glob('build/outputs/apk/*.apk')[0]
def methods(b,fields=False):
 def u(o): return struct.unpack_from('<I',b,o)[0]
 def h(o): return struct.unpack_from('<H',b,o)[0]
 def string(i):
  n=u(u(60)+4*i)
  while b[n]&128:n+=1
  return b[n+1:b.index(b'\0',n+1)].decode('ascii','replace')
 def typ(i):return string(u(u(68)+4*i))
 if fields:
  for i in range(u(80)):
   pos=u(84)+8*i
   yield typ(h(pos))+'->'+string(u(pos+4))+':'+typ(h(pos+2))
  return
 for i in range(u(88)):
  pos=u(92)+8*i
  p=u(76)+12*h(pos+2)
  a=u(p+8)
  args=''.join(typ(h(a+4+2*j)) for j in range(u(a))) if a else ''
  yield typ(h(pos))+'->'+string(u(pos+4))+'('+args+')'+typ(u(p+4))
with zipfile.ZipFile(apk) as z:
 for name in ("liquid-silver.webp","liquid-gold.webp","arcane.png","legacy-bronze.jpg","legacy-silver.jpg","legacy-gold.jpg"):
  assert z.read("assets/"+name)==open("app/assets/"+name,"rb").read()
 assert z.getinfo("assets/paper.wav").compress_type==zipfile.ZIP_STORED, "SoundPool needs an uncompressed asset"
 assert z.read("assets/paper.wav")==open("app/assets/paper.wav","rb").read()
 main=z.read('classes6.dex')
 ext=z.read('classes7.dex')
 assert b'WEEKLY 2' not in main and b'YEARLY' in main and b'WEEKLY' in main
 assert ext==open('app/classes7.dex','rb').read()
 model=z.read("classes2.dex")
 assert b"DistanceEdit;" not in model and b"distanceKey" not in model
 detail={x for x in methods(z.read("classes4.dex")) if x.startswith("Lexplorer/TicketBridge;->detail") or x.startswith("Lexplorer/TicketBridge;->distanceButton")}
 assert len(detail)==3 and detail<=set(methods(main))
 print("Verified distance editor is isolated from the workout model and detail calls resolve.")
 for field in ("identity:Lexplorer/PlannedId;", "extraWorkouts:Ljava/util/List;"):
  ref="Lexplorer/WeekSession;->"+field
  assert all(ref in set(methods(dex,fields=True)) for dex in (main,ext)),ref
 m=set(methods(main))
 e=set(methods(ext))
 for cls,dex,count in [('RunAim',main,3),('Program',main,3),('Finish',main,4),('LogDay',main,4),('WeekSession',main,13),('WorkoutCache',model,1),('CalendarRead',model,1),('BreakDays',main,3),('Run',model,23),('Sample',model,5),('Effort',main,9),('DayRuns',main,6),('SessionRef',model,4),('Exercise',main,3),('RepeatPair',main,3),('Circuit',main,4),('Leg',main,2)]:
  used={x for x in e if x.startswith("Lexplorer/"+cls+";")}
  assert len(used)==count and used<=set(methods(dex)), (cls, used, used-set(methods(dex)))
 assert "Landroidx/compose/runtime/snapshots/SnapshotStateList;->toList()Ljava/util/List;" in set(methods(z.read("classes.dex")))
 assert "Landroidx/compose/runtime/snapshots/SnapshotStateMap;->toMap()Ljava/util/Map;" in set(methods(z.read("classes.dex")))
 refs={x for x in e if x.startswith('Lexplorer/TicketBridge;')}
 assert len(refs)==48 and refs<=m,refs-m
 calls={x for x in m if x.startswith(('Lexplorer/DayActions;','Lexplorer/DayRoute;','Lexplorer/Tickets;','Lexplorer/Warp;','Lexplorer/Paper;','Lexplorer/Settings;','Lexplorer/RaceWindow;','Lexplorer/Morning;','Lexplorer/BibTint;','Lexplorer/YearData;','Lexplorer/YearPicker;','Lexplorer/Expanded;','Lexplorer/Matched;','Lexplorer/Achievements;','Lexplorer/SectionTransition;','Lexplorer/DayWorkouts;','Lexplorer/Multi;','Lexplorer/PlanRecords;','Lexplorer/Checkoff;','Lexplorer/WorkoutPages;'))}
 for dex in (main,z.read("classes2.dex"),z.read("classes4.dex")):
  calls.update(x for x in methods(dex) if x.startswith(("Lexplorer/Identity;","Lexplorer/IdentityStore;","Lexplorer/DistanceEdit;","Lexplorer/Updates;","Lexplorer/FooterDrag;","Lexplorer/LocalWorkouts;")))
 assert len(calls)==113 and calls<=e,(len(calls), calls-e)
 assert all(x.split('->')[1] in open('app/smali_classes6/explorer/TicketBridge.smali').read() for x in refs)
 print('Verified',len(refs)+len(calls),'cross-DEX method signatures and weekly labels.')
