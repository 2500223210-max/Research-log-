"""Check the complete divisor-split Fourier comb against its prime-power formula."""
from functools import lru_cache
from math import gcd, sqrt
import numpy as np
from verify_packet import gauss, jacobi

def factor(n):
    result = []
    p = 3
    while p*p <= n:
        e=0
        while n%p == 0:
            n//=p
            e+=1
        if e:
            result.append((p,e))
        p+=2
    if n>1:
        result.append((n,1))
    return result

@lru_cache(maxsize=None)
def eta(a,q):
    if gcd(a,q)>1:
        return 0j
    # A full positive representative computes the original primitive Gauss sum.
    k=(q-1)%(4*a)+1
    return (gauss(a,k)/sqrt(k))**3

def kappa(a,q):
    return {1:[-2+2j,1,0,-1j],3:[-2-2j,1,0,1j]}[a%4][q%4]

def G(p,v,h,x):
    z=0
    for i in range(v+1):
        b=p**(v-i)
        a=p**i
        if x%b or (x+h)%a:
            continue
        z+=(-1)**(((p-1)//2)*i*(v-i))*jacobi(-(x//b),p)**i*jacobi((x+h)//a,p)**(v-i)
    return z


def chi8(n):
    if n%2==0:
        return 0
    return 1 if n%8 in (1,7) else -1

def local_two(w,odd,h,x):
    result=0j
    for i in range(w+1):
        u=2**(w-i)
        v=2**i
        if x%u or (x+h)%v:
            continue
        y=x//u
        z=(x+h)//v
        result+=chi8(y)**i*chi8(z)**(w-i)*kappa(1,odd*y)*kappa(odd,z).conjugate()
    return result

def check():
    count=0
    worst=0.
    for c in [1,2,3,4,5,6,7,8,9,12,15,16,18,20,21,24,25,27,32,35,36,40,45,48,60,63,72,75,80,81,90,96,105,108,120,128,135,144,180,192,225]:
        pairs=[(a,c//a) for a in range(1,c+1) if c%a==0]
        w=0
        odd=c
        while odd%2==0:
            w+=1
            odd//=2
        factors=factor(odd)
        for h in [-15,-6,-2,-1,0,1,2,3,5,9,15,21,45]:
            for x in range(4*c):
                actual=sum(eta(a,x//b)*eta(b,(x+h)//a).conjugate()
                           for a,b in pairs if x%b==0 and (x+h)%a==0)
                predicted=local_two(w,odd,h,x)
                for p,v in factors:
                    predicted *= G(p,v,h,x)
                err=abs(actual-predicted)
                worst=max(err,worst)
                assert err<2e-10,(c,h,x,actual,predicted)
                count+=1
    return count,worst

if __name__=="__main__":
    count,worst=check()
    print(f"{count} full-comb values verified; maximum absolute error {worst:.3e}.")
