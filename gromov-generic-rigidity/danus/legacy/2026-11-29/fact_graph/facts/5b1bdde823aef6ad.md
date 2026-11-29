---
fact_id: 5b1bdde823aef6ad
problem_id: gromov_generic_local_rigidity
author: high
predecessors: [442fb933624bd538, 05c8cf7de3038a1d, cc43163824c377fb, 7f6a211d3315ae3b, 46dafb510242359c]
glossary_introduces:
  A_par: the integral finitely generated complex parameter algebra
  B: a uniform positive bound constant
  B': a uniform positive cumulative-bound constant
  C_bullet(k): the finite generic Schreyer free resolution
  C_bullet(p): the specialization of the fixed free resolution at p
  C_i(p): the homological-degree-i term of C_bullet(p)
  D_+(x_i): the standard projective open on which x_i is nonzero
  F_BBG: the universal graded BBG map over the parameter ring
  HP_Q: the common eventual Hilbert polynomial of the fiber cokernels
  H_0: a real BBG-general parameter point used for geometric realization
  L: the fixed monomial initial submodule of the image after localization
  LT: leading term for the fixed module monomial order
  L_0: a nonnegative upper degree in a cumulative sum
  N_k: the image of the generic-fiber map
  P(p): the graded kernel of the fiber map u_p
  Q(p): the graded cokernel of the fiber map u_p
  Q_k: the generic-fiber cokernel
  S_p: the polynomial ring over the residue field at p
  Sigma: the proper BBG exceptional algebraic subset
  X_p: the projective space Proj(S_p) over the residue field at p
  a_1: the first nonzero localization element clearing Buchberger denominators
  b_i_nu: a fixed grading shift in C_i(p)
  c_ijl: a coefficient in a recorded critical-pair reduction
  d_j: the degree of p_j
  delta: the Krull dimension of a homogeneous prime quotient
  e: a uniform upper bound on degrees of fiber-kernel generators
  g_i: a member of the generic homogeneous Groebner basis
  h(q): the common degree-q dimension of every fiber cokernel
  h_i: a coefficient in a chosen module representation
  p_j: a specialized homogeneous kernel generator
  rho: a homogeneous prime in a prime filtration
  u: the fixed degree-zero homogeneous map between finite graded free modules
  u_k: the generic-fiber map over Frac(A_par)
  u_p: the specialization of u at p
  x_i: a degree-one homogeneous coordinate on projective space
  y_i: a degree-one element used in homogeneous Noether normalization
external_refs: []
---

## statement
Let A_par be an integral finitely generated complex algebra, let T be a complex vector space of dimension n>=1, put S=Sym(T) with its standard grading and R=A_par tensor_C S, and let u:F->G be a degree-zero homogeneous R-linear map between finite graded free R-modules (arbitrary fixed grading shifts are allowed). Put Q=coker(u). There exist a nonzero a in A_par and integers q_0,e>=0 with the following properties. For every prime p in Spec(A_par[a^{-1}]), with residue field k(p), write S_p=k(p) tensor_C S, u_p=u tensor_A_par k(p), Q(p)=coker(u_p), P(p)=ker(u_p), and X_p=Proj(S_p).

(1) The number dim_{k(p)} Q(p)_q is independent of p for every integer q. In particular there is one polynomial HP_Q in Q[q] such that dim Q(p)_q=HP_Q(q) for every p and every q>=q_0.

(2) For every p and q>=q_0, the canonical map Q(p)_q -> H^0(X_p, tilde(Q(p))(q)) is an isomorphism, and H^i(X_p,tilde(Q(p))(q))=0 for every i>0.

(3) If tilde(Q(p)) is nonzero, its support dimension d is independent of p and deg(HP_Q)=d. There is a constant B, independent of p, such that dim Q(p)_q <= B(q+1)^d for every p and q>=0, and sum_{0<=j<=L_0} dim Q(p)_j = O((L_0+1)^(d+1)) with a constant independent of p. If the projective support is empty, then Q(p)_q=0 for every p and every q>=q_0, so the cumulative dimensions are uniformly bounded.

(4) After possibly increasing e, P(p) is generated as a graded S_p-module by homogeneous elements of degrees at most e for every p, these generators are specializations of one finite list over A_par[a^{-1}], and P(p)_e generates the sheaf tilde(P(p)) on X_p.

