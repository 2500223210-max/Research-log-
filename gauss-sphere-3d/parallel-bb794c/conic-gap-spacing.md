# A six-point conic determinant in the curved Farey spacing problem

This is a further spacing rule for the [curved inverse graph](curved-farey-spacing.md). We keep all the hypotheses of that rule except the restriction \(\mu J^3\ll H\). In particular \(J\ll \min(Y,H),\ \mu^2J^2\ll1,\ H^2\mu J^2\ll Z,\ J^2\ll Z\). The lengths and heights are polynomial in the large parameter \(R\). Write
\[
 \xi=J/H,\qquad \tau=\min(1,(H/(\mu J^3))^{1/2}).
\]
If the old curvature restriction holds, apply the earlier proof. Otherwise the following **sufficient** conditions give the same normalized near-pair bound \(O_\varepsilon(R^\varepsilon(Z^{-1}+(HJ)^{-1}))\):
\[
 \frac{J^{15}\mu^4}{H^7}\ll R^{-\delta},\quad
 \frac{J^{10}\mu^3}{H^2Z}\ll R^{-\delta},\quad
 \frac{\mu^2J^3}{H}\ll R^{-\delta},\qquad
 \left(\xi^3+\frac{HJ}{Z}\right)\tau^{-10}\ll R^{-\delta}\xi^2.   \tag{1}
\]
Here a fixed \(\delta>0\) ensures all small constants and integer determinant steps are valid for large \(R\). Ordinary fixed small constants suffice for the local lemma. We do not infer a numerical exponent from a single critical parameter point.

## Separating the short gaps

