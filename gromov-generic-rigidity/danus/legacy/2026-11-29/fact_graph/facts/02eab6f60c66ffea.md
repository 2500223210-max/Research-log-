---
fact_id: 02eab6f60c66ffea
problem_id: gromov_generic_local_rigidity
author: high3
predecessors: []
glossary_introduces:
  N: the ambient Euclidean dimension, equal to n+r
  n: the dimension of the source Riemannian manifold
  r: the codimension of an embedding
external_refs: []
---

## statement
Let n and r be nonnegative integers and let N=n+r. Then r≤(n−1)(n−2)/2 if and only if N≤n(n+1)/2−n+1.

## proof
Starting from N=n+r, add n to both sides of r≤(n−1)(n−2)/2. This gives N≤n+(n−1)(n−2)/2. Expanding the right-hand side gives n+(n²−3n+2)/2=(n²−n+2)/2. Also n(n+1)/2−n+1=(n²+n−2n+2)/2=(n²−n+2)/2. Therefore the displayed codimension and ambient-dimension inequalities are equivalent. Reversing these equalities and subtracting n proves the converse.

## intuition
The conversion is exact bookkeeping: ambient dimension is source dimension plus codimension.
