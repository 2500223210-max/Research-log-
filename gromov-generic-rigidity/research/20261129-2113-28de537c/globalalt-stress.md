# Stabilizing a nonsingular relation on a projected quadratic Veronese

Session 20261129-2113-28de537c. New derivation; independent review pending. All generic assertions mean on a nonempty real Zariski open. S_j denotes degree-j forms in n variables, p=dim S_2, r is the codimension of J⊂S_2. A stress means a symmetric matrix R in ker(Sym² J→S_4), viewed as an operator from J* to J. The desired generic property is that multiplication is onto and this kernel contains an invertible matrix. Surjectivity keeps the kernel dimension constant locally; existence of an invertible kernel element is open on that stratum (use rational kernel bases and the coefficients of their generic determinant). Therefore one example suffices. Reality is preserved since real polynomials nonzero over C do not vanish identically on a real affine space.

## Algebraic examples

Set m=n−r≥3, and assume n<binom(m+1,2). Take a Lorentz form A on R^m and n distinct real null rays with representatives v_i spanning R^m and with v_i v_iᵗ independent as symmetric tensors. These choices exist: real light rays span R^m and their squares span the hyperplane orthogonal to A. The latter follows directly by testing a quadratic on (1,u) for every unit vector u: odd parts vanish and a quadratic constant on the sphere is scalar. Generic tuples meet both open tests. Let J contain all edges x_i x_j (i<j) and the m diagonal forms d_a=Σ v_ia x_i². Products of edges give every quartic with four distinct variables and every type (2,1,1) or (2,2). Multiplying d_a by edge ij leaves the two types x_i³x_j and x_i x_j³ modulo those already obtained; the two vectors v_i,v_j are independent. Last, products of the d_a give all pure fourth powers modulo (2,2) by the square-tensor independence. The identity

    dᵗ A d − 2 Σ_{i<j} (v_iᵗ A v_j)(x_i x_j)²=0

has full matrix rank, since distinct real light rays pair nontrivially. This construction is symbolic but does not reach the extremal m=2 range.

## A dimension-raising stabilization

Suppose n≥5, r≤n−2, and the desired generic property holds at (n,r), with kernel dimension ≥2. Then it holds at (n+1,r+1). This construction needs three elementary generic checks, given below. Start with a general real J and a real invertible stress R. There is a real a∈J* such that

* R(a,a)=0 and some other stress U has U(a,a)≠0;
* R a, as an ordinary quadratic form in the n variables, is nonsingular;
* (ker a) S_1=S_3.

In n+1 variables use the forms q'=q+a(q)t² for q∈J and all t x_i. This has dimension dim J+n, hence codimension r+1. In even t degree the products (t x_i)(t x_j) supply t² S_2. Modulo this subspace products q'q' give the old quartics and a t⁴ component. Old surjectivity and U(a,a)≠0 supply the full S_4⊕Rt⁴. In odd t degree (ker a)S_1 supplies t S_3; using any q with a(q)≠0 then supplies t³S_1 modulo that subspace. Thus multiplication is onto. The matrix with blocks R on graph generators and −2(R a) on the t x_i is a stress: expansion gives the old relation, then canceling t² and a vanishing R(a,a)t⁴. Both blocks are nonsingular.

### Choosing the isotropic covector a

The real nonsingular quadratic R is indefinite because evaluation of J at ordinary real points provides nonzero real null vectors. Its real null cone is Zariski dense in the complex irreducible quadric (e.g. rational parametrization from a smooth real point). Any stress U independent of R cannot vanish identically there.

For generic J, dim J≥2n−1, the determinant polynomial of the ordinary quadric in J is complex irreducible. An explicit witness is any J containing all symmetric tridiagonal matrices: their determinant D_n is irreducible by induction from D_n=d_n D_(n−1)−b_(n−1)² D_(n−2), since its two coefficients are coprime by the same recurrence and linearity in the new diagonal variable. Factorization after adding further coordinates would factor its homogeneous tridiagonal restriction, impossible since this restriction has the same degree n. Reducibility of fixed-degree homogeneous forms is closed (finite union of images of multiplication of projective forms). Hence for general J, det(R a) cannot vanish identically on the null quadric of R, since degree n>2 and the former is irreducible.

