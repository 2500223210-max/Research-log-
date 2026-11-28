"""Exact ball counts at integer radii, followed by a fixed smooth weighted mean."""
import math
import numpy as np
from scipy.special import zeta
from scipy.constants import pi
from scipy.integrate import quad

def smooth_weight(x):
    x = np.asarray(x)
    y = np.zeros_like(x, dtype=float)
    inside = (1 < x) & (x < 2)
    y[inside] = np.exp(-1/((x[inside]-1)*(2-x[inside])))
    return y

def counts(rmax):
    squares = np.arange(rmax+1, dtype=np.int64)**2
    r2 = np.zeros(rmax*rmax+1, dtype=np.int32)
    for a in range(rmax+1):
        bmax = math.isqrt(rmax*rmax-a*a)
        factor = 1 if a == 0 else 2
        r2[a*a] += factor
        r2[a*a+squares[1:bmax+1]] += 2*factor
    disk = np.cumsum(r2, dtype=np.int64)
    ball = np.zeros(rmax+1, dtype=np.int64)
    for r in range(rmax+1):
        ball[r] = disk[r*r] + 2*np.sum(disk[r*r-squares[1:r+1]])
    return ball

if __name__ == '__main__':
    sizes = (32, 64, 128, 256, 512, 1024, 2048)
    ball = counts(2*max(sizes))
    catalan = 0.915965594177219015
    slope = 3*zeta(2)/(pi*catalan)
    scale = quad(lambda t:float(smooth_weight(t)),1,2)[0]
    print('L   normalized average    +slope*log L')
    for length in sizes:
        r = np.arange(length+1,2*length)
        error = ball[r]/r-(4*pi/3)*r**2
        mean = np.dot(smooth_weight(r/length),error)/(length*scale)
        print(f'{length:4d} {mean:18.8f} {mean+slope*np.log(length):16.8f}')
