# Exact fourth- and fifth-order cubic projections in dimensions eight and nine

At the maximal target with $m=n+1$ annihilator rows, the generic dimension of the cubic projection after imposing $j^2u=0$ drops from 12 to 0 for $n=8$ and from 30 to 0 for $n=9$ on prolonging the scalar system from order four to five. At order five the projection onto both cubic and quartic slots is zero. The residual fifth-order space has dimensions 0 and 42 respectively. These statements concern ordinary finite scalar solutions, without demanding a germ extension.

**Actual graph and product rules.** Use horizontal graph coordinates, and denote by $h$ the matrix with rows indexed by unordered Hessian slots, columns by normal components. At the origin the rows for off-diagonal pairs other than $(0,1)$ form the identity, the row for $(0,1)$ is all minus ones, and the diagonal rows are zero. Thus the annihilator rows $Q$ can be taken as the individual diagonals and the sum of off-diagonals. The latter together with the former has the same symbol ideal as the square of the summed variables together with the coordinate squares. The ordinary graph derivatives of orders three and four are the integers drawn by the script, one vector per symmetric multi-index; these are realized by a Taylor polynomial. No order-five graph coefficient is used.

On the chart where the free Hessian rows are invertible, take the smooth row basis $Q(x)$ whose entries on the complementary slots are fixed, determined by $Q(x)h(x)=0$. Its first and second derivatives on the free slots at zero are
$$
Q_i|_{\rm free}=-Qh_i,\qquad
Q_{ij}|_{\rm free}=-Qh_{ij}-Q_i h_j-Q_j h_i.
$$
The remaining entries of its derivatives vanish. Since horizontal components are the source coordinates, row inclusion is precisely $Q(x)\partial^2u=0$ on the graph chart. Differentiate this identity one, two, and three times, at $j^2u=0$. The unknowns are the scalar symmetric cubic, quartic, and quintic derivatives. The third derivative of $Q$ drops out because it multiplies the zero Hessian. The program enumerates subsets of derivative positions in the ordinary Leibniz formula, retaining multiplicities for repeated indices.

**Exact modular results.** Run python jacobian-fifth-projection-data.py 8 9 with NumPy and SciPy. In each row the three ranks refer to all columns, the quartic and quintic columns, and the pure quintic columns. The integer computations in modular panel elimination are safe in int32: at most 32 products of residues at most 100 are accumulated. The chart computations use at most 45 summands per unmodded matrix product.

| $n$ | equations | unknowns | three ranks over the field of order 101 |
|---|---:|---:|---|
| 8 | 1476 | 1242 | 1242, 1122, 792 |
| 9 | 2190 | 1947 | 1905, 1740, 1245 |

Over the residue field the differences of the ranks detect the cubic and quartic projections. For transfer to real generic jets, use **absolute** total ranks. All modular witnesses lift on the given rational chart. In dimension eight the total rank is full. In dimension nine, on the nonempty open where the ten quadrics have no linear syzygy, all $9\binom{10}2=405$ linear multiples of the elementary Koszul relations are independent: in a vanishing linear combination each component would give a linear syzygy of the other quadrics, so every coefficient vanishes. The open indeed contains our symbol: modulo the squares, multiplying a linear form by the sum of off-diagonals yields its three-set sums, which determine all singleton weights. The squares alone have no linear syzygies. Consequently the pure fifth-order kernel has dimension at least $1287-10\cdot165+405=42$ throughout this open. The total modular rank bounds the total nullity above by 42 on a nonempty real rank open, forcing equality and hence excluding all lower-order slots. Equivalently, the observable map from freely adjustable homogeneous quartics in the fourth-order homogeneous characteristic kernel to quintic compatibility modulo the pure quintic columns is injective, of ranks 42 and 90 for $n=8,9$. No independence of the full fifth-order list of row equations is assumed.

**Check at order four.** Keeping only the first two positive derivative layers and the cubic and quartic columns gives ranks (396,288) and (540,405) for the full and pure quartic matrices. These attain the row counts and the universal upper bounds on pure-quartic rank (from the independent constant Koszul relations). Thus the real generic cubic projection dimensions at order four are exactly 12 and 30, agreeing with the lower side of jacobian-finite-quartic-syzygy-check.md. Four orders do not fix the cubic, so the five-order assertion is sharp at these two generic maximal-targets. The result makes no assertion about the order of raw metric data required to obtain the scalar row space.

## Chart audit for the higher-dimensional runs

The first-end graph coordinates must have literal horizontal components equal to the source coordinate functions. On this chart the gradient coefficient constraints solve for the horizontal row coefficients without restrictions on the scalar gradient. Thus the entire row condition on any scalar is the Hessian constraint with the stated annihilator. The graph jets in the script use the identical symmetric third and fourth derivatives across all Hessian slots, so they satisfy holonomicity. There are no extra choices of derivatives of an annihilator independent of this graph. For an unnormalized scalar subtract the unique affine combination matching its ordinary two-jet if that two-jet satisfies the row condition. Subtraction preserves the differentiated system; this justifies imposing zero two-jet first. At the third differentiation the lone term that could require a fifth derivative of the graph multiplies the zero scalar Hessian. A nearby graph can be tested in this same rational chart. If the source coordinates initially differ from the horizontal graph coordinates, the jet transformation induced by reparametrization is triangular in derivative order and preserves vanishing of every lower scalar jet after this affine subtraction. The calculations determine projected dimensions at a marked point.

In the panel rank routine each pivot tail is reduced by earlier pivots within the panel (the stored multipliers follow all row swaps). The remainder update subtracts the same pivot tails in a single product. Zero columns leave the pivot basis unchanged. Rank is therefore exact Gaussian elimination in the prime field. For source dimension up to twelve there are at most 78 unordered Hessian slots, so each chart product remains strictly inside int32 range, as does the sum of the three chart products. The largest panel accumulates at most 32 products of residues in zeroth through hundredth representatives.

