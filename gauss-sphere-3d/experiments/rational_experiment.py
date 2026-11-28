"""Compute finite rational approximants on X <= n < 2X using exact theta-cube counts."""
import argparse
import csv
import sys
import numpy as np


def rational_row(q):
    residues = np.arange(q, dtype=np.int64)
    square_counts = np.bincount((residues * residues) % q, minlength=q)
    gauss = q * np.fft.ifft(square_counts)
    primitive = np.gcd(residues, q) == 1
    coefficients = np.zeros(q, dtype=np.complex128)
    coefficients[primitive] = (
        2 * np.pi * (gauss[primitive] / q)**3
        / (-np.expm1(2j * np.pi * residues[primitive] / q))
    )
    row = np.fft.fft(coefficients)
    if np.max(np.abs(row.imag)) > 2e-9:
        raise ArithmeticError(f"broken conjugacy at q={q}")
    return row.real


def add_periodic(target, row, start):
    q = row.size
    row = np.roll(row, -(start % q))
    length = (target.size // q) * q
    target[:length].reshape(-1, q)[:] += row[None, :]
    target[length:] += row[:target.size - length]


def statistics(values):
    return [
        np.mean(values), np.sqrt(np.mean(values**2)), np.max(np.abs(values)),
        np.quantile(np.abs(values), 0.999),
    ]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("counts")
    parser.add_argument("exponents", nargs="+", type=int)
    parser.add_argument("--largest-ratio", type=int, default=2)
    options = parser.parse_args()
    counts = np.memmap(options.counts, dtype="<u4", mode="r")
    writer = csv.writer(sys.stdout)
    writer.writerow(["X", "Q", "Q/sqrt(X)", "Y_mean", "Y_rms", "Y_absmax", "Y_q999",
                     "P_mean", "P_rms", "P_absmax", "P_q999",
                     "Y-P_mean", "Y-P_rms", "Y-P_absmax", "Y-P_q999",
                     "centered_residual_rms", "centered_residual_absmax"])
    for exponent in options.exponents:
        x = 1 << exponent
        if len(counts) < 2 * x:
            raise ValueError("file does not cover this dyadic interval")
        n = np.arange(x, 2 * x, dtype=np.float64)
        total = np.cumsum(counts[x:2*x], dtype=np.uint64) + counts[:x].sum(dtype=np.uint64)
        y = total / np.sqrt(n) - (4 * np.pi / 3) * n
        original = statistics(y)
        estimate = np.zeros(x)
        checkpoints = sorted(set(int(np.sqrt(x) * t) for t in (0.25, 0.5, 1, 1.5, 2, 3, 4)
                                 if t <= options.largest_ratio))
        for q in range(2, checkpoints[-1] + 1):
            if q % 4 != 2:
                add_periodic(estimate, rational_row(q), x)
            if q in checkpoints:
                residual = y - estimate
                centered = residual - np.pi
                writer.writerow([x, q, q/np.sqrt(x), *original, *statistics(estimate),
                                 *statistics(residual), np.sqrt(np.mean(centered**2)),
                                 np.max(np.abs(centered))])
                sys.stdout.flush()


if __name__ == "__main__":
    main()

