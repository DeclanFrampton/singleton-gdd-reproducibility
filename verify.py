#!/usr/bin/env python3
import json, math
from collections import Counter
from itertools import combinations
from pathlib import Path
records=json.loads(Path(__file__).with_name('certificates.json').read_text())
expected={(6,4,1),(18,4,1),(6,8,5),(18,8,5),(6,6,3),(18,6,3),(10,6,3),(22,6,3),(8,6,3),(14,6,3),(26,6,3),(38,6,3),(50,6,3),(74,6,3),(7,5,3),(19,5,3),(7,7,3),(19,7,3),(10,4,3),(22,4,3),(10,8,3),(22,8,3)}
assert len(records)==len(expected) and {tuple(r[:3]) for r in records}==expected
def orbit(n, B):
    assert len(set(B))==4 and all(0<=p<=n for p in B)
    return {tuple(sorted(n if p==n else (p+t)%n for p in B)) for t in range(n)}
def expand(r):
    n,a,b,s,rows,count=r
    B=[]
    if s:
        assert n%3==0
        B.extend(sorted(orbit(n,[0,n//3,2*n//3,n]))*s)
    for row in rows:
        if len(row)==1:
            assert n%2==0 and 0<row[0]<n//2
            z=row[0]
            base=[0,z,n//2,z+n//2]
        elif len(row)==3:
            base=row+[n]
        else:
            assert len(row)==4
            base=row
        B.extend(sorted(orbit(n,base)))
    assert len(B)==count==n*((n-1)*a+2*b)//12
    return B
def verify(r):
    n,a,b,*_=r
    B=expand(r)
    count=Counter(pair for block in B for pair in combinations(block,2))
    target={(i,j): b if j==n else a for i,j in combinations(range(n+1),2)}
    assert count==target, (r[:3],[(k,count[k],v) for k,v in target.items() if count[k]!=v][:10])
    print(f"PASS D({n};{a},{b}): {len(B)} blocks, {len(target)} distinct pairs")
    return len(B),len(target)
counts=list(map(verify,records))
print('TOTAL',len(records),'certificates,',sum(x for x,y in counts),'blocks,',sum(y for x,y in counts),'distinct pairs')
