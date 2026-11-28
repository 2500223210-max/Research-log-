"""Check finite-scale moments using exact r3 coefficients from experiments/theta_cube.cpp."""

import argparse
import csv
import sys

import numpy as np


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("coefficients", help="uint32 binary output of theta_cube.cpp")
    args = parser.parse_args()
    rep = np.memmap(args.coefficients, dtype=np.uint32, mode="r")
    if not np.array_equal(rep[:11], [1, 6, 12, 8, 6, 24, 24, 0, 12, 30, 24]):
        raise ValueError("unexpected r3 coefficients or byte order")
    count = np.cumsum(rep, dtype=np.int64)
    points, weights = np.polynomial.legendre.leggauss(4)
    points = (1 + points) / 2
    weights = weights / 2
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["X", "second", "fourth", "fourth_over_second_squared",
                     "sixth_over_second_cubed", "mean", "largest_midpoint_abs"])
    c = 4 * np.pi / 3
    for k in range(10, (len(rep) - 1).bit_length() - 1):
        start = 2**k
        totals = np.zeros(4)
        peak = 0.0
        for lo in range(start, 2 * start, 16384):
            hi = min(2 * start, lo + 16384)
            x = np.arange(lo, hi, dtype=float)
            r = np.sqrt(x)
            base = count[lo:hi] / r - c * x
            for t, wt in zip(points, weights):
                s = np.sqrt(x+t)
                y = base*r/s - c*t*(2*x+t+r*s)/((s+r)*s)
                totals += wt * np.array([y.sum(), (y*y).sum(), (y**4).sum(),
                                        (y**6).sum()])
            t = .5
            s = np.sqrt(x+t)
            mid = base*r/s - c*t*(2*x+t+r*s)/((s+r)*s)
            peak = max(peak, np.max(np.abs(mid)))
        mean, second, fourth, sixth = totals/start
        writer.writerow([start, f"{second:.7f}", f"{fourth:.7f}",
                         f"{fourth/second**2:.7f}", f"{sixth/second**3:.7f}",
                         f"{mean:.7f}", f"{peak:.7f}"])


if __name__ == "__main__":
    main()
