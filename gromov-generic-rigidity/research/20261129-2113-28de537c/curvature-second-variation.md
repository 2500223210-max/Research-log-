# The two leading degrees of the mixed metric variation

Session 2113, base 3384830569e8d4c559e5d4ec3bb8283413b9d7e9. Author-checked algebra in response to the session's second-variation proposal. Pending independent fixed-version review. Positive subcritical codimension n<q<n(n+1)/2. This proof operates on an open set of genuine smooth maps with exactly equal metrics, not on an isolated pair of Hessian jets.

Suppose f,g have equal positive definite metric on a source coordinate patch, the normal Hessian of f is onto, and the scalar normal span of g is contained pointwise in that of f. By the Gauss formula there is a smooth ambient square matrix field T with
```
T f_i=g_i,     T f_ij=g_ij,     (∂_j T) f_i=0 .
```
Indeed define T on tangents by their marked identification and on normals by the unique factor of the second fundamental form of g through that of f; smoothness follows from a local smooth right inverse. The last identity follows by differentiating the first and comparing the second. Singular T is allowed initially.

For any smooth ambient comparison variation W use TᵗW on the f-side. The first metric variation tensors agree throughout the patch without any assumption on TᵗT: term by term,
```
〈f_i,∂_j(TᵗW)〉 = 〈T f_i,∂_jW〉 + 〈(∂_jT) f_i,W〉 = 〈g_i,∂_jW〉 .
```
Hence their jets of all needed orders agree. For two fixed variations W,Z on g, use the two fixed directions TᵗW,TᵗZ on f. Apply the mixed second derivative to each universal polynomial relation P on the indicated metric jet coordinates at the marked point. The part involving D²P agrees for the two endpoints by the first variation identity and equality of the initial metrics. Subtraction yields
```
DP(jD(f)) [ j ( sym〈d(TᵗW), d(TᵗZ)〉 − sym〈dW,dZ〉 ) ] = 0.
```
There is no variation of T in this formula because these are chosen fixed directions in the two affine mapping spaces. Relations need only be universal in a neighborhood of both map jets, and the polynomial construction gives universality everywhere.

Fix a marked point at coordinate zero. For covectors λ,μ set ζ=λ+μ and take W=e^(tλ·x)u, Z=e^(tμ·x)v with arbitrary constant ambient vectors u,v. Put U=Tᵗu,V=Tᵗv. The tensor inside the jet is, up to a common symmetrization convention,
```
e^(tζ·x) [ t² C λ⊙μ + t (λ⊙a + μ⊙b) + sym〈dU,dV〉 ],
C=〈U,V〉−〈u,v〉,     a=〈U,dV〉,     b=〈dU,V〉 .
```
In particular a+b=dC. If s is the true highest order with generically nonzero gradient of the chosen universal relation and L(ζ) is its top row on its selected metric components π, the t^(s+2) coefficient gives C L(ζ)π(λ⊙μ)=0. With ζ fixed at a real value where that row is nonzero, there exist λ,μ of sum ζ for which this scalar is nonzero. Indeed the function λ↦L(ζ)π(λ⊙(ζ−λ)) has quadratic part −L(ζ)π(λ²); no nonzero symmetric functional vanishes on all squares because squares span. Thus C=0 for arbitrary u,v and TTᵗ=I. This deduction is valid throughout the open of good map jets, so C vanishes as a function there, not merely at the initial point.

Now the t² term, including all its source derivatives, disappears. Since b=−a, the t^(s+1) coefficient gives L(ζ)π((λ−μ)⊙a)=0. Run this for the covering family of relations of metric-relations.md/principal-relations.md at the same jet. With ζ fixed, λ−μ is arbitrary; in particular take it to be the covector a at that point. For every relation its symbol annihilates π(a²). By the metric symbol assembly the row intersection over R(ζ) is H+ζ⊙V*, and by hyperplane detection the constant a² therefore belongs to H. It suffices here that H contain no real square of a nonzero covector, which holds on the generic open used in the proof. Hence a=0. For all u,v this says 〈u,T dTᵗ v〉=0, and since TTᵗ=I it yields dT=0. This proves local congruence directly without computing a difference of normal connections. A simpler final step may still be preferable in a short paper because the classical five-slot skewness argument gives constancy as soon as orthogonality has been obtained.

The coordinator noted two shorter endings. In the mixed-variation argument every constant δ⊙a belongs to H, not just a². Linear extension then gives ζ⊙a in H over R(ζ), contradicting the rational independence of H from ζ⊙V* unless a=0. This dispenses with the separate no-square condition. Alternatively take the usual skew-adjoint difference Ω_i after obtaining orthogonality; Codazzi makes Ω_x h(y,z) symmetric in x,y,z. Then
```
〈Ω_x h(x,x),h(y,y)〉 = −〈h(x,x),Ω_x h(y,y)〉
 = −〈h(x,x),Ω_y h(x,y)〉 = 〈Ω_y h(x,x),h(x,y)〉
 = 〈Ω_x h(x,y),h(x,y)〉 = 0 .
```
The h(y,y) span the normal space; polarizing the symmetric cubic Ω_x h(x,x)=0 gives Ω=0. This is the shorter geometric choice when only orthogonality is recovered by second variation.
