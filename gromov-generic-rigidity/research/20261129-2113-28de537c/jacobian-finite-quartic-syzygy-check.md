# Quartic syzygies on the lower side in every source dimension

Set $N_3=\binom{n+2}{3}$, and let $M$ be the least positive integer $j$ with $nj+\binom j2\ge N_3$. For every $m<M$ a generic independent family $I$ of $m$ quadratic forms in $n$ real variables has zero linear syzygies and precisely $\binom m2$ quadratic-coefficient syzygies. The script jacobian-finite-quartic-syzygy-check.py verifies 35 small matrices. Its largest has 625 rows and 600 columns; its only package dependency is NumPy. The conclusion here is the lower side and does not presuppose matching upper-side closure.

**Witness.** Begin with all $n$ squares, and quotient by them. In this square-zero algebra the homogeneous monomial basis consists of subsets, and multiplication by a disjoint monomial takes the union, otherwise giving zero. Partition the variables into blocks of sizes 4 and 5. Put respectively 2, 3 or 4 independent bilinear generators on each pair of sizes $(4,4),(4,5),(5,5)$. In the exceptional dimension eleven use blocks $(5,6)$ with 4 generators. Allow every coefficient of every generator on its indicated edge to vary independently.

In multidegree $\alpha$ of total degree 2, 3 or 4 form the multiplication matrix using these additional generators. For each generator of edge weight $w$, include all columns indexed by squarefree multipliers of multidegree $\alpha-w$, and use target rows of multidegree $\alpha$. The script verifies column rank equal to the column count minus the number of distinct unordered generator pairs of weights adding to $\alpha$. Precisely these pair relations are obligatory: for independent generators their alternating tensors are independent inside the direct sum of multiplier columns, including in the square-zero quotient, since the degree-two generators are independent as elements of that quotient. Degree two is checked first, and degrees three and four are checked in their own nonempty rank opens.

At most four blocks occur in $\alpha$. A single participating block contributes no extra-generator columns. For all other cases the script enumerates the unordered lists of (block size, positive degree), and tests each type modulo 101. Each entry is the matching coefficient, or zero if a square occurs. All modular arithmetic uses signed 32-bit integers, with residues at most 100 and products at most 10000. The reported output was
$$
35\ \text{certified types},\qquad\text{largest by rows }(625,600).
$$
Every witness lifts to an integer coefficient choice attaining at least the tested rank. For each occurrence of a type, nonvanishing of the corresponding minor pulls back to a nonempty open on the full parameter space, since unused edges carry free independent parameters. Their finite intersection, together with the generator independence open, is nonempty over the reals. Thus one simultaneous choice works for every multidegree on a given source, even when there are repeated block sizes.

To lift from the square-zero quotient to the ordinary ring, reduce any relation modulo the squares and subtract the certified Koszul relations between extra generators. The remaining quadratic coefficients of all extra generators are linear combinations of the coordinate squares. Remove them by mixed Koszul relations. Among the coordinate squares alone the only degree-four common monomials are $x_i^2x_j^2$, with exactly two representations, so their remaining relations are again Koszul. In degrees two and three the same reduction has no residual coefficients or relations. Any independent sublist inherits these properties: extend a relation by zero, then use a vector space basis extending the smaller generator space; the intersection of its coefficient tensor space with the full alternating square is precisely its own alternating square. Finally genericity follows from the witness minor and independent universal Koszul directions.

**Capacity.** For $8\le n\le40$ the script verifies the integer bound directly. Except at eleven, let $t=\lfloor n/4\rfloor$ and $u=n-4t$. Use $u$ blocks of size five and $t-u$ of size four. Each pair has capacity $2$ plus the number of size-five endpoints. The total including squares is $a=t^2+(3+u)t$. It suffices that $n(a+1)+\binom{a+1}2\ge N_3$. For $t=10+v$ with $v\ge0$, the coefficients in descending powers of $v$ of six times the difference are
$$
\begin{array}{c|rrrrr}
u&v^4&v^3&v^2&v&1\\
0&3&98&1194&6505&13650\\
1&3&104&1377&8356&19860\\
2&3&110&1566&10315&26538\\
3&3&116&1761&12382&33678
\end{array}
$$
so all $n\ge40$ follow from the same fixed list of small tests. For $n\le7$, $M-1\le n$, so a subset of the coordinate squares suffices.

**Cubic projection consequence.** On a general $I$ with $m<M$, zero linear syzygies give exactly $N_3-nm$ cubic derivatives compatible with the first prolongation and zero two-jet. The unknown fourth derivative maps by the transpose of the quartic multiplication. For every fixed higher coefficient jet of the ordinary first end, its obstruction to extending a candidate cubic therefore takes values in a space of dimension exactly $\binom m2$. The vector space of cubic projections of four-jet solutions consequently has dimension at least $N_3-nm-\binom m2>0$. This is an obstruction for every lower-side $m$ and every $n$, with no large-dimension proviso. It applies to finite scalar row equations; local isometric realizability requires separate input.
