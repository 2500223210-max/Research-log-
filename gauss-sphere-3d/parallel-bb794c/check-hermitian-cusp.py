"""Independent enumeration of the coprime short-vector cusp at a fixed trace."""
from collections import Counter
from math import gcd, isqrt

def norm(z):
    return int(z.real*z.real+z.imag*z.imag)

def r2(n):
    if n < 0:
        return 0
    total = 0
    for x in range(-isqrt(n), isqrt(n)+1):
        w = n-x*x
        if isqrt(w)**2 == w:
            total += 2 if w else 1
    return total

def prediction(t, limit):
    return {d: 2*sum(r2(2*t*h*m-m*m-h*h*d)
                     for m in range(1,isqrt(d-1)+1)
                     for h in range(1,2*t*m//d+1) if gcd(m,h)==1)
            for d in range(1,limit+1)}

def count(t, limit):
    tally=Counter()
    # The eigenvalue bound forces h <= 2tm/d < 2t/sqrt(d).
    for d in range(1,limit+1):
        max_h=2*t*isqrt(d-1)//d
        if max_h<1: continue
        g=[complex(a,b) for a in range(-isqrt(max_h),isqrt(max_h)+1)
           for b in range(-isqrt(max_h),isqrt(max_h)+1) if a*a+b*b<=max_h]
        # Restrict to one associate using the first nonzero component. A nonprimitive
        # vector could pass the short test, so do Gaussian Euclid explicitly.
        def primitive(u,v):
            while v:
                z=u/v
                u,v=v,u-v*complex(round(z.real),round(z.imag))
            return norm(u)==1
        wvec=[]
        for u in g:
            for v in g:
                h=norm(u)+norm(v)
                z0=u or v
                if 0<h<=max_h and z0.real>0 and z0.imag>=0 and primitive(u,v):
                    wvec.append((u,v,h))
        for z in range(-t,t+1):
            n=t*t-d-z*z
            if n<0: continue
            for x in range(-isqrt(n),isqrt(n)+1):
                r=n-x*x
                if isqrt(r)**2!=r: continue
                for y in ({isqrt(r),-isqrt(r)}):
                    b=complex(x,y)
                    for u,v,h in wvec:
                        m=round((t+z)*norm(u)+(t-z)*norm(v)
                                +2*(u.conjugate()*b*v).real)
                        if m*m<d and gcd(m,h)==1:
                            tally[d]+=1
                            break
    return {d:tally[d] for d in range(1,limit+1)}

if __name__=="__main__":
    for t in (4,7,10,15,22):
        limit=min(t*t-1,4*t)
        a,b=prediction(t,limit),count(t,limit)
        assert a==b, [(d,a[d],b[d]) for d in a if a[d]!=b[d]]
        print(t,limit,sum(a.values()))
