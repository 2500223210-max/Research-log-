# Separating the sheets of a compact isometric immersion with linear extra dimension

**Theorem.** Suppose f:Mⁿ→R^d is any smooth isometric immersion of a compact manifold. Put m=min(d,2n). The very same metric has a smooth isometric embedding in R^{d+2m+1}. The bound is independent of sheet number, of the number of self-intersections and of the differential complexity of f. In particular it applies to every finite Riemannian cover of a compact immersed manifold. Thus a metric with an immersion in d≤N−4n−1 cannot supply a failure of embedding in the problem's target N=n(n+1)/2. At d=N this gives no dimension-preserving conversion.

Choose orthogonal coordinates so that p=(f₁,…,f_m) is an immersion. If d>2n a generic m-dimensional projection works: the projective tangent directions form an image of dimension at most 2n−1, and a generic codimension-2n kernel avoids it. Since p is a compact immersion, each inverse point is finite and has disjoint neighborhoods on which p is injective. Compactness gives ambient neighborhoods of each value y for which the entire inverse image lies in the union of these finitely many neighborhoods. Thus there exists a uniform ρ>0 such that the inverse image of any closed box of diameter <ρ meeting p(M) is contained in a disjoint union of finitely many open sets, with p injective on each. Take a period l>0 with sqrt(m)l<ρ/2.

## Periodic isometric coordinates with affine cutoffs

Fix A=8m. Choose positive numbers ε<r₀<⋯<r_m<1/4 with r_{k+1}=A² r_k and ε<r₀/A. For example fix r_m=1/8 and take the earlier scales by division. The positive function u(θ)=(1+ε)/2−(1−ε)cosθ/2 ranges between ε and 1, strictly on each half circle. The plane curve

    c(θ)=(u(θ), 1/u(θ)+(1/10)sinθ)

is a smooth embedded regular loop. Its second coordinate v satisfies 0.9≤uv≤1.1. Rescale the whole curve and parametrize it by arclength to obtain a unit-speed closed curve C:R/lZ→R². Its two rescaled coordinate functions, multiplied back by the constant scale factor, will still be denoted by u,v. They retain the stated bounds and one minimum and maximum of u per period. Replace each f_j, 1≤j≤m, by the two coordinates C(f_j) and leave all other coordinates unchanged. This gives an exact isometric immersion F₀ into R^{d+m}. In what follows the linear functions u_j,v_j mean the rescaled ambient coordinates on its j-th plane. Dots on a scalar coordinate in this construction are arclength derivatives, so the exact metric equality does not require a smallness argument.

For J⊂{1,…,m}, |J|=k, the affine height

    s_J=−Σ_{j∈J} u_j/r_k − Σ_{j∉J} r_k v_j

has three useful properties on the initial immersion. First, the regions s_J>−0.8 for different J of the same size are disjoint: their points have u_j<0.8r_k on J and u_j>0.9r_k/0.8>r_k off J. Second, on each such region the unwrapped p-coordinates lie in one of disjoint open grid boxes, with each coordinate interval shorter than or equal to l. For j∈J use the interval between consecutive maxima of u containing p_j; for j outside J use the interval between consecutive minima. The closed support with −0.8 replaced by −0.75 stays strictly inside these boxes. Third, every point satisfies s_J>−1/4 for some J. Sort the values u_j increasingly. At step k, all first k values are ≤r_k/A. If the next is ≥Ar_k, use J consisting of the first k; their total contribution and that of the other coordinates is ≤1.1m/A. If the next is <Ar_k, it is <r_{k+1}/A, and proceed. At k=m the assertion follows with no next value. The starting convention k=0 is vacuous.

For each relevant box and J choose the finitely many disjoint sheets provided by the preceding inverse-image cover (one neighborhood for each sheet, on which p is injective). Compactness lets us use finitely many boxes and sheet labels. Use distinct positive labels for all triples (J,box,sheet) in a given color k.

## One new dimension per color

Process k=0,…,m in order. Extend the affine heights trivially in all newly added coordinates. At step k, apply a small exact one-variable bend in the direction of the gradient of s_J on each designated sheet, using the *same* fresh coordinate for the whole color. For precision, the height for the bend is evaluated on the current immersion. The map on that sheet has new coordinate ε₁ a β(s_J), where a is its distinct label, ε₁>0 is the bend amplitude, and a fixed smooth step β equals 0 for s≤−0.65 and 1 for s≥−0.4. The change in the old ambient coordinates is along the constant unit vector in the s_J direction. Writing y for its unit linear coordinate, and v(y)=ε₁aβ(s_J(y)), replace y by

    y + ∫_{−∞}^y (sqrt(1−|v′(z)|²)−1) dz.

For small ε₁ the pair of scalar coordinates has unit speed, so the metric is preserved exactly, even on the transition. Outside the support the bend is the identity. On the plateau its old displacement is constant. All old displacements tend to zero in C¹ on the fixed compact source as ε₁→0 (the grid and the finite labels were fixed first). Thus throughout the finitely many steps the height changes are uniformly <0.05 if necessary. The modified part of each cap then stays within its original enlarged cap s_J>−0.75, with a neighborhood of its exterior supporting the identity bend. Regions of the same color and different boxes/sheets are disjoint, so expressions glue smoothly. The older new coordinates are preserved at every subsequent step because the height axes lie in the original R^{d+m}. The resulting exact immersion F_{ε₁} takes values in R^{d+2m+1}.

## Injectivity

Otherwise choose ε₁→0 and distinct double points x_ε,y_ε with limits x,y. The maps converge in C¹ to the fixed immersion (F₀,0), so x≠y by uniform local injectivity and F₀(x)=F₀(y). The plane curves C are embedded circles, hence p_j(x),p_j(y) agree modulo l for every j. All original heights agree there. Pick a J with s_J>−1/4 at both. The relevant new coordinate on neighborhoods of x and y is exactly ε₁ times the respective sheet label: the plateau margin survives all previous bends and later steps leave that coordinate unchanged. If they have the same box, the congruent p-coordinates lie in the same intervals of length ≤l, hence p(x)=p(y). In that case the two points must be in different sheets since p is injective on each one. If they have different boxes, labels already differ. Either way the double points are impossible. Thus some (in fact every sufficiently small) F_{ε₁} is an embedding.

The construction uses smooth cutoffs and asserts smooth embeddings. It preserves the metric on the entire closed source; in particular no change to the given metric is made when sheets are separated.
