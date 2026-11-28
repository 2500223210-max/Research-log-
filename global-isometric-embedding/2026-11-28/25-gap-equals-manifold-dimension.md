# The exact local-to-global gap can equal the dimension of the manifold

Choose any a=2^j with j≥2 and let n=a²−a; the first values are 12, 56, 240 and 992. With N=n(n+1)/2 and d=N−n=n(n−1)/2 there is a fixed real analytic metric on RP^n with

    minimum local Euclidean isometric immersion dimension = d,
    minimum global smooth Euclidean isometric immersion dimension = N,
    minimum global smooth Euclidean isometric embedding dimension = N.

Both upper bounds are attained analytically. In particular, the global dimension exceeds the local one by exactly n, unbounded along this sequence. This gives actual critical embeddings, and hence these examples do not demonstrate nonexistence in R^N.

Use the analytic odd and even construction of note 23 with the new d. The dimensional condition d>5n+1 already holds at n=12 (66>61), and thereafter holds as well. Choose the odd developing immersion f with full first normal rank everywhere, a good finite jet for notes 11 and 24 at one point, and an even analytic G giving an embedding of the quotient in R^N with the same metric. The all-point full-normal-rank construction and one-point finite-jet choice are preserved just as in note 23. Local minimality follows by note 11 and first normal rank, and every point has a local analytic embedding by f.

If a single-valued smooth competitor existed in D=N−1, the surplus D−d=n−1 would place it in note 24. Hence its second-form Gram dominates that of the reference everywhere, and the bundle injection in note 22 would give

    dλ ⊕ ξ ≅ trivial R^{N−1},           rank ξ=n−1.

On RP^n the inverse total Stiefel–Whitney class of dλ is (1+x)^(−d), x=w₁(λ). Its degree n coefficient is binom(d+n−1,n), which is odd. To check, n=a²−a has its binary digits exactly in positions j through 2j−1. And d−1=n(n−1)/2−1 is congruent to a/2−1 modulo a² (expand n=a²−a; a≥4 is even). Hence the binary digits of d−1 are zero throughout those same positions. There is no carry in adding n and d−1, giving the odd coefficient. Thus w_n(ξ)=x^n≠0, contradicting rank ξ=n−1. This rules out every global smooth immersion in R^{N−1}, and every smaller target by inclusion.

For the first example, an analytic metric on RP¹² embeds locally in R⁶⁶, has no global smooth isometric immersion in R⁷⁷, and embeds globally and analytically in R⁷⁸. The target asked about in the original problem is precisely R⁷⁸ here. The bundle comparison that ruled out dimension 77 cannot be applied at 78: the critical analytic G in the construction has zero joint stress with f everywhere.

## Sharp limit of the bundle-rank obstruction

Every smooth rank-d real vector bundle over a closed n-manifold admits a bundle injection into the trivial bundle of rank d+n: in the bundle of linear maps the noninjective locus has smallest codimension n+1, and a transverse smooth section misses all its strata. Here d+n equals N. Thus the topological part of this example reaches the largest possible excess for a lower bound based solely on the impossibility of this bundle injection. This statement is limited to that particular obstruction, and does not give a universal isometric upper bound. The separate candidate in note 18 uses d=N−1, for which the bundle test in rank N would still be informative if one could produce the injection for all critical competitors.
