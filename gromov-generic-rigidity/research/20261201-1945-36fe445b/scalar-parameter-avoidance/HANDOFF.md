# Scalar rank avoidance on the open coordinate domain

Frozen source SHA256 a6a81268d6b9b269cc03e0bcfb05f12e7ae65ec7895f2a6d2bc49e766d256b4a. Six public declarations, all compiled and independently loadable from the ordinary project build. For a scalar order-two jet the selected first/second coordinates vanish exactly when it is a constantSlot value jet. The argument uses degree-zero iff zero multiindex and the upper bound two. Counting the whole space of actual parameters gives choose(n+2,n) (six at n=2); the parametrization of the bad incidence uses one free value and n point coordinates (three at n=2). The strict inequality follows from Pascal's identity and positivity of choose(n+1,2).

The background is only required smooth on the specified open domain. The parameter for a bad jet of value t at x is uniquely badChart f (t,x), obtained by inverse translation after subtracting the actual background jet. The two directions of badParameters_eq_image apply the affine jet formula on that open set. The domain ℝ×U of the image can be noncompact or empty, and its finite-dimensional ambient space has dimension n+1. The inverse parameter is smooth there because the smooth-on-open background has smooth jet section there. Applying the coordinator's differentiable-image finite-dimension bound yields a dense set of parameters each good at **every** point of U. Jets.jetAt uses genuine iterated coordinate Fréchet derivatives; its selected indices include the pure second derivatives as well as the mixed ones. The conclusion concerns density in the full ordinary coefficient parameter space; gluing compact perturbations into a strong Whitney mapping space is a further step.

Pinned Lean 4.36.0 from lean/:

    lake build GenericRigidity.Jets.ScalarParameterAvoidance
    lake env lean -j1 ../research/20261201-1945-36fe445b/scalar-parameter-avoidance/Audit.lean

Build passed 5827 jobs, no warnings; all six declarations use propext, Classical.choice, Quot.sound. No proof placeholders. Development corrections were an explicit degree-zero lemma argument, a direct natural-number positivity inequality, and unfolding the smooth classifier under function composition.
