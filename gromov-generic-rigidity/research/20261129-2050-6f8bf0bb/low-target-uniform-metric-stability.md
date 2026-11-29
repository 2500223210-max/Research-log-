# Uniform complete-metric data in target dimension at most the source dimension

Internal research note, 2050 session. Let V be compact, connected, smooth and without boundary, dim V=n, with any smooth background Riemannian metric h, and 1≤q≤n. There is a generic class of smooth f:V→R^q, specified below, for which the following holds. If arbitrary C¹ maps g_j:V→R^q satisfy δ_j=‖m(g_j)−m(f)‖_{C⁰(h)}→0 for the full Euclidean pullback tensors, the distance from g_j to the Euclidean orbit of f tends to zero in C⁰∩W^{1,p} for every 1≤p<∞. There is no prior closeness, orientation or second-derivative bound on g_j. The estimates on a compact submersion patch below are quantitative; the global conclusion across singularities is qualitative.

## An inverse branch and almost-preserved chords

On a submersion patch take product coordinates (y,z) with f=y, y∈B_R(0)⊂R^q, with z in a centered coordinate ball in R^{n−q}. Shrink inside the chart so all norm conversion constants are fixed. For any C¹ g with uniform metric error δ, write D=D_y g, Z=D_z g. Then DᵗD=I+O(δ), DᵗZ=O(δ). For sufficiently small δ all singular values of D lie in [1−e,1+e], e≤Cδ; furthermore Z=O(δ) by the bound on D⁻¹. The mixed-block estimate uses the full measured tensor; the zz block alone gives only a square-root bound. Terms containing z are absent if n=q.

Set H(y)=g(y,0). Each point of the target ball B_{(1−e)R}(H(0)) has an inverse value J there obtained by lifting the straight radial path from H(0), starting at 0. Local C¹ invertibility gives unique lifts while they exist. The length of each lifted initial segment is at most its target length divided by 1−e. The entire lift remains in a smaller closed ball strictly inside B_R, is Cauchy at any putative endpoint, and continues by the inverse function theorem. The lifts depend continuously on the target endpoint: cover a fixed lifted path by finitely many local inverse neighborhoods, subdivide the path and use overlapping branches successively for nearby radial paths. Therefore J is locally the inverse of H and has derivative norm at most (1−e)⁻¹. For y∈B_{R/4}, the path H(sy) stays inside the target ball if e<1/4; its lift under J and the path sy coincide by uniqueness starting at 0. Thus J(H(y))=y there. Applying J to the straight target chord, and applying H to the source chord, gives
[
 (1-e)|y-y'|\le |H(y)-H(y')|\le (1+e)|y-y'|\quad(y,y'\in B_{R/4}).
]
This construction works in dimension one and requires no choice of a global orientation.

Choose a fixed a∈(0,R/4) and anchors 0,aeᵢ. Put b=H(0); let the columns of P be (H(aeᵢ)−b)/a. Polarization of the anchor distances gives PᵗP=I+O(δ); its orthogonal polar factor Q satisfies P−Q=O(δ). Squared distances from H(y) to the same anchors, subtracted from its squared distance to b, give Pᵗ(H(y)−b)=y+O(δ) uniformly on B_{R/4}. All constants may depend on R,a. Thus H(y)=Qy+b+O(δ). The mixed-block bound and integration along the fixed z-ball extend this same estimate with this same Q,b to the product.

## Linear interior L² estimate on derivatives

