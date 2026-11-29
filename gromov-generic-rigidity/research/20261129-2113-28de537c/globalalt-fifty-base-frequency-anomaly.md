# No base-frequency absorption of a logarithmic Euler defect at (4,9)

Assume a proposed remainder has the form −P(y)log y₀+R(y), with P a sum of the known Euler defect covectors, and R homogeneous rational of degree three with possible poles only on y₀=0. Then y·R=0 and L(D)R=L(e₀)P/y₀. At a generic quadratic first end this forces P=0. The argument does not assume R is itself a bending.

**Degree and divisibility.** On y₀=1 write R=(−x·w,w), with w a four-vector polynomial. Denote b_aj=Q_(a,0j), j>0; this 5 by 4 matrix has rank four generically. For degree d of w, the degree-d homogeneous part of L(D)R on this slice is
$$
 b_a\cdot((3-d)w_d-\nabla(x\cdot w_d)).
$$
Indeed the spatial derivatives of w lower the degree, while the two mixed row terms use (3−Euler)w and −∇(x·w). Also Q_(a,00)=0. The right side has degree ≤3. If d>3, contracting the resulting vector equality against x gives (2−2d)x·w_d=0 and hence w_d=0. At d=3 one obtains −∇(x·w₃)=P_sp(0,x) since b is injective. Tangency of P gives x·P_sp(0,x)=0, so both x·w₃ and P_sp(0,x) vanish. The same conclusion holds when w₃ is zero. It follows that all five components of R are homogeneous polynomials, including the zeroth component.

Each defect P is identified with a unique bivector of A. Restriction to the hyperplane at infinity sends its four tangential coefficients to the canonical cubic-covector image of the corresponding bivector on the restricted quadratic space. The restriction A→Sym²R⁴ has rank nine generically: a form divisible by y₀ in A has its four mixed coefficients killed by the rank-four matrix b. Its kernel is exactly the line y₀². The injectivity of the quadratic bivector to tangential cubic map now forces P into the nine-dimensional translation space y₀²∧A. Thus it remains to exclude forcings
$$
 P=y₀²dF-Fd(y₀²),\qquad [L(e₀)P/y₀]_a=y₀\sum_{j=1}^4 b_{aj}\partial_jF,
$$
for F∈A modulo y₀².

**Finite certificate.** The companion globalalt_fifty_base_anomaly_certificate.py uses the identical constrained integer quadrics as globalalt_corank_two_50_certificate.py. It enumerates the 175 coefficients of an arbitrary five-component homogeneous cubic R. Form a 145 by 175 integer matrix O from the 70 coefficients of y·R and the 75 coefficients of L(D)R. Build the nine forcing columns B as in the last display, using a modular pivot for the nine nonconstant basis quadrics of A. The exact mod-101 ranks of O and [O B] are 130 and 139. Over characteristic zero O always has the 45-dimensional quadratic-bivector kernel, hence ambient upper rank 130; the exhibited minors transfer both ranks to the generic characteristic-zero chart. In particular the full nine-column forcing space is independent modulo the image of O. Therefore no nonzero P is absorbed. If P=0, the remaining cubic R is an ordinary Killing field in this cone description. This proves the asserted conclusion conditional on the stated rational-plus-log description of the base contribution; it does not independently classify the whole Fourier module.
