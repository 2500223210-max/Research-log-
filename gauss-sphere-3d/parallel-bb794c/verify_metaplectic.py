"""Check the complete metaplectic embedding against original product Gauss sums."""
from math import gcd, lcm, sqrt
from cmath import exp, pi
from functools import lru_cache
from verify_product import G, local_two, eta, factor, jacobi

def e(a, q):
    return exp(2j * pi * ((a % q) / q))

def eps(a):
    return 1 if a % 4 == 1 else 1j

def product_coefficient(c, h, m):
    total = 0j
    for a in range(1, c + 1):
        if c % a:
            continue
        b = c // a
        for x in range(0, 4*c, b):
            if (x+h) % a == 0:
                total += eta(a,x//b)*eta(b,(x+h)//a).conjugate()*e(m*x,4*c)
    return total / 4

def split(c, m, h):
    d = c
    while (g := gcd(d, 2*m*h)) > 1:
        d //= g
    return c // d, d

def predicted(c, h, m, squarefull=False):
    b, d = split(c,m,h)
    if squarefull:
        odd = c // (c & -c)
        d = 1
        for p, v in factor(odd):
            if v == 1:
                d *= p
        b = c // d
    w = (b & -b).bit_length()-1
    odd = b >> w
    total = 0j
    ibad = pow(d, -1, 4*b)
    primes = factor(odd)
    for x in range(4*b):
        v = local_two(w, odd*d, h, x)
        for p, k in primes:
            v *= G(p, k, h, x)
        total += v * e(m*ibad*x,4*b)
    L = 16*b
    C = L*d
    # Only the positive branch survives averaging the two theta powers.
    # Explicitly include and cancel the opposite branch as a separate check.
    finite_sum = 0j
    for r in range(1, C, 2):
        if (r%L not in (1,L-1)) or gcd(r,C)>1:
            continue
        phase = e(h*r+m*m*h*pow(r,-1,C),C)
        finite_sum += jacobi(C,r)*phase*(eps(r)+eps(r)**3)/2
    scalar = jacobi(b,d)*e(m*h*pow(d,-1,8*b),8*b)/eps(d)
    scalar *= e(-m*h,8*c)*e(-h*(1+m*m)*pow(d,-1,L),L)/sqrt(d)
    multiplicity = 2**len(factor(gcd(d,m))) if squarefull else 1
    return multiplicity*total*scalar*finite_sum/4

if __name__ == '__main__':
    cases = 0
    worst = 0
    for c in list(range(1,55))+[60,63,64,72,75,80,81,90,96,105,108,125,128]:
        for h,m in [(-12,15),(-7,-1),(-5,3),(1,-6),(1,1),(2,9),(3,10),(7,4),(12,6),(25,3),(45,9)]:
            a = product_coefficient(c,h,m)
            for squarefull in [False, True]:
                b = predicted(c,h,m,squarefull)
                err = abs(a-b)
                assert err < 5e-9, (c,h,m,a,b,err)
                worst = max(worst,err)
                cases += 1
    print(f'{cases} complete finite matching checks; maximum absolute error {worst:.3e}.')
