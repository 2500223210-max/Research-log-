# Mixed targets N−1 and N: what high jets eliminate

Let n≥4, N=n(n+1)/2, and f a sufficiently general reference immersion into R^{N−1}. For an isometric G into R^N, write E_i=ker B_i, k=dim(E_f∩E_G), A=B_G*B_G−B_f*B_f and r=rank A. On any open set where k>0 is constant and A is nonzero, one necessarily has k=n, r=1. On this locus E_G⊂E_f, both first normal ranks are full, and

    A=σ⊗σ,  σ=±α⊗α

with a smooth local covector α. This assertion does not constrain patches with E_f∩E_G=0.

Use the count of note 11 with normal ranks b₁=N−1−n, b₂=N−n and variable counts (N−1)+N+N−k. The number of independent leading rows is b₁+b₂+n+r_H, where r_H is the restriction rank of W=im A to a general hyperplane H. The leading coefficient of the dimension estimate remains N+n−k−r_H. Strict exclusion relative to the N−1 component reference now requires k+r_H>n+1. Orthogonality of the two opposite definite quotient kernels gives r≥2n+1−2k.

For k≥n+1 and r>0 the exclusion is immediate, and for k=n only r=1 survives. For 1≤k<n and r<n we have r_H=r and r≥2(n−k)+1≥n−k+2. For r=n use r_H≥n−1 as in note 11, observing that r≥2n+1−2k forces k≥3 when n≥4. For r>n we have r_H≥n, which suffices for k≥2. The sole delicate case is k=1, where r≥2n−1. For r>2n use r_H≥r−n and for r=2n equality at n would imply W=Sym²T*, impossible since k>0. For r=2n−1, equality r_H=n would give dim(W∩ξT*)=n−1 for generic ξ. Thus the space of contractions {Dξ:D∈ann W} would have dimension at most one for generic ξ, hence for every ξ by polynomial identities. Any space of symmetric matrices with this property has dimension at most one. In fact, if one member D has rank at least two, each other E factors through D (test vectors in ker D by adding them to two vectors with independent D-images), and the resulting linear map preserves each individual line in im D, hence is scalar. If all members have rank at most one, two independent symmetric rank-one forms have sum of rank two. But dim ann W=N−(2n−1)≥3 when n≥4. This contradiction completes the strict estimates.

The exceptional rank-one case forces dim E_f=n+1 and dim E_G=n by the same quotient-kernel rank inequality. The inclusion E_G⊂E_f and the remaining one-dimensional quotient give positive sign to A. The Euclidean Gauss equation makes A totally symmetric in four tangent slots. Its expression as the square of a quadratic form σ then forces all 2×2 minors of σ to vanish. On a nonzero constant-rank patch take a smooth square root and a further signed rank-one factor.

## A differential consequence on a noncharacteristic patch

Suppose additionally B_f(Sym²H)=ν_f for H=ker α on a rank-one patch. There is a canonical ambient linear isometric injection Φ along f and a local unit vector η perpendicular to its image such that dG=Φ df and B_G=Φ B_f+η σ. This follows by the Gram isometry on (B_f,σ), which is onto because A is nonzero on E_f. The old normal connection difference is a skew one-form Ω on ν_f; write β_i for its mixed-connection part toward η. The old-normal components of Codazzi give, up to the sign convention for β,

    Ω_i B_jk−Ω_j B_ik = σ_jk β_i^sharp−σ_ik β_j^sharp.

On i,j,k∈H the right side is zero. The five-slot symmetry argument in note 11, restricted to H and using the full span of B(H,H), yields Ω_i=0 for i∈H. Taking i transverse and j,k∈H yields Ω_i B_jk=0, whence Ω_i=0 also for the transverse direction. Taking i∈H and j=k transverse then gives β_i=0. Differentiating Φ on old tangent and normal vectors shows d_XΦ=0 for every X∈H. Thus wherever these hypotheses hold, dΦ in source directions has rank at most one. This proves the differential fact used for the cup-product argument without requiring a pre-existing ambient J on that patch.

For example, if k=n, r=1 and the displayed span condition hold everywhere on a translational torus example, Φ is globally canonical (its action on old normals is independent of the sign choices). Note 13 then rules out a closed G for two independent period classes. The span condition concerns the actual α of G; for an arbitrary competing realization it cannot simply be assumed. The joint-kernel-zero alternative also survives all these estimates.
