from fractions import Fraction as F
from math import gcd,lcm,prod
from itertools import permutations,combinations
from collections import defaultdict
from pathlib import Path
from time import process_time
import json,sys,re
t0=process_time()
def loadedges(file):
    nums=[F(int(x),int(y)) for x,y in re.findall(r'Fraction\((\d+), (\d+)\)',Path(file).read_text())]
    return [tuple(sorted(e)) for e in zip(nums[::2],nums[1::2])]
def generate(ep):
    g=defaultdict(list)
    coords=set()
    for i,(s,t) in enumerate(ep,1):
        g[s].append(i);coords.update((s,t))
    coords=sorted(coords)
    w={i:t-s for i,(s,t) in enumerate(ep,1)}
    h={i:1/t for i,t in w.items()}
    print('widths',len(w),len(set(w.values())), 'reciprocal pairs', [(i,j) for i,j in combinations(w,2) if w[i]*w[j]==F(1,len(w))])
    assert len(w)==len(set(w.values()))
    for x in coords[1:-1]:
        assert sum(h[i] for i,(s,t) in enumerate(ep,1) if t==x)==sum(h[i] for i in g[x]),x
    def go(step,active,tbl):
        x=coords[step]
        if x==1:
            yield tbl
            return
        ends=[k for k,i in enumerate(active) if ep[i-1][1]==x]
        if not ends and x!=0:return
        if ends and ends[-1]-ends[0]+1!=len(ends):return
        pre=active[:ends[0]] if ends else []
        post=active[ends[-1]+1:] if ends else []
        for o in permutations(g[x]):
            new=tbl.copy()
            y=sum((h[i] for i in pre),F(0))
            for i in o:new[i]=(*ep[i-1],y,y+h[i]);y+=h[i]
            yield from go(step+1,pre+list(o)+post,new)
    return next(go(0,[],{}),None)
def check(tab):
    k=len(tab)
    assert sum((x2-x1)*(y2-y1) for x1,x2,y1,y2 in tab.values())==k
    for a,b,c,d in tab.values():
        assert 0<=a<b<=1 and 0<=c<d<=k and (b-a)*(d-c)==1
    for i,j in combinations(tab,2):
        a,b,c,d=tab[i];u,v,g,h=tab[j]
        assert b<=u or v<=a or d<=g or h<=c,(i,j)
    print('overlap and area ok')
def integer(tab):
    k=len(tab)
    n=lcm(*(v.denominator for a,b,c,d in tab.values() for v in (a,b,c/k,d/k)))
    print('n =',n, 'A =',n*n//k)
    rows=[tuple(int(v*n) for v in (a,b,c/k,d/k)) for i,(a,b,c,d) in sorted(tab.items())]
    print('xy ranges, width, height')
    for i,(a,b,c,d) in enumerate(rows,1):print(i,a,b,c,d,b-a,d-c)
    print('distinct shapes',len({tuple(sorted((b-a,d-c))) for a,b,c,d in rows}))
    return n,rows
if __name__=='__main__':
    ep=loadedges('scratch/trip42.log')
    tab=generate(ep)
    if not tab:sys.exit('no embedding')
    check(tab)
    n,rows=integer(tab)
    Path('scratch/tiles42.json').write_text(json.dumps([n,rows]))
    print('cpu',process_time()-t0)

