# An explicit pencil certificate for the single-curvature-relation proof

Session 2113, base 3384830569e8d4c559e5d4ec3bb8283413b9d7e9, author derivation pending independent review. This replaces the entire projective-frame and projection-selection section of curvature-single-congruence.md up to its coprime-minor test. It needs no parameter-space dimension theorem or generic-row induction.

Let m=n−2 and fix V=span(e₁,e₂) ⊕ span(w₁,…,w_m), so that r≤p−n−1=m(m+1)/2+m. Set a=min(r,m(m+1)/2), b=r−a≤m. Write ξ=s e¹+t e² and v=−t e₁+s e₂. For a symmetric form B, the curvature tensor C=B∧ξ² supplies the following measurements, up to one common curvature sign:
```
C_(1i1j), C_(1i2j), C_(2i2j) = s² B(w_i,w_j), st B(w_i,w_j), t² B(w_i,w_j);
C_(121i), C_(122i) = s B(v,w_i), t B(v,w_i);
C_(1212) = B(v,v).
```
Here i,j in these displayed component slots denote w_i,w_j. In particular any specified homogeneous quadratic polynomial times a W×W entry, and any specified linear multiplier times B(v,w_i), is a **fixed linear curvature functional** applied to C, uniformly in s,t.

Use a symmetric-form subspace H with coefficients c_1,…,c_a,z_1,…,z_b by putting c_j in a different independent W×W entry for each j. Set B(e₂,w_i)=z_i, B(e₁,w_i)=−z_(i−1) for 1≤i≤b, with z₀=0. If b>0 also set B(e₁,e₁)=z_b. Set all other components to zero. These specifications are consistent since they involve disjoint matrix blocks. The dimension is r. Thus B(v,w_i)=s z_i+t z_(i−1) and B(v,v)=t² z_b (zero if b=0).

Choose the r+1 measurement rows π so that on this pencil and this subspace their values on B∧ξ² are
```
(s+j t)² c_j                        (j=1,…,a),
(s+(a+i)t)(s z_i+t z_(i−1))          (i=1,…,b),
s² Σ_j c_j + t² z_b                  (last row; omit z_b if b=0).
```
The component identities above realize every row as required. This linear system in c,z has rank r at every complex [s:t]. When t=0 all first r diagonal coefficients are nonzero, and when s=0 the pure entries vanish only if all c_j=0, the cross rows give z₁,…,z_(b−1)=0 and the last row gives z_b=0. When st≠0 at most one listed multiplier vanishes. If one pure multiplier vanishes, the cross triangular system kills all z, all other c vanish, and the last row kills the last c. If instead one cross multiplier indexed i vanishes, all c vanish. The preceding equations successively force z₁,…,z_(i−1)=0, whereas the last equation gives z_b=0 and the later cross rows read backwards force the intervening z values to zero since t≠0. If no multiplier vanishes the first r rows suffice.

If desired perturb the first row by ε times scalar curvature contraction. For all sufficiently small ε the maximal minors still have no common root on the complex pencil (compactness of CP¹). For all but finitely many ε the map B↦π₁(B∧ξ²), viewed on the *full* n-variable covector space, is invertible onto quadratic polynomials in ξ, because its determinant has invertible scalar-curvature leading coefficient, B↦const·(tr B |ξ|²−B(ξ,ξ)). This yields a fixed real π with both properties. The r+1 functionals in the explicit unperturbed construction are independent: pure and cross rows involve their own private W entries, while the last row, if b>0, also has its own sectional slot, and if b=0 its multiplier s² is not proportional to any (s+j t)² on a fixed entry. Independence persists under the small perturbation.

Rank everywhere on the pencil is a nonempty polynomial-open condition on the varying h for this fixed π, since two fixed linear combinations of maximal minors can be selected with nonzero binary resultant at the witness. Conversely a nonconstant homogeneous common factor in n variables would have a projective zero on the pencil. Thus all Cramer denominators for a rational column combination of a constant B∧ξ² cancel, and as the ratios have degree zero they are constants. Applying the invertible π₁ concludes B∈H as in curvature-single-congruence.md. The remaining single universal relation and its two variations are unchanged.
