# Third jets inside hypersurfaces with moving relative nullity

Suppose n≥3, p=n(n+1)/2, q=p−1, and f is an immersion with full second frame. If f factors through any immersed Euclidean hypersurface of shape rank two throughout a neighborhood, its ordinary third jet belongs to a semialgebraic locus of codimension at least
[
 inom n3-n+3>0.
]
This is true of every such hypersurface before imposing any bending condition. It precludes an open family of flexible third jets produced by this mechanism, even when the relative nullity planes move. The bound is sharp for containment in an unrestricted rank-two hypersurface.

**Necessary identity.** Use Euclidean tangent-normal graph coordinates for the containing hypersurface, writing its normal height as φ(w), with dφ(0)=0. Constant rank two means Hess φ has rank two near the point; the positive factor converting graph Hessian to its scalar second fundamental form does not change rank. Write A=Hess φ(0), K₀=ker A. Differentiating the zero Schur complement of an invertible rank-two minor gives
[
 D³φ(K₀,K₀,cdot)=0.
]
Equivalently its cubic is a sum of terms containing at least two covectors from ann K₀. A moving nullity distribution can give a nonzero term with just one nullity argument, so one cannot replace this with a binary cubic assertion.

Let ν be the chosen fixed normal at the marked point, w the tangent projection of f, h=Hess(ν·f)=A(dw,dw), and K=ker h. The image of dw in the two-dimensional nondegenerate quotient by K₀ must span it when h has rank two. Consequently dw(K)⊂K₀. This inclusion also holds if h has rank one: then that image is a single nonisotropic line. Rank zero is excluded by the full second frame. Applying the cubic chain rule to ν·f=φ(w) gives
[
 C_ν=D³φ(dw,dw,dw)+operatorname{sym}A(dw,d²w),qquad C_ν|_{K^3}=0 .
]
Thus the extra normal degrees of freedom produced by a moving tangent plane do not affect three common nullity arguments. In source coordinates with tangential Hessian zero this is the ordinary cubic test as written. Under changes of source coordinates the corresponding correction on K³ also vanishes since h(K,·)=0.

**Incidence dimensions.** At a fixed first-order immersion jet, its ambient normals form a space N of dimension r=q−n. Mark a projective ν∈P(N). For fixed ν, the scalar Hessian h can be varied arbitrarily, and, independently, the normal cubic C_ν can be varied arbitrarily. If h has rank two its first condition has codimension m=dim S²K*=(n−1)(n−2)/2, by the Schur complement; the cubic condition adds binom(n,3). Forgetting ν costs at most r−1=m+n−3. If h has rank one the corresponding conditions have codimensions n(n−1)/2 and binom(n+1,3), giving a strictly smaller image. These are finite-dimensional semialgebraic incidence bounds with the stated common codimension lower bound.

**Attainment for rank-two containment.** In the binary case write U=ann K=⟨x,y⟩, and take h=x²+y². Prescribe the other r−1 normal Hessians independently so their restrictions onto S²K* span it. This is possible since r−1≥m. In tangent-normal coordinates the q−1 base coordinates w consist of the n linear tangent coordinates and r−1 independent normal graphs. Extend x,y to two affine-linear covectors α,β on this base by freely adding combinations of the extra normal coordinate covectors. They pull back to x,y at first order. Set A=α²+β² (a general nonsingular binary form works just as well). In the chain rule the normal extensions of α,β can prescribe arbitrarily the part of sym A(dw,d²w) with one U and two K slots by surjectivity of normal Hessians onto S²K*. Its other parts have at least two U slots.

Any desired ambient cubic containing at least two covectors in span(α,β) is integrable to a rank-two graph with Hessian A. In fact consider the stationary value near u=0, u∈ℝ², of
[
 a(u)cdot w-b(u),qquad a(0)=0,quad da(0)=(α,β),quad b(0)=db(0)=0,quad b''(0)=I.
]
The implicit function theorem gives u(w) analytic for polynomial a,b. Since dφ=a(u(w)), its Hessian has rank at most two and equals A at the origin, hence has rank two nearby. In the cubic Taylor coefficient the second-order correction to u(w) in the quadratic stationary problem cancels. The remaining terms are the second derivatives of a paired with w and two linear u(w) entries, and the binary cubic of b. These realize all cubics in S²⟨α,β⟩ times the ambient linear forms. Restricting to dw therefore prescribes the remaining C_ν parts with at least two U slots. In particular every incidence jet near this positive binary witness with C_ν|K³=0 is realized: take the base w polynomial with the prescribed jets, then use φ as the last graph component.

Finally the Hessian variations of a marked ν at fixed f must restrict to zero on K². Their space has dimension r−1−m=n−3 at the chosen surjective witness. Take C_ν=0 and choose the other normal cubics so restriction to K³ is injective on these n−3 directions. The derivative of the cubic restriction then kills all such variations (the moving K contributes zero against C_ν=0). The projection forgetting ν is thus an immersion here, proving exactness of the dimension for containment. The envelope construction establishes a rank-two ambient hypersurface; it does not assert that an arbitrary such envelope admits a noncongruent isometric bending.
