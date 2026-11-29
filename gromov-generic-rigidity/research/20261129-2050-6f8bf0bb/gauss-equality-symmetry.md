# Character obstructions to ordinary Gauss witnesses at the square endpoint

Team 20261129-2050-6f8bf0bb. Characteristic zero. This is an obstruction for specified stabilizers. The unrestricted rank at n=91 remains open here.

Let V have dimension n, H be an r-plane in Sym² V, and let G_H be the ordinary Gauss map Sym² H → S_(2,2)V. At (n,r)=(91,3380) these spaces both have dimension 5,713,890. An invertible G_H intertwines every linear automorphism of V stabilizing H. For eigenvalue power sums p_j on V, the character on the target is (p_1⁴+3 p_2²−4 p_1 p_3)/12. Indeed subtract the character of Sym⁴ V from that of Sym²(Sym² V), using the degree-four multiplication map and its equivariant polarization splitting. On the source it is (h(g)²+h(g²))/2, with h the trace on H.

## All nonscalar projective involutions are excluded

Over the complex numbers normalize a representative to have square one. Write s=tr(g|V), h=tr(g|H). Then s is odd, h is even, and

    6h² = s⁴−4s²+3·91²−6·3380.

Only |s|=91 survives. Here is a complete reproducible integer check needing at most 46 square roots.

    from math import isqrt
    for s in range(1,92,2):
        v=s**4-4*s*s+3*91**2-6*3380
        if v>=0 and v%6==0 and isqrt(v//6)**2==v//6:
            print(s,isqrt(v//6))  # 91 3380

## Order 91 is excluded even without coordinate squares

Suppose a cyclic group of order d acts on V as copies of its regular representation, with gcd(d,6)=1. At each nontrivial group element the first three power traces vanish, so equality of the source and target characters yields h(g²)=−h(g)². Squaring permutes the group elements; iteration around each orbit forces |h(g)| in {0,1}. If m_j are the weight multiplicities on H and a=r mod d, Parseval and integer balancing give

    d−1 ≥ Σ_{g≠1}|h(g)|² = d Σ_j (m_j−r/d)² ≥ a(d−a).

(The last bound is minimized by multiplicities differing by at most one.) Consequently a is 0, 1 or d−1. If a=1, the forced balanced distribution has h(g)=χ(g) off the identity for a single character χ; this violates h(g²)=−h(g)² for d>1. Thus only 0 and d−1 are allowed. For d=91 and r=3380, a=13, disproving the possibility. This proof allows an arbitrary invariant H. For d=7, a=6, all multiplicities are 483 except one 482; for d=13 all multiplicities are 260. These distributions pass the character comparison, without establishing full rank.

More generally any element acting on V with full regular multiplicities up to a common scalar (and order prime to six in projective space) has the same obstruction: rescale the generator to remove the scalar.

## Breaking the symmetry can be tested in smaller kernels

For any chosen H₀ write H(t) as the graph of tL into a complement B. In fixed source coordinates the Gauss matrix is G₀+tG₁+t²G₂, with G₁(h·k)=G(Lh·k+h·Lk). Let K=ker G₀, C=coker G₀. The induced map D_L:K→C determines the first determinant coefficient at order dim K, up to multiplication by a nonzero scalar. This follows by eliminating an invertible rank(G₀) block. Thus an invertible D_L certifies the endpoint without requiring invariant H(t). It suffices to store bases of K and the left kernel and apply the displayed formula. A homogeneous component of L of weight u maps K_w to C_(w+u); different pairings using the same component must keep the same coefficients. This reduction is conditional on actual ranks and an invertible compressed test. No endpoint certificate is claimed.