For the universal BBG map of Facts 7f6a211d3315ae3b and 46dafb510242359c, take A_par=C[W tensor Sym^2(T^*)], R=A_par tensor Sym(T), and
u=F_BBG:K^* tensor R -> W^* tensor R(2).
Its degree-q fiber at H is Phi_H^(q), and Q(H)_q=coker(Phi_H^(q)). After one further nonzero localization inside the BBG-general locus, if r=dim W=n(n-1)/2-C>=1 with C>=1, then d=n-C-2 for 1<=C<=n-2, giving the uniform bounds O(q^(n-C-2)) per degree and O(q^(n-C-1)) cumulatively; for C>=n-1 the projective support is empty and the cokernels vanish in all uniformly sufficiently high degrees. Clause (4) supplies the uniform single-degree kernel-sheaf generation used in Fact 46dafb510242359c.

## proof
Write k=Frac(A_par), choose homogeneous bases of F and G, and fix a degree-compatible monomial order on each free module over k tensor_C S. Let N_k be the image of u_k. We first construct finite algebraic certificates over k and then spread those certificates over one localization.

Step 1: a monic Groebner basis that survives every specialization. Apply the homogeneous Buchberger procedure to the finitely many columns of u_k. It terminates because a strictly increasing chain of monomial submodules stabilizes: a monomial submodule of a finite free module is a direct sum of monomial ideals, and Dickson's lemma says that every upward-closed subset of N^n has finitely many minimal elements. We obtain homogeneous vectors g_1,...,g_s in N_k. Retain the following finite data produced by the divisions:
(a) expressions of each g_i as a k tensor S-linear combination of the original columns;
(b) expressions of every original column as a combination of the g_i;
(c) for each critical pair of g_i and g_j with leading terms in the same free summand, an identity
S(g_i,g_j)=sum_l c_{ijl}g_l
in which every nonzero leading term of c_{ijl}g_l is strictly smaller than the canceled common leading term.
There are only finitely many coefficients in this data. Choose 0!=a_1 in A_par divisible by all their denominators and by all nonzero leading coefficients, and rescale each g_i so that its leading coefficient is one. All the displayed identities then hold over A_par[a_1^{-1}] tensor S.

For a prime p of this localization, specialization keeps every leading coefficient equal to one and hence keeps every leading module monomial unchanged. The specialized identities (a) and (b) show that the specialized g_i generate im(u_p), while (c) shows that every specialized critical pair reduces to zero. We include the Buchberger implication. If a nonzero element z of the generated module had leading term not divisible by any LT(g_i), choose a representation z=sum h_i g_i for which the largest module monomial among the LT(h_i g_i) is minimal. That largest monomial must cancel, because it is larger than LT(z). Two summands causing the cancellation have a combination which is a monomial multiple of a critical pair. Replacing that combination by the right side of (c) strictly lowers the largest monomial, contradicting the choice of representation. Thus the specialized g_i are a Groebner basis.

Division by a monic Groebner basis works over the coefficient ring A_par[a_1^{-1}] itself: at every step the leading coefficient one is subtracted without division in the coefficient ring. Existence of a remainder follows from well-ordering of module monomials. Uniqueness follows because the difference of two remainders would lie in N_k after extension to k and have no term divisible by any LT(g_i), contradicting the leading-term property. Consequently the module monomials not lying in the fixed monomial module
L=<LT(g_1),...,LT(g_s)>
form an A_par[a_1^{-1}]-basis of Q localized at a_1, and their specializations form a k(p)-basis of Q(p). In each degree q the number h(q) of these standard module monomials is therefore independent of p. This proves the first sentence of (1), including nonclosed primes.

Step 2: simultaneous syzygies and a fixed fiberwise exact free resolution. The same finite-certificate argument applies to syzygies. Augment each Buchberger reduction by its representation vector in the free module on the current generators. A critical-pair reduction to zero gives a syzygy whose leading term is the larger of the two representation terms in the induced Schreyer order. If z is any syzygy, cancellation of the largest term in its image produces one of these critical pairs; subtracting the corresponding monomial multiple of the recorded syzygy strictly lowers LT(z). Well-ordering then proves that the recorded syzygies form a Groebner basis of the whole syzygy module. In particular, applying this to the original columns of u gives a finite homogeneous Groebner basis of ker(u_k).

