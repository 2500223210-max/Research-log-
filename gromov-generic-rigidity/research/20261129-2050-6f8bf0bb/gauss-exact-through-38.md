# The ordinary Gauss dimension bound is attained in every dimension through 38

Team 20261129-2050-6f8bf0bb. Finite characteristic-zero witnesses; pending independent review. For a source in n=3,…,38 variables and any feasible r≤binom(n+1,2), the generic Gauss pairing on Sym²H for an r-plane H of scalar second fundamental forms is injective exactly when

    r(r+1)/2 ≤ n²(n²−1)/12.

In dimensions n=3,4,5 the small endpoints are also covered by the known generic-quadrics Hilbert theorem of Fröberg–Hollman (1994), Theorem 2.1, which applies through n=11; n=6,…,12 have the independent small witnesses in gauss-amplification.md. The added calculations below address just degree four in dimensions 13,…,38. They do not claim the full Hilbert series, or prior-art priority for these finite quadratic-ideal ranks.

Let R_n be the largest integer allowed by the displayed inequality. It suffices to produce dim J=binom(n+1,2)−R_n quadratic forms with J S₂=S₄, since smaller r permit enlarging J. Include the n coordinate squares. In the resulting quotient S₂ is spanned by the unordered distinct variable pairs and S₄ by the four-element subsets. Give x_i weight i modulo n (i=0,…,n−1). Choose the remaining g=binom(n+1,2)−R_n−n quadratic generators homogeneous for this finite additive grading. The script gauss_graded_rank.py, blob c22986accac65ec426d972b74add8e34bfd7a909, distributes them nearly uniformly over the n weights, selecting a distribution with enough available columns in each weight after accounting for the automatic skew relations between generators. This selection is only a speed heuristic. The following direct rank checks prove the result without requiring independence of the automatic relations.

For target weight w a row is a four-element subset u with sum w modulo n. A column is a chosen extra quadric Q of weight t multiplied by a pair e of weight w−t. Its row entry is zero unless e⊂u; when e⊂u it is the coefficient of the complementary pair u minus e in Q. These are exactly the coefficients of the squarefree degree-four multiplication map, with no row sharing between weights. The generator coefficients are explicit finite-field integers obtained from PCG64 seeded by 20005+n. Each weight block had full row rank over F_101. Integer lifts of the same quadrics have the required rank in characteristic zero. One may work over the real numbers from the outset after this minor witness; no roots of unity, permutation invariance or field extension are assumed. The script imports the exact blocked finite-field elimination from its sibling quinary_deformation_rank.py.

| n | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| R_n | 68 | 79 | 91 | 103 | 117 | 131 | 146 | 162 | 179 | 196 | 215 | 234 | 254 |

| n | 26 | 27 | 28 | 29 | 30 | 31 | 32 | 33 | 34 | 35 | 36 | 37 | 38 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| R_n | 275 | 296 | 319 | 342 | 366 | 391 | 417 | 443 | 471 | 499 | 528 | 558 | 588 |

Run OPENBLAS_NUM_THREADS=3 python gauss_graded_rank.py to check the whole added range, or append ordinary integer dimensions to check those cases only. A failed trial in some new dimension would mean that the selected witness or weight distribution failed; it would not constitute a counterexample for general quadrics.
