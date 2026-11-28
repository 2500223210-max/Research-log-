# An odd cubic test for the remaining analytic six-point obstruction

The [p-adic auxiliary-curve proof](padic-curve-spacing.md) leaves the analytic part of an ordinary six-point determinant exactly critical at \(\rho=73/306\). Here is a different six-column test, including its present numerical obstruction. It has not improved the uniform exponent.

Use \(x\asymp H\) and the graph \(y=f(x)\) of the preceding notes. Put \(\xi=L/H,\ S=y/x-A,\ v=x^{-2}\). The six integral columns \(x^3,x^2y,xy^2,y^3,x,y\), after dividing each row by \(x^3\) and real column operations, become \(1,S,S^2,S^3,v,Sv\). The inverse-graph expansion gives \(S=Bv+Cv^2+\cdots\). On the curvature branch \(\mu_0=|B|/H^2\gg\mu^2\), put \(r_0=\mu^2/\mu_0\). On a fixed positive \(x/H\) interval this permits analytic inversion. More precisely, in \(V=H^2/x^2\) the forward normalized relation \(S/\mu_0\) has linear coefficient of modulus one and \(k\)-th coefficient \(O(C_1^k \mu^k/\mu_0)\) for \(k\ge2\). On a disk of radius \(c/r_0\) the nonlinear derivative is bounded by a constant less than \(1/2\), choosing an absolute small \(c\), since \(r_0\ge\mu\) up to fixed constants. The inverse exists on a disk of comparable radius by Rouché's theorem. Cauchy's inequalities give \(O_k(r_0^{k-1})\) for its \(k\)-th derivatives in the normalized coordinate. A fixed shift in the center of the disk does not change these estimates.

Along the exact graph \(S\) varies on scale \(\mu_0\xi\). Separating its first four powers from the last two columns, or expanding about the left endpoint and using distinct exponents in the determinant, gives the smooth six-point bound
\[
  \ll H^{14}(\mu_0\xi)^{15}\mu_0^{-8}r_0^6
   \ll H^{14}\xi^{15}\mu^{13}.
\]
For details, take \(w=(S-S_0)/(\mu_0\xi)\); the four powers and the factor \(S\) in the final column contribute a factor \((\mu_0\xi)^7\). Remove the degree-three Taylor polynomials from both normalized \(V(w)\) and \(w V(w)\). Their fourth-order leading coefficients have sizes \(r_0^3\xi^4,\ r_0^2\xi^3\), and both leading powers are \(w^4\). Their alternating product first involves powers \(w^4,w^5\) and has size \(O(r_0^6\xi^8)\). This explains all fifteen powers of \(\xi\).

For actual matches the measured \(S\) has error \(O(1/Z)\), giving arbitrary \(O((\mu_0 Z)^{-1})\) errors in the normalized \(V(w)\) relation. The two remaining columns consequently have alternating product bounded by
\[
 O(r_0^6\xi^8+(\mu_0Z)^{-1}r_0^2\xi^3+(\mu_0Z)^{-2}).
\]
Restoring scale gives, in addition to the smooth term, errors bounded by
\[
 H^4\mu^8 L^{10}/Z + H^7\mu^5 L^7/Z^2 .
\]
The smooth part improves the usual conic by a factor \(H^6\mu^7\) at the preceding worst point. But fitting arbitrary matching errors in this cubic costs an extra \(H^6\mu^5\) in the linear noise term. Even after division by \(p^{15}\) in a nonsingular residue class, the required \(K\) in \(L=JK\) would violate \(L\ll H\) at the same critical parameters. No numerical improvement follows from this estimate.

The zero locus of the test has one useful arithmetic feature if one can lower its noise. Its equation is \(F_3(x,y)+F_1(x,y)=0\) with binary homogeneous pieces of degrees three and one. If their resultant is nonzero and \((x,y)=g(x_0,y_0)\) with primitive \((x_0,y_0)\), then \(g^2 F_3(x_0,y_0)=-F_1(x_0,y_0)\). The common divisor of \(F_3(x_0,y_0)\) and \(F_1(x_0,y_0)\) divides the resultant (use the two homogeneous elimination identities evaluated at coprime coordinates). The primitive pairs thus satisfy a binary cubic with right side running through divisors of a bounded-height integer. Any application still has to distinguish singular leading binary cubics, where a Thue estimate for nonzero discriminant is inapplicable. This observation does not remove the displayed noise terms.