Iterate this construction on the successive syzygy modules. The pair-by-pair Schreyer construction is finite: at homological degree i its basis labels are strictly increasing (i+1)-tuples of labels from the preceding finite Groebner list, because the leading position of a critical syzygy is the earlier position and the new partner is appended; no tuple can have length exceeding the finite number of initial labels. Thus it gives a finite homogeneous free resolution C_bullet(k) of Q_k, and separately a finite homogeneous generating list for ker(u_k). The proof of exactness at every stage is the leading-term descent in the preceding paragraph.

Only finitely many coefficients, denominators, leading coefficients, and reduction identities occur in this entire finite construction. Enlarge a_1 to one nonzero a in A_par so that all of them lie in A_par[a^{-1}] and all leading coefficients are one. The same leading-term descent, now after specialization to any k(p), proves that C_bullet(p) is an exact homogeneous free resolution of Q(p), with one fixed finite list of grading shifts, and that the specialized kernel list is exactly P(p)=ker(u_p), not merely a submodule of it. Let e dominate the degrees in this kernel list.

If p_1,...,p_t are the specialized kernel generators and deg(p_j)=d_j<=e, then P(p)_e generates tilde(P(p)). Indeed, on the standard projective open D_+(x_i), the sheaf section represented by p_j/x_i^{d_j} is also represented by x_i^{e-d_j}p_j/x_i^e, whose numerator belongs to P(p)_e. These sections generate because the p_j generate P(p). This proves (4).

Step 3: an explicit uniform sheaf/global-section degree. Write every term of the fixed resolution as
C_i(p)=direct_sum_nu S_p(-b_{i,nu}),
where the integers b_{i,nu} do not depend on p. Increase q_0 so that q_0>=0 and q_0>=b_{i,nu} for every summand.

We compute the needed projective cohomology directly. On X_p=P^{n-1}_{k(p)}, use the standard cover D_+(x_1),...,D_+(x_n). The degree-m Cech complex for O(m) decomposes as a direct sum indexed by Laurent monomials x^alpha with sum alpha_i=m. Such a monomial occurs in the component indexed by a subset I exactly when I contains every index j with alpha_j<0. If m>=0, not all alpha_j can be negative. Hence the subsets containing the negative-index set form a simplex with at least one cone vertex. Its augmented cochain complex is exact. When every alpha_j>=0, the augmentation contributes exactly the ordinary monomial x^alpha in (S_p)_m. Therefore, for m>=0,
H^0(X_p,O(m))=(S_p)_m and H^i(X_p,O(m))=0 for all i>0.

For q>=q_0, every twist O(q-b_{i,nu}) in the sheafified resolution has nonnegative degree and is therefore acyclic by this Cech computation. Apply the Cech complex to the sheafified resolution. Computing first in the resolution direction gives the cohomology of tilde(Q(p))(q), because sheafification is localization and hence preserves exactness. Computing first in the Cech direction leaves the degree-q vector-space complex C_bullet(p)_q. That complex is exact except at its last cokernel Q(p)_q. Hence the canonical map
Q(p)_q -> H^0(X_p,tilde(Q(p))(q))
is an isomorphism and every higher cohomology group vanishes. This proves (2) without relative Serre vanishing or cohomology-and-base-change.

Step 4: the common polynomial and its degree. Exactness of the fixed specialized resolution gives, for every p and q,
h(q)=sum_i (-1)^i sum_nu dim_{k(p)}(S_p)_{q-b_{i,nu}},
where a negatively graded piece is zero. For q>=q_0,
dim(S_p)_{q-b}=binomial(n-1+q-b,n-1).
Thus the right side is one polynomial HP_Q(q), independent of p. This completes (1).

