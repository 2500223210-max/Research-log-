# Combining the signed return across the whole single-trace spectrum below two powers

This note records the implications of three new analytical components for the sharp fixed-time shell. It is an internal proof synthesis, subject to verification of those components. Let $K$ be a smooth Bianchi spectral dyad, $1\le D\ll t$ an original determinant dyad, and $N\ge1/4$ a dyad in the returned *signed* index magnitude. The conjectural allowance is $t^{1+\varepsilon}$. Fixed factors of two and four in the index and the spectral parameter do not affect the powers. Every coefficient in a dyad uses the same original physical endpoint and the same smooth spectral cutoff when switching estimates.

1. For $ND\ll K^2$ (including its fixed-factor transition), the [large-sieve bound through the fold](folded-dual-spectral-bound.md) is $t^\varepsilon(K^2+K^{5/2}/\sqrt N)$. Its conditions include both signs at the small-gamma edge. The [physical two-signed edge](edge-returned-packets.md) and [joint stationary point at the fold](joint-fold-return.md) give $t^\varepsilon(K^{3/2}+t^{5/8}K^{5/8}\sqrt N)$ unconditionally and $t^\varepsilon(K^{3/2}+t^{1/2}K^{3/4}\sqrt N)$ on Dirichlet GRH. These use the [finite-cusp normalization for the plane Eisenstein period](spacelike-eisenstein-regularization.md). The physical lengths $A_+=tN/K$ and $A_-=tK/D$ are at least a constant times $K$ and both dominate $N$ in this region because $D\ll t$, $K\ll\sqrt t$, $ND\ll K^2$. Estimated regions meeting within a fixed or arbitrarily small power factor may be enlarged with the allowed epsilon loss.
2. For $ND\gg K^2$ beyond the transition, the scalar stationary estimate with a short spectral window is $t^\varepsilon K D^{1/4}N^{-1/4}\sqrt{K^2+N}$. The use of the local argument here requires the stationary scale $\sqrt{ND}\gg K$, as opposed to requiring that already $\sqrt D\gg K$ at the first possible index. To apply it at these dual indices after the original smoothing, restrict the absolutely convergent dual Dirichlet series on its left contour to the stated dyad. The low-conductor and nonstationary parts then have the displayed savings with $nD$, term by term. One can keep the transition within $t^{O(\eta)}$ of $K^2$ in the preceding region, as specified in the two source estimates. The [arithmetic completion on the returned positive packet](returned-packet-arithmetic.md) supplies a second bound at small $N$. The smoothing at the original sharp $d$ edge can be taken on width one; its boundary error by the maximal large sieve is $\ll t^\varepsilon K\sqrt{K^2+D}$, which is admissible below. Dyads with $N\gg D+K$ up to arbitrarily small powers are negligible by the left-contour argument; if $D\ll K$ the ordinary high-saddle regime $ND\gg K^2$ therefore does not arise outside the transition. Within it the physical hypotheses $K\ll t\sqrt{N/D}$ and $N\ll t^2/D$ hold with ample margin in the ranges used below.

In the first region take $N_c=K^5/t^2$. The spectral bound suffices above $N_c$. Substituting $N_c$ into the increasing physical bounds costs, apart from lower powers of $K$, $t^{-3/8}K^{25/8}$ unconditionally and $t^{-1/2}K^{13/4}$ under Dirichlet GRH. Thus the first region suffices for $K\le t^{11/25}$ or, respectively, $K\le t^{6/13}$. If $N_c$ is smaller than the first dual index, use the spectral bound directly.

In the second region, for $N\ge K^2$ the upper bound is $\ll t^\varepsilon K\sqrt D$, using the actual unit-width smoothing and the negligible dual tail. For $N\le K^2$, set $N_*=K^8D/t^4$; the scalar bound suffices above $N_*$. Below $N_*$, putting $P=(ND)^{1/4}$ gives $K\ge P$ because $K\sqrt D\le t$. The arithmetic-completion bounds are, up to $t^\varepsilon$,
$$
 t^{5/8}D^{-1/8}N^{3/8}K^{7/8}
 \quad\text{and}\quad t^{1/2}D^{-1/8}N^{3/8}K
$$
unconditionally and on Dirichlet GRH, respectively. The alternate $C=1$ endpoint $K D^{1/4}N^{1/4}$ in the rational truncation is also $O(t)$ here. At $N_*$ the permitted inequalities become $K^{31}D^2\le t^{15}$ and $K^4D^{1/4}\le t^2$. They hold throughout $D\ll t$ for $K\le t^{13/31}$ and $K\le t^{7/16}$, respectively.

Combining the regions gives the following working conclusions:
$$
 \sum_{\text{smooth spectral dyads }K\lesssim t^{13/31}}
     \text{cuspidal part of the single sharp trace}
       \ll_\varepsilon t^{1+\varepsilon}
$$
unconditionally, and with $13/31$ replaced by $7/16$ under Dirichlet GRH. The sum over spectral dyads is a smooth cutoff, unlike the sharp cutoff on $d$ in the counted shell. All powers refer to the Bianchi spectral parameter in the original single-trace reduction. They do not change the [joint whole-ball pointwise candidate](anisotropic-joint.md). The cutoff must still be extended to order $t$ for that reduction to settle the conjecture. A [separate large-time representation](wide-anchor-sphere.md) changes both the low- and the high-frequency ranges.

## Two more modulus transformations

The earlier powers above give a reference bound that avoids the new modulus transforms. The [second Kuznetsov over the density denominator](returned-denominator-kuznetsov.md) bounds the high-return dyad, and its [low-conductor and fold counterpart](low-edge-denominator-kuznetsov.md) treats the two-edge transition and the opposite sign. The latter costs at most (t^{1/4}K^{3/2}) apart from arbitrarily small powers on (Nle N_c); the large-index input above applies on the other side. The lower-sign Eisenstein regularization in that argument uses the [finite-cusp subtraction](spacelike-eisenstein-regularization.md). The [independent audit and finite sums](returned-kuznetsov-red-team.md) isolate the weight-one normalizations. These supply the target throughout the smooth tempered cuspidal spectrum up to (K=t^{4/9}), unconditionally as a project inference.

On the high-return branch a further [completion of both arithmetic variables](returned-cross-completion.md) has been checked against a [separate evaluation using exact stationary equations](third-completion-at-the-return.md). At (Nle N_*=K^8D/t^4), the two choices of the modulus Weil bound followed by balancing against the second Kuznetsov bound yield
[
 t^{1/4+\varepsilon}K^{5/4}(ND)^{1/8}
 min(1,D^{1/4}/\sqrt N)le t^{1/4+\varepsilon}K^{5/4}D^{3/16}.
]
The maximum over (N) occurs at (N=\sqrt D). At the endpoint (D=t) the powers give (1/4+(5/4)(9/20)+3/16=1). The truncation condition (K^{11}le t^5), the low-return cost, and the unit-width determinant edge also hold in this range. This gives the newer working cutoff (Kle t^{9/20}) in the *original fixed-trace* smooth tempered cuspidal spectral family. The higher frequencies through order (t) are still needed. All these bounds concern the spectral family, and the whole-ball pointwise exponent is tracked separately.
