"""Check the signed inverse phase and the mod-4 Kloosterman completion."""
from cmath import exp,pi
from math import gcd,sqrt


def e(x): return exp(2j*pi*x)


count=0
for n in (80,89,101,111,130,143):
    R=sqrt(n)
    t=round(R)
    M=n-t*t
    for sigma in (-1,1):
        for eps in (-1,1):
            L=R if sigma==1 else -t
            for j in range(-10,11):
                if not j: continue
                q=abs(j)
                sign=1 if j>0 else -1
                for c in range(1,20):
                    if gcd(c,j)>1: continue
                    left=-pow(j,-1,c)/c+(c*(R-t)+2*eps)*(sigma*c*(R+t)+2*eps)/(4*c*j)
                    right=pow(c,-1,q)/j+sigma*M*c/(4*j)+eps*L/j
                    assert abs(e(left)-e(right))<1e-11,(j,c,n,left,right)
                for h in range(-8,9):
                    m=sign*sigma*M+h
                    lhs=sum(e(sign*pow(c,-1,q)/q+m*c/(4*q))
                            for c in range(4*q) if gcd(c,q)==1)
                    rhs=(0j if m%4 else
                         4*sum(e(((m//4)*r+sign*pow(r,-1,q))/q)
                               for r in range(q) if gcd(r,q)==1))
                    assert abs(lhs-rhs)<1e-10,(j,h,n,lhs,rhs)
                    count+=1
print(count,'signed transforms checked')
