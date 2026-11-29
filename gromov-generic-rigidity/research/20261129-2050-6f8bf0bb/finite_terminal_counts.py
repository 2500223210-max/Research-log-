"""Finite star-ideal lower bounds on metric codimension; integer arithmetic."""
from functools import lru_cache
from math import comb


def homogeneous(dim, degree):
    return comb(degree + dim - 1, dim - 1) if degree >= 0 else 0


@lru_cache(None)
def count(exponents, power, degree, deficit):
    if degree < 0:
        return 0
    if exponents == 0:
        return int(degree == 0)
    return sum(
        count(exponents - 1, power, degree - value,
              deficit - max(0, power - value))
        for value in range(max(0, power - deficit), degree + 1)
    )


def star_power(dim, power, degree):
    if degree < 0:
        return 0
    if power == 0:
        return homogeneous(dim, degree)
    if power < dim:
        return (count(dim + 1, power, degree, power)
                - count(dim + 1, power, degree - 1, power))
    return count(dim, power, degree - power, power)


def bound(dim, order, window):
    slots = dim*(dim + 1)//2
    target = slots - 1
    normal = target - dim
    result = (slots*comb(order + dim, dim) - target*comb(order + 1 + dim, dim)
              + normal*homogeneous(dim, order + 1) + target*(target + 1)//2)
    start = order - window + 1
    for j in range(start, order + 1):
        result += (dim*homogeneous(dim, j + 1) - (dim+1)*homogeneous(dim, j)
                   + star_power(dim, j - start, j - dim))
    return result


if __name__ == "__main__":
    for dim, order in [(6,32), (6,33), (7,44), (7,45), (8,60), (9,76), (10,94)]:
        print(dim, order, *(bound(dim, order, t) for t in range(1, 5)))
