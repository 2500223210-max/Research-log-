"""Exact cube-theta counts sampled at integer and half-integer radii."""
import argparse
import csv
import sys

import numpy as np
from scipy.special import spence


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("counts")
    parser.add_argument("--max-exponent", type=int, default=11)
    opt = parser.parse_args()
    count = np.memmap(opt.counts, dtype='<u4', mode='r')
    sums = np.cumsum(count, dtype=np.uint64)
    catalan = spence(1-1j).imag
    coefficient = np.pi/(2*catalan)
    out = csv.writer(sys.stdout)
    out.writerow(['T','offset','sample_size','mean_D_over_r','mean_log_r',
                  'log_coefficient','mean_after_log_subtraction','sd_D_over_r'])
    for power in range(4,opt.max_exponent+1):
        T=1 << power
        m=np.arange(T,2*T,dtype=np.int64)
        for numerator, denominator in [(0,1),(1,2),(1,4),(1,3),(1,5)]:
            offset = numerator / denominator
            r = m + offset
            n = (denominator*m + numerator)**2 // denominator**2
            if n[-1] >= sums.size:
                raise ValueError('insufficient coefficients')
            y=sums[n]/r-(4*np.pi/3)*r*r
            c={0.:-coefficient,0.5:coefficient/2,0.25:coefficient/8,
               1/3:-coefficient/5,1/5:0}[offset]
            out.writerow([T,offset,T,y.mean(),np.log(r).mean(),c,
                          (y-c*np.log(r)).mean(),y.std()])


if __name__ == '__main__':
    main()
