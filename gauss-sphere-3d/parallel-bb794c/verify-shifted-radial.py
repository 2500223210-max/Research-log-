"""Direct vs lifted complete coefficient for rationally shifted square bands."""
from functools import lru_cache
from math import gcd
import numpy as np

def e_mod(x,n):
    return np.exp(2j*np.pi*(np.asarray(x)%n)/n)

@lru_cache(None)
def gauss(a,q):
    z=np.arange(q,dtype=np.int64)
    return e_mod(a*z*z,q).sum()

@lru_cache(None)
def linear_gauss(a,q):
    z=np.arange(q,dtype=np.int64)
    return np.fft.ifft(e_mod(a*z*z,q))*q

def check(b,a,r,q,v,k):
    B=b*r+a
    C=B*B//(b*b)
    s=b*b*(C+v)-B*B
    Q=q*b*b
    z=np.arange(q,dtype=np.int64)
    direct=0j
    for ell in range(q):
        if gcd(ell,q)==1:
            direct+=gauss(-ell%q,q)**3*e_mod(ell*(b*b*z*z+2*B*z+C+v)+k*z,q).sum()
    direct/=q**4
    rr=[ell for ell in range(Q) if gcd(ell,Q)==1]
    lift_count=len(rr)//sum(gcd(x,q)==1 for x in range(q))
    b_modes=k+q*np.arange(b*b,dtype=np.int64)
    mt=e_mod(-B*b_modes,Q)
    lifted=0j
    for ell in rr:
        lifted+=gauss(-ell%q,q)**3*e_mod(ell*s,Q)*(mt*linear_gauss(ell,Q)[b_modes%Q]).sum()
    lifted/=q**3*Q*lift_count
    err=abs(direct-lifted)
    assert err<2e-10,(b,a,r,q,v,k,direct,lifted)
    return err

if __name__=='__main__':
    highest=0.
    count=0
    for b,a in [(1,0),(2,1),(3,1),(4,3),(5,2)]:
        for q in [1,3,4,5,7,8,9,12,15,16,18,20,24]:
            for r,v,k in [(0,2,0),(b-1,-3,1),(b//2,5,-4)]:
                highest=max(highest,check(b,a,r,q,v,k))
                count+=1
    print(f'{count} rational-center complete coefficients verified; maximum absolute difference {highest:.3e}.')
