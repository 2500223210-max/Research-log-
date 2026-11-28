# One analytic RP^n candidate with three simultaneous global obstructions

Let n=2^k≥4, m=n+1, N=n(n+1)/2 and d=N−1. There exists an analytic metric on RP^n with the following properties.

1. Every point has a local analytic isometric embedding in R^d, but there is no global smooth isometric immersion in R^d.
2. There is no global H-equivariant immersion in R^N, even topologically, where H is the full coordinate sign group modulo simultaneous sign.
3. There is no global smooth immersion in R^N which, everywhere locally, is a composition of the prescribed developing immersion with an isometric immersion of its flat ambient space. More generally, a realization via compatible ambient derivatives in R^{d+c} requires c≥n.
4. General global smooth embeddings in R^N, which may break H-symmetry and do not locally factor everywhere through the development, remain unresolved for this fixed metric. Thus it is a candidate for the original problem, not a proof.

## A sufficiently general odd developing immersion with all coordinate symmetries

Let the full sign group on R^m act on R^d by m initial standard coordinate characters, with any additional copies of odd sign characters (for example the first one). Simultaneous minus acts as −I_d. Start with f₀(x)=(x,0) on S^n. Perturb by a small equivariant real polynomial restriction to get an analytic embedding f. Its metric descends to RP^n, is analytic and H-invariant. Its flat ambient bundle over RP^n has linear holonomy −I and is dλ, the sum of d copies of the real tautological line.

One may freely vary the jet to any specified finite order at one point p with all coordinates nonzero. Indeed interpolate the jet at p and zero jets at the other points in its finite free sign orbit by ordinary polynomial interpolation and average over the group with the target action. The averaged jet at p is the specified jet up to the known normalization. Polynomial interpolation uses linear-projection source coordinates and products of powers of factors separating the finitely many orbit points. Vary coefficients in an arbitrarily small open neighborhood to avoid the proper closed semialgebraic/algebraic bad jets of note 11, to achieve full first normal span, and to avoid any complex rank-one quadratic in the scalar shape space, all at p. For the last condition the Grassmann incidence has codimension two as in note 13. At all points of an open dense set full normal span and rank-one avoidance follow by analyticity, using the minors and homogeneous projective elimination equations (over the full rank locus).

For clarity, a single good p suffices for the ensuing uniqueness among smooth competitors. Use one connected stereographic coordinate chart containing p and meeting every open set of S^n. If some smooth competitor had nonzero Gram difference on any open set, restrict to a constant-rank open patch in that chart. The jets of f there would belong to the real algebraic closure of the union of the bad strata in the fixed coordinates of note 11. Its defining polynomial relations would hold throughout the connected chart by real analyticity, contradicting the jet chosen at p. Thus the two Gram forms agree everywhere. On the open dense full-normal-rank set the proof of note 11 gives a local constant rigid motion. These motions patch even across the remaining points: f has full affine span near p and is real analytic, hence the collection of all positive-order derivatives at *each* point spans R^d (a linear functional killing all of them would be constant globally). In a neighborhood use finitely many derivatives forming a frame to recover the putative orthogonal map from the corresponding derivatives of the competitor. The recovered smooth field is locally constant on a dense open set and therefore constant throughout. The constants agree on overlaps, yielding one rigid motion on S^n. A competitor lifted from RP^n would be even, whereas Of+c is not. This proves item 1 and also excludes a local lower-dimensional realization on any open set.

Item 2 is the character-and-circle argument of note 15. In particular that group action alone cannot give item 4; note 15 has an explicit smooth metric for which this inference fails.

## Why one more flat ambient dimension cannot untwist this development

Suppose every patch of a closed critical G is obtained by a local ambient isometric hypersurface immersion. On the dense good set the local ambient derivative Φ is canonical from the two second fundamental forms exactly as in note 13, and continuity glues it on overlaps everywhere. For nontrivial linear holonomy its transformation law is the natural one: changing the lift f to −f precomposes its representing matrix by −I. Hence the result on the base is a fiberwise linear isometry dλ→R^{d+1}. More generally any compatible family of ambient derivatives into R^{d+c} gives a bundle injection dλ→R^{d+c}.

With a=w₁(λ) and H*(RP^n;F₂)=F₂[a]/(a^{n+1}), the orthogonal complement ξ of such an injection would satisfy

    w(ξ)=(1+a)^(−d),     w_n(ξ)=binom(d+n−1,n) a^n = a^n ≠ 0.

Indeed for n=2^k≥4, d−1=n(n+1)/2−2 is congruent to n/2−2 modulo 2n, so its n-bit is zero. Adding n to d−1 has no binary carry, giving the stated odd binomial coefficient. Nonzero w_n forces rank ξ=c≥n. In particular c=1 is impossible. For c>1 compatibility of the local ambient derivatives is explicitly assumed; the automatic gluing proof above is for c=1.

This candidate uses finite fundamental group, so translational period cup products over R would be zero. Its obstruction for local ambient compositions is instead a mod-two characteristic class, while its metric and subcritical rigidity are fixed on the same projective space for each n.
