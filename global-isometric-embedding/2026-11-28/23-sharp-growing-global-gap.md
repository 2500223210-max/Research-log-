# An exact gap n−1 between local and global minimal dimensions

For n=2^k+1 sufficiently large (in particular for k≥4), let N=n(n+1)/2 and d=N−n+1. There exists one real analytic metric g on RP^n such that

| Dimension for this fixed metric | Exact minimum |
|---|---:|
| Local smooth isometric immersion, equivalently local embedding, on any nonempty open set (after shrinking) | d=N−n+1 |
| Global smooth isometric immersion | N |
| Global smooth isometric embedding | N |

Both upper bounds have actual analytic realizations. The local-to-global gap n−1 is unbounded. The metric itself embeds analytically in R^N and therefore does not solve the original problem of excluding the critical target. It has no global immersion even into R^{N−1}, for reasons applying to all such competitors.

## Analytic odd and even pair with the required genericity

Use the odd-even construction in working/odd-even-projective.md, changing just the output dimension of the odd map from N−1 to d. Here are the numerical hypotheses and the extra full-rank argument. Start with h=2n+1 full-spark linear forms in R^{n+1}; the odd smooth coordinate sgn(ℓ)exp(−1/ℓ²) and the even coordinate exp(−1/ℓ²) have the same pullback square, with value zero at ℓ=0. The odd map embeds S^n and the even map embeds its projective quotient by the full-spark sign-recovery argument. Add d−h odd ambient bends and N−h even ambient bends. There are d+N−4n−2 new rows, exceeding dim P(Sym²TS^n)=N+n−1 whenever d>5n+1, which holds for the indicated n≥17. Independent axes and the compact zero-incidence argument make the joint first and second jet columns free everywhere. At one fixed regular chamber point the even G can be made ordinary by the initial local perturbation and the N−h new axes. Equivariant free-map correction of a close analytic approximation gives an analytic pair with the same metric. All details of this correction and of the prescribed finite jets at one marked point are given in the linked proof. Bending, correction, and small deformations preserve closed embeddedness of G.

We also impose full first normal rank of f at *all* points, necessary for the bundle comparison. The following local jet-variation argument verifies transversality within analytic exact pairs. At a point where f has deficient first normal rank let ν be a constant ambient vector perpendicular to every f_i,f_ij there, and choose an analytic scalar test φ with value and first derivatives zero there and arbitrary Hessian. The local variation v=νφ has linear metric variation 2 sym⟨df,ν⟩⊗dφ vanishing through order two at that point: the first factor has a zero of order at least two. Interpolate the prescribed jets of (v,0) through order three by odd-even analytic trial variations. The free-pair correction at the exact pair has derivative Z↦Z−R_X(d metric difference)_X Z, with R_X the zeroth-order tangent-gauge algebraic right inverse. Its correcting term therefore vanishes through order two. The actual variations supply arbitrary Hessian rows in every missing normal direction; restricted to the kernel of the current Hessian these span the normal slice to its rank stratum. This works at all points, using a common finite-dimensional space of restrictions of polynomials with arbitrary jets at one antipodal pair. Equivalently, one can use a sufficiently small finite family spanning the required jets uniformly. The finite-dimensional parameter family made by free analytic correction is transverse at the zero parameter along the zero slice to the fixed finite rank stratification; compactness and the Whitney condition (a) give transversality in a neighborhood (or first treat the closed lower ranks and then the next rank). Parameter transversality then avoids all rank drops: the smallest codimension is N−(d−n)+1>n. Full normal rank everywhere is open. Now use the ordinary even map at the marked point and the finite-jet freedom from the same proof to impose the high-jet exclusions of notes 11 and 22 there. All these operations take place in one analytic pair. The combined conditions do not require equivariance under the larger coordinate sign group.

Thus the odd f lifts a developing immersion in the flat bundle E=dλ over RP^n, with full normal rank. The even G is a single-valued analytic embedding of this same metric into R^N.

## All-branch lower bounds

Local rigidity in R^d follows from note 11 and its analytic propagation from a single good jet on a stereographic chart. On any open set a competitor in R^{d−1} included in R^d would have deficient first normal rank, contrary to the Gram equality and full normal rank of f. Every point already has an analytic local embedding by restricting f to a small lift.

Suppose a global smooth immersion exists in D=N−1 dimensions. Its surplus over the reference target is exactly c=n−2. Note 22 applies because D<N and furnishes a vector-bundle injection dλ→R^{N−1}. Its orthogonal complement has rank n−2 whereas

    w_n((dλ)^−1)=binom(d+n−1,n)a^n=a^n ≠ 0.

Indeed d−1=n(n−1)/2=2^{2k−1}+2^{k−1} for n=2^k+1. Its binary digits are disjoint from those of n=2^k+1 when k≥3. Thus the coefficient is odd by the binary binomial criterion. This contradicts the complement rank. Smaller targets are ruled out by linear inclusion in R^{N−1}. Together with the actual even critical embedding this proves the table.

The last strict inequality D<N in note 22 has real geometric content. The even G constructed here has zero joint stress with f everywhere, and this actual branch closes the same metric at the very next dimension.
