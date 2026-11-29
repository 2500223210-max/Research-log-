"""Test the two-plane Grassmann directions at the frozen (4,8), order-six model."""
from pathlib import Path
from itertools import combinations_with_replacement
import numpy as np
import ast,types
base=Path(__file__).resolve().parents[2]/"20261129-2050-6f8bf0bb"
# Use the exact frozen constructors without triggering either author's long driver.
def definitions(name,source,boundary):
    tree=ast.parse(source)
    tree.body=[line for line in tree.body if line.lineno<boundary]
    module=types.ModuleType(name)
    module.__file__=str(base/(name+".py"))
    exec(compile(tree,str(module.__file__),"exec"),module.__dict__)
    return module
s=(base/"fourfold-eight-rank.py").read_text()
# The eight-space file normally imports the seven-space file, whose driver
# is gated by __main__; reproduce its original import and all definitions.
m=definitions("fourfold-eight-rank",s,next(i for i,l in enumerate(s.splitlines(),1) if l.startswith("V=np.empty")))
P=m.P
v=np.empty((4*len(m.shell(1)),0),dtype=np.int64)
second=None
for j in range(2,7):
    a,c=m.matrix(j)
    joint=np.column_stack((c@v%P,a))%P
    k=m.ker(joint).astype(np.int64)
    if j==2:
        second=k[-4*len(m.shell(2)):]
    else:
        second=second@k[:v.shape[1]]%P
    v=k[-4*len(m.shell(j)):]
# Read the normal Hessian on the coordinate hyperplane x4=0.
pairs=list(combinations_with_replacement(range(3),2))
h=np.zeros((4,6),dtype=np.int64)
dh=np.zeros((4,6,second.shape[1]),dtype=np.int64)
for i,(a,b) in enumerate(pairs):
    power=tuple(int(i==a)+int(i==b) for i in range(4))
    slot=m.shell(2).index(power)
    factor=1+int(a==b)
    for j in range(4):
        h[j,i]=factor*m.coef[j,power]
        dh[j,i]=factor*second[j*len(m.shell(2))+slot]
normal=m.ker(h).astype(np.int64)
assert normal.shape==(6,2)
tangents=np.einsum("ijk,jb->ikb",dh,normal)%P
for x in range(tangents.shape[1]):
    for y in range(x):
        linear=np.column_stack((tangents[:,x,:],tangents[:,y,:]))
        # Use integer permutations for the certificate.
        from itertools import permutations
        total=0
        for perm in permutations(range(4)):
            sign=(-1)**sum(perm[i]>perm[j] for i in range(4) for j in range(i+1,4))
            val=sign
            for i in range(4):
                val*=int(linear[i,perm[i]])
            total+=val
        if total%P:
            print("indices",x,y,"matrix",linear.tolist(),"det mod",P,total%P,flush=True)
            raise SystemExit(0)
raise RuntimeError("fixed test directions failed")
