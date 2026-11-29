# The ordinary thresholds at (8,27) are seven

Let n=8, p=36, q=27, r=19, e=9. Then A=K₀=7, and the generic codimension of the seventh-order metric-jet image is exactly 6813. A generic specified ordinary sixth-order first-end jet has an analytic realization with a noncongruent analytic partner of the same complete metric. For generic ordinary seventh-order first-end jets every smooth realization is locally congruent, at the mark, to every same-metric smooth partner. These are marked local statements with the source parametrization fixed.

The adjacent (7,23) was already settled in 0026/probe/seven-twenty-three.md (ceaf1bd1467a9fb16292f7c244e2e489e48a6c67); (8,29) is in 0026/probe/diagonal-rigidity.md (b7d0672261d1d208b262e04ff9a65778e109b4f6). For (8,26) the high correction could hold the entire second jet fixed. Here that attempted argument fails even on dimensions: in degrees 3 through 6 the raw count of available variations (b of orders 3…6 and v of orders 4…7) is **126 less** than the number of metric equations. The actual finite fiber supplies the needed marked Hessian direction without surjecting onto all high residuals.

**Graph and arithmetic.** Use precisely the construction and factorial adjoint pairing in eight-twenty-six-exact.md, with source weights ±1,±2,±3,±6 modulo 17, in that order by sign. All seventeen sum classes occur. One anchor per class among 36 symmetric coordinate slots gives 19 genuine scalar normal graph functions F_s=G_s−(β_s/β_a)G_a, with Q_ii=x_i²/2, Q_ij=x_ix_j/2 and weight-compatible higher polynomial G_s−Q_s. The contraction of T_s with Q_s is the slot T_s itself by the full-matrix mixed factor. Use the same seed 8911 for all runs. The full sixth-order run uses graph monomials through degree eight, as does the movement computation; its graph is identical in the two tests. Seventh-order data may be tested at another graph. The apparently superfluous last graph degree in an unrestricted window affects only the pairing with constant b and hence only adds a highest-degree symgrad column combination.

The full K=6, cut 0 adjoint vanishes in each of the seventeen weights. The true original Jacobian is therefore surjective on a nonempty ordinary open. This proves K₀≥7 and provides the full-rank hypothesis for lifting an actual fiber direction. For K=7, cut 0, the terminal dimensions for w=0,…,16 are

    407,404,402,403,402,401,397,396,398,398,396,397,401,402,403,402,404.

Their sum is 6813. With B_j=binom(j+8,8), D_j=binom(j+7,7), the genuine ordinary excess gives dim ker M≥36B₇−27B₈+19D₈+378=6813 for the adjoint M, by the free top normal shell and Euclidean velocities independent at a full two-frame. Thus this is the exact generic ordinary image codimension. At w=0 the seventeen ranks of the final, truly liftable highest coefficient y_h (up to nonzero β) are

    188,196,191,196,187,180,193,190,190,190,190,193,180,187,196,191,196.

For any nonzero constant functional λ on J=ann H, pick λ_h≠0; on W₀ projecting the polynomial output λ(T₇) to weight −h isolates that term. Its rank is at least 180 in every characteristic-97 extension. Applying the all-hyperplane transfer from eight-twenty-six-exact.md gives full spanning of J in generic characteristic zero. The ordinary final symgrad quotient, endpoint tangent-image containment and the centered-bending integration of 2113/pointwise-full-symbol.md and 0026/probe/five-distributed-evaluation.md yield A≤7. The positive lower bound on image codimension gives K₀≤7.

**Recovering an allowable low movement.** Freeze motion, first derivatives and tangential second derivatives by choosing normal coordinate velocities b starting at degree two and modified horizontal velocities v starting at degree three. At a Monge graph with dF(0)=0 the actual horizontal velocity starts in degree three as well, since the change is ±Σ b_s dF_s. For a specified b₂, degree-six metric preservation becomes the linear system with free v₃,…,v₇ and b₃,…,b₆. Dualize only these free variables. A covector on its high rows is the stored, complete sequence of allowable T₃,…,T₆ from the 6-to-3 recurrence. Its degree-two component T₂ is any homogeneous symmetric polynomial tensor with T₂ξ=0, free independently of that sequence: only v₃ tests T₂ and the b₂ equations were not imposed. Pair with b₂ to get *all* compatibility conditions. Explicitly, let C_s=−Σ_{j≥3}Hess(R_s)_{j−2}(∂):T_j at degree two (the weighted derivative lowers degree by j−2, using the degree-j part of R_s). For a normal slot s with anchor a and ρ=β_s/β_a, the pairing on b_{s,u}x^u is

    u! [ξ^u] { T₂,s − ρ T₂,a − C_s + ρ C_a }.

