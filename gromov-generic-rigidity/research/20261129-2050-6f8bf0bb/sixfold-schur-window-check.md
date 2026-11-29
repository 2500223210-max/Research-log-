# Exact sixfold enlarged-minor windows at orders 32 and 33

Use n=6,q=20 and d(h)=binom(h+5,5) for h≥0, zero otherwise. At final degree K and window start s the full-motion count is binom(s+5,6)−6d(s)+210+Σ_{j=s}^K E(j−s,j−6). Define P_b(z)=Σ_{i=0}^{min(b,6)} (−1)^i binom(6,i)binom(6+b−i,b−i) z^i, with P_{−1}=0. For E(b,h) sum over k=0 through max(0,b−1), taking the coefficient of z^{h−6b−5k} in (P_b P_k−P_{b+1}P_{k−1})/(1−z)^6. This is Jacobi–Trudi applied to nonstar-all-fixed-tail-hilbert-series.md. h≤27 and 6b+5k≤h imply b+k<6 in every nonzero term here, so the formula is exact for the specified multipliers. It gives a lower bound for the full metric defect.

|K|width 1|2|3|4|5|maximum for s≥3|maximum for 2(s−1)>K and s≥3|
|---|---:|---:|---:|---:|---:|---|---|
|32|−120477|−54558|−38395|−70693|−113988|−98 at s=3|−38395 at s=30|
|33|−49385|21203|36330|−6643|−67137|36330 at s=31|36330 at s=31|

For K=32,s=3 all multipliers vanish since h=j−6<6(j−3) for j≥3. The −98 is entirely the low-jet term. The old width-three −4118 was an upper bound on a star method's possible count, not attained ranks to which an improvement could be added. The order-33 real paired-leaf bound at s=31 permits the motion loss binom(14,2)=91, leaving 36239. The exact calculation excludes 32 only as an output of this particular counting method; it does not exclude metric relations or separation there. The independent 0026 analytic constructions through order 29 run in the other direction.
