"""Universal layer-Euler lower bound in the C19 weight chart for n=6,q=20."""
from math import comb
weights=(1,8,7,18,11,12)
maxd=35
H=[[0]*19 for _ in range(maxd+1)]
H[0][0]=1
for i in weights:
    for d in range(1,maxd+1):
        for w in range(19):H[d][w]+=H[d-1][(w-i)%19]
def h(d,w):return H[d][w%19] if d>=0 else 0
def ch(d,c):
    if d<0:return 0
    f1=int(d%6==0)
    f2=(1+d//3) if d%3==0 else 0
    f3=comb(d//2+2,2) if d%2==0 else 0
    f6=h(d,0)
    orb={1:f1,2:(f2-f1)//2,3:(f3-f1)//3,6:(f6-f2-f3+f1)//6}
    return sum(v for size,v in orb.items() if c*size%6==0)
def calculate(K,w,c=None,cut=3):
    off=0;trace=[]
    for d in range(K,cut-1,-1):
        if c is not None:
            domain=h(d,-2)+ch(d,c)
            target=h(d+1,-1)
            pure=ch(d-6,c)
        else:
            domain=sum(h(d,w-2*v) for v in weights)+h(d,w)
            target=sum(h(d+1,w-v) for v in weights)
            pure=h(d-6,w)
        obstacle=target-domain+pure
        assert obstacle>=0
        off=pure+max(0,off-obstacle)
        trace.append(off)
    return trace
if __name__=='__main__':
    for K in (29,30,31,32,33):
        print(K,'zero stabilizer', [calculate(K,0,c)[-1] for c in range(6)],
              'weights', [calculate(K,w)[-1] for w in (0,1,2,4)])


def hall_no(d,w,i):
    if d<0:return 0
    return h(d,w)-h(d-1,w-weights[i])
def ideal(d,w,c=None):
    if d<6:return 0
    if c is not None:
        return ch(d-6,c)+hall_no(d-6,2*weights[0],0)
    return h(d-6,w)+sum(hall_no(d-6,w+2*v,i) for i,v in enumerate(weights))

def improves(K,w,c=None,cut=3):
    off=0;last=0;trace=[]
    for d in range(K,cut-1,-1):
        if c is not None:
            C=h(d,-2)+ch(d,c);V=h(d+1,-1);pure=ch(d-6,c)
        else:
            C=sum(h(d,w-2*v) for v in weights)+h(d,w);V=sum(h(d+1,w-v) for v in weights);pure=h(d-6,w)
        obst=V-C+pure
        off=pure+max(0,off-obst,ideal(d+1-6,w,c) if d<K else 0)
        trace.append(off)
    return trace
if __name__=='__main__':
    for K in (29,30,31,32,33):
        print(K,'two-shell stabilizer', [improves(K,0,c)[-1] for c in range(6)],
              'weights', [improves(K,w)[-1] for w in (0,1,2,4)])

# Direct cubic trace from six-twenty-trivial.py 3 0, descending d=31,...,3.
CUBIC_31 = dict(zip(range(31,2,-1),(
 1250,2152,2625,2803,2813,2728,2578,2406,2193,1991,1784,1595,1408,1249,
 1095,966,849,753,667,603,546,504,470,445,426,415,407,403,401)))
def late_bound(first_degree):
    first_layer = 33-first_degree
    off = CUBIC_31.get(first_layer+1,0)
    for d in range(first_layer,2,-1):
        pure = ch(d-6,0)
        obstruction = h(d+1,-1)-h(d,-2)-ch(d,0)+pure
        off = pure+max(0,off-obstruction)
    return off
if __name__=='__main__':
    lo = [late_bound(h0) for h0 in range(3,12)]
    print('31 late symmetric perturbations',lo)
    assert lo == [0,0,0,142,276,339,382,399,401]
