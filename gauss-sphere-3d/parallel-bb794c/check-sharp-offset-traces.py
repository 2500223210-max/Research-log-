"""Check sharp sphere-shell endpoint identities and normalized constants by enumeration."""
from math import isqrt, pi
import numpy as np
from scipy import special

L2 = (special.polygamma(1, 0.25) - special.polygamma(1, 0.75)) / 16
C0 = 3 * (pi ** 2 / 6) / L2

def density(d):
    odd = d
    while odd % 2 == 0:
        odd //= 2
    chi = lambda m: 1 if m % 4 == 1 else -1
    dyadic = 1 - (odd / (2*d)) * chi(odd)
    divsum = sum(chi(a)/a for a in range(1, odd+1, 2) if odd % a == 0)
    return dyadic * divsum / L2

def enumerate_r2(max_n):
    counts = np.zeros(max_n + 1, dtype=np.int64)
    squares = np.arange(isqrt(max_n) + 1, dtype=np.int64) ** 2
    for u2 in squares:
        v2 = squares[:isqrt(max_n - int(u2)) + 1]
        counts[u2 + v2] += (1 if u2 == 0 else 2) * (1 + (v2 != 0).astype(np.int64))
    return counts

def sphere_shells(ks, dmax, r2):
    values = np.zeros((len(ks), dmax + 1), dtype=np.int64)
    d = np.arange(dmax + 1)
    for i, k in enumerate(ks.tolist()):
        z = np.arange(k)
        n = k*k - z[:, None]**2 - d
        values[i] = r2[n[0]] + 2*r2[n[1:]].sum(axis=0)
        values[i, 0] += 2  # poles z = +-k
    return values

def main():
    configs = [(80, 64, 6), (280, 160, 8), (800, 360, 10), (1400, 600, 13)]
    r2 = enumerate_r2(max((t+h)**2 for t,h,_ in configs))
    print('T H D weighted_rank_one predicted_rank_one shell_L1 discrepancy_at_D')
    for t,h,dmax in configs:
        ks = np.arange(t+1, t+h)
        z = (ks-t)/h
        weights = np.exp(-0.15/(z*(1-z)))
        weights /= weights.sum()
        grid = sphere_shells(ks, dmax, r2)
        means = (weights/ks) @ grid
        predicted = np.array([2*pi*density(j) for j in range(1, dmax+1)])
        err = np.abs(means[1:] - predicted).sum()
        m = dmax
        r = np.sqrt(ks.astype(float)**2 - m)
        delta_volume = (4*pi/3)*m*(ks**2 + ks*r + r*r)/(ks*(ks+r))
        raw_difference = -means[:m].sum() + weights @ delta_volume
        predicted_difference = 2*pi*m - C0 - predicted[:m-1].sum()
        print(t,h,dmax,*(f'{v:.8f}' for v in (means[0], C0, err, raw_difference-predicted_difference)))
        # Independent enumeration for the closed inner and outer disks at a sampled trace.
        k = int(ks[len(ks)//2])
        disk = np.cumsum(r2[:k*k+1])
        def ball(k2):
            zz = np.arange(1, isqrt(k2)+1, dtype=np.int64)
            return disk[k2] + 2 * disk[k2-zz*zz].sum()
        assert ball(k*k)-ball(k*k-m) == grid[len(ks)//2, :m].sum()
if __name__ == '__main__':
    main()
