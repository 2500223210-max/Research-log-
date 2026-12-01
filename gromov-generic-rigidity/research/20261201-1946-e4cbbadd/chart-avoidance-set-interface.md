# Chart avoidance set — proposed interface v1

Root owns `GenericRigidity/Exceptional/ChartAvoidanceSet.lean`. Fixed inputs are
the stage3 `PolynomialBadSet` and `AvoidanceOpenness` declarations, and the
additive `ChartBadSet` / `JetTower` interfaces recorded in this session. No shared
topology or coordinator-owned module is changed.

`criticalChainBadFiber r m` is the finite union of the actual closed critical
fibers for consecutive polynomials `r j`, `r (j+1)`, with `j : Fin m`.
It is a closed subset of the ordinary order `s+1` jet coordinate space.

`criticalChainAvoidanceSet A B c r m` consists exactly of the smooth maps whose
actual order `s+1` jets, in the fixed continuous linear coordinates `A`, `B` and
charts `(c i).chart`, avoid that finite union on every compact carrier `(c i).carrier`.
For a locally finite family `c`, this set is open in `strongTopologyAtOrder ... (s+1)`
and in the existing strong smooth topology. The order is uniform across the
family. Chain lengths may vary; each fiber is still a finite union.

For open portions `U i ⊆ (c i).carrier` covering the source, if every chain ends
at a nonzero constant, membership in this avoidance set implies that the union
of the initial-polynomial nonzero loci in `U i` is open and dense in the source.
This does not assert density of the avoidance set in the mapping space.

The new module is initially **uncompiled**. Exact declarations will only enter
the checked bundle and axiom manifest after the pinned compiler succeeds.
