"""Decompose the pointwise smooth model at extrema and random interior arguments."""
import argparse
import csv
import sys

import numpy as np

from smooth_experiment import odd_cutoff


def normalized_gauss_period(a):
    # q -> G(a,q)^3/q^(3/2), extended by zero when gcd(a,q)>1.
    # Computing one full period directly avoids selecting a Jacobi-symbol convention.
    period = np.zeros(8*a, np.complex128)
    for q in range(1, 8*a+1):
        if np.gcd(a, q) == 1 and q % 4 != 2:
            x = np.arange(q, dtype=np.int64)
            gauss = np.sum(np.exp(2j*np.pi*((a*x*x) % q)/q))
            period[q % (8*a)] = (gauss/np.sqrt(q))**3
    return period


def dyadic_rows(n, radius, periods):
    # Truncation 36R for this diagnostic only. Even q have effective cutoff q/(2R).
    q = np.arange(3, int(36*radius)+1, dtype=np.int64)
    q = q[q % 4 != 2]
    weight = odd_cutoff(q / np.where(q % 2 == 0, 2*radius, radius)) / q**1.5
    qbin = np.frexp(q)[1]-1
    for a, period in enumerate(periods, start=1):
        valid = q > 2*a
        v = q[valid]
        phase = np.exp(-2j*np.pi*(((n % v)*a) % v)/v)
        local = weight[valid] * period[v % len(period)] * phase / (-np.expm1(2j*np.pi*a/v))
        yield a, 4*np.pi*np.bincount(qbin[valid], weights=local.real, minlength=qbin.max()+1)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('counts')
    ap.add_argument('exponents', nargs='+', type=int)
    ap.add_argument('--numerators', type=int, default=32)
    cfg = ap.parse_args()
    counts = np.memmap(cfg.counts, dtype='<u4', mode='r')
    periods = [normalized_gauss_period(a) for a in range(1, cfg.numerators+1)]
    out = csv.writer(sys.stdout)
    out.writerow(['X','sample','n','Y','a_lo','a_hi','q_lo','q_hi','signed_contribution'])
    for exponent in cfg.exponents:
        x = 1 << exponent
        if 2*x > counts.size:
            raise ValueError('insufficient coefficients')
        n = np.arange(x, 2*x)
        values = (np.cumsum(counts[x:2*x], dtype=np.uint64) + counts[:x].sum(dtype=np.uint64))/np.sqrt(n) - (4*np.pi/3)*n
        for label, offset in [('max',values.argmax()),('min',values.argmin()),('control',x//3)]:
            point = int(n[offset])
            bins = {}
            for a, row in dyadic_rows(point, np.sqrt(point), periods):
                index = a.bit_length()-1
                if index not in bins:
                    bins[index] = np.zeros_like(row)
                bins[index] += row
            for i, row in bins.items():
                for j, value in enumerate(row):
                    if value != 0:
                        out.writerow([x,label,point,values[offset],2**i,min(cfg.numerators,2**(i+1)-1),2**j,2**(j+1)-1,value])
            sys.stdout.flush()


if __name__ == '__main__':
    main()
