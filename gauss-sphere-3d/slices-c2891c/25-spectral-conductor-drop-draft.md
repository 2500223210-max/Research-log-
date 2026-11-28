Research draft using [the Kuznetsov prefix calculation](23-spectral-prefix-draft.md), whose normalization and mean-square hypotheses should be checked jointly with the derivation below.

# A conductor-dropping shift sum for integer radii

This improvement uses the level-four period audit, the 3/5 Mellin argument, and the 4/7 finite-prefix bound. For each smooth dyadic block q=|d|∼D and a∼A, denote F=1+RD/A. The main additional estimate for the sum of the cusp residues over this q block is

    ≪_ε R^ε P A^{-1} F².

Here P denotes any fixed powers of the rapid cutoffs in HD/A and A/R. Its proof uses the GL₂ functional equation at t equal to the form’s own spectral parameter, not a subconvexity hypothesis or GRH.

It suffices throughout to allow arbitrarily small R^{O(δ)} losses and restrict to H R^{−δ}≤A≤R^{1+δ}, D≤R^δ A/H. The original absolute spectral estimates and arbitrary cutoff decay bound the other ranges. When H≥R^{5/9+η}, F D/A²≪R^{1+O(δ)}/H³≪1. Take dyadic A,D smooth and replace a=A(q/D)v in the Mellin residue integral. In the integral in the positive-pole half, the oscillatory factors are exactly

    (2(2a²+d+q)/q)^{it} e(R(√(a²+d)−a)).

Writing ξ=q/D and d=ε_d q, their product equals q^{it} times

    (4A²/D²)^{it} v^{2it} e(ε_d RD/(2Av))

times a factor whose fixed-order derivatives in log ξ and log v are O_j(1) for |t|≪R^δF. Indeed the logarithmic correction in the first phase is O_j(|t|D/A²), and the error in the second phase is O_j(RD²/A³). These bounds follow directly from the Taylor series for log(1+(d+q)/(2a²)) and √(1+d/a²), convergent uniformly on the dyadic support. Smooth amplitude factors, including the Jacobian of the change from X=(2a²+d+q)/A², have uniformly bounded log derivatives, with P retained after adjusting decay orders. On ξ∼1 the v support lies in a fixed compact positive interval independently of all parameters.

After taking the q^{it} and ξ-independent constants outside the v integral one thus has a smooth dyadic weight W_t(ξ) satisfying, for every fixed j,

    |∂_{log ξ}^j W_t(ξ)| ≪_j P F^{-1/2}  when |t|≍F.

This is the second-derivative bound in log v: the R-dependent main phase is a nonzero constant times F/v and 2t log v is linear. Outside the stationary band use repeated integration by parts. The large t tail |t|>R^δF can be treated directly before the change of variables by the 3/5 absolute estimate and arbitrarily rapid Mellin decay. The negative pole gives q^{-it} with the same bounds.

The factors outside this integral, calculated exactly in the period audit, are independent of q except for λ_f(q) or its conjugate. Specifically q^{1−Re s}=√q cancels q^{-1/2} from the Whittaker coefficient at d, and the signed factor t for negative d cancels the corresponding factor 1/t from gamma duplication. A complex conjugate and a Fricke newform can change the fixed harmonic coefficient, not its q dependence. The coefficient in absolute value is ≪_ε (1+|t|)^ε [ν_f+(ν_fν_{f|W₄})^{1/2}].

For any compactly supported weight with finitely many bounded derivatives as above,

    |∑_q λ_f(q) q^{±it} W_t(q/D)| ≪_ε P (TD)^ε
       for t=t_f, |t|∼T∼F.

To prove it, Mellin-invert W_t and shift from Re z>1 to Re z=0. The intervening cuspidal L(z∓it,f) is entire. The L bound on this line is

    |L(iu∓it,f)| ≪_ε (1+|u|)^C (1+|t|)^{1/2+ε}.

Indeed the two archimedean parameters of the fixed-level weight-one principal series have imaginary parts ±t, so the analytic conductor at iu∓it is ≪(1+|u|)(1+|u|+2|t|). Apply the functional equation at 0 and the ordinary convexity/edge bound at 1 for the dual L-function; the real parity shifts only change absolute constants. Equivalently one may shift to −ε and use the dual absolutely convergent line and the general edge estimate, at an extra (1+|t|+D)^O(ε) cost. Cusp conjugation is harmless. The Mellin transform is O_{J}(P F^{-1/2}(1+|u|)^{-J}) on the shifted line, which cancels (1+|t|)^{1/2}. This proves the q packet bound. For |t| far from F the nonstationary v estimate yields arbitrary decay, sufficient after summing the spectrum. Finally ∑_{|t_f|≤CF}ν_f≪F^{2+ε}, also for the Fricke images, so Cauchy bounds the mixed harmonic weights and proves the displayed A^{-1}F² estimate. The continuous residues may still be bounded one shift at a time by O(A^{-1}F^{1/2+ε}) each.

Now the 4/7 Kuznetsov calculation gives, on the same dyadic shift block, O(R^ε P A^{−3/4}D F^{3/4}) for cusp residues. The cusp packet therefore costs the smaller of these two bounds. When A≥H, use 4/5 powers of the latter and 1/5 powers of the former and D≲A/H, F≲R/H (with rapid tails). The A powers cancel exactly, giving R^{1+ε}/H^{9/5}. For A<H use the arbitrary powers of A/H from the sampling cutoff; for A>R retain the radial cutoff. More explicitly when HD/A≤1, write D=(A/H)z and F=1+(R/H)z; after taking the indicated geometric mean one obtains A^{−4/5}D^{4/5}F = H^{−4/5} z^{4/5}(1+Rz/H), bounded by O(R/H^{9/5}) for z≤1. For z>1 rapid P absorbs its fixed powers. The additional continuous q sum is ≪R^ε A^{-1}(A/H)(R/H)^{1/2}, bounded for H≫R^{1/3+ε}.

The 3/5 proof had shifted to σ=1/4. Instead use σ=−1/4. No additional cusp or continuous gamma pole is crossed, because the next gamma poles have Re s=−1/2. The regularizer now also has its s=0 pole; its per-shift contribution is O_ε(A^{-2}q^{1+ε}P F^{-J}) and sums harmlessly. On the new line for |τ|∼F, the positive gamma quotient is bounded by F^{3/4}(1+||τ|−|t||)^{−5/4} times its usual exponential cutoff. The τ integral is O(F^{3/4}), and Ψ contributes F^{-1/2}. Other τ and t ranges are rapidly suppressed as before. The sign adjustment again cancels for |t|≲F. Including A and q factors and the large sieve, the per-shift new line is

    ≪ R^ε P A^{−5/2} q^{3/4} F^{9/4}.

The signed Eisenstein remainder on this line is smaller in the central range. For A≥H sum q to obtain O(R^{9/4+ε}A^{−3/4}H^{−4})≤O(R^{9/4+ε}H^{−19/4}); for A<H the arbitrary sampling decay gives the same endpoint bound. The ratio R^{9/4}/H^{19/4} is already small when H≥R^{5/9}. After dyadic summation this proves the nonsquare estimate

    O_{ε,w}(1+R^ε[R/H^{9/5}+R^{9/4}/H^{19/4}]).

Thus, subject to the spectral-prefix proof in four-sevenths-kuznetsov.md, the original integer-radius mean with its coefficient −π/(2L(2,χ_{−4})) holds uniformly on H≥R^{5/9+η}. The argument uses no GRH. The conductor-drop here controls an entire d block; one cannot claim this gain separately for every d.
