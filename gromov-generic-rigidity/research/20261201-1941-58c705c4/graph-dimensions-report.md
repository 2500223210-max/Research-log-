# Graph index dimensions

The actual source, vertical and combined coordinate labels have cardinalities n, N−n, and N at N=n(n+1)/2−1. The choice of enumerations is immaterial to the proved row-kernel statements. The symmetric row equivalence uses the proved cardinality of the independent entries. The canonical pivot/diagonal/AB ordering remains separately available from GraphPencilKernel. At n=2 the definitional indices use k=0, N=2 and r=0.

The nine declarations are `graph_index_cards`, `modelSourceEquiv`, `modelVerticalEquiv`, `modelTargetEquiv`, `modelFormEquiv`, `exists_model_dimensions`, `model_order_eq`, `model_form_card`, `model_target_predecessor`.

The first target-build attempt imported all of GraphPencilKernel. It started at 14:03:28 UTC, generated a 2 MB Lake setup at 14:05:43, and produced no subsequent compilation result by 14:08:43. The process was interrupted (exit 130) to release the shared compiler slot. This attempt is not counted as a proof check. The module was reworked to depend on GraphDerivatives, Local/PencilPolynomial and the Sym2 cardinality library.

The lighter source is frozen for a dedicated remote pinned CI build at the root’s request. No local or remote pass is claimed for this draft by its author. Nine public declarations are listed for the common audit.

Remote pinned run 46667283926 at a5f86f9dd03158648322aca2170d1feb356fc7ef rejected the first lightweight proof at line 25. Its omega counterexample retained a nonlinear triangular count. The replacement keeps n until both n−2=k and n=k+2 are available, separates the three cardinalities, and rewrites each triangular count explicitly as k.choose 2+3*k+3 before invoking omega. The replacement awaits the next remote check.
