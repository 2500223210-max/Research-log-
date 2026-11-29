"""Two fixed monomial probes at the first deficient metric order."""
import numpy as np

from ternary_generator_rank import PRIME, metric_jacobian, monomials, right_kernel
from quaternary_contact_rank import highest_tensor_rows
from quaternary_rank import index, pair


def determinant(matrix):
    """Small exact modular determinant by row subtraction."""
    a = matrix.copy().astype(np.int64) % PRIME
    value = 1
    for i in range(len(a)):
        candidates = np.flatnonzero(a[i:, i])
        if not len(candidates):
            return 0
        j = i + int(candidates[0])
        if j != i:
            a[[i, j]] = a[[j, i]]
            value = -value
        pivot = int(a[i, i])
        value = value * pivot % PRIME
        scale = a[i+1:, i] * pow(pivot, -1, PRIME) % PRIME
        a[i+1:] = (a[i+1:] - scale[:, None]*a[i]) % PRIME
    return value


def ternary():
    jets = monomials(7)
    normals = right_kernel(metric_jacobian(7).T)
    slot = jets.index((1, 1, 5))
    block = normals.reshape(6, 6, len(jets))[:, :, slot]
    return determinant(block[:4, [0, 1, 2, 4]])


def quaternary():
    slot = index(4, 14)[(0, 0, 4, 10)]
    block = highest_tensor_rows()[:, :, slot].T.copy()
    # Its tensor convention is full symmetric matrix contraction.
    for col, (i, j) in enumerate(pair):
        if i != j:
            block[:, col] = 2*block[:, col] % PRIME
    return determinant(block[:5, :5])


if __name__ == "__main__":
    results = (ternary(), quaternary())
    print("ternary and quaternary minors mod 1009:", *results)
    assert results == (877, 298)
