# Source-open polynomial evaluation on smooth map jets

In Jets.LocalPolynomialEvaluation, given P : MvPolynomial (JetVariable n q s) ℝ, hU : IsOpen U and hF : ContDiffOn ℝ ∞ F U, export contDiffOn_eval_jetAt P hU hF : ContDiffOn ℝ ∞ (fun y => eval (Function.uncurry (jetAt s F y)) P) U and isOpen_inter_nonzero_eval_jetAt P hU hF : IsOpen (U ∩ {y | eval (Function.uncurry (jetAt s F y)) P ≠ 0}). Finally exists_open_nonzero_eval_jetAt P hU hF hx hP returns ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∀ y ∈ V, eval (Function.uncurry (jetAt s F y)) P ≠ 0. The map may be nonsmooth outside U.
