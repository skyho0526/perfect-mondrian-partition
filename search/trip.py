"""Exact arithmetic search for equal power networks using a sequence of 3-terminal networks."""
from math import gcd
from fractions import Fraction as F
from time import process_time
from itertools import combinations
import sys, json
T=process_time()
M=int(sys.argv[1])
N=int(sys.argv[2])
def norm(gaps,loads,edges):
    p,q=gaps
    a,c=loads
    w=gcd(p,q);v=gcd(a,c)
    p//=w;q//=w;a//=v;c//=v
    if (p,a)>(q,c): p,q,a,c=q,p,c,a; edges=edges[::-1]
    return (p,q,a,c,edges)
def start():
    for u in range(1,M):
        for v in range(u+1,M-u+1):
            if gcd(u,v)!=1: continue
            # terminals -uv, u(u+v), v(u+v), central 0
            z=norm((u*(u+2*v),v*v-u*u),(u+v,u),(1,1,1))
            if max(z[0]+z[1],z[2]+z[3])<=M:
                yield z,(u,v)
def options(z,n):
    p,q,a,c,degs=z; x=(0,p,p+q); v=(-a,a-c,c)
    D=p*a+q*c
    for i in range(3):
        j=(i+1)%3;k=(i+2)%3
        for mask in range(4):
            ne=mask.bit_count()
            if ne+degs[i]<2 or n+ne+1>N: continue
            h=D; b=[n*t for t in v]
            for r in ([j] if mask&1 else [])+([k] if mask&2 else []):
                l=abs(x[i]-x[r]);sign=1 if i>r else -1
                b=[y*l for y in b]
                b[i]+=sign*h;b[r]-=sign*h;h*=l
            if not b[i] or not b[j] or not b[k]: continue
            f=abs(b[i])
            y=[t*f for t in x];y[i]+=h if b[i]>0 else -h
            l,r,s=sorted(range(3),key=y.__getitem__)
            d=y[r]-y[l];e=y[s]-y[r]
            if not d or not e or (d+e)>M*gcd(d,e):continue
            if b[s]-b[l]>M*gcd(b[s],b[l]):continue
            g=list(degs);g[i]=1;g[j]+=(mask&1);g[k]+=(mask>>1)
            yield norm((d,e),(-b[l],b[s]),tuple(min(2,g[t]) for t in (l,r,s))),n+ne+1,(i,mask)
def replay(steps):
    u,v=steps[0]; x=[F(-u*v),F(u*(u+v)),F(v*(u+v))]
    edges=[(F(0),t) for t in x]
    def currents():
        return [sum(1/(t-(w if t==h else h)) for h,w in edges if t==h or t==w) for t in x]
    def reflect():
        x.sort();p,q=x[1]-x[0],x[2]-x[1]
        v=currents()
        if p>q or (p==q and -v[0]>v[2]):
            x[:]=[-t for t in x[::-1]]
            edges[:]=[(-u,-v) for u,v in edges]
    reflect()
    for i,mask in steps[1:]:
        for j in (1,2):
            if mask&j: edges.append((x[i],x[(i+j)%3]))
        a=currents()[i]
        t=x[i]+1/a
        edges.append((x[i],t)); x[i]=t
        reflect()
    ans=[((h-x[0])/(x[-1]-x[0]),(w-x[0])/(x[-1]-x[0])) for h,w in edges]
    return (x[1]-x[0])/(x[-1]-x[0]),currents()[1]*(x[-1]-x[0]),ans
def lengths(ee):
    return {abs(s-t) for s,t in ee}
db=[{} for _ in range(N+1)]
for z,v in start():db[3][z]=[v]
trie={}
hits=0
def addkey(t,I,s,ee):
    global hits
    for contact in (0,1,2,3):
        r=I;ext=[]
        if contact&1:r+=1/t;ext.append((t,F(0)))
        if contact&2:r-=1/(1-t);ext.append((t,F(1)))
        if r==0:solutions=[([],[])]
        else:solutions=trie.get((t,-r),[])
        for seq,other in solutions:
            e=ee+ext+other
            if len(lengths(e))==len(e):
                hits+=1
                print('HIT!',s,seq,contact,len(e),e,flush=True);sys.exit(0)
    trie.setdefault((t,I),[]).append((s,ee))
for n in range(3,N+1):
    for z,s in db[n].items():
        p,q,a,c,degs=z
        t,I,ee=replay(s)
        assert t==F(p,p+q) and I==F(n*(a-c)*(p+q),p*a+q*c)
        addkey(t,I,s,ee)
        if 2*p==p+q:addkey(1-t,-I,s,[(1-y,1-x) for x,y in ee])
        for zz,k,step in options(z,n):
            if zz in db[k]: continue
            ss=s+[step];tt,II,eee=replay(ss)
            if len(lengths(eee))==k: db[k][zz]=ss
    print(n,len(db[n]),len(trie),round(process_time()-T,3),flush=True)
    if not sum(map(len,db[n+1:])):break

