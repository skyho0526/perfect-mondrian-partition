from pathlib import Path
from collections import defaultdict
import json
n,rows=json.loads(Path('scratch/tiles42.json').read_text())
data=[]
for a,b,c,d in rows:
    assert a%3584==b%3584==c%605==d%605==0
    data.append(((b-a)//3584,(d-c)//605,a//3584,c//605))
data.sort()
with Path('scratch/table.txt').open('w') as f:
    for i,(w,h,x,y) in enumerate(data,1):
        print(f"{i:2} {w:6} {h:7} {x:6} {y:7} {x+w:6} {y+h:7}",file=f)
s = defaultdict(lambda:[[],[]])
for i,(w,h,x,y) in enumerate(data,1):
    s[x][1].append((y,y+h,i))
    s[x+w][0].append((y,y+h,i))
with Path('scratch/sweep.txt').open('w') as f:
    for key in sorted(s):
        end,start=s[key]
        def block(v):
            v.sort()
            assert all(r[1]==t[0] for r,t in zip(v,v[1:]))
            return ','.join(str(i) for a,b,i in v) or '-'
        a,b=block(end),block(start)
        if end and start: assert end[0][0]==start[0][0] and end[-1][1]==start[-1][1]
        z=end or start
        print(f"{key:6} {z[0][0]:7} {z[-1][1]:7}  {a:<18} {b}",file=f)

