# Independent ternary check after all ordinary columns of order two are fixed

The question is how much freedom remains in the normal Hessian two-plane of a generic map from a three-source to a five-target when its metric is known at a single point through successively higher orders. Finite jet competitors and actual maps isometric on an open neighborhood are different here.

The agreement of metric orders 2,3,4,5,6 leaves respectively 5,4,4,4,3 dimensions of locally movable planes in the generic real fiber. The certificate globalalt-ternary-fixed-second-jets.md uses the ordinary bilinear metric derivative. Here ternary_fixed_two_frame_rank.py independently uses the equivalent graph strain, a different random graph at each of two primes, and triangular removal of the already fixed metric coefficients of orders 0,1,2. In these fixed lower coordinates the variations are an ordinary one-form v of degrees 4..m+1 and two scalar multipliers b of degrees 3..m. The linear response is the array of partial_i v_j+partial_j v_i minus twice the sum b_a Hess(F^a)_ij in degrees 3..m. One chooses v after the linear change of variables v_i=<delta f,f_i>; its discarded degree-three layer would change the degree-two metric and so must vanish (a homogeneous Killing field of degree three is zero). The normal multipliers have no quadratic term because the individual normal Hessians are fixed. The ordered coefficient matrices with primes 101 and 103 give:

| metric order | rows | columns | witnessed rank | cokernel dimension at the witness |
|---|---:|---:|---:|---:|
| 3 | 60 | 65 | 59 | 1 |
| 4 | 150 | 158 | 149 | 1 |
| 5 | 276 | 284 | 275 | 1 |
| 6 | 444 | 448 | 442 | 2 |
| 7 | 660 | 655 | 649 | 11 |

The same lower-order Taylor coefficients are used at all orders within each prime calculation. To rerun use python ternary_fixed_two_frame_rank.py --prime 101, and repeat with --prime 103. Integer lifts of each witness suffice for real generic minor lower bounds. The cubic leading relation forces at least one missing row at orders 3 through 5. At degree 6 its ten cubic multiples yield at least six top kernel vectors by rank-nullity, so 442 is the real generic upper bound as well. At order 7, similarly, the 15 degree-four multiples give top-kernel dimension at least 3*45+2*36−6*36+15=6; hence 649 is exact. These are conditional cokernels after fixing individual normal forms, not the unrestricted metric defects. The other two calculations (direct ordinary metric at 101, weighted matrix at 1009) and constant-rank proof comparing the actual projected Grassmann fibers are in the two ternary reports.

At order 7 the proof of the first sharp ternary metric relation and complete leading-symbol row recovery also excludes a different plane even for remote ordinary partner jets on its stated generic first-endpoint open. This uses the finite row kernel in the fixed input rather than inferring global uniqueness from zero tangent dimension at a single partner. Applying a common degree-seven metric predicate is not a claim that each of the moving partners below seven prolongs to an exactly isometric map on an open ball.
