# Maximum-target double-bracket certificates after dimension nineteen

Use the pure quartic test in nested-codazzi-nineteen.md. For a table row, the Hessian annihilator has m quadratic generators, the graph heights have unrestricted cubic and quartic jets, and the partner is arbitrary. In the n=28 row use m=n+2 (change the generator_count or m assignment in each generator accordingly); in all other rows m=n+1. The first endpoint needs C⁴ and the partner C³ on the region where the upstream neighborhood Hessian inclusion has been established. The table concerns the final recovery step and leaves the higher upstream ordinary-jet requirements in place.

For all 19≤n≤27 and all n<q<n(n+1)/2 the nested test recovers the full second Gram. In n=28 it does so for every such q except the largest q=p−1. In arbitrary n>28 the same conclusion holds for r=q−n≤376 by the rectangular graph-slice argument.

The first rows of each matrix are I·S² and {I,I}·S¹. The appended rows are {I_a,{I_j,I_k}} with j<k. Order by a first, then lexicographically by (j,k). The 'Hall' rows skip a<j; Jacobi expresses these in terms of the allowed rows. Because both earlier blocks are kept, changing the local basis of the annihilator introduces no further independent quartic rows: the product rule puts terms differentiating basis-change coefficients in the earlier blocks.

| n | m | prime | order | appended rows | total rows | columns and rank |
|---|---|---|---|---:|---:|---:|
|19|20|101|lex|150|7560|7315|
|20|21|101|lex|570|9180|8855|
|21|22|3|lex|1100|11033|10626|
|22|23|3|Hall|1598|12983|12650|
|23|24|3|Hall|2334|15306|14950|
|24|25|3|Hall|3230|17930|17550|
|25|26|3|Hall|4305|20880|20475|
|26|27|3|Hall|5579|24182|23751|
|27|28|3|Hall|7073|27863|27405|
|28|30|3|Hall|7620|31980|31465|

To reproduce the columns and rows use quartic-codazzi-certificate.py and nested-codazzi-certificate.py in this directory (seed 83411). For the ternary rows change the single local constant prime = 101 to prime = 3 in each generator; this changes both the random coefficient range and the arithmetic. For the Hall rows add 'if a < j: continue' as the first statement inside the inner 'for j, k in combinations(range(m), 2)' in the nested generator. Generate the two ordinary binary files, concatenate in base-then-nested order and pass them on stdin to codazzi-ternary-rank.cpp compiled with C++ -O3. Its two arguments are the row and column counts. The p=101 rows use the original generators without edits and gram-codazzi-modrank.cpp with third argument zero. The binary streams are row-major little-endian signed 16-bit entries in 0,...,p−1. The ternary rank program represents each row by two 64-bit bit planes; the three disjoint ways to add modulo three to one (resp. two) supply its Boolean row formula. The use of prime three is only to certify a nonzero integer minor of the explicit polynomial spanning matrix; the differential-geometric deductions are over the reals.

For maximal target, at most m·binom(n+1,2)−binom(m,2) independent quartics come from first generators (Koszul), at most n·binom(m,2) from first brackets, and at most (m³−m)/3 from nested brackets. The last count follows directly by summing the Hall rows, since for a<j<k one Jacobi identity replaces the discarded row by two allowed ones. Thus this test has unavoidable quartic nullity at least
max(0, n(n+1)(n²−27n−10)/24).
It first becomes positive at n=28, where the lower bound is 609. The count applies to this eliminated Poisson-bracket test and makes no claim that every possible twice differentiated comparison fails. Smaller targets in each certified dimension inherit rigidity by extension of the normal height family. The graph-slice and rectangular-normal argument of nested-codazzi-nineteen.md extends the result above the largest certified dimension whenever r is at most the maximal r of that dimension.

For general m the same obstruction bound is dim S⁴−[m·dim S²+(n−1)binom(m,2)+(m³−m)/3] when positive. In particular m≤(1/2−ε)n^(4/3) eventually precludes this specific degree-four test as n tends to infinity.
