"""Direct H=1 Gaussian marked-vector check, before any theta smoothing."""
from collections import Counter
from itertools import product
from math import isqrt

def norm(z):
    return int(z.real*z.real + z.imag*z.imag)

def gaussian_gcd(a, b):
    while b:
        q = a/b
        q = complex(round(q.real),round(q.imag))
        a,b = b,a-q*b
    return norm(a)

def directions(mmax):
    points = [complex(x,y) for x,y in product(range(-isqrt(mmax),isqrt(mmax)+1),repeat=2)
              if x*x+y*y<=mmax]
    out=[]
    for u,v in product(points,repeat=2):
        h=norm(u)+norm(v)
        if h<1 or h>mmax or gaussian_gcd(u,v)!=1:
            continue
        # Canonical common Gaussian unit, fixed by the first nonzero coordinate.
        a=u or v
        if not (a.real>0 and a.imag>=0):
            continue
        out.append((h,norm(u),norm(v),u.conjugate()*v))
    return out

def matrices(t, dmax):
    for x,y,z in product(range(-t,t+1),repeat=3):
        d=t*t-x*x-y*y-z*z
        if 1<=d<=dmax:
            yield d,t+x,t-x,complex(y,z)

def raw(t, mmax, dmax):
    dirs=directions(mmax)
    result=Counter()
    for d,a,b,z in matrices(t,dmax):
        for h,nu,nv,uv in dirs:
            m=int(a*nu+b*nv+2*(z*uv).real)
            if 1<=m<=mmax and m%h==0:
                result[d,h,m//h]+=1
    return result

def local(t, mmax, dmax):
    result=Counter()
    for g in range(1,mmax+1):
        cs=[(u,v) for u,v in product(range(g),repeat=2) if (u*u+v*v+1)%g==0]
        for M in range(1,mmax//g+1):
            n0=2*t*M-M*M
            if n0<1:
                continue
            for a,b in product(range(-isqrt(n0),isqrt(n0)+1),repeat=2):
                d=n0-a*a-b*b
                if 1<=d<=dmax:
                    count=sum((2*(t-M-a*u-b*v))%g==0 for u,v in cs)
                    if count:
                        result[d,g,M]+=2*count
    return result

if __name__=='__main__':
    total=0
    keyed=0
    for t in (5,7,10,13,16):
        mmax=12
        dmax=min(4*t,t*t-1)
        a=raw(t,mmax,dmax)
        b=local(t,mmax,dmax)
        assert a==b,(t,a-b,b-a)
        keyed+=len(a)
        total+=sum(a.values())
    print(f'{total} marked orbit occurrences match in {keyed} nonempty (t,d,g,M) cells.')
