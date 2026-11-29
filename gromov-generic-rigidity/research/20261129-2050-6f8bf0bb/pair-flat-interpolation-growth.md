# Generic minimum degree of the translated coordinate pair-flat arrangement is Θ(h^{3/2})

Author result, pending independent review. For each unordered {i,j}⊂[h] impose polynomial vanishing on x_i=a_ij and x_j=a_ji, with the other coordinates free. Parameters are real, with distinct row entries. Let δ(h) denote the minimum possible total degree of a nonzero solution for Zariski-general parameters. The upper bound below applies to every parameter choice. All lower witnesses can be chosen simultaneously on one nonempty Zariski-open parameter set for each finite h.

## Lower bound by parallel classes and deleting a coefficient

For a prime power p take m=p² vertices, indexed by points of the affine plane over F_p. Choose b=p−1 parallel classes of lines and assign distinct real grid labels 1,…,b to the classes. When two points share a line of the class with label u, put a_ij=a_ji=u; set unspecified entries arbitrarily. These instructions do not conflict because a pair determines a unique line. No finite-field arithmetic is used for the polynomial itself; the plane is just an incidence system. Every real grid point in [b]^m belongs to at least one of our pair-flats: otherwise vertices labeled u include at most one point on each of the p lines in class u. All labels would then cover at most bp<p² vertices. A polynomial of degree less than b separately in all m variables is determined by its values on this product grid by repeated univariate interpolation. Thus on this specific parameter choice the pair restrictions are jointly injective on the indicated finite box of polynomials.

Restriction matrices in ordinary monomial bases have real polynomial entries in all the parameters. A full-column minor at the grid witness therefore yields the same injectivity for a nonempty Zariski-open set of parameters, including generic points with all row entries distinct. Repeated entries in the witness are harmless for this lower bound.

For k≥4 let b(k)=max{p−1 : p is a prime power, p²≤k}, and set b(k)=0 below four. The same individual-degree obstruction holds on any k-variable subset: choose p² of its variables and extract a nonzero coefficient in the other variables. This coefficient still satisfies every edge restriction within the chosen p². Impose the indicated minor for each of the finitely many subsets that may occur during deletion; these opens have nonempty intersection in real affine parameter space. In every nonzero solution on k variables there is now some variable with degree at least b(k). Take its highest coefficient. It is a nonzero solution on the other k−1 variables, and its total degree has dropped by at least b(k). Thus

    δ(h) ≥ Σ_{k=4}^h b(k).

One may use any stronger small-k lower bounds to initialize the deletion. Since a power of two is between sqrt(k)/2 and sqrt(k), the displayed elementary formula implies δ(h)≥h^{3/2}/3−O(h). Taking primes asymptotic to sqrt(k) by the prime number theorem would improve the asymptotic lower coefficient to 2/3; the order of growth does not require any prime distribution estimate. For a variant over only prime fields, Bertrand's postulate also gives the elementary order. In fact the same obstruction works on any m≤p² selected points with b real labels, as soon as b≤p+1 and bp<m.

## Matching-order upper bound for arbitrary parameters

Let b=ceil(2 sqrt(h−1)), h≥2. For any S⊂[h], write V_S for the polynomials of individual degrees <b that satisfy all constraints internal to S. Put D_S=dim V_S, D_empty=1. For v∈S, imposing only the constraints in S−v leaves the b D_{S−v} coefficients of an arbitrary polynomial in x_v with coefficients in V_{S−v}. To impose the remaining incident edge uv, evaluate x_u=a_uv and x_v=a_vu. The resulting polynomial is in V_{S−u−v} because all the disjoint constraints are still satisfied. The rank of all incident tests together is at most the sum of these target dimensions, so

    D_S ≥ b D_{S−v} − Σ_{u∈S−v} D_{S−u−v}.

Induct simultaneously on all S and each choice of v to show D_S ≥ (b/2)D_{S−v}. It is true for a singleton; each summand on the right in the recurrence is at most 2D_{S−v}/b by the induction hypothesis. Since 4(|S|−1)≤b², the bound follows. In particular D_[h]>0, so δ(h)≤h(b−1). Combining the two bounds proves the claimed exponent 3/2.

## Four-variable hand check and the lower bound for five

For three vertices with distinct labels in each row, no nonzero affine linear polynomial vanishes on all three pair-flats: each coordinate is free on its complementary edge, so its coefficient is zero. For four variables any possible solution of degree ≤4 has every individual degree ≤2, by extracting its highest coefficient on the other three variables. Use cyclic indices modulo four and specialize a_{i,i+1}=1, a_{i,i−1}=−1, a_{i,i+2}=0. The coefficient of x_i² has degree ≤2 in the next three variables b,c,d and must vanish on their three flats. It is multiaffine by the analogous two-variable bound: a nonzero coefficient on the two remaining variables needs degree at least one. The opposite edge b=d=0 leaves only terms b,d,bc,bd,cd (and the three-variable product has degree three). Substitution of b=1,c=−1 and c=1,d=−1 then yields precisely multiples of

    Q(b,c,d)=b−d+bc+2bd+cd.

Subtracting the four x_i² Q multiples leaves only a multiaffine polynomial. Its monomials must meet both opposite pairs since these two zero-pair restrictions were already satisfied by the subtracted multiples. The nine admissible monomials are the four cyclic adjacent pairs, four cyclic triples, and the full product. The original solution lies in these nine dimensions plus the four cyclic x_i²Q slots. Complexify and split under cyclic shifts, z^4=1. For the orbit columns x_i x_{i+1}, x_i x_{i+1}x_{i+2}, x_i²Q(x_{i+1},x_{i+2},x_{i+3}) sum with weights z^i. Restrict to x_0=1,x_1=−1. The coefficient rows for 1,x_2,x_3 form the matrix

    [ −1       0       −z−1 ]
    [ −z      −1        3z−1]
    [  z³     −z³       z−3 ].

Its determinant is −8 at every fourth root of unity, by direct substitution. The full product, allowed only in the trivial character, contributes only to x_2x_3. Thus all coefficients vanish in every character. This proves generic injectivity through degree four. Conversely in degree five there are 126 input coefficients and six sets of 21 output coefficients. Each of the three pairs of opposite flats meets in one point, forcing one scalar compatibility among their two restrictions. The three compatibilities are independent since they use disjoint pairs of output blocks. Thus there is a kernel, and δ(4)=5. For five generic variables a degree-six solution must have every individual degree at most one: its leading coefficient on the other four needs degree ≥5. Its total degree would then be at most five, which would force all individual degrees to be zero by the same coefficient argument. Hence δ(5)≥7. This paragraph gives no exact five-variable upper certificate.
