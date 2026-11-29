# Curve-shaped critical sets and a finite regularity bound for two real modes

Use the ordinary Gauss seeds for (n,r)=(5,3) and (6,5), and the local two-mode theorem in two-real-mode-continuation-six-five.md. The topology in both statements is strong Whitney C². For (5,3) the local theorem gives a fixed-domain open dense class of smooth first endpoints rigid against every smooth partner. For (6,5) both endpoints may in fact have locally Lipschitz fifth derivatives. The neighborhood uses only their first endpoint's two-jet. The genuinely C² split-coefficient endpoint remains open.

## Codimension four and a curved tube

For (5,3) the dimension p of quadrics is 15 and m=12. One low-rank line has incidence codimension at least m−(2n−2)=4. Two lines cost at least 8, a rank-one line costs at least 8, and a projective tangent excess at one regular line costs an additional 5: in the quotient by the given line a 2-plane must meet a specified 8-plane in dimension 14. Thus a dense class of smooth references encounters only the smooth simple single-line stratum, transversely along a closed embedded one-manifold. The frontier at first-rank drops has codimension ≥5, possibly *equal* to 5; we give the additional argument below to avoid any reliance on its absence.

At a corank-one first derivative the conormal dimension in the target is 4 instead of 3. For regular jets approaching this point the limiting regular normal spaces are 3-planes in this 4-space. Their projected Hessian forms lie in the span of the four Hessian forms on the actual conormal space. Hence any such limit with a low-rank line either has a low-rank line in this 4-plane span, or suffers loss of injectivity on the limiting three normal directions. The latter implies dependence of the four forms. At a fixed rank-four derivative the four Hessian forms are free second-jet data. Rank loss there costs 15−4+1=12. The four-plane incidence costs at least (15−4)−8=3 in addition to the first-derivative rank drop cost 4. Thus the full frontier there has codimension at least 7. Larger first-rank drops cost ≥10 on their own. The analogous joint frame failure frontier is excluded by the same independence test. These estimates ensure that the defect curves of a transverse reference really are closed away from its first-order critical set. Require the regular seed at the fixed marked point away from these curves.

Take a tubular neighborhood of the closed curve with a smooth positive variable radius, and a locally finite atlas with a smaller covering by relatively compact product boxes of coordinates (s,y), one longitudinal and four normal coordinates. Choose a transverse covector η·dy in each box suitable for the two-real-mode crossing or the nonsplit weighted crossing at its reference center (in the nonsplit case avoid the real two-plane of complex factors). Shrink boxes so that these criteria hold uniformly for all wall covectors sufficiently close to η·dy and first two-jets close to the reference ones. In the split case the finite-rank tests and the two real simple roots are open also under changes of transverse and tangential coordinate vectors; adapted coordinate patches for nearby conormals may be chosen smoothly. Choose the global tube radius small enough that in each of the locally finite compact boxes meeting its closure the tube lies in |y|≤δ, with δ as small relative to box margins and conormal tolerances as required below. Such a positive smooth minorant exists by local finiteness, using the disk normal coordinates and shrinking radii also for chart overlap distortion. Impose avoidance of the closed bad jet sets outside a still smaller tube. This is strong C² open on the closed exterior and can be imposed simultaneously with the box tolerances, seed and first-rank transversality. Tube closures in the chosen boxes are kept in the immersion locus, including after perturbation.

The exterior of the closed smaller tube is connected: a connected manifold minus a closed curve of codimension four is path connected by path transversality, and paths can be pushed radially out of a slightly larger disk bundle using its normal coordinates. The same applies after avoiding the first-rank singular strata of codimension ≥4 by relative path transversality in that open exterior. The full-complex-symbol theorem now gives germ equality outside the closed smaller tube after calibration; continuity handles exterior critical points. These assertions include noncompact curves via a variable-radius disk bundle and local finiteness on compact paths.

Fix any putative nonequality point inside the tube, and choose a box from the smaller covering so its s-coordinate s₀ has an unused box margin L on each side. Bound |η·y|≤δ on the smaller tube (rescale η). In the closed cylinder |s−s₀|≤L choose normal boundary outside the smaller tube, still in the larger box. The complement of the germ-equality locus is relatively closed and avoids the normal boundary. Minimize over this compact complement the function

    φ(s,y)=η·y+(3δ/L²)(s−s₀)².

The longitudinal ends have φ≥2δ, whereas the marked nonequality point has φ≤δ. Hence a minimum occurs in the interior of the cylinder, with an actual open side of equality there in all five dimensions. The differential of φ differs from η·dy by at most 6δ/L in these coordinates. The initial radius choice makes it an allowed conormal throughout the box. The calibrated midpoint agrees with the first endpoint through order two at the minimizing point and the appropriate crossing theorem contradicts minimality. This works independently in each smaller covering box with its own L,δ and η. It neither assumes equality of transverse jets from equality only on a slice, nor requires a global nonvanishing normal vector field on the curve.

