# Ordinary scalar-jet spans give actual motions

Root owns Local/OrdinaryRigidity.lean. Dependencies: this session's compiled
OrdinaryToWord, FromJets and Charts interfaces; primary ordinary jets from
3d1c9bc24f120f00d380fc9cc2269d733cef6851, whose original Basic/Taylor/SmoothJet
sources are unchanged. The alternative representation is not silently
identified with these coordinates; its equivalence is separately proved.

Fix an order D >= 3, a continuous linear source-coordinate equivalence to
Fin n -> R and a continuous linear target-coordinate equivalence to Fin q -> R.
On an open smooth coordinate domain, assume each scalar component D-jet of g
belongs to the span of the ordinary jets of 1 and the components of f.
The first theorem combines actual scalar-to-vector and tensor-reindexing
proofs with the already constructed frame to yield a local Euclidean motion
from metric equality and first/second derivative rank at the center.

The chart theorem takes the shared pullbackMetric equality of bundled smooth
maps and an actual smooth partial chart. The global theorem takes the same
ordinary scalar-jet span condition on neighborhoods of a dense set and full
derivative rank everywhere in a chosen smooth chart cover. It returns one
global Q,b on any PreconnectedSpace source. Neither theorem asserts that
these jet-span hypotheses follow generically; that is the upstream prolonged
kernel/symbol/avoidance obligation.