We justify the relation between its degree and projective support. A finite graded module over S_p has a finite homogeneous prime filtration: choose a homogeneous element whose annihilator is a homogeneous associated prime, insert the cyclic submodule it generates, and repeat on the Noetherian quotient. The factors are shifts of S_p/rho for homogeneous primes rho. If rho contains the irrelevant ideal, this factor contributes in only finitely many degrees and has empty projective support. Otherwise put delta=dim(S_p/rho). Since k(p) is infinite, homogeneous Noether normalization chooses delta degree-one elements y_1,...,y_delta whose images are algebraically independent and over whose polynomial ring k(p)[y_1,...,y_delta] the domain S_p/rho is finite. The inclusion of that polynomial ring gives a lower bound binomial(q+delta-1,delta-1) for the degree-q dimension. A finite homogeneous generating set over that polynomial ring gives an upper bound by a finite sum of shifted binomial polynomials of degree delta-1. Since the preceding paragraph already proves eventual polynomiality, the factor's polynomial has degree exactly delta-1 and positive leading coefficient. Additivity along the filtration shows that deg(HP_Q) is the maximum of delta-1 over primes in the projective support, namely d=dim Supp(tilde(Q(p))). It also shows that d is independent of p because HP_Q is common.

For d>=0, one fixed polynomial of degree d is bounded by B(q+1)^d after enlarging B, for q>=q_0. The common values h(q) in the finitely many degrees 0<=q<q_0 allow B to be enlarged once more, proving the bound for every q>=0. Summing gives a constant B' with sum_{0<=j<=L_0}h(j)<=B'(L_0+1)^{d+1}. If the projective support is empty, (2) gives Q(p)_q=H^0(X_p,0)=0 for all q>=q_0, uniformly. This proves (3).

Step 5: BBG specialization, with the realization quantifier made explicit. Let A_par=C[S_0], where S_0=W tensor Sym^2(T^*). The universal quadratic form gives the homogeneous map F_BBG in the statement; by R(2)_q=Sym^{q+2}(T), its degree-q fiber is Phi_H^(q), so Q(H)_q=coker(Phi_H^(q)).

Let Sigma be the proper complex algebraic exceptional set in Fact cc43163824c377fb. Choose a nonzero polynomial b in its vanishing ideal. Replace a by ab. Since A_par is a domain, ab is nonzero and D(ab) is a nonempty principal open contained in S_0 minus Sigma. The real vector space of real W-valued quadratic forms is Zariski dense in its complexification S_0: a complex polynomial vanishing on all real points is zero, by induction on the number of real coordinates. Therefore D(ab) contains a real closed point H_0.

Realize H_0 geometrically as follows. Identify neighborhoods of zero in the real forms of T and W with Euclidean vector spaces, and define the Monge immersion
f(x)=(x,(1/2)H_0(x,x))
from a neighborhood of zero in T_R to T_R direct_sum W_R. At zero, df is the inclusion of T_R, the normal space is W_R, and the normal component of the second derivative is H_0. Thus H_0 is the second fundamental form at zero of f for its induced Riemannian metric. Its complexification lies outside Sigma.

Facts 05c8cf7de3038a1d and cc43163824c377fb now apply at this one realizable point H_0. They give
dim Supp(tilde(Q(H_0)))=max{-1,r-1-(n-1)(n-2)/2}.
No assertion about arbitrary nonreal H is imported from those facts. Instead, Step 4 says that every prime of D(ab) has the same Hilbert polynomial as H_0, and Step 4 proves internally that the degree of that polynomial is the projective support dimension, with the zero polynomial equivalent to empty projective support. Hence the displayed support dimension propagates from H_0 to every prime of D(ab).

If r=n(n-1)/2-C, the propagated dimension is max{-1,n-C-2}. Clauses (1)-(3) give the per-degree, cumulative, and empty-support conclusions in the statement, making the uniform assertion of Fact 7f6a211d3315ae3b self-contained. Finally, Step 2 says that the localized universal kernel specializes to ker(Phi_H), and supplies one degree e whose fiber piece generates its sheaf. This is the uniform specialization and generation assertion used in Fact 46dafb510242359c. No relative Serre theorem, cohomology-and-base-change theorem, or unproved Hilbert-polynomial constancy statement is used.

## intuition
A generic module Groebner basis can be made monic after inverting finitely many parameter functions. Its finite Buchberger and Schreyer certificates then survive every specialization, fixing all standard monomials and all resolution shifts. The standard Cech cover of projective space converts that fixed resolution into a uniform global-section threshold. One real Monge realization fixes the BBG support dimension, and the common Hilbert polynomial propagates it to the whole localization.
