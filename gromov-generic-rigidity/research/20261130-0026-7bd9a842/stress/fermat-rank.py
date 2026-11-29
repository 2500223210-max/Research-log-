"""Exact finite-field check of the projective-frame Fermat restriction."""
from collections import defaultdict
from functools import lru_cache
from itertools import product

MOD = 1009


def compositions(total, size):
    if size == 1:
        yield (total,)
    else:
        for first in range(total + 1):
            for tail in compositions(total - first, size - 1):
                yield (first,) + tail


def test(n, d, degree):
    @lru_cache(None)
    def normal_form(exponents):
        if exponents[-1] < degree:
            return {exponents: 1}
        result = defaultdict(int)
        for index in range(n - 1):
            reduced = list(exponents)
            reduced[-1] -= degree
            reduced[index] += degree
            for key, coefficient in normal_form(tuple(reduced)).items():
                result[key] = (result[key] - coefficient) % MOD
        return result

    pivots = {}
    total = 0
    for omitted, alpha in product(range(n + 1), compositions(d, n)):
        total += 1
        base = [(degree - 1) * power + int(index != omitted)
                for index, power in enumerate(alpha)]
        summands = []
        if omitted == n:
            summands.append(tuple(base))
        else:
            for index in range(n):
                exponent = base.copy()
                exponent[index] += 1
                summands.append(tuple(exponent))
        column = defaultdict(int)
        for exponent in summands:
            for key, coefficient in normal_form(exponent).items():
                column[key] = (column[key] + coefficient) % MOD
        column = {k: v for k, v in column.items() if v}
        while column:
            key = min(column)
            pivot = pivots.get(key)
            if pivot is None:
                inv = pow(column[key], -1, MOD)
                pivots[key] = {k: v * inv % MOD for k, v in column.items()}
                break
            scale = column[key]
            for k, v in pivot.items():
                new = (column.get(k, 0) - scale * v) % MOD
                if new:
                    column[k] = new
                else:
                    column.pop(k, None)
    return len(pivots), total


if __name__ == "__main__":
    for n in (3, 4, 5):
        for d in range(1, min(n, 4) + 1):
            print(n, d, [test(n, d, degree) for degree in (d + 1, d + 2, d + 3)])
