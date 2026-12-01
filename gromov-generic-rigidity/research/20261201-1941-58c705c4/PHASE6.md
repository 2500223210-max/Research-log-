# Stage6 — actual nonzero local rigidity polynomial checked

Fixed checked source: **3eb7482a992858fa196f577f67260d19008e0421**, tree0ede7d363f166af2e89fc906ec2303366e49c328. This stage adds14 modules and90 public source declarations to57 owned modules /631 public source declarations. The actual ordinary project entry completed pinned `lake build`6476 jobs. Its transitive project audit passed2058 declarations in123 modules using only propext, Classical.choice, Quot.sound or no axioms. Full exact inputs and machine/semantic scope are in checks6/manifest.json.

## Proved mathematical endpoint

`Local.exists_maximalTarget_localMotionPolynomial` constructs, for every n≥2 and N=n(n+1)/2−1, a finite order s and a genuine nonzero polynomial R in the ordinary s-jet of maps to R^N. For globally smooth maps f and g on the same manifold M, evaluated in a chart whose inverse is smooth, equality of their standard pullback metrics and R(j^s f)≠0 at x give one linear isometry equivalence Q and translation b agreeing with g as a germ near x. The reference map's local scalar-jet condition is derived, not assumed. The competitor has no genericity, proximity or immersion hypothesis.

The three polynomial factors come respectively from the actual normalized normal-Hessian pencil, the prolonged scalar elimination kernel, and a surviving highest-order partial of a genuine universal metric-jet relation. Their nonzero model witnesses need not coincide: lifting to a common finite jet order and multiplication in a polynomial domain gives a nonzero product. The selected determinant gives the actual derivative spanning frame. Continuous evaluation makes a nonzero neighborhood, so the eliminated scalar equation vanishes on an open set before differentiating it to the required finite order. The complete model kernel and its surviving minor yield actual component-jet spans; the existing ordinary-jet motion theorem then produces the stated germ. All source dimensions including n=2 are included.

## Failure history and verification limits

CI1 failed in graph-cardinality normalization and derivative-frame unfolding/API/coercion steps. CI2 compiled the finite scalar polynomial endpoint but failed solely because tactic apply reordered two proof obligations in the final chart caller. CI3 used an explicit inclusion proof and explicit jet-span function and compiled all modules. Raw logs for all attempts are retained; no failed attempt is counted as a pass.

The CI3 workflow later failed while installing Ubuntu blueprint dependencies, exit100, after proof build and axiom audit passed. Blueprint generation/link checking were skipped. No new blueprint completion mark was added. This is a documentation-tool download failure, not a Lean proof failure. The previously successful dependency CI remains separately recorded.

## Full target observed separately; work continues

The independent full target `GenericRigidity.genericMetricRigidity` at externaldc246270d876ee35706cf3fa43d4a02ad2c0ceb0 also passed its actual pinned6512-job entry build and2461-declaration/153-module transitive audit. Its whole workflow likewise failed at the Ubuntu documentation-tool download. Four fixed-source internal reviews checked the local proof, closed fibers, strong Whitney perturbation/gluing and all-target-dimension reduction against the original statement. The statement permits noncompact and empty preconnected sources and arbitrary comparison maps. These proofs belong to their published owners and are not attributed to this session.

A same-tree merge was attempted and withdrawn because two owners published distinct HessianPencil implementations at one path. Both originals are preserved; details are in stage7-integration-conflict.json. Our two complementary phase7 adapters are still being compiled against the unchanged f4f8aee dependencies. This checkpoint does not end the requested work.