For each z the sign σ of det D is constant on the slice. With cof D defined so that cof D=(det D)D^{-t}, the singular value bounds give |D−σ cof D|≤Cδ. This follows from a singular value decomposition, as each singular value differs from the product of the other singular values by O(δ). For q=1 use cof D=1. The divergence of each row of cof D is zero in y: for smooth g the mixed derivative terms cancel in pairs in the minors, and C¹ approximation on the slice gives the distributional identity for C¹ maps. Consequently for u=g−Qy−b,
[
  \Delta_y u=\operatorname{div}_y E,\qquad E=D-\sigma\operatorname{cof}D,\quad |E|=O(\delta).
]
With a fixed cutoff η compactly supported in B_{R/4}, testing by η²u and applying the inequality 2ab≤a²/2+2b² gives
[
 \int \eta^2 |D_yu|^2\le C\int (|d\eta|^2 |u|^2+\eta^2|E|^2).
]
This follows componentwise, with a smooth approximation to the compactly supported C¹ test function if needed. Taking η equal to one on B_{R/8} yields ‖D_yu‖_{L²(B_{R/8})}≤Cδ uniformly in z. Integrate in z and include D_zu=Z to obtain the interior estimate ‖g−(Qf+b)‖_{C⁰}+‖dg−Qdf‖_{L²}≤Cδ on the smaller product. This linear rate cannot be improved to a uniform o(δ) even for the model f=y: take g=(1+t)y. Fixed compact subpatches may be covered by smaller such products.

## Compactness and gluing

Subtract g_j(x*) at one fixed point. Metric convergence bounds |dg_j| uniformly in the background metric, hence gives equicontinuity and a uniform value bound on the compact connected source. Pass to a uniformly convergent subsequence with limit G. The patch argument and compactness of the orthogonal group imply G=Qf+b locally on the submersion locus. On overlapping regular patches the rigid motions agree, since the image of a nonempty open subpatch under a submersion contains a target open set.

If q<n, impose ordinary one-jet transversality to the rank strata of df. Their deficient part has codimension at least n−q+1≥2, so its complement is connected and dense by perturbation of paths. Compact-source transversality to the finite Whitney rank stratification provides the usual open dense class. A single rigid motion on that complement gives the same identity on V by continuity. This includes q=1<n and does not use an orientation.

If q=n≥2, use the generic wall condition in nonflat-jet-walls.md for the local determinant polynomial det df. In each fixed coordinate chart its regular bad walls have full affine image span on every relatively open wall patch; the remaining stratified set has codimension at least two. The two motions beside a regular wall agree on its image by continuity, hence coincide. Paths between regular points can be chosen to avoid the lower-dimensional strata and to cross the regular walls transversely. This makes the motion global. Local determinants need not have consistent signs between charts: only the rank locus and local affine spanning property enter. The cited generic wall statement is the geometric input for this case.

For completeness, if q=n=1 the closed source is a circle and a distinct argument applies. Take a Morse f. In cyclic order let c_j=f(v_j) at its finitely many critical points. Impose Σ_j(σ_{j−1}−σ_j)c_j≠0 for each nonconstant cyclic sign pattern σ_j=±1. These are finitely many proper hyperplanes in the vector of critical values; tiny smooth perturbations constant near each critical point vary the values independently while preserving the Morse intervals. This condition is open dense. On interval j from v_j to v_{j+1} the limit is σ_j f+b_j. Its total change around the circle must be zero, forcing a constant sign by the condition. The translations agree by continuity. The closed-source hypothesis matters here: a single interior fold on an interval permits reflecting one side to get a C¹ partner.

Finally G=Qf+b in every case. Uniformly bounded derivatives converge weakly in L² on the chosen subsequence to dG (distributional convergence identifies every weak limit). The identity
[
 \int_V |dg_j|_h^2\,d\mathrm{vol}_h
   =\int_V \operatorname{tr}_h m(g_j)\,d\mathrm{vol}_h
   \longrightarrow \int_V |df|_h^2\,d\mathrm{vol}_h
]
then gives strong L² convergence, and the uniform derivative bound gives strong Lᵖ convergence for each finite p. One can align the entire sequence by minimizing its normalized uniform error over the compact orthogonal group, fixing translations by the value at x*; compactness then shows uniform error tends to zero, and the same weak-limit/energy argument gives the asserted derivative convergence after alignment. There is no global rate across walls in this proof and no W^{1,∞} conclusion.
