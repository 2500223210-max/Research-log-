# A progression second moment via frequency windows and divisor factorization

Research draft, 2026-11-28. Write F(n)=E_3(n)/(2π√n). The precise primary output is the simultaneous bound for X≤n≤2X in a single residue class r modulo M,

    (M/X) sum |F(n)|² ≪ε X^ε [1 + min(M/X^(1/3), M^(5/4)/sqrt(X))].

This holds uniformly for 1≤M≤X^(1−δ), fixed δ>0. The input is the exact integrated rational expansion in the project. The primorial signed-mean theorem is needed only for the peak-count corollary. The normalized L² norm below always refers to (M/X) times the progression sum of squares, followed by a square root.

## 17:12 UTC. Unconditional sharp-sphere second moment in one arithmetic progression and numerous large peaks

Let X large, 1<=M<=X^(1-delta), r any integer, F(n)=E_3(n)/(2pi sqrt n). Write t=(n-r)/M, so on X<=n<=2X the integer t has interval length asymp X/M. I obtain
 (M/X) sum_{X<=n<=2X, n=r mod M} |F(n)|² <<_epsilon X^epsilon (1+M/X^(1/3)).                    (P)
The implied constant may depend on delta. The same upper bound holds after inserting any fixed bounded nonnegative smooth weight. If M<=X^(1/3) the right side can be bounded by (log(2X))^C times (sum_{g|M} g^-1/2)^2, with a fixed absolute C. This is about individual progressions, uniformly in r.

Use the exact integrated expansion and separate dyadic original denominators Q~q, with mod-4 cases divided. Each original Fourier mode e(-a n/q) has coefficient at most C/(sqrt(q)|a|) for centered reduced a. The factors V_q(q/sqrt n) are removed from the n variable by smooth Fourier separation in n/X as in the preceding entries; in all estimates this costs fixed constants and adds arbitrary rapid powers of (1+Q/sqrt X)^(-1). The constant mode 1/2 and uniform remainder contribute O(1) to the normalized progression L² norm.

First bound for the normalized L² norm of a single dyadic q-block:
 (log(2X))^C sum_{g|M}g^-1/2 (1+sqrt(M)Q/sqrt(X)).
Indeed g=(q,M), d=q/g, and (M/g,d)=1. After restriction to n=r+Mt, each reduced a projects to a reduced frequency b/d with b=a(M/g) mod d. For fixed g,d,b, let a0 be the centered representative of b(M/g)^(-1) mod d. Ignoring all phases and coprimality constraints only increases the upper estimate. The sum of 1/|a| over the gd-centered representatives in this class is O(1/|a0|+log(2g)/d) for d>1, and O(log(2g)) for d=1; original a=0 is excluded. Squaring after combining lifts and summing b gives O(g^-1 d^-1[1+log²(2g)/d]) for this d (same for d=1). Thus for each g the projected coefficient squared mass over d~Q/g is O(g^-1 log²(2X)). Distinct reduced b/d here are separated mod 1 by c/(Q/g)^2. The discrete additive large sieve in t therefore costs (1+M Q²/(g² X))^(1/2) in norm. Sum the norms over g by Minkowski. Arbitrary bounded q-dependent multipliers from Fourier separation remain admissible.

Second bound for the same norm:
 (log(2X))^C (1+Q/sqrt X)(1+sqrt(M/Q)).
Keep centered numerators of one sign and size A~|a| dyadic. Partition the *real* values Ma/q into half-unit cells, at most O(1+MA/Q) such cells. Inside each cell two distinct fractions give circular frequencies separated by at least min(c,M/(4Q²)), since their original reduced fractions differ by >=1/(4Q²) and the scaled differences have absolute value <=1/2. There are no collisions within a cell (including when M/Q²>1). The normalized progression large sieve therefore costs O(1+Q/sqrt X) in norm in every cell. Sum cell norms by Cauchy. The total coefficient mass squared over all cells of the (A,Q) block is O(1/A), so the amplification is at most O((1/A+M/Q)^(1/2)). This works also for Q<M, without assuming that every denominator has many numerators in a cell. Summing numerator dyads costs logarithms; rapidly decaying modulus weights cover Q>sqrt X.

Use the first bound for Q<=X^(1/3) and the second for Q>X^(1/3). Up to logarithms and divisor factors the common norm upper bound is 1+sqrt(M/X^(1/3)). For Q>=sqrt X the initial rapid weight absorbs (1+Q/sqrt X). This proves (P), including the stated stronger divisor form in the small-M range. Square the norm only after dyadic/Minkowski summation.