## Five Lipschitz derivatives in the isolated-defect case

For (6,5) it suffices to show that the fourth prolongation symbol has only the two pure modes on a generic split incidence. A prime-field rank witness is given below. The projective incidence of full rank-two lines and planes through them is complex irreducible: it fibers in Grassmannians over the orbit of one rank-two quadric. Thus any nonzero minor on it cuts its exceptional set by at least one additional codimension. The witness lifts to ordinary integral coefficient quadrics by absence of denominators outside the indicated prime (equivalently lift the annihilator basis using an invertible pivot of the normal array). Both rational pure tensors persist in the kernel when the distinguished normal is ds⊙dt. The exception has total codimension ≥7 and is avoided by a dense choice of smooth six-dimensional references. Its nongeneric complex points also bound the real ones, including in the split real orbit.

At a remaining split point the dimension-two fourth symbol consists of the two independent pure modes. Its first prolongation still consists precisely of these modes: decomposing in the independent output rows forces each fifth-order scalar symmetric tensor to have all one-index contractions on the single line generated by one fourth power. It is therefore proportional to the corresponding fifth power (use a basis beginning with that linear form). This gives k=4 in the two-mode theorem. In the nonsplit balls the weighted first-order argument already suffices with C² endpoints.

For local C^{5,1} first and second endpoints the graph change of coordinates is C^{5,1}, its Hessian projections are C^{3,1}, and v is C^{4,1}. In graph coordinates the original equation has no lower-order term. In coordinates straightening a smooth source wall there may be a zeroth-order term; the Christoffel coefficients of the graph reparametrization are C^{3,1} too. Thus all four prolongations are valid a.e. by the Sobolev product rule. The highest unreduced coefficients use at most four derivatives of the projections and of these lower-order coefficients, all locally bounded. The reduced highest coefficient C is algebraic in the original symbol and the chosen readout, hence locally Lipschitz, with separated real eigenvalues. The resulting symmetrizer is locally Lipschitz, the remainders bounded, and the reduced state through fourth derivatives is locally Lipschitz. Fubini and the two-dimensional energy argument apply on almost every (Y,T) plane, followed by continuity of the displacement. The seed, contact-ball alignment and strong neighborhoods from the six-dimensional note are apply as before. Taking the union of neighborhoods of dense smooth generic references gives strong C² openness and density also relative to the C^{5,1}_loc class (smooth approximation in the C² topology). This establishes no uniqueness for arbitrary C² comparators.

~~~python
from itertools import combinations_with_replacement as cr
import numpy as np
def words(n,k):return list(cr(range(n),k))
def kernel(M):
 A=M.copy()%101; m,n=A.shape; R=[];i=0
 for j in range(n):
  if i==m:break
  rr=np.flatnonzero(A[i:,j])
  if not len(rr):continue
  k=i+rr[0];A[[i,k]]=A[[k,i]];A[i]=A[i]*pow(int(A[i,j]),-1,101)%101
  col=A[:,j].copy();col[i]=0;A=(A-col[:,None]*A[i])%101;R.append(j);i+=1
 F=[x for x in range(n) if x not in R];K=np.zeros((len(F),n),dtype=int)
 K[:,F]=np.eye(len(F),dtype=int);K[:,R]=-A[:i,F].T%101
 return K
def run(n,r,j):
 P=words(n,2);h=np.random.default_rng(1).integers(0,101,(r,len(P)));h[0]=0;h[0,P.index((0,1))]=1
 I=kernel(h); D=words(n,j); idx={x:i for i,x in enumerate(D)}
 E=words(n,j-1);A=np.zeros((len(E)*len(I),n*len(D)),dtype=int)
 for m,x in enumerate(E):
  rows=slice(m*len(I),(m+1)*len(I))
  for l,(a,b) in enumerate(P):
   for s,t in [(a,b),(b,a)]: A[rows,s*len(D)+idx[tuple(sorted((*x,t)))]]+=I[:,l]
 print(n,r,j,A.shape,len(kernel(A)),flush=True)
for n,r in [(5,3),(6,5)]:
 for j in [3,4]:run(n,r,j)
~~~

The seed is 1 with NumPy default_rng. Rows and columns use symmetric jet entries themselves, so mixed terms occur twice with exchanged indices, and a diagonal contributes twice as well. For (5,3) the reported kernel sizes in orders three and four are 5,2; for (6,5) they are 12,2. Only the last size enters the finite-regularity claim.
