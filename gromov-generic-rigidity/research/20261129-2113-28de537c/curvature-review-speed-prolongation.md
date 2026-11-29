# Audit of the finite-type speed witness

Reviewed jacobian-speed-prolongation.md at c83ca8349715e02b9ecc5887a1960adceb8fc201. With the universal measured-row identity from directional-speeds.md as input, the finite-contact estimate is valid for arbitrary comparison endpoints.

* Any unchosen edge may be relabeled 12 before building the witness. The unique relation on the columns of the full clique list is nonzero in column 12. Deleting that column leaves an invertible square matrix, so every r of the surviving columns are independent. The r chosen rows span no unlisted clique because the full list has this property, and no omitted listed row because all listed rows are independent.
* In the scalar D-jet the equations on the diagonal remove exactly every term having a repeated variable in ordinary centered coordinates. At D≥n the resulting polynomial is fully multiaffine. The coordinate transformation respects all powers of the maximal ideal because its Jacobian at the center is invertible. The b-variables are eliminated modulo the same ideal by an invertible minor and multiplication by units.
* For any surviving residual P, the vanishing (D−2)-jet at 1 leaves only its top two centered degrees since D≥n. Near 0 divide by the unit product of y_i−1. The first derivatives at 0 of the resulting rational expression isolate each b_i in turn; its value then isolates a. These value and derivative tests use the absence of degree-zero and degree-one uncentered monomials in P.
* The scalar jet operator uses coefficients through D derivatives of f. Full projected second frame gives independence of 1,f even on 2-jets. Hence a homogeneous kernel element of order D is zero, and the constant principal part then has zero symbol prolongations at every higher order by contraction. Subtracting the fixed affine combination determined at order D gives the entire jet componentwise. Differentiating the quadratic norm identity twice needs only D≥4, because Cf−a lies in the (D−1)-st maximal ideal power. All tests are on the first endpoint.

## A diagonal degree operator when q=p−1

Here π is invertible: the axes, all but one pair, and the total direction recover every metric component. Write ambient parameters as x,y,z_1,…,z_m with m=n−2. At the all-ones center use horizontal coordinates and the following normal functions:

    y z_i,      x y z_i,      x z_i z_j    (i<j for the last family).

There are 2m+binom(m,2)=binom(n,2)−1 normal functions. Their Hessians are independent: read in succession the z_i z_j mixed slots, then x z_i, then y z_i. Write Z for the total Euler operator in z. Along with the n pure second derivatives the following mixed second-order operator annihilates all these functions:

    T = Σ_i x z_i ∂_(x i) − x y ∂_(xy) − 2 Σ_(i<j) z_i z_j ∂_(ij).

Together these give n+1 independent Hessian tests at the center since the xy slot of T is nonzero. On multiaffine polynomials T equals (x∂_x)(Z−y∂_y)−Z(Z−1). Its eigenvalue on x^a y^b z^S is a(j−b)−j(j−1), j=|S|. For a=0 it vanishes just when j=0 or 1. For a=1,b=0 it vanishes at j=0 or 2, and for a=b=1 precisely at j=1. The eigenspace at zero is therefore exactly the claimed span together with the constant and horizontal functions. For D=max(n,4) the residual T U has no terms of degree less than two in uncentered coordinates; the two-center argument above applies. This witness works directly in ordinary coordinates, with no generic parameters or edge selection.
