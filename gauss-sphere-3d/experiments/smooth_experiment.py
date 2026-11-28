"""Check the explicit smooth denominator cutoff against exact integral sphere counts."""
import argparse
import csv
import sys
import numpy as np
from rational_experiment import rational_row


def odd_cutoff(t):
    # The formula has alternating signs, and decays exponentially in t*j^2.
    t = np.asarray(t)
    result = np.zeros_like(t)
    terms = int(np.ceil(np.sqrt(92 / (np.pi * t.min()))))
    for j in range(1, terms + 1):
        u = (0.5 * np.pi * j*j) * t
        magnitude = 2*np.exp(-u)/(-np.expm1(-2*u))
        result += magnitude if j % 2 else -magnitude
    return result * (6/np.pi) * t


def compare(counts, x, sample):
    rng = np.random.default_rng(216765 + x)
    n = np.sort(rng.choice(np.arange(x, 2*x), size=min(sample, x), replace=False))
    r = np.sqrt(n)
    total = np.cumsum(counts[:2*x], dtype=np.uint64)[n]
    y = total/r - (4*np.pi/3)*n
    estimate = np.zeros_like(r)
    for q in range(2, int(np.ceil(56*r.max()))+1):
        if q % 4 == 2:
            continue
        t = q/r if q % 2 else q/(2*r)
        row = rational_row(q)
        estimate += row[n % q]*odd_cutoff(t)
    residual = y-np.pi-estimate
    return [x, len(n), np.mean(residual), np.sqrt(np.mean(residual**2)),
            np.max(np.abs(residual)), np.max(np.abs(residual)*n**0.25),
            np.mean(residual*r)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("counts")
    parser.add_argument("exponents", nargs="+", type=int)
    parser.add_argument("--sample", type=int, default=128)
    options = parser.parse_args()
    counts = np.memmap(options.counts, dtype="<u4", mode="r")
    out = csv.writer(sys.stdout)
    out.writerow(["X", "samples", "mean", "rms", "absmax", "max_n^1/4_abs_err",
                  "mean_sqrt(n)_err"])
    for k in options.exponents:
        if (2 << k) > len(counts):
            raise ValueError("insufficient exact coefficients")
        out.writerow(compare(counts, 1 << k, options.sample))
        sys.stdout.flush()


if __name__ == "__main__":
    main()

