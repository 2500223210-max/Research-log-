# Parking-function shapes for the first coordinate-speed relation

Author derivation, unverified. Fix n=q+1≥2. In fixed source coordinates, measure only s_i=|∂_i f|² of smooth f:Rⁿ→R^q. The first universal polynomial identity means the least ordinary K such that all K-jets of these n functions satisfy one nonzero polynomial equation. Here is a uniform upper bound with leading coefficient 1/2, together with the limitation of strict direct counting on any downward-closed monomial shape. Fixed low-dimensional sharp certificates are in coordinate-speed-first-orders.md, blob a8e89e041021d092fe59bb36375c1c78771a1d01. The bounds below concern first equations, not recovery of all maps from a single marked measurement jet.

## A shape criterion including the rigid freedom

Let B be a finite nonempty downward-closed subset of nonnegative exponent vectors in n variables, D=max_{α∈B}|α|, with D≥1. For σ∈B and i with σ_i≥1, keep the coefficient of x^(σ−e_i) in s_i. These are distinct scalar coordinate measurements of order ≤D−1. Each uses only coefficients of f indexed by B: in any contributing product the exponents u,v of the two original map monomials satisfy u+v=σ+e_i with u_i,v_i≥1. Hence u,v≤σ. The number of measured scalars is Σ_{σ∈B}|supp σ|; there are q(|B|−1) potentially contributing input coefficients since the constant never enters. If the measurement count is larger than that last number, polynomial dependence follows by monomial counting. This strict condition includes shapes for which the count is exactly q|B| before removing target translations.

More precisely, put m=|B|−1 and l=min(q,m). On the dense open where the m vector coefficients span dimension l, the simultaneous orthogonal action has orbit dimension l(2q−l−1)/2; this is the dimension of O(q) minus the stabilizer O(q−l). Every measured scalar depends only on Gram products. Thus an additional valid sufficient test is

    Σ|supp σ| > q m − l(2q−l−1)/2.

This can be seen without a quotient smoothness assertion: rotate l independent coefficients into triangular form, and if l<q all m vectors have zero entries in the orthogonal complement of their span. This gives precisely the displayed parameter count on the dense open, hence any resulting polynomial identity extends everywhere. For l=q this subtracts q(q−1)/2 rotations in addition to the translations. If D=1 and B is the origin with a subset of coordinate vectors, the nonzero speeds are just squared norms of unrelated vectors. They vary independently; the strict test does not force an artificial order-zero identity. A shape containing only the origin supplies no measurements.

## A closed count by parking cars

For an integer r≥1 sort the n coordinates increasingly, writing α_(1)≤⋯≤α_(n). Take

    B(n,r)={α: α_(j)≤j+r−2 for every j}.

It is downward closed; its largest total degree is D=n(n−1)/2+n(r−1). Its exact cardinality is r(n+r)^(n−1). To see this, n labeled cars each choose a preferred spot on a circle of n+r numbered spots and drive forward to the first free spot. There are r empty spots. Simultaneous rotation of all preferences acts freely with orbit size n+r; exactly r elements of each orbit leave the designated last spot empty. Those arrangements are exactly successful linear forward parking in the first n+r−1 positions, labeled starting at zero: the designated empty spot cannot have been traversed, and a successful linear arrangement never reaches it. The sorted inequalities characterize linear success. Indeed processing adjacent cars in either order leaves the same occupied set and the same number unable to park, by interchanging their first available choices (if the choices coincide, the second takes the next free spot or fails). It suffices to park in order of increasing preference. The final position of the j-th such car, on an unlimited line, is max_{1≤i≤j}(α_(i)+j−i). For j=n it is ≤n+r−2 exactly when the displayed inequalities hold.

Prescribing the first coordinate zero gives precisely B(n−1,r+1) on the remaining coordinates, by deleting an initial zero in the sorted list. The same applies on every coordinate hyperplane. Thus the excess between retained scalar coordinates and q|B(n,r)| before deducting translations is

    |B(n,r)|−n|B(n−1,r+1)|=(r²−n)(n+r)^(n−2).

Whenever this excess plus the actual available rigid freedoms is strictly positive and D≥1, the shape forces an identity by K=D−1. In particular choose r=ceil(sqrt(n)); if r²=n, translations alone make the inequality strict, since q≥1. Therefore

    K_first ≤ n(n−1)/2 + n(ceil(sqrt(n))−1) − 1.

This is a conservative upper bound even at the smallest ranks. One may instead evaluate the strict shape test with smaller r, take an independent proven bound, or truncate the shape if helpful. For n=2,q=1 the actual first order is one: writing s_i=f_i², the identity s₂ (∂₂s₁)²−s₁(∂₁s₂)²=0 follows from equality of mixed derivatives and is a nonzero polynomial. The two values s_i vary on the positive quadrant, excluding any order-zero identity. For n=3,4 the exact first orders are 4 and 9 respectively by the independent raw Jacobian certificates.

## Limitation of direct monomial counts

For any down-set B contained in {|α|≤D}, take α uniformly in B, and let p_i=Pr(α_i=0)>0. Every individual level of coordinate i has mass at most p_i, by decreasing that coordinate to zero. A nonnegative integer-valued variable with each atom ≤p has mean ≥(1/p−1)/2: placing masses p at 0,1,… until the remaining final mass is <p minimizes the mean. For m=floor(1/p), the resulting mean minus (1/p−1)/2 equals (1−mp)((m+1)p−1)/(2p)≥0. If the number of rows strictly exceeds q|B| before any symmetry savings, then Σp_i<1. Consequently

    D ≥ Σ E α_i ≥ (Σ 1/p_i − n)/2 > (n²−n)/2.

Hence the coefficient 1/2 in the upper bound is optimal for strict raw row-versus-column counting on downward-closed shapes. This last inequality does not lower-bound the actual first equation for every n. It also does not apply word-for-word to shapes whose excess is nonpositive and which pass only after translations, rotations, or other structural kernel directions are subtracted.
