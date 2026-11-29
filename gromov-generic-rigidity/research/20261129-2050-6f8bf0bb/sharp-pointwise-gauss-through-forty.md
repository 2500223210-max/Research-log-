# Sharp ordinary two-jet thresholds through forty source variables

Let p=n(n+1)/2, B=binom(n+3,4), and let m be the least positive integer satisfying m(m+1)/2>B. For each source dimension 5≤n≤40 the largest normal rank r for which a generic ordinary marked two-jet suffices for every smooth complete-metric germ realization against every smooth partner is p−m. Normal ranks are within the subcritical target range n<q=n+r<p. This is the usual common-source local-germ question, with the Euclidean group acting only on the target. At n=7 the equality case above the stated rank needs the separate real fold of 2113/curvature-small-normal.md. At all other displayed n the next row already has smaller product-domain dimension than the quartic space. On this negative side a general marked second jet admits a flexible analytic completion. At none of these negative rows does this argument exclude rigidity of a higher-jet-generic map.

**Predecessors and calculation.** The transversality and Gauss proof are as in 2113/jacobian-gauss-maximal.md (9ff60ee66a7bbe87c498bf8943fb3eeafa2261a5), and the density-side first-end tangent argument in 2113/pointwise-gauss-density-threshold.md (29a36a7e40e8b21063018f4bf3b42d37ad959f60). The whole finite positive table through n=20 is theirs. Here new graded integral witnesses establish the same sharp positive and negative boundary for 21≤n≤40. The earlier gauss-exact-through-38.md of this session concerns only fixed normal span and a different multiplication map. The present statement covers arbitrary second-end spans.

Assign variables weights i modulo a cyclic order D. In each degree-two weight pick the indicated number of quadrics with coefficients sampled over F₁₀₁. All sample integers are lifted to characteristic zero. Within each quartic weight the columns are products of two basis elements; when their weights coincide take unordered pairs including squares; otherwise take the complete rectangular set only once. Polynomial convolution retains repeated variable factors. Certify independent generator rows and full multiplication rank in *every* weight. Take one vector from each resulting kernel, add them, verify the original product entries annihilate that vector, then put each pair coefficient in the two symmetric positions (a diagonal gets twice its coefficient). The resulting m-by-m symmetric matrix must have rank m. This last test is global across all weights. Finding a nonzero relation without this or a separate common-kernel check would not suffice. The existing blocked F₁₀₁ elimination is in quinary_deformation_rank.py. For the panel length 64 the dot sums of residues are representable exactly in binary32 before reduction, including all updates. The convolution coefficients also fit int32: each quartic monomial has at most six ordered splittings into two quadratic monomials, each coefficient product is at most 10000. The relation residual is checked in integer64.

On a nonzero multiplication pivot chart solve for the same kernel vector over Q with its free coordinates lifted from the modular choice. Both its multiplication rank and symmetric determinant remain nonzero over Q. They persist on a nonempty real Zariski-open set. At the smooth general point of the curvature image, every other list of r rows over the same value has derivative image in the first tangent space. The relation is a conormal, so its kernel gives exactly the old r-plane H and contains every row of the other list. The resulting Gram difference is fully symmetric and annihilates I²=Sym⁴ V, hence zero. Enlarging I retains both tests by adding a new squared generator minus an old expression for its square. On a neighborhood all second-frame Grams then agree, and five-index closure gives one ambient motion. For the lower bound the PSD fixed-rank manifold has dimension exceeding that of its curvature target by B−m'(m'+1)/2 if strictly positive, m'=p−r. The real constant-rank theorem then gives another PSD Gram through every generic point; the cubic midpoint formula realizes both jets with exactly the same metric (2113/cubic-realization-of-gauss-pairs.md, 55077cba088d3e6d9e924680a7a52b0ffd1f304b).

| n | maximum r | m | quartics | kernel dimension | grading order | trial |
|---:|---:|---:|---:|---:|---:|---:|
| 16 | 48 | 88 | 3876 | 40 | 16 | 0 |
| 17 | 55 | 98 | 4845 | 6 | 17 | 0 |
| 18 | 62 | 109 | 5985 | 10 | 18 | 0 |
| 19 | 69 | 121 | 7315 | 66 | 19 | 0 |
| 20 | 77 | 133 | 8855 | 56 | 20 | 0 |
| 21 | 85 | 146 | 10626 | 105 | 21 | 0 |
| 22 | 94 | 159 | 12650 | 70 | 22 | 0 |
| 23 | 103 | 173 | 14950 | 101 | 23 | 0 |
| 24 | 113 | 187 | 17550 | 28 | 24 | 0 |
| 25 | 123 | 202 | 20475 | 28 | 25 | 0 |
| 26 | 133 | 218 | 23751 | 120 | 26 | 0 |
| 27 | 144 | 234 | 27405 | 90 | 27 | 0 |
| 28 | 155 | 251 | 31465 | 161 | 28 | 1 |
| 29 | 167 | 268 | 35960 | 86 | 29 | 0 |
| 30 | 179 | 286 | 40920 | 121 | 30 | 0 |
| 31 | 191 | 305 | 46376 | 289 | 31 | 0 |
| 32 | 204 | 324 | 52360 | 290 | 32 | 0 |
| 33 | 218 | 343 | 58905 | 91 | 33 | 0 |
| 34 | 232 | 363 | 66045 | 21 | 17 | 0 |
| 35 | 246 | 384 | 73815 | 105 | 35 | 0 |
| 36 | 260 | 406 | 82251 | 370 | 36 | 0 |
| 37 | 275 | 428 | 91390 | 416 | 37 | 0 |
| 38 | 291 | 450 | 101270 | 205 | 38 | 0 |
| 39 | 307 | 473 | 111930 | 171 | 39 | 0 |
| 40 | 323 | 497 | 123410 | 343 | 40 | 0 |

For 5≤n≤15 the respective maximum normal ranks are 3,5,7,10,14,17,21,26,31,36,42. Dimension four is outside the tested range. Each table row can be reproduced without a search by running the following from this directory, substituting the last two table fields. For example:

    OPENBLAS_NUM_THREADS=2 python graded_full_gauss_relation.py --witness 34 17 0
    OPENBLAS_NUM_THREADS=2 python graded_full_gauss_relation.py --witness 40 40 0

The code prints the entire generator multiplicity vector. The characteristic, PCG64 seed, selected dimension search and kernel vector choices are deterministic for a specified triple. Dense independent checks at smaller n use finite_gauss_full_relation.py. Benchmark sizes are 66,045 quartics at n=34 and 123,410 quartics at n=40 before splitting. Each displayed grading is for one actual graph of subspaces in the ambient quadratic space, so all component tests and the relation refer to the same witness. Strong C² open density on a whole fixed source follows by the separate padding and closure only in its own range; this finite threshold is for marked germs. Status: author-side reproducible finite certificate, not centrally admitted.