## Dimensions ten, eleven and twelve

The same fixed seed rule applied to each marked graph gives the following additional exact data. The script now uses SciPy sparse submatrices to remove elementary identity blocks before NumPy panel elimination. For each repeated derivative multi-index of length $d$ choose one repeated letter $i$. The equation obtained by differentiating the pure $ii$ Hessian row in the other $d-2$ indices contains just this fifth, fourth, or third leading derivative with coefficient one. All other entries of that row have smaller order. Ordering the simultaneous identity-block eliminations by increasing degree keeps the next diagonal block unchanged. Their ranks add, and the sparse Schur complements preserve the rank of the remaining block. Running the revised script for 8 through 12 reproduced both previously computed low-dimensional tables. To repeat all runs use python jacobian-fifth-projection-data.py 8 9 10 11 12.

| $n$ | fifth-order matrix | full / degrees 4,5 / degree 5 ranks | fourth-order matrix ranks (full / pure) | cubic projection at order 4 | pure fifth kernel |
|---|---|---|---|---:|---:|
| 10 | $3135\times2937$ | 2805 / 2585 / 1870 | 715 / 550 | 55 | 132 |
| 11 | $4356\times4290$ | 3993 / 3707 / 2706 | 924 / 726 | 88 | 297 |
| 12 | $5902\times6097$ | 5525 / 5161 / 3796 | 1170 / 936 | 130 | 572 |

For each $n$ displayed, put $m=n+1$. On the open with no linear syzygy in $I$, the universal lower bound on pure fifth kernel is
$$
\binom{n+4}{5}-m\binom{n+2}{3}+n\binom m2 .
$$
Its values are exactly the final column and equal the total nullities at the tested modular ranks. Absolute rank lifting therefore proves **zero cubic and zero quartic projections at order five on an ordinary nonempty real Zariski open**. The additional compatibility imposed on freely adjustable homogeneous fourth-order solutions has ranks 165, 275, and 429, respectively, the entire quartic symbol kernel in each dimension. At order four, the total ranks equal their numbers of rows, while pure quartic ranks attain their universal Koszul upper bounds. Hence the cubic projection dimensions in that column are also exact for the general real graph, and five is the least scalar truncation order recovering the cubic in all five dimensions $8\le n\le12$.

## A short proof that all generic quintic syzygies in this pencil are Koszul

For every $n\ge8$ let $I$ be the $n$ coordinate squares and the square of the sum. Modulo the coordinate squares the last generator is twice the sum of squarefree pairs. Its product on squarefree cubics is injective: for weights on $k$-sets, the sums of all contained weights on each $(k+2)$-set determine the weights whenever $n\ge 2k+2$. Indeed if all sums vanish, exchange two vertices $i,j$ in two such tests. This gives the identical zero-sum test with weights $w_{T+i}-w_{T+j}$ on $(k-1)$-sets of the other $n-2$ vertices. Induction from $k=0$ forces the differences to vanish. All original weights coincide by successive swaps, and one test kills the common value. Apply this argument for $k=1,2,3$.

In particular, in a relation of total degree five the cubic coefficient of the last generator lies in the square ideal. Subtract linear multiples of mixed Koszul relations to remove it. Among the independent coordinate squares every degree-five monomial common to different generator multiples contains exactly two distinct squares and admits precisely their linear Koszul relation. Thus all syzygies in degree five are generated in this way. Their independence follows from absence of linear syzygies on $I$. This supplies the exact generic pure fifth-order kernel in every $n\ge8$, independently of the computed modular ranks. The analogous argument in degree four gives the stated quartic dimension. These universal dimensions also make the dimensional limit of this finite test explicit. For example, at $n=17$ the remaining cubic and freely adjustable quartic dimensions total $510+2244=2754$ even if the fourth-order constraints have maximal rank. The next layer has just $17\binom{18}{2}=2601$ possible independent obstructions after eliminating the quintic. At least 153 lower-order directions then remain. The count alone does not determine how many project onto cubics.

## Dimensions thirteen through fifteen

The normalized marked-graph and prime-101 checks were repeated with the same graph coefficient and pivot rules, assembling the matrix in sparse row blocks. No dense matrix of the original dimensions is needed. Run python jacobian-fifth-projection-data.py 13 14 15.

| $n$ | fifth-order matrix | full / degrees 4,5 / degree 5 ranks | order-four full / pure ranks | order-four cubic projection | pure fifth kernel |
|---|---|---|---|---:|---:|
| 13 | $7826\times8463$ | 7462 / 7007 / 5187 | 1456 / 1183 | 182 | 1001 |
| 14 | $10185\times11508$ | 9870 / 9310 / 6930 | 1785 / 1470 | 245 | 1638 |
| 15 | $13040\times15368$ | 12820 / 12140 / 9080 | 2160 / 1800 | 320 | 2548 |

In each dimension, the total modular nullity equals the universal pure fifth lower bound. The projected cubic and quartic are therefore both zero on a generic real graph at the same marked point. The reduced fifth-order compatibility operator on freely adjustable quartics has full column ranks 637, 910, 1260. The fourth-order positive projections follow from the attained full row ranks and the attained universal pure-quartic rank bounds. Thus the least scalar truncation order for cubic recovery is five throughout $8\le n\le15$. At $n\le15$ all field operations here remain exact in int32; a single sparse Schur inner product has at most 15368 terms, each of magnitude at most 10000 before modular reduction, and individual chart matrix products accumulate at most 120 Hessian-slot contributions.