**Consequence for the parent's congruence resonance.** Use its already derived signed means on suitable primorial M=X^{alpha+o(1)} in [X,2X], requiring alpha<3/4. For a desired c with 0<c<sqrt(3), pick c'>c and c'^2/4<alpha<3/4 as close to c²/4 as needed. The special residue for each sign has normalized smooth mean at least exp(c' sqrt(log X)/loglog X), up to fixed constants. If P denotes the conditional weight of points of this sign above exp(c sqrt(log X)/loglog X) (normalization 2pi is immaterial by strict c'<->c separation), then Cauchy after removing all points below threshold gives
 P >>_epsilon X^-epsilon / (1+M/X^(1/3)).
The smooth nonnegative weight per integer is O(M/X), with total mass 1+o(1), so the count per sign is at least X^{min(1-alpha,4/3-2alpha)-epsilon}. Sending the slack in alpha to zero gives
 #{X<=n<=2X : +/- E_3(n)>=sqrt(n) exp(c sqrt(log X)/loglog X)}
 >>_{c,epsilon} X^{min(1-c²/4,,4/3-c²/2)-epsilon}
whenever this exponent is positive. This is stronger than the parent's earlier X^{(3-c²)/4-epsilon} precisely for 0<c²<7/3; one can retain the larger bound across 0<c<sqrt(3). For X exponents tested in finite windows, fixed multiplicative constants and the change f(X) to f(n) for n~X are absorbed by the slack c'-c. This proof of abundance assumes the separately derived primorial signed-mean bound; (P) itself follows from the exact rational expansion alone.

## 17:14 UTC. Factorization refinement of the progression second moment

For the same (A,Q) dyads the normalized progression L² norm squared satisfies, in addition, O_eps(X^eps[1+M^(5/4)/sqrt X]) after all dyads. For q beyond sqrt X an arbitrary fixed epsilon truncation R X^epsilon suffices and gets absorbed below. Here is the finite arithmetic argument.

Remove all constant projected modes q|M separately: their total amplitude at most O(log X sum_{q|M}q^-1/2)=X^epsilon. Majorize the t-interval by a positive smooth Fejer-type majorant at width L=X/M whose discrete Fourier transform is supported within C/L of integers. Such a majorant follows e.g. by summing a bounded number of translated squared sinc kernels, or using a sinc squared with first zero outside the interval; Poisson plus absolute convergence justifies it. Its normalized Fourier coefficients have bounded size. For two remaining frequencies of the same positive dyad, define k integer and j=M(aq'-a'q)-kqq' so |j|<=C M Q²/X. For k nonzero, its nonempty range has |k|<=C MA/Q, and for j nonzero the count likewise is O(M Q²/X), without adding 1. When k,j are nonzero,
 (kq-Ma)(kq'+Ma')=-M²aa'-kj.
The right side cannot be zero, because a zero factor would force one of the removed projected frequencies to be an integer. Therefore for fixed a,a',k,j there are X^epsilon candidate q,q', by the divisor bound. Dividing the count by A²Q gives O_eps(X^eps M² A/X). For k=0, the *real* scaled frequencies lie on a separated set with gap M/(4Q²), so each such frequency has O(1+Q²/X) neighbors within C/L; Cauchy and the coefficient mass <=1/A bound this contribution. For j=0 (exact aliases modulo one), the projected coefficient mass bound from the g grouping without any sieve factor is O_eps(X^eps), also valid after replacing coefficients by absolute values. Integer modes were already removed. These counts prove the squared block norm bound O_eps(X^eps(1+M² A/X)) in the truncated range.

The first method from (P) refines at fixed numerator dyad: for d~Q/g the number of lifts from a~A into a given class b mod d is <=C(1+A/d). Cauchy over lifts gives squared coefficient mass summed over d,b at most O(1/(gA)+1/Q). Thus the normalized squared large-sieve bound is O_eps(X^eps (1+MQ²/X)(1/A+1/Q)). The second method in (P) gives O_eps(X^eps(1+M/Q)) for Q<=sqrt X times a harmless epsilon factor. Consequently take the minimum of M/Q, M²A/X, and MQ²/(XA), allowing an additive 1+MQ/X outside. Optimizing the last two in A gives at most M^(3/2)Q/X; intersect with M/Q at Q=sqrt X M^(-1/4) to get M^(5/4)/sqrt X. The extra MQ/X<=M/sqrt X is absorbed. The sharp peaks from progressions are therefore at least X^{min(1-alpha,3/2-9alpha/4)-eps} per sign at alpha>c²/4, as well as the prior two count bounds. In particular the full X^{1-c²/4-eps} exponent holds for c²<=8/5. This enhancement requires only the stated elementary factorization and the previous exact rational expansion.


### Positive spectral majorant in explicit normalization

Take the centered progression t-interval of length L=X/M, midpoint t0, and use K(t) = C (sin(π(t−t0)/(2L))/(π(t−t0)/(2L)))². Choosing an absolute C makes K≥1 throughout this interval. This nonnegative kernel has real Fourier transform supported on [−1/(2L),1/(2L)] with size O(L). Applying Poisson to integer t, or the Fourier series of its periodized transform, restricts each pair difference Ma/q−Ma'/q' to within 1/(2L) of an integer. Dividing by L leaves a bounded coefficient. The tails of K are integrable and its modulation contributes only a unit phase. Any n-dependent modulus symbol is Fourier-separated first as in the earlier progression proof; each resulting modulation has absolute value one and cancels upon taking a squared norm.

### Applicability of the three peak counts

For alpha approaching c²/4 from above, with 0<c<sqrt(3), take the largest of the earlier general short-window exponent (3−c²)/4, the first progression exponent min(1−alpha,4/3−2alpha), and the factorization exponent min(1−alpha,3/2−9alpha/4), with arbitrary epsilon slack. The factorization second moment beats the first when 1/3<alpha<2/3; they both give X^(1−alpha−epsilon) when alpha≤1/3, and the new one extends that full exponent through alpha=2/5. For alpha>2/3 the first progression estimate is stronger than the factorization estimate, although the earlier short-window count may itself be stronger. No assertion of sharpness is needed.
