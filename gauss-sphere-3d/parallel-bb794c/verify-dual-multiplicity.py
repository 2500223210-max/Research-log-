"""Compare co-lattice root occurrences against ordinary trace-zero marked congruences."""
from collections import Counter
from itertools import product
from math import gcd
from verify_product import factor

def conic(h):
    cs=[]
    for x,y in product(range(h),repeat=2):
        n=x*x+y*y
        if (n+1)%h:
            continue
        target=-(n+1)//h
        for u,v in product(range(h),repeat=2):
            if (2*(x*u+y*v)-target)%h==0:
                cs.append((x,y,x+h*u,y+h*v))
                break
    return cs

def dual_count(h,w,k,j,cs):
    g=gcd(h,w)
    H=h//g
    assert k[0]%g==k[1]%g==0
    y1,y2=k[0]//g,k[1]//g
    if w==0:
        return sum((y1*c1+y2*c2)%g==0 for c1,c2,_,_ in cs)
    M=w//g
    count=0
    for c1,c2,_,_ in cs:
        u,v=y1-M*c1,y2-M*c2
        if u%H==v%H==0 and ((u//H)**2+(v//H)**2-j)%abs(w)==0:
            count+=1
    return count

def main():
    count=0
    for h in list(range(1,28,2))+[33,35,45]:
        cs=conic(h)
        for k in product(range(-5,6),range(0,6)):
            if k==(0,0):
                continue
            K=k[0]**2+k[1]**2
            roots=Counter((-(k[0]*X+k[1]*Y))%(h*h) for x,y,X,Y in cs
                          if (k[0]*y-k[1]*x)%h==0)
            for w0,multiplicity in roots.items():
                for w in (w0,w0-h*h):
                    j,rem=divmod(w*w+K,h*h)
                    assert rem==0
                    assert dual_count(h,w,k,j,cs)==multiplicity
                    g=gcd(h,w)
                    bound=1
                    for p,v in factor(g):
                        T=j
                        s=0
                        while T%p==0:
                            T//=p
                            s+=1
                        bound*=2*p**min(v,s//2)
                    assert multiplicity<=bound,(h,k,w,j,multiplicity,bound)
                    count+=1
    print(f'{count} signed dual multiplicities agree with the marked trace-zero congruences and the local bound.')

if __name__=='__main__':
    main()
