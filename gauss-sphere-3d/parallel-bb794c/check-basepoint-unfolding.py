"""Independent numerical checks of the Gaussian cusp split and Mellin constants."""
import mpmath as mp
from math import gcd

mp.mp.dps = 35

def theta(z, offset=0):
    return sum(mp.exp(2j*mp.pi*z*(k+offset)**2) for k in range(-22,23))

for z in [mp.mpc('.21','.85'),mp.mpc('-.36','1.43'),mp.mpc('.037','.39')]:
    y = z.imag
    sums=[mp.mpf('0') for _ in range(3)]
    for c in range(-25,26):
        for d in range(-32,33):
            if gcd(c,d)!=1 or c<0 or (c==0 and d<0): continue
            cusp=0 if c%4==0 else 1 if c%2==0 else 2
            Y=y/abs(c*z+d)**2
            width=4 if cusp==2 else 1
            for g in range(1,36):
                b=(-1)**g if cusp==1 else 1
                sums[cusp]+=b*mp.exp(-mp.pi*g*g*width/(4*Y))
    lhs=mp.sqrt(y)*abs(theta(z))**2
    assert abs(lhs-mp.mpf('0.5')-sum(sums))<mp.mpf('1e-27')
    trans=z/(2*z+1)
    assert abs(theta(trans)/mp.sqrt(2*z+1)-theta(z,mp.mpf('0.5')))<mp.mpf('1e-27')
for r,n,g in [(mp.mpf('1.31'),mp.mpf('1'),1),(mp.mpf('4.1'),mp.mpf('1.5'),2),(mp.mpf('0.7'),mp.mpf('3'),1)]:
    def weight(y):
        t=4*mp.pi*n*y
        return y**(-mp.mpf('1.5'))*mp.exp(-t/2-mp.pi*g*g/(4*y))*mp.whitw(mp.mpf('.5'),1j*r,t)
    integral=mp.quad(weight,[0,.15,.5,1,3,mp.inf])
    formula=4*mp.sqrt(mp.pi*n)*mp.besselk(2j*r,2*mp.pi*g*mp.sqrt(n))
    assert abs(integral-formula)<mp.mpf('1e-28')
print('3 Gaussian primitive-vector splits, 3 half-cusp theta transforms and 3 Whittaker-to-K integrals checked')