The previous calculation applies to each fixed short parameter pair whose inverse has \(f(x)=Ax+B/x+O_{C^6}(H\mu^2)\), with derivatives in \(x/H\). Fixed parity classes can be rescaled to an integral grid as in the previous note. Put \(\mu_0=|B|/H^2\), of order at most \(\mu\). Up to a sufficiently large constant, pairs with \(\mu_0\le\max(\mu^2,J^{-2})\) have \(|f'-A|\ll J^{-2}\) by the standing assumption. The original two-point argument handles them. When \(\mu_0J^3\ll H\), the previous curvature proof applies to this dyadic class of pairs with \(\mu_0\) as the size of curvature (and the preceding smallness branch covers \(\mu_0\ll\mu^2\)). Dyadic summation costs \(R^\varepsilon\). It remains to consider \(\mu_0\gg H/J^3\); in particular \(\mu^2/\mu_0\ll R^{-\delta}\).

Sort the matched \(x\)'s of the parameter pair. A match has an integer \(y=f(x)+O(H/Z)\), with at most a bounded number of choices when \(Z\gg H\). For successive gaps of length in \([L,2L]\), \(L\ll J\tau\), the old short-gap proof still bounds the total over parameter pairs by
\[
 O_\varepsilon(R^\varepsilon(HY+H^2Y^2/Z+HY^2/J)).
\]
Indeed for \(\mu_0 LJ\ll1\) use the short-slope count times the disjoint interval bound \(O(H/L)\). For \(\mu_0 LJ\gg1\), each slope has bounded multiplicity by the old curvature argument using \(H^2\mu J^2\ll Z\). Of the terms in its slope count \(YL+Y^2L^2(H/(ZL)+\mu_0)\), the last term is acceptable because \(\mu_0 L^2\ll H/J\). The other terms use \(J\le H,\ J^2\ll Z\). For the remaining gaps the left endpoints form a subset with pairwise spacing \(\gg J\tau\): the gap immediately to the right of each such endpoint already has at least that length. Cover the \(x\) range by \(O(H/J)\) intervals of length \(J\). We claim that each interval contains \(O_\varepsilon(R^\varepsilon)\) of these remaining endpoints, uniformly in the short parameter pair.

## The determinant and the type of its conic

In one interval fix a base point \(x_0\asymp H\), and change real coordinates to
\[
 u=(x-x_0)/J,\qquad v=(y-f(x_0)-f'(x_0)(x-x_0))/V,\qquad
 V=\mu_0 J^2/H.
\]
Thus \(|u|,|v|\ll1\). The graph up to the thickness of a match has the expansion
\[
 v=a_2u^2+a_3u^3+a_4u^4+O(\xi^3+\Delta),\qquad
 \Delta=H^2/(Z\mu_0 J^2)\ll HJ/Z .
\]
Here \(|a_2|\asymp1\), \(a_3/a_2=-(J/x_0)(1+O(\mu^2/\mu_0))\), and \(a_4/a_2=(J/x_0)^2(1+O(\mu^2/\mu_0))\). These follow by differentiating \(B/x\), with uniformly controlled errors in Taylor's theorem. The graph therefore nearly satisfies
\[
 Q_0=v-a_2u^2-(a_3/a_2)uv-
                  (a_4-a_3^2/a_2)v^2/a_2^2=O(\xi^3+\Delta).
\]
The homogeneous quadratic part has discriminant \(\asymp\xi^2>0\), and the ternary homogeneous matrix of the whole affine conic has determinant bounded away from zero. For the former assertion the coefficient of \(v^2\) is \(O(\xi^2\mu^2/\mu_0)\), whereas the mixed coefficient has magnitude \(\asymp\xi\). For the latter, as \(\xi\to0\) the conic tends to \(v-a_2u^2\).

For any six matched integer points, take the determinant of the rows \((1,x,y,x^2,xy,y^2)\). The affine change to \(u,v\) scales its absolute value by \(J^4V^4\). In the normalized determinant use \(Q_0\) for the column \(v\), by column operations of determinant one. Every other entry is bounded. Thus the integer determinant is
\[
 O(J^4V^4(\xi^3+\Delta))
 =O(J^{15}\mu_0^4/H^7+J^{10}\mu_0^3/(H^2Z)) .
\]
It vanishes by (1).

If fewer than five selected endpoints occur we are done. Otherwise take five with normalized separations \(\gg\tau\). Their evaluation matrix in the columns \(1,u,u^2,uv,v^2\) differs by \(O(\xi+\Delta)\) entrywise from the polynomial Vandermonde with columns \(1,u,u^2,a_2u^3,a_2^2u^4\), whose determinant has magnitude \(\gg\tau^{10}\). The last condition of (1) implies \(\xi+\Delta=o(\tau^{10})\), so the matrix is invertible and its inverse entries are \(O(\tau^{-10})\). Normalize the coefficient of \(v\) in their unique conic to one. Its other coefficients differ from those of \(Q_0\) by \(O((\xi^3+\Delta)\tau^{-10})=o(\xi^2)\). In particular this conic is nonsingular and its quadratic part has nonzero discriminant. This second assertion excludes a genuine parabola, for which the integer point estimate below need not hold. The six-point determinant shows that every other selected endpoint lies on this *same* conic.

In original coordinates this curve has an integral equation with coefficients of polynomial size in \(R\), by the five-row minors. A nonsingular integral affine conic with nonzero quadratic discriminant has \(O_\varepsilon(R^\varepsilon)\) integral points in a polynomial box under this coefficient bound. For example choose integral coordinates with the \(y^2\) coefficient nonzero by one of finitely many bounded shears or swaps. Write \(a x^2+bxy+c y^2+d_1x+e y+f_0=0\), \(c\ne0,\ D_0=b^2-4ac\ne0\). Completing squares gives
\[
 (2D_0 x+2be-4cd_1)^2-4D_0(2cy+bx+e)^2
   =(2be-4cd_1)^2-4D_0(e^2-4cf_0).
\]
The right side is nonzero by nonsingularity (a zero yields a pair of lines over the algebraic closure). The change of coordinates is injective. For square discriminant factor into integers; otherwise use integral norm ideals in the quadratic field of \(D_0\), and the uniform positive lower bound for the logarithm of real quadratic fundamental units. Imaginary quadratic units give bounded multiplicity. The number of divisors of the nonzero polynomial-size integer and the range of unit powers together are \(O_\varepsilon(R^\varepsilon)\), as in the [Pell count](all-fixed-angular-frequencies.md). This proves the interval claim, and summing the intervals and parameter pairs proves the local spacing rule.

At the preceding bottleneck \(\rho=95/398,\ s=37/199,\ d=18/199,\ j=25/199\) the old condition \(\mu J^3\ll H\) is exactly tight. The two determinants and the conditioning inequalities in (1) have strict power room there. Global coverage and independent auditing must precede any upgraded numerical exponent.

## A sharper conditioning estimate and the exact hyperbola

Two improvements apply simultaneously. Under the same standing assumptions, (1) can be replaced by
\[
 \frac{J^{15}\mu^5}{H^7},\quad \frac{J^{10}\mu^3}{H^2Z},\quad
 \frac{\mu^2 J^3}{H},\quad \xi,\quad
 \frac{HJ}{Z}\,\tau^{-4}\xi^{-2}\quad \ll R^{-\delta}.          \tag{3}
\]

First write \(v_*(u)\) for the normalized *smooth* graph and \(v_H(u)\) for the similarly normalized graph of \(Ax+B/x\), subtracting that graph's own tangent in its normalization. Then \(v_H=a_Hu^2/(1+(J/x_0)u)\) exactly. With \(r_0=\mu^2/\mu_0\) and any fixed \(k\) needed below, the normalized remainder satisfies
\[
 |D_u^k(v_*-v_H)|\ll_k r_0\,\xi^{\max(k-2,0)}.
\]
For \(k\ge2\) this follows directly by scaling the assumed derivative bounds, and for \(k=0,1\) it follows by Taylor subtraction at zero. The fitted conic of the exact hyperbola vanishes identically. The coefficients of \(u^2,uv,v^2\) in the two fitted conics differ by \(O(r_0),O(r_0\xi),O(r_0\xi^2)\). Upon differentiating \(Q_0(u,v_*(u))\) five times and subtracting the identically zero model, the linear term contributes \(O(r_0\xi^3)\). The fifth derivative of \(uv_*\) is \(O(\xi^2)\) and the fifth derivative of \(v_*^2\) is \(O(\xi)\), with differences from the exact hyperbola smaller by a factor \(r_0\). The coefficients of these terms have sizes \(O(\xi),O(\xi^2)\) respectively. Thus the fifth derivative is \(O(r_0\xi^3)\). By construction the first four Taylor coefficients and the value at zero vanish. The \(C^4\)-norm of the smooth residual is therefore \(O(r_0\xi^3)\). The analytic part of the determinant costs \(O(J^{15}\mu_0^3\mu^2/H^7)\), giving the first improvement in (3).

Second, for the five well-separated nodes apply Newton divided differences of orders 0 through 4 to the rows of the linear system. For columns of the ideal polynomial matrix the new matrix is upper triangular with diagonal \(1,1,1,a_2,a_2^2\); all its entries are bounded uniformly over the nodes. The smooth columns \(uv_*,v_*^2\) differ in \(C^4\) from their respective model polynomials by \(O(\xi)\), so all their divided differences differ by \(O(\xi)\), irrespective of the spacing. The unsmoothed errors in node values are \(O(\Delta)\) and affect the transformed entries by at most \(O(\Delta\tau^{-4})\), by the explicit formula for divided differences. The same argument estimates the residual right-hand side by \(O(r_0\xi^3+\Delta\tau^{-4})\), since its smooth part was bounded in \(C^4\). Under (3) the transformed evaluation matrix is uniformly invertible, and the fitted coefficients differ from \(Q_0\)'s by \(o(\xi^2)\). Its type and nonsingularity follow as above.

On the branch \(\mu J^3>H\), write \(s=\log_R H,\ j=\log_R J,\ z=\log_R Z,\ \gamma=\log_R\mu\) up to bounded scale factors. The new five inequalities have exponent left sides
\[
 15j+5\gamma-7s,\quad 10j+3\gamma-2s-z,\quad
 2\gamma+3j-s,\quad j-s,\quad s+5j+2\gamma-z .
\]
They can be imposed on every active dyad; on the other branch the old rule suffices. In a first exact calculation the boundary in the outer coverage is \(\rho=246/1031\), which would give \(X^{1277/2062+\varepsilon}\). This numerical implication is subject to full monotonicity and independent coverage checks.

## Fitting the second inverse-graph coefficient

The exact centered finite-difference functions are real analytic in the two squared, scaled short variables near zero. Taylor expansion one order further (or coefficient comparison in the real analytic implicit equation for \(f(x)/x\)) gives
\[
 f(x)=Ax+B/x+C/x^3+O_{C^6}(H\mu^3),\qquad |C|\ll H^4\mu^2.
\]
Indeed each homogeneous order \(i\) in the squared short lengths is a constant for the fixed parameter pair times \(x^{-2i}\) in \(f(x)/x\): after the common leading monomial is removed, both inverse-graph coordinates depend only on \(t_i^2/x^2,c_i^2/x^2\), up to the analytic scaling by \(f(x)/x\) on the inverse side. Its leading implicit derivative is nonzero. All expansions hold on a fixed enlarged scale interval. The part without significant \(B\) has already been handled by the short-gap and previous rules.

Take as the *exact* conic reference the near-linear branch of
\[
 x v_0+\kappa v_0^2=B,\qquad v_0=y-Ax,\qquad \kappa=-C/B^2.
\]
For \(x\asymp H\), \(|\kappa B|/x^2\ll\mu^2/\mu_0\ll1\). Taylor's theorem on this branch gives
\(v_0=B/x+C/x^3+O_{C^6}(H\mu^4/\mu_0)\).
Its distance from \(f\), relative to \(H\mu_0\), is therefore
\[
 r_2\ll\mu^3/\mu_0+\mu^4/\mu_0^2 .
\]
This exact conic still has a nonzero gradient in the vertical direction uniformly after normalization: before the change this derivative, divided by \(x\), is \(1+2\kappa v_0/x=1+O(\mu^2/\mu_0)\). After subtracting its value and tangent and setting the linear coefficient of the normalized vertical variable to one, it has exactly the fitted quadratic shape used above, with no constant or linear-in-\(u\) terms. Its normalized \(u^2,uv,v^2\) coefficients have sizes \(O(1),O(\xi),O(\xi^2)\). The estimates on the differences of the fitted coefficients and scaled derivatives obtained in the previous section now hold with \(r_2\) in place of \(r_0\). In particular \(Q_0(u,v_*(u))=O_{C^4}(r_2\xi^3)\). Its type is still checked against the leading hyperbola with the earlier, weaker \(O(\mu^2/\mu_0)\) estimate.

Since \(\mu_0^4 r_2\ll\mu^6\), the first requirement of (3) becomes \(J^{15}\mu^6/H^7\ll R^{-\delta}\). All the other requirements of (3) remain sufficient. The latest numerical threshold from this rule is \(\rho=565/2368,\ (1+\rho)/2=2933/4736\). A strict-margin bound and the endpoint with an arbitrary \(R^\varepsilon\) loss should be distinguished in checking the global inference.
