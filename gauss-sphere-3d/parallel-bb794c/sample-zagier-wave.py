"""Finite diagnostic of the signed short Zagier-coefficient sum, real s=0.51.

Requires NumPy and SciPy.  The compact frequency bump lives in [1/2,3/2].
This checks raw waves at moderate centers, not a pointwise or asymptotic bound.
"""
from functools import lru_cache
from math import ceil, isqrt, pi, sqrt
import numpy as np
from scipy.special import gamma, gammaincc, jv
from scipy.signal import fftconvolve


S = 0.51
N = 8192
WINDOWS = (8,16,32,64)
PAD = 32*max(WINDOWS)
LIMIT = 4*(N+PAD)
spf = np.arange(LIMIT+1)
for p in range(2,isqrt(LIMIT)+1):
    if spf[p]==p:
        idx=np.arange(p*p,LIMIT+1,p)
        spf[idx]=np.minimum(spf[idx],p)
mu=np.zeros(LIMIT+1,dtype=int)
mu[1]=1
for k in range(2,LIMIT+1):
    p=int(spf[k])
    if (k//p)%p: mu[k]=-mu[k//p]


@lru_cache(None)
def kronecker_prime(p):
    if p==2: return np.array([0,1,0,-1,0,-1,0,1])
    tab=-np.ones(p,dtype=int)
    tab[(np.arange(1,p)**2)%p]=1
    tab[0]=0
    return tab


def character(D,m):
    out=np.ones_like(D)
    while m>1:
        p=int(spf[m])
        tab=kronecker_prime(p)
        out=out*tab[D%len(tab)]
        m//=p
    return out


absolute=np.arange(1,LIMIT+1)
quarter=absolute//4
fundamental=(((absolute%4==3)&(mu[absolute]!=0))
             |((absolute%4==0)&(((-quarter)%4==2)|((-quarter)%4==3))
               &(mu[quarter]!=0)))
D=-absolute[fundamental]
q=-D
a=(1+S)/2
b=(2-S)/2
dual=(q/pi)**(0.5-S)*gamma(b)/gamma(a)
central=np.zeros(len(D))
# For this finite computation all omitted incomplete-gamma tail arguments exceed 55.
for m in range(1,ceil(sqrt(55*LIMIT/pi))+1):
    sel=pi*m*m/q<=55
    qsub=q[sel]
    arg=pi*m*m/qsub
    central[sel]+=character(D[sel],m)*(
        m**(-S)*gammaincc(a,arg)+dual[sel]*m**(S-1)*gammaincc(b,arg))

zagier=np.zeros(LIMIT+1)
sig=np.zeros(isqrt(LIMIT)+1)
for d in range(1,len(sig)):
    sig[d::d]+=d**(1-2*S)
for f in range(1,isqrt(LIMIT)+1):
    sel=q*f*f<=LIMIT
    dvals=D[sel]
    if not len(dvals): continue
    coeff=np.zeros(len(dvals))
    for h in range(1,f+1):
        if f%h==0 and mu[h]:
            coeff+=mu[h]*h**(-S)*sig[f//h]*character(dvals,h)
    zagier[-dvals*f*f]=central[sel]*coeff


def window(v):
    # Normalize the inverse Fourier transform of (1-4(xi-1)^2)^6_+ at v=0.
    nu=6.5
    x=pi*abs(v)
    amp=np.ones(len(v))
    sel=x>0
    amp[sel]=gamma(nu+1)*(2/x[sel])**nu*jv(nu,x[sel])
    return amp*np.exp(2j*pi*v)


# Independent evaluations for the primitive conductors 3 and 4.
import mpmath as mp
for conductor,values in ((3,[0,1,-1]),(4,[0,1,0,-1])):
    trusted=float(mp.dirichlet(S,values))
    assert abs(zagier[conductor]-trusted)<3e-13

for h in WINDOWS:
    offsets=np.arange(-32*h,32*h+1)
    kernel=window(offsets/h)[::-1]
    print('H',h)
    for bmul in (1,4):
        length=N+PAD
        data=zagier[bmul*np.arange(length+1)]
        waves=fftconvolve(data,kernel,mode='same')
        ratios=abs(waves[N//2:N+1])/sqrt(h)
        print(' discriminant multiple',bmul,'RMS/sqrt(H)',round(np.sqrt(np.mean(ratios**2)),4),
              'maximum/sqrt(H)',round(max(ratios),4),'center',N//2+int(np.argmax(ratios)))
