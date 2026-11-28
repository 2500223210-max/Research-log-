"""Compare the primitive joint Fourier formula with direct enumeration."""
from cmath import exp
from math import gcd, pi


def check(height, common, time, reduced_norm, kx, ky):
    alpha = time*height-reduced_norm
    level = height**2*common
    norm = kx*kx+ky*ky
    if gcd(norm,level) != 1 or gcd(reduced_norm,height) != 1:
        return None
    circle = [(a,b) for a in range(common) for b in range(common)
              if (a*a+b*b+1) % common == 0]
    freq = [exp(2j*pi*k/level) for k in range(level)]
    counts = [[sum((a*x+b*y-alpha) % common == 0 for a,b in circle)
               for y in range(common)] for x in range(common)]
    direct = sum(counts[x%common][y%common]*freq[(kx*x+ky*y)%level]
                 for x in range(level) for y in range(level)
                 if (x*x+y*y+alpha*alpha) % (height*height) == 0)
    predicted = sum(freq[(alpha*r)%level] for r in range(level)
                    if (r*r+norm) % level == 0)
    return abs(direct/level**2 - predicted/(height**3*common)), abs(predicted)>1e-9


n = nonzero = 0
err = 0
for height, common in [(1,3),(3,1),(3,5),(5,3),(5,7),(7,3),(9,5)]:
    for t, m in [(13,1),(14,2),(15,4)]:
        for kx, ky in [(1,0),(1,1),(2,1),(1,3),(2,3),(3,4),(1,4)]:
            out = check(height,common,t,m,kx,ky)
            if out is not None:
                diff, present = out
                n += 1
                nonzero += present
                err = max(err,diff)
assert err < 1e-12
print(n, "complete comparisons,", nonzero, "nonzero values, maximum error", err)
