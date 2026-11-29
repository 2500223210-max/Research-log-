"""C6-character blocks for exact adjoint of a cubic twelve-normal graph on R^6."""
from functools import lru_cache
from itertools import combinations_with_replacement
from pathlib import Path
import math, os, random, sys
import numpy as np
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'sixfold'))
import field as ff
P=ff.P
pairs=list(combinations_with_replacement(range(6),2))
root = next(z for z in range(2,P) if pow(z,6,P)==1 and pow(z,3,P)!=1 and pow(z,2,P)!=1)

@lru_cache(None)
def idx(d): return {u:i for i,u in enumerate(ff.mono(d))}
@lru_cache(None)
def rotated(d,s):
    return np.array([idx(d)[ff.rot(u,-s)] for u in ff.mono(d)],int)
@lru_cache(None)
def inc(d,k):
    return np.array([idx(d+1)[tuple(v+(i==k) for i,v in enumerate(u))] for u in ff.mono(d)],int)

def basis(d,sign):
    mon=ff.mono(d); lookup=idx(d)
    cols=[];seen=set()
    for i,u in enumerate(mon):
        if i in seen: continue
        j=lookup[ff.rot(u,3)];seen.update([i,j])
        if i==j and sign!=1: continue
        cols.append((i,j))
    b=np.zeros((len(mon),len(cols)),np.float32)
    for k,(i,j) in enumerate(cols): b[i,k]=1;b[j,k]=sign
    return b

def make(seed):
    rng=random.Random(seed)
    c=[[rng.randrange(1,P) for _ in range(3)] for _ in range(2)]
    ops=[]
    for _ in range(2):
        pol={u:rng.randrange(-7,8) for u in rng.sample(ff.mono(3),24)}
        terms=[]
        for i,j in pairs:
            for k in range(6):
                u=tuple((m==i)+(m==j)+(m==k) for m in range(6))
                value=pol.get(u,0)*(1+(i!=j))*math.prod(math.factorial(m) for m in u)
                if value:terms.append((i,j,k,(-value*pow(2,-1,P))%P))
        ops.append(terms)
    tests=np.array([[rng.randrange(P) for _ in range(6)] for _ in range(int(os.environ.get("EVAL_POINTS",9)))],int)
    return c,ops,tests

def mul(a,b):
    out=np.zeros((len(a),b.shape[1]),np.float32)
    for start in range(0,a.shape[1],256):
        out=ff.mod(out+a[:,start:start+256]@b[start:start+256])
    return out

def calc(K,cut,character,seed,save=None):
    w=pow(root,character,P)
    wp=[pow(w,i,P) for i in range(6)]
    c,ops,tests=make(seed)
    off=0;old={};top=None
    for d in range(K,cut-1,-1):
        mon=ff.mono(d);L=len(mon)
        b=basis(d,wp[3]);fresh=b.shape[1]
        T={3: np.hstack([np.zeros((L,off),np.float32),b])}
        for edge in (1,2):
            out=np.zeros((L,off),np.float32)
            if off:
                for i,j,k,h in ops[edge-1]:
                    direction,s=ff.ent(i,j) if i!=j else (0,i)
                    take=rotated(d+1,s)[inc(d,k)]
                    factor=np.array([((u[k]+1)*h*wp[s])%P for u in mon],np.float32)
                    out+=old[direction][take]*factor[:,None]
            free=sum(c[edge-1][s]*wp[s]*b[rotated(d,s)] for s in range(3))
            T[edge]=np.hstack([ff.mod(out),ff.mod(free)])
        U=np.zeros((len(ff.mono(d+1)),off+fresh),np.float32)
        for j in range(1,6):
            direction,s=ff.ent(0,j)
            U[inc(d,j)]+=wp[s]*T[direction][rotated(d,s)]
        constraints=ff.mod(U[[i for i,u in enumerate(ff.mono(d+1)) if u[0]==0]])
        T[0]=ff.mod(-U[inc(d,0)])
        piv,free,coeff=ff.kernel(constraints)
        ker=np.zeros((off+fresh,len(free)),np.float32)
        if free:ker[free]=np.eye(len(free),dtype=np.float32)
        if piv: ker[piv]=coeff
        if np.any(mul(constraints,ker)):raise ArithmeticError("kernel verification")
        if d==K:
            E=np.array([[math.prod(pow(int(x[a]),u[a],P) for a in range(6))%P for u in mon] for x in tests],np.float32)
            values=[]
            for i,j in pairs:
                direction,s=ff.ent(i,j) if i!=j else (0,i)
                values.append(ff.mod(wp[s]*mul(E,T[direction][rotated(d,s)])))
            top=np.vstack(values)
        else:
            top=np.hstack([top,np.zeros((len(top),fresh),np.float32)])
        top=mul(top,ker)
        old={key:mul(mat,ker) for key,mat in T.items()}
        off=len(free)
        print(character,d,off,flush=True)
    if save:np.save(str(save)+str(character),top.astype(np.uint8))
    if off:
        print("top rank",len(ff.echelon(top.reshape(21,-1).copy())),flush=True)
    return off

def assess(filename):
    top=np.load(filename).reshape(21,81,267).transpose(1,0,2)
    def piv(a): return ff.echelon(a.astype(np.float32))
    joint=len(piv(top.reshape(-1,267)))
    blocks=[a[:,piv(a)] for a in top]
    triples=[len(piv(np.hstack(blocks[i:i+3]))) for i in range(0,81,3)]
    print("joint evaluation",joint,"fiber ranks",sorted({a.shape[1] for a in blocks}),
          "triple ranks",triples)
    assert joint==243 and all(a.shape[1]==3 for a in blocks) and triples==[9]*27

if __name__=="__main__":
    if sys.argv[1]=="audit": assess(sys.argv[2])
    else: calc(*map(int,sys.argv[1:5]),*(sys.argv[5:]))
