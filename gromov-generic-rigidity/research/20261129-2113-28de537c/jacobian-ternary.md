# For threefolds in five-space the first polynomial metric relation is of order seven

Author calculation and reproducible finite-field certificate, pending independent review. Based on 3384830. This concerns the ordinary jets at a marked point of real parametrized smooth maps R³→R⁵ under the Euclidean first fundamental form. Every polynomial map germ is allowed, so a universal polynomial relation is an identity in unrestricted map-jet coordinates. No partner, global manifold, closeness, or smooth topology is used in the minimum-order statement.

For metric order M=7, a universal relation exists by jacobian-order.md. It also gives the sharp codimension six with the following refinement. A general pencil of complex ternary quadrics has three distinct rank-two singular members, each splitting into two different projective linear factors, with six distinct projective factors in total. This holds on a nonempty open by the discriminant and absence of repeated factors, witnessed by two diagonal forms with all diagonal entries of the first nonzero and the three ratios of corresponding diagonal entries distinct. Each factor ξ defines the independent top variation v=η(ξ·x)^8 in the notation of jacobian-order.md, exchanging the two factors for the second choice. Linear independence of the six vector-valued powers follows by contraction of the degree-eight tensor with the product of five dual linear tests, each killing one competing factor but nonzero on the retained one, completed to degree eight by a further nonvanishing test cubed. Thus the dimension of the generic metric image is at most 720−6=714, by the tied Gram parameter count and the independent, affine top directions. The finite-field computation below attains that rank. The headline minimum order alone requires only one of these top directions.

At M=6 there is an integer example whose full 504×600 metric-jet Jacobian has a 504×504 minor of determinant 59 modulo 101. The metric map therefore has full rank somewhere over the reals, and its image contains an open set by the submersion theorem. No nonzero real polynomial can vanish on that image. Relations in any lower order would also be order-six relations by projection. Together the upper and lower bounds give the stated minimum. A nonzero real Gram minor and full rank are compatible by intersection of polynomial opens, if immersion is separately requested. This result does not give a lower bound for the order of every other possible rigidity argument.

**Reproduction.** The short code below uses Python and NumPy with signed 64-bit integers. Matrix-entry products stay far below the overflow threshold. The domain uses monomial coefficients rather than factorial-normalized derivatives; this only changes invertible diagonal factors in degrees ≤8. Rows go first by metric pair (i,j), then by total degree and lexicographic exponents, columns first by monomial then by ambient component. To construct a column, vary one map component by x^b and accumulate (∂if)(∂jx^b)+(∂jf)(∂ix^b) in the appropriate metric entry. The coefficient generator resets to 17 for each M.

~~~python
from itertools import combinations_with_replacement
import numpy as np

def certificate(M):
    prime = 101
    k = M + 1
    mons = [(i, j, s-i-j) for s in range(k+1)
            for i in range(s+1) for j in range(s-i+1)]
    low = [a for a in mons if sum(a) <= M]
    index = {a: l for l, a in enumerate(mons)}
    pairs = list(combinations_with_replacement(range(3), 2))
    state = 17
    f = np.empty((5, len(mons)), dtype=np.int64)
    for c in range(5):
        for l in range(len(mons)):
            state = 48271 * state % 2147483647
            f[c, l] = state % prime
    A = np.zeros((6*len(low), 5*len(mons)), dtype=np.int64)
    for h, b in enumerate(mons):
        for z, (i, j) in enumerate(pairs):
            for t, u in [(i, j), (j, i)]:
                if b[t] == 0:
                    continue
                for a in low:
                    if sum(a) + sum(b) - 1 > M:
                        break
                    out = [a[l] + b[l] for l in range(3)]
                    out[t] -= 1
                    inside = list(a)
                    inside[u] += 1
                    row = z * len(low) + index[tuple(out)]
                    A[row, 5*h:5*h+5] += (b[t] * inside[u]
                                           * f[:, index[tuple(inside)]])
    A %= prime
    rank, product = 0, 1
    for col in range(A.shape[1]):
        if rank == len(A):
            break
        nz = np.flatnonzero(A[rank:, col])
        if not len(nz):
            continue
        pivot = rank + nz[0]
        A[[rank, pivot]] = A[[pivot, rank]]
        x = int(A[rank, col])
        product = product * x * (-1 if pivot != rank else 1) % prime
        B = A[rank+1:, col:].copy()
        coeff = B[:, 0] * pow(x, -1, prime) % prime
        A[rank+1:, col:] = (B - coeff[:, None] * A[rank, col:]) % prime
        rank += 1
    return A.shape, rank, product

print(certificate(6))  # ((504, 600), 504, 59)
print(certificate(7))  # ((720, 825), 714, 61)
~~~

The order-six product equals the determinant of the first 504 independent columns, since every row is used. At order seven the recorded product is only an elimination checksum; the computed 714 pivots themselves certify the lower bound over the reals. Together with the elementary six-direction upper bound this gives generic rank exactly 714, without implying that this particular modular endpoint is a smooth point of the algebraic metric image.