Finally for generic J any bad a with (ker a)S_1≠S_3 is proportional to an evaluation of J at a point (over C). Indeed failure furnishes a nonzero dual cubic T whose derivative span W is contained in (ker a)^perp. If dim W=t, then T is a cubic in t essential variables, by integrating its zero directional derivatives. The locus of these projective cubics has dimension at most t(n−t)+binom(t+2,3)−1. Since H=J^perp has dimension r, failure implies dim(W∩H)≥t−1. For t≥2 this costs at least (t−1)(p−r−1) conditions on H: choose a (t−1)-subspace of W (dimension t−1) and require H to contain it (cost (t−1)(p−r)); if t−1>r the locus is empty. The cost strictly exceeds the cubic parameter count: their difference is concave in t for 2≤t≤n (second derivative 1−t) and for worst r=n−2 its endpoint values are (n−1)(n−4)/2 and n(n−1)(2n−7)/6. Thus t=1, where T is a cube and W is one evaluation square. Generic H contains no square by incidence dimension, so the resulting a is the nonzero projection of this square. The projective evaluations have dimension at most n−1, below dim P(J*)−1, and cannot contain the isotropic quadric. Removing the three proper algebraic conditions from the irreducible real-density quadric now gives the required a.

In particular a verified (5,3) base, together with dim ker=binom(dim J+1,2)−binom(n+3,4)≥2 throughout the r=n−2 range n≥5, would establish generic full stress there for all n≥5. This note does not assume any numerical seed as a verified input.

## A hand proof of the pentagon seed (5,3)

Take five variables cyclically on a pentagon. Let D_i=x_i², let C_ik=x_i x_k for each of the five chords (nonconsecutive pairs), and let W be two general linear combinations of the five rim edges. Concretely take coefficient rows (1,t_j) on the five edges with distinct real t_j. Set J=span(D,C,W), of dimension 12. Products span all quartics even after omitting all three products internal to W:

* D_iD_j supplies (4) and (2,2). D_i C_jk gives every x_i² times a chord. Two disjoint chords supply each squarefree quartic because the five chords themselves form a five-cycle and deletion of one vertex leaves a four-vertex path with a perfect matching.
* Among rim edges with neither endpoint i there are exactly three. The one joining the two chord-neighbors of i can be multiplied by x_i² using the product of the two corresponding chords. For each chord ik let j be the common rim-neighbor of i and k. Products C_ik W, modulo the quartics already obtained, are combinations of precisely x_i² x_k x_j and x_k² x_i x_j. Indeed rim edges disjoint from ik give squarefree terms, and for the other rim-neighbor of either endpoint the surviving pair is a chord. The two desired coefficient rows come from distinct rim edges, so are independent. This gives both remaining nonincident rim-edge products at every i.
* For each i, D_i W now recovers both incident rim-edge products modulo the known three nonincident ones, again using two distinct rim-edge rows.

On the ten coordinates D,C the relation sum over chords (D_iD_k−C_ik²) is nonsingular: its blocks are a nonzero multiple of the pentagon adjacency matrix and −I. A vector in the kernel of the adjacency matrix would satisfy a_(i+2)=−a_i in cyclic order, so all a_i vanish. Since all quartics are spanned without W², another relation can be prescribed with identity matrix on W. Add a sufficiently small nonzero multiple of this relation to the former one. The determinant's degree-two leading coefficient in the perturbation parameter is the old nonzero determinant times det I, proving nonsingularity. Thus (5,3) has an unconditional symbolic seed.

## Simpler stabilization genericity and codimension flexibility

The generic cubic test can be separated from nullity exactly as follows (also derived independently by the Jacobian worker). For independent stresses R,U with R invertible set R(c)=U(c,c)R−R(c,c)U. It annihilates c quadratically. The isotropic test above shows det R(c) and the ordinary determinant of R(c)c are nonzero polynomials, since at a general R-null c both are nonzero. Therefore c is freely generic for the remaining cubic test. Generic codimension-(r+1) subspaces of S_2 generate all cubics provided r+1≤floor(n²/4): a monomial witness omits any r+1 cross edges of a bipartition, retaining all squares and an edge in each triangle. Thus every cubic is a surviving quadratic times a variable. The flag space then implies this test for generic c on generic J (equivalently use coefficients of the nonzero rank minor in c). Also require U(c,c) or R(c,c) nonzero on the same generic open for the t⁴ even term. This avoids the cubic Schubert estimate and permits stabilization beyond r=n−2 whenever dim J≥2n−1 and the generic multiplication kernel has dimension ≥2.

At fixed n a successful example for r also proves every smaller r': enlarge J by arbitrary independent quadrics. The old products already span all quartics, so prescribe identity on the added block of a relation, cancel its quartic using only old products, and perturb the old nonsingular stress. This proves the desired property without adjoining new source variables.
