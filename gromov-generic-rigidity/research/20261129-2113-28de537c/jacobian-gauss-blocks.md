# Block certificates give a quadratic codimension range for ordinary Gauss reconstruction

Author derivation and two computational implementations, pending independent external review. Base 3384830. This certificate treats r-dimensional spaces of normal Hessians for Euclidean immersions of a fixed n-dimensional parametrized source, at one marked point. As in jacobian-gauss-induction.md, the stress argument compares every other normal Hessian with the same algebraic Gauss curvature, irrespective of rank or distance. It is a finite-dimensional curvature assertion; smooth and global conclusions require the separately stated differential and fixed-source steps.

Write V as the sum of m real blocks V_i of dimension b and put p_b=b(b+1)/2. Choose for every i<j a subspace M_ij⊂V_i⊗V_j of dimension s. In the old notation for the annihilator of the normal span take
[
 J=\bigoplus_i \operatorname{Sym}^2 V_i\ \oplus\ \bigoplus_{i<j} M_{ij}.
]
Thus n=bm and r=(b²−s)binom(m,2). For fixed (b,s) the following three multiplication ranks suffice:

| multidegree | source dimensions | target dimension |
|---|---:|---:|
| (3,1) | p_b s | b binom(b+2,3) |
| (2,1,1) | p_b s+s² | p_b b² |
| (1,1,1,1) | 3s² | b⁴ |

Indeed the other partitions of four are (4), covered entirely within a pure block, and (2,2), covered by a product of the two pure-block quadratic spaces. For (3,1) multiply Sym²V₁ by M₁₂. For (2,1,1) use Sym²V₁ times M₂₃ and M₁₂ times M₁₃. For (1,1,1,1) sum the three possible pairs of disjoint variable-block pairs. A successful example for each representative row gives a nonempty polynomial open test in the relevant edge spaces. For a fixed finite m, each relabeling of each row pulls back to a nonempty open on the full product of Grassmannians. These finitely many opens intersect over the reals, for instance by using free basis coordinates and multiplying the nonzero minor polynomials. One does not require the six measured edge matrices to repeat unchanged on all block quadruples. This proves Sym²J↠Sym⁴V.

The stress is explicit once the product spaces have been chosen. A nonsingular quadratic relation for one complete block is F(A)=tr(A²)−tr(A)² on symmetric matrices: it vanishes at A=xxᵗ and is nonsingular, with factors 1 on traceless matrices and 1−b on the scalar line, under the trace pairing. On the direct sum of all pure blocks take the sum of these relations. For each mixed basis quadric w in each M_ij express w² using products of *pure* quadrics from blocks i and j, possible since their products span the entire multidegree (2,2) component. The sum of w² minus all these representatives is a relation whose matrix is identity on the mixed summands and has only a pure-to-pure correction on the old summands. Add a sufficiently small nonzero multiple to the old nonsingular pure stress. Its matrix is nonsingular on the whole J. Thus both algebraic hypotheses of the arbitrary-partner curvature argument hold. Every smaller r also works by adjoining quadrics to J as in jacobian-gauss-maximal.md.

**Exact certificates.** For each b below, s is the least integer with 3s²≥b⁴, so it is the smallest width permitted by the four-distinct-block dimension bound. The table gives the three nonzero determinants mod 101 of the first independent-column maximal minors; all target rows are used.

| b | s | det (3,1) | det (2,1,1) | det (1,1,1,1) |
|---:|---:|---:|---:|---:|
|3|6|27|6|8|
|4|10|4|56|49|
|5|15|79|42|41|
|6|21|6|41|93|
|7|29|4|74|5|
|8|37|88|76|69|
|9|47|94|31|97|
|10|58|72|22|33|
|11|70|59|72|92|

For example b=8 gives matrices 960×1332, 2304×2701 and 4096×4107. For b=6 the dimensions are 336×441, 756×882 and 1296×1323. The prime check certifies ordinary characteristic-zero rank since the input rows are integer quadrics. This part needs no lifting of a modular stress: the preceding explicit real block construction constructs the stress itself.

Run `c++ -O3 -std=c++17 jacobian_block_certificate.cpp -o /tmp/block-cert` then `/tmp/block-cert 3 4 5 6 7 8 9 10 11`. Inputs are six [I|C] matrices indexed by edges (12,13,14,23,24,34) in that order. Reset the Park–Miller recurrence to state 17 per b and fill each trailing rectangle in row-major order using residues modulo 101. Each block pair uses lexicographic local tensor coordinates. The C++ checker fills count/product entries by the target monomial, and uses the last available nonzero pivot row. The separate NumPy checker `python jacobian_block_check.py 3 4 5 6` forms Kronecker tensors by contraction, sums the symmetric monomial entries, and uses the first available nonzero pivot row. Both independently produced the same 12 small-case determinants and the three b=8 determinants (88,76,69); no numerical tolerance or external dataset enters.

In particular b=8 proves all r≤27binom(m,2) when n=8m, with leading coefficient 27/128=0.2109375 in n². The necessary leading-coefficient bound for simultaneous surjection and a nonzero stress is (1−1/√3)/2≈0.211324865, since j(j+1)/2>binom(n+3,4). For n=8m+d, 0≤d≤7, the one-variable stabilization may be applied to appropriate successful seeds (the block kernel already contains the independent pure-block relations when m≥2); it adds d to the displayed codimension. No optimality outside the block width criterion or the listed finite rows is asserted.

## The 15-dimensional block

With b=15 and least s=130, a second certificate over F₂ gives full row rank in all three tests: 10200×15600, 27000×32500, and 50625×50700. Over F₂ every full square minor has determinant one. The hashes of left-to-right pivot-column lists are respectively 3627868782635740088, 9608672145958222730, 17297003473228561969. The hashes are reproducibility aids, not substitutes for the exact row reduction. Reproduce by compiling `jacobian_block_binary.cpp` with C++17 and optimization, and running with argument 15. This checker uses the same chart and Park–Miller sequence but takes the tail entries modulo two directly. Matrices are bit-packed; blocks of at most eight pivots are reduced to identity on their pivot columns, then the 256 possible sums of pivot rows eliminate those columns in the remaining rows by exact XOR. Inputs are integer zero-one quadrics, so this binary calculation certifies the stated ranks over R. The real nonsingular stress still comes from the preceding characteristic-zero block construction. The resulting range r≤95 binom(m,2) at n=15m has leading coefficient 19/90≈0.211111111. No assertion is made that 15 maximizes the possible block coefficient.
