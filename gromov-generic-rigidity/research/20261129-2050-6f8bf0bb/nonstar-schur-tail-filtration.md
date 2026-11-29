# A flag-module bound for the augmented reduced symbol

Let S be a characteristic-zero polynomial ring. A has n+1 rows and n columns of linear forms, R is one further row of degree n, λᵢ are the maximal minors of A, and Δᵢⱼ are the maximal minors using R, with complementary Plücker signs. Put I=(λ), J=(λ,Δ), M=coker(A:S(-1)ⁿ→Sⁿ⁺¹). Fix b≥1 and filter IJ^{b−1} by Fₖ=I^{b−k}Jᵏ, 0≤k≤b−1. Write wₖ=(b−k)n+k(2n−1). For each k>0 there is a graded surjection
\[
 \mathbb S_{(b,k)}M(-w_k)\longrightarrow F_k/F_{k-1}.
\]
Here the Schur functor is defined via columns and straightening in characteristic zero. The bound applies to every graph cubic with this reduced symbol and requires no general position.

A diagram with k columns of height two and b−k singleton columns maps to the product of Δ for the two-letter columns and λ for the singleton columns. The column and straightening relations follow from the two-row Plücker rules by appending a common largest letter to each singleton. Inserting a column of A into a singleton produces zero since λA=0. Inserting it into a doubleton produces ±Rⱼλᵢ by the signed maximal-minor syzygy with old row i deleted. Its product belongs to Fₖ₋₁. Multilinearity now allows each slot to descend to M. All generators occur. For k=0 the analogous map is SymᵇM(−bn)→Iᵇ.

The number of constant-coefficient generators in layer k is thus bounded by the hook-content dimension
\[
 {b-k+1\over b+1}{n+b\choose b}{n+k-1\choose k}.
\]
Multiplying by the dimension of the remaining degree in S gives a numerical bound in every degree. A presentation of the Schur module incorporates further ξ-linear relations. For b=2,k=1 this recovers the three-term Plücker subtraction of genuine-nonstar-augmented-rank.md.

There is local equality on the ordinary corank-one locus. Localize where an (n−1)-minor is invertible and I has height two. Cancel the invertible block to write M as the cokernel of one vector (x,y) in a free two-module. I=(x,y) is a regular sequence; J=(I,r) where r is the last residual entry after pivot elimination. If r is a nonzerodivisor modulo I, multiplication by rᵏ identifies the layer with I^{b−k}/I^{b−k+1}. Surjectivity follows by expanding Jᵏ. Injectivity follows because Fₖ₋₁ lies in I^{b−k+1} and gr_I S=(S/I)[X,Y], on which r acts injectively. Thus the local layer is free of rank b−k+1 over S/I. The source Schur module has the same description: for k>0, inserting (x,y) in a determinant factor kills x and y times each determinant-monomial generator, and after quotient by (x,y) the source becomes Sym^{b−k} of a free two-module times its k-th determinant power. The surjection is consequently an isomorphism even on a residual divisor where r is noninvertible but regular modulo I. This argument proves no equality across higher corank or on components where r vanishes identically. It gives no new asymptotic coefficient by itself.

## Exact Hilbert polynomials when 4≤n≤6

For general symmetric matrices Bᵢ defining A, the rank-drop incidence X in P^{n−1}×P^{n−1} is cut out by n+1 equations vᵀBᵢξ=0 of class (1,1). Work over the complex numbers for these geometric assertions. This symmetric linear system is base-point-free, since v⊙ξ never vanishes for nonzero vectors. Its map to projective space has finite fibers: the product of the two linear forms determines the unordered pair. The image of any positive-dimensional general partial section consequently has the section's dimension. Successive Bertini smoothness and irreducibility give a smooth irreducible complete intersection of dimension n−3 (the last section is taken on dimension at least two). For fixed ξ the matrices Bᵢξ vary freely, so the incidence where A has rank ≤n−2 has codimension 6 in the joint parameter space times P^{n−1}. It is absent for general parameters for n≤6. Hence projection identifies X scheme-theoretically with the degeneracy locus in the first factor by pivot elimination.

The true residual is generically nonzero along X. Indeed in the joint incidence with the symmetric frames varying, each pair ξ,v imposes n+1 independent scalar linear conditions, so this incidence is irreducible, and remains so on restricting to independent frames and adjoining free third derivatives in the normal bundle. The star point with Rv≠0 supplies a nonempty open there. Its image contains an open in frame/cubic space by dominance and constructibility, and general X is irreducible. Thus r is a nonzerodivisor on X. The real generic statement follows by Zariski density in the real parameter charts and scalar extension.

Write L=O_X(−1,0), T=O_X(−1,−1), C=coker(A)|X. The single kernel line T of A|X gives [C]=(n+1)[O]−n[L]+[T], det C=O_X(n−1,−1). The local result sheafifies to identify the k-th layer in degree h with the sheaf Sym^{b−k}C⊗O_X(h−wₖ+k(n−1),−k). Its Hilbert polynomial is computed by extracting z^{b−k} from
\[
 \chi_X\!\left(O_X(h-w_k+k(n-1),-k)
     {(1-zL)^n\over (1-z)^{n+1}(1-zT)}\right).
\]
Replace χ_X(O(a,d)) by the alternating sum over 0≤j≤n+1 of (−1)^j binom(n+1,j) binom(a−j+n−1,n−1) binom(d−j+n−1,n−1), with polynomial binomials, by the complete-intersection Koszul complex. This equals the actual graded dimension for sufficiently large h for each fixed n,b,k. It is not a finite-degree rank bound without regularity control. For n=4, b=2,k=1 the curve has genus 11, each hyperplane class degree ten, and deg det C=20. At h=11 the Euler characteristic of C⊗det C is 40, numerically the actual increment verified by the separate finite-field certificate.
