---
fact_id: e2d4def8b7f3dc9a
problem_id: gromov_generic_local_rigidity
author: xhigh
predecessors: [07a9448a17ca00d0, 7f6a211d3315ae3b, a2505ed5cacdc0a0, 490d61d9329ff7c7, 325bc620f2ab7581]
glossary_introduces:
  A_lin: the nonempty real Zariski-open finite-jet locus forcing same-span infinitesimal second-form variation
  D_j: the transported variation of the fully symmetrized j-th extrinsic jet
  H: the second fundamental form at the base point
  J_q: the fresh fully symmetrized q-th extrinsic jet
  N: the ambient dimension p-C
  P_H^(q): the dual degree-q BBG kernel
  S_H: the same-span subspace End(W) composed with H
  T: the tangent space
  W: the normal space
  b_q: the explicit growing transverse fresh-rank lower bound
  beta: the Dajczer-Jimenez associated normal-valued second-form variation
  p: n(n+1)/2
  r: the codimension N-n
external_refs: []
---

## statement
Let n>=2 and C>=1 be integers, put p=n(n+1)/2, N=p-C, and r=N-n=p-n-C, and assume r>=1. For a fixed source point x, there exist an integer k_A and a nonempty real Zariski-open subset A_lin of the normalized Monge immersion k_A-jet space into R^N such that every smooth infinitesimal bending germ of an immersion whose jet belongs to A_lin has same-span associated normal-valued second-form variation beta=a composed with h at x for some a in End(N_fM|_x). The conclusion is invariant under orthogonal normal gauge. Thus the finite-jet same-span reduction holds for every positive deficit C for which the codimension is positive; no restriction C<=n-2 is needed.

## proof
For 1<=C<=n-2 this is verified fact 07a9448a17ca00d0, with k_A=q+2.

It remains to treat C>=n-1. Use the generic real reference locus of verified fact 490d61d9329ff7c7, intersected with a conjugation-invariant real form of the uniform Hilbert locus in fact 7f6a211d3315ae3b. The intersection is nonempty real Zariski open: all universal BBG matrices are defined over R, their generic constant-rank and flattening loci are nonempty opens defined over R, and real affine space is Zariski dense in its complexification.

Let H be in this locus. Fact 7f6a211d3315ae3b states that when C>=n-1 the high-degree BBG cokernels vanish uniformly: there is q_1 such that coker Phi_H^(j)=0 for every j>=q_1 and every such H. Since gamma_H^(j) is the finite-dimensional transpose of Phi_H^(j), ker gamma_H^(j)=0 for j>=q_1. Fact a2505ed5cacdc0a0 gives the actual-bending triangular equations for the transported extrinsic variations D_j. Once D_0,...,D_(j-1) are fixed, the possible D_j form either the empty set or an affine translate of ker gamma_H^(j). Therefore, after projectivizing a nonzero history with D_0 outside S_H:=End(W) composed with H, the dimension of the full history space through any order q is bounded by the q-independent constant
d:=dim P(W tensor Sym^2(T^*))+sum_(j=1)^(q_1-1) dim ker gamma_H^(j).
Uniformity in H follows after shrinking through the finitely many lower-degree constant-rank strata.

At order q, pair the linearized triangular Gauss equation of fact a2505ed5cacdc0a0 with P_H^(q)=ker Phi_H^(q). The D_q term vanishes and, for fixed lower history, the resulting affine equation in the fresh base tensor J_q has linear coefficient equal to the transpose of Phi_D0^(q)|_(P_H^(q)). Because D_0 is outside S_H, fact 490d61d9329ff7c7 gives
rank >= b_q:=binomial(n+q-e-1,n-1)
for every q>=e, uniformly over every projective transverse class. Choose q so large that b_q>d.

Form the universal incidence of lower base jets, projectivized transverse histories through q-1, and fresh tensors J_q satisfying the paired order-q equation. Cover the projectivized histories by finitely many affine charts. On each chart, the fiber-dimension theorem bounds the incidence dimension by
dim(Base_(q-1))+dim(W tensor Sym^(q+2)(T^*))-b_q+d,
which is strictly less than the dimension of the full base-jet space. Hence the Zariski closure of its projection is proper. All equations are real, so the complement has real points and is a nonempty real Zariski-open set. Fact a2505ed5cacdc0a0 identifies (H,J_1,...,J_q) with normalized Monge Taylor coefficients by a triangular polynomial change with identity diagonal, so this open set pulls back to a nonempty real Zariski-open Monge k_A-jet locus, k_A=q+2.

Any actual infinitesimal bending supplies a full triangular history. If its D_0 were transverse to S_H, its projectivized history and the order-q equation would put the immersion jet in the excluded incidence projection. Hence D_0 belongs to S_H, so D_0=a composed with h for some a in End(W).

Verified fact 325bc620f2ab7581 gives the exact comparison with the Dajczer-Jimenez associated tensor: for an arbitrary orthogonal normal identification, D_0=beta+A composed with h for a skew-adjoint A. Consequently beta=(a-A) composed with h is same-span. Conversely, adding a skew-adjoint A composed with h cannot change membership in S_H. This proves both the claimed conclusion about beta and its orthogonal-gauge invariance. The remaining case C>=n-1 is established, and together with fact 07a9448a17ca00d0 this completes all C>=1 with r>=1.

## intuition
Near the critical dimension, q^(n-1) fresh transverse conditions dominate q^(n-C-1) lower histories. Once C>=n-1, the BBG characteristic support is empty and the lower histories stop growing altogether, so the same incidence mechanism becomes even stronger. The transported variation and the geometric associated tensor differ only by skew normal gauge.