Here the Hessian term in C_s arises from the graph monomial of degree j, whose Hessian has degree j−2. The upper stress and the independent T₂ columns can be written as separate blocks of rows. Every b₂ vector in their common nullspace belongs to the projection of the *actual* homogeneous kernel by finite-dimensional duality. This makes no assumption of a formal solution at infinite order and imposes no artificial genericity on a constrained partial Jacobian.

The respective dimensions of allowable b₂ (residue order) are

    16,11,9,11,16,16,10,13,17,17,13,10,16,16,11,9,11.

Choose a fixed modular linear combination with seed 809734. On T={x₇=0} (zero-based indices), the 19×28 matrix H of normal Hessians has rank 19, its kernel N has dimension nine, and (δH)N has rank nine. For H the off-diagonal entry of Hess Q_ij is 1/2. For δH an off-diagonal ordinary quadratic coefficient enters once and a diagonal coefficient twice. The hyperplane-annihilator derivative modulo its own nine-plane has rank nine, by differentiating HN=0. Normal frame changes have zero contribution modulo this plane.

It remains important to lift the finite-field direction on a regular real finite fiber. At exactly the same degree-six graph the *unrestricted* ordinary Jacobian has full row rank. Use a nonvanishing original pivot minor, extend the certified b₂ vector to an original kernel vector by the preceding duality, and lift its free coordinates integrally over the rationals with denominator prime to 97. The full pivot solve gives a characteristic-zero kernel vector reducing to the given one. The geometrically defined derivative of the section annihilator, computed in local tangent/normal frames, is rational in jets and velocity; the relevant minor is nonzero modulo 97 and hence remains nonzero. This lift does not require that the lifted vector still have zero first derivative: that property only simplified the modular evaluation, and first-order Euclidean alignment changes neither normal row span nor its section annihilator. The same pivot argument now extends regularity and the movement minor to an ordinary first-end jet open. A real curve in the (smooth) finite metric fiber with the chosen tangent gives two nearby section annihilators with zero intersection. This is precisely the independent joint acceleration-row condition of 0026/vandermonde-mates.md and probe/multi-ck.md for a single partner. Their finite-jet-preserving analytic theorem and ordinary highest-horizontal projection give the claimed analytic pair for each prescribed generic sixth-order first jet. The section normal spaces differ at the mark, hence the two ends cannot be congruent. This proves A≥7.

**An analytic improvement for several weight blocks.** In any abelian grading with one top slot per h as in the adjacent (8,26) criterion, let S=supp λ, h∈S. For source weights w, form the directed graph with edges w→w+h−s for s∈S\{h} whenever both vertices occur. Any induced acyclic set U gives
[
   \operatorname{rank} E_λ \;\ge\; \sum_{w∈U}\operatorname{rank}(y_h|W_w).
]
Restrict to the source summands in U, project to the output weights w−h for w∈U, and use a topological ordering. All off-diagonal blocks lie strictly on one side of the diagonal. Independent row and column bases in each diagonal block exhibit a triangular nonzero minor. Choosing a random ordering and retaining vertices earlier than every out-neighbor gives an acyclic induced set and an expected retained weight at least 1/|S| of the total. For a torsion-free ordered grading and an extreme h of S, every edge strictly increases (or decreases) weight, so all weights may be summed. These estimates apply without numerical rank claims about any specific example. In a finite cyclic grading with full support one cannot sum all diagonal ranks on this argument alone.

**Reproduction from the project Git object database.** From any worktree having fetched the cited sources, materialize the sole external program dependency and set the environment before running the local scripts:

    mkdir -p /tmp/ordinary-eight-field
    git cat-file blob 14218f53fae08ab00944d62938b871d8411f10de > /tmp/ordinary-eight-field/field.py
    export SIXFOLD_PATH=/tmp/ordinary-eight-field OPENBLAS_NUM_THREADS=1

In this session's research directory run

    python eight_twenty_seven_rank.py 6 0 8911
    python eight_twenty_seven_rank.py 7 0 8911
    python eight_twenty_seven_movement.py

The same field setup runs the two adjacent (8,26) scripts without checking out the 0026 worktree. NumPy is the only nonstandard Python dependency. No claim here concerns a global minimal topology or a computer-free exact result for all neighboring targets.
