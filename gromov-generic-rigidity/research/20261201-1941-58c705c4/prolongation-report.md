# Invariance of finite-order vanishing under smooth transformations of equations

Comparison target: manuscript 98f2a08c, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, the paragraph after “How many derivatives suffice.” Lean 4.36.0 with mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

## Mathematical argument

Let A(z) be a matrix of smooth coefficients, u(z) a column of smooth scalar equation values, and x an interior chart point. Only the column index set must be finite; the row family may even be infinite. If A(x) is injective as a map on columns, all derivatives of Au through order d vanish at x if and only if all derivatives of u through d vanish at x. The hypothesis includes the square invertible change of rows in the paper. No smooth extension of a matrix inverse, or choice of an inverse near x, enters the argument.

For a fixed multiindex α, assume inductively that derivatives of each component of u of strictly lower order vanish at x. In the multiindex Leibniz formula for the derivatives of Aᵢⱼuⱼ, every term vanishes except the one where all derivatives land on uⱼ. The surviving weight is one, so the remaining vector equation at order α is A(x)(∂ᵅu(x))=0. Pointwise injectivity and strong induction on |α| give the forward implication. The reverse follows from the same computation using the given lower and same-order vanishing. The empty derivative and d=0 are included.

LocalSmoothJet uses a smooth cutoff equal to one near x and zero near the complement of the chart domain. Multiplying any smooth coordinate function on the open set by this cutoff yields a globally smooth representative of its germ. Local equality gives equality of all successive coordinate derivatives through mathlib's neighborhood-congruence theorem for the Fréchet derivative. This same method yields the open-domain version of the smooth Euclidean metric-jet formula. These open-domain theorems treat functions represented in the customary Lean manner by a function on the whole coordinate space with smoothness required only on U. Values outside U are unrestricted.

## Remaining geometric hypotheses

The row theorem concerns two differentiable systems already represented as u and Au in a neighborhood. It does not identify the actual rows of the eliminated operator E_F, prove they have the stated common kernel, or construct the coefficient matrix from the distinguished submatrix of J_F. It does not prove the rank transfer to a neighborhood of generic map jets. Those facts have to be supplied separately to specialize the theorem to the graph.

## Fixed versions and checks

LocalSmoothJet.lean blob 6c1cad8026ab4d1b08b39377dbc83690d6b3c1ca and Prolongation.lean blob d579c077dbc7c6809b1d2a36dd288de8be0e3ceb. The final pinned single-threaded `lake build GenericRigidity.Jets.Prolongation` completed cleanly (5867 jobs including cached dependencies). All ten explicit public declarations returned only propext, Classical.choice and Quot.sound under independent compiler axiom queries. These are author checks and do not constitute an independent proof review. A scratch elaboration initially confused the cutoff's extended-natural smoothness parameter with ContDiff's extended analytic-order notation; the compact-support theorem takes ⊤ in ℕ∞. A later period of host contention delayed checks, including a version query, but the final build and audit completed.
