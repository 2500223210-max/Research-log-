# The principal symbols of universal metric identities recover the normal form space

Session 20261129-2113-28de537c, fixed input 3384830569e8d4c559e5d4ec3bb8283413b9d7e9. The symbol-detection lemma is 2046/common-witness.md, blob 4d3516eddc308f73dff844ed2746c66abf053f44. This gives a direct substitute for the third section of the first proof (2000/proof.md, blob 8fc55a4f78a060f16de973c231084ec632401a3c) and for the finite Taylor solver in this session's metric-relations.md. This version expresses the normal-form space at a generic immersion as a kernel determined by the intrinsic metric's coordinate jet alone. Author derivation; verification recorded separately.

Let n<q=n+r<p=n(n+1)/2, and consider a marked point in fixed source coordinates. Let E be the p-dimensional space of symmetric forms, D(ξ)={ξ⊗v+v⊗ξ}, and H_f⊂E the span of scalar components of the second fundamental form. A comparison always uses the same parametrized source. Take M with M+1>qn for the elementary existence count below.

**Universal equations defined before choosing a map.** For every subset I of q+1 of the p coordinate entries, write π_I:E→R^(q+1) for their projection. For a map f near 0 let m_f=(⟨f_i,f_j⟩) and form the list of derivatives Y_I(f)=j^M(π_I m_f)(0). Its (q+1)binom(n+M,n) coordinates are polynomials of degree at most two in the q binom(n+M+1,n) coordinates of j^(M+1)f. The former number is strictly larger. Consequently there exists a nonzero polynomial identity P_I(Y_I(f))=0 for all f: monomials in the outputs through degree t eventually outnumber input monomials through degree 2t. Choose an identity of least total polynomial degree. Use s_I for the highest derivative order it actually contains. Suppress unused higher variables. At least one partial derivative of P_I in a variable of order s_I is a nonzero polynomial; its strictly smaller degree ensures that it is not an identity. Thus, on a dense polynomial-open set of first-endpoint jets, at least one such partial derivative does not vanish at Y_I(f). Intersect these finitely many opens over all I.

For a measured metric jet y define the polynomial row on the q+1 measurements
\[
   L_I(y,\xi)_j=\sum_{|\alpha|=s_I}
       \frac{\partial P_I}{\partial y_{j,\alpha}}(\pi_I y)\,\xi^\alpha .
\]
We use raw derivative jet coordinates. Distinct multi-indices have distinct monomials, so on the open above every L_I(y,ξ) is a nonzero row over the rational function field of ξ. At other y it is allowed to vanish.

**What the row annihilates.** For every actual immersion realization a of y, at the marked point, as identities of polynomials in ξ,
\[
  L_I(y,\xi)\pi_I D(\xi)=0,\qquad
  L_I(y,\xi)\pi_I H_a=0.                                      \tag{1}
\]
Here the first equality means annihilation of every column in D(ξ). To prove (1), differentiate the universally valid identity P_I(Y_I(a))=0 with respect to smooth variations of a. Writing v_j=⟨δa,a_j⟩ for the tangential covector and η for the normal part, the metric variation is
\[
 (\delta m)_{ij}=\partial_i v_j+\partial_j v_i-2\Gamma^k_{ij}v_k
                 -2\langle h_{ij},\eta\rangle .
\]
Take η=0 and v=v₀(ξ·x)^(s_I+1)/(s_I+1)! in centered coordinates. The metric variation vanishes through order s_I−1 (empty requirement if s_I=0), and its s_I derivative of multi-index α is ξ^α times ξ⊗v₀+v₀⊗ξ. All connection terms vanish at these orders. Thus the chain rule gives the first identity. Independently take v=0 and η=ν(x)(ξ·x)^s_I/s_I!, where ν is an arbitrary smooth normal field near 0. When evaluating through order s_I only ν(0) is used in the top term. The variation then gives −2ξ^α⟨h,ν(0)⟩, proving the second identity. These are unrestricted endpoint variations: the tangent lift is defined by the inverse metric in a local tangent frame; normal fields extend each given normal vector. Every finite immersion jet can be extended to a local immersion, so the argument also treats finite-jet realizations. No rank or regularity of a space of pairs is assumed.

**Reconstruction by a kernel.** Put
\[
   K(y)=\{b\in E:\ L_I(y,\xi)\,\pi_I b=0
                  \text{ as a polynomial in }\xi\text{ for every }I\}.
\]
This is the kernel of a finite matrix: each row of that matrix is a coefficient of one of the indicated polynomial rows. Its entries are polynomials in the measured metric jet y. Equation (1) gives H_a⊆K(y) for every immersion a realizing y.

Take now f with dim H_f=r and the rational symbol-detection property on H_f, together with the preceding genericity of the measured jet. If b is constant and outside H_f, some q+1 columns, namely a basis of D(ξ), a basis of H_f, and b, are independent over the rational function field by symbol detection. Select q+1 coordinate rows I on which their determinant is nonzero in that field. The nonzero row L_I(y,ξ) annihilates the first q columns of this invertible matrix by (1). It cannot annihilate its last column as well. Hence b∉K(y). This proves K(y)=H_f and at the same time H_a⊆H_f for every other realization a with the same measured metric. The generic conditions are imposed on f alone and involve no uncountable choice of tests. K(y) itself is chartwise defined; on the good set the equality to H_f gives the usual transformation law under changes between good charts, with common source parametrization preserved.

The construction still assumes the standard symbol-detection property and existence of polynomial identities, and does not produce low-degree formulas for P_I or a practical numerical algorithm. It derives a metric-determined system of linear equations on b. Only two homogeneous monomial variations are used to read each principal symbol. There is no recursive jet solver, polynomial projection of remote partners, or dimension estimate for a pair incidence. The finite scalar Hessian lemma of 2046 and the gluing argument on the fixed source are separate steps.
