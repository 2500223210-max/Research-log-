# A curvature saving for the three-variable terminal spacing count

Let H,T,C≥1 be dyadic lengths at most a fixed power of R. Take T,C sufficiently small fixed multiples of H. Write Y=TC, P=T+C. With positive t,c,h in these boxes, set
$$
 X_t(h)=((h+t)^{1/3}-h^{1/3})^{3/4},\qquad D(t,c,h)=X_t(h)-X_t(h+c).
$$
Use the scale D₀=C T^{3/4}H^{-3/2}, so that D/D₀ stays in a compact interval of positive numbers. Assuming RH, the number of ordered pairs of triples at scaled distance at most Δ satisfies
$$
 N(\Delta)\ll_\epsilon R^\epsilon H^2Y^2\big((HY)^{-1}+\Delta+P^{2/3}/H^2+P^4/H^4\big).
$$
Implicit constants may depend on finitely many fixed support enlargements. Variables with dyadic lengths O(1) are accommodated. This strengthens the P/H² floor from discarding oscillation in the nonconstant dual integrals.

**Real inverse.** Center h at z=h+(t+c)/2 and separate parity to make z lie on a translate of the integer grid. Symmetric differences give
$$
 D(t,c,h)=c_0 c t^{3/4}z^{-3/2}F((t/z)^2,(c/z)^2),
$$
where c₀>0 and F is analytic in a fixed bidisk about zero, real on its real arguments, F(0,0)=1. Indeed the first difference of x^{1/3} around its midpoint is t times its derivative times an analytic even power series in t/x. Raising to 3/4 preserves that property near the positive constant term. The final difference at ±c/2 inherits both even series after extracting c. In particular scaled derivatives of all Taylor remainders are bounded. For fixed pairs of t,c, equating the two positive values uniquely solves the first center as a function of the second center on a fixed enlarged positive annulus. Its expansion is
$$
 z_1=\alpha z+L/z+\mathcal E(z),\quad
 \alpha=(c_1/c_2)^{2/3}(t_1/t_2)^{1/2},\quad |L|\ll P^2,\quad
 |\mathcal E^{(j)}(z)|\ll_j H^{-j}P^4/H^3.
$$
To see this apply the implicit function theorem to z₁/z as a smooth function of the four squares (t_i/z)^2,(c_i/z)^2, then take its degree-one Taylor polynomial. The scaled derivative of D/D₀ with respect to z/H stays bounded away from zero. Nearness therefore permits an additional error O(HΔ) in this inverse formula.

**Poisson.** Put ξ=max(Δ,(HY)⁻¹,P^{2/3}/H²,P⁴/H⁴), W=Hξ. If W is bounded below, direct interval counting gives the result. Otherwise use a nonnegative periodic Schwartz majorant on the target grid with coefficients O_A(W(1+|k|W)^{-A}). Since P⁴/H³≤W, enlarge the majorant by a fixed constant and discard the inverse's remainder before applying Poisson. The zero harmonic contributes O(HWY²). For dyadic |k|≈K≤R^η/W, apply Poisson in z. Its terms are weighted integrals with phase (kα−m)z+kL/z. Partition also by D₁=|L|/H, merging KD₁≤1 into a single branch. Repeated integration by parts restricts to |m/k−α|≪R^η((KH)⁻¹+D₁/H)=:E, with D₁ replaced by 1/K on the merged branch. The second derivative test gives
$$
 |I_{m,k}|\ll H\min(1,(KD_1)^{-1/2}).
$$
The coefficient of L/z may have either sign. The second derivative of that term has fixed sign and magnitude comparable to KD₁/H² across the support. Quarter- or half-grid phase multipliers have modulus one.

**Counting dual resonances.** Under RH the number of tuples with k,m≈K, t_i≈T,c_i≈C and |m/k−α|≤E satisfies
$$
 \ll_\eta R^\eta [KY+(KY)^2 E].
$$
For small E this follows by taking logarithms and majorizing the interval by a smooth bump whose Fourier transform is bounded by E(1+E|τ|)⁻ᴬ. The joint characteristic function is bounded in the resulting integral by the product of the squared moduli of three Dirichlet polynomials, at real heights τ, τ/2 and 2τ/3. Use smooth nonnegative weights majorizing all three dyadic intervals. Each smooth polynomial of length U≤R^{O(1)} is O(R^η√U) on R^η≤|τ|≤R^{O(1)} by Mellin inversion, shifting to Re(s)=1/2+η, the Lindelöf bound from RH and rapid decay of the weight transform at the zeta pole. Below R^η bound the product trivially, and beyond polynomial height use the transform's rapid decay. If E≫1 use the trivial bound. The bound also holds for a subset defined by a range of |L| by positivity. The m=0 term requires separate handling only if E fails to be small: in that case its O(KY²) multiplicity is admitted by the same bound. In the application one may ensure E≪1 by absorbing R^η losses away from boundary ranges or retain m=0 with this separate count.

Multiply by W times the integral bound. The KY term costs O(R^{O(η)}HY). The (KY)²/(KH) term costs O(R^{O(η)}Y²). On the branch KD₁≤1 the D₁/H term is dominated by 1/(KH). On the remaining branches its cost is
$$
 R^{O(\eta)} Y^2 W K^{3/2}\sqrt{D_1}\ll R^{O(\eta)}Y^2\sqrt{P^2/(HW)}.
$$
As ξ≥P^{2/3}/H² the last square root is ≤H²ξ. Also P≥1 implies H²ξ≥1. The number of dyads is logarithmic; take η sufficiently small in terms of ε. This proves the count.

**Application.** In the signed post-Poisson argument retain the first shift t in the last joint Cauchy inequality and retain the last shift c through the double large sieve. Its first point set is exactly the above triples; the second consists of r^{3/4}|ℓ|^{1/4}. After the sign and parity are fixed all complete-phase error estimates of the upstream post-Poisson note still hold with scaled derivatives also in t by analytic differentiation. Smooth weights separate by Fourier inversion on compact dyadic boxes. There are no surviving unsmoothed t-dependent weights beyond smooth shift averages and intervals; upper bounds on the latter can alternatively use partial summation. With exponents of H,T,C respectively s,d,a, the first point set's normalized near-neighbor bound is R^ε times the sum of
$$
 R^{-s-d-a},\quad R^{-w-a+s},\quad R^{(2/3)\max(d,a)-2s},\quad R^{4\max(d,a)-4s}.
$$
The second bound is R^ε times R^{-(e+w-b)}+R^{-w-a+s}. The double-large-sieve prefactor is R^{w+a-s}, and the required squared saving is R^{-2a} after the signed last dyad's relative weight. These inequalities are tightest at a=2p, then d=2g and e=4g, then the maximum outer h-shift exponent s=u−2ρ; this follows by substituting w=k+d+e−b, p=4g+w/2−b and inspecting each affine inequality in [the exact full-domain certificate](check_sharp_spacing.py). Terms without positive p or g use the preceding trivial bounds. Exact clipping yields ρ=95/398 and squared-radius exponent 493/796, conditional upon the upstream signed arithmetic and Poisson reductions.


The initial analytic reductions and two-variable companion set are from the neighboring [signed post-Poisson proof](../parallel-bb794c/post-poisson-spacing.md). The specific result is a project research draft. The certificate uses that upstream proof and the single new rule above, without requiring any of this group's intermediate exponent bounds. The normalized endpoint 95/398 occurs at (u,v)=(132/199,37/398).
