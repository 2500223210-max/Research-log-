# Largest dimension-allowed Gauss-stress rows from one seed

Author calculations, pending independent review. Use the modular chart, exact rational lift and generic arbitrary-partner criterion in jacobian-gauss-certificate.md and jacobian-gauss-induction.md. For each n define j as the least integer with j(j+1)/2 > binom(n+3,4). The strict inequality is necessary for simultaneous quartic surjectivity and a nonzero relation. Take r=p−j, p=binom(n+1,2). These are the maximum r for the *two simultaneous tests*. The table does not assert impossibility of geometric rigidity above these rows. The integer chart [I | C], reset seed 17 and prime 101 give full rank and a nonsingular first drawn stress in all rows shown.

| n | r | j | quartic rows | product columns | pivot determinant | doubled stress determinant |
|---:|---:|---:|---:|---:|---:|---:|
|5|3|12|70|78|68|84|
|6|5|16|126|136|21|55|
|7|7|21|210|231|58|46|
|8|10|26|330|351|95|33|
|9|14|31|495|496|10|46|
|10|17|38|715|741|60|87|
|11|21|45|1001|1035|99|29|
|12|26|52|1365|1378|26|67|
|13|31|60|1820|1830|93|29|
|14|36|69|2380|2415|26|89|
|15|42|78|3060|3081|12|6|
|16|48|88|3876|3916|57|62|
|17|55|98|4845|4851|74|35|
|18|62|109|5985|5995|78|58|
|19|69|121|7315|7381|51|22|
|20|77|133|8855|8911|45|57|

Run `c++ -O3 -std=c++17 jacobian_gauss_certificate.cpp -o /tmp/gauss-cert` then `/tmp/gauss-cert 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20`. This independent integer implementation agreed with direct NumPy convolution and pivoting through n=13. The listed columns are the first linearly independent columns, with the determinant in original row order, so the signs include all elimination row interchanges. The bounded test sizes above fit the stated integer arithmetic. The modular lift over Q and Zariski-open transfer are as in the accompanying certificate note.

All smaller r work too. Enlarge a successful J by any independent extra quadrics U_i. Each U_i² is an old-product quartic and thus has a representing element of Sym²J. Subtract these old representatives from ΣU_i². Adding a small nonzero multiple of the resulting relation to the original nonsingular stress makes a nonsingular block on the augmented space. Quartic surjectivity persists.

The one-variable stabilization in jacobian-gauss-induction.md therefore gives infinite rays from every listed row with at least two relation dimensions. At n=9,r=14 the maximal row has only a one-dimensional kernel, so that particular stabilization requires either enlarging J first or starting with a different row. Direct sums give another unrestricted replication construction. From successful J_i⊂Sym²V_i containing nonsingular quadrics Q_i take
[
 J'=J_1\oplus(V_1\otimes V_2)\oplus J_2.
]
Quartics of each pure degree four are covered by assumption. The (3,1),(1,3) groups are covered since differentiating the old quartic product identities shows J_i·V_i=Sym³V_i. The (2,2) group consists of mixed-products of cross-variable quadrics. The identity Q₁Q₂ expressed in the cross coordinates x⊗y has matrix the nonsingular Kronecker product of the two quadric matrices. Adding a small multiple of the corresponding relation to the sum of the two original stresses covers the new cross block nonsingularly. Generic J_i contain nonsingular quadrics, a polynomial-open condition compatible with the old test. This produces (n₁+n₂,r₁+r₂). The scaled-block construction in jacobian-gauss-blocks.md gives a stronger quadratic-in-n lower range.
