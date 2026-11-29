# Seven-cycle certificate for the harmonic cubic step

Internal note supplementing sharp-full-scalar-order.md (blob 6d94a3c9088b4a850cdb28d5ed668a20f7551129). Index seven variables by Z/7. Let a squarefree cubic have coefficients on unordered triples. Assume the seven translates of 012 and of 013 have zero coefficients, and deletion T of the cubic is zero. We show it vanishes.

The remaining triples are precisely the translates of 014, 015, 024. Indeed translation acts freely on triples, giving five orbits. The cyclic gap lists of these five representatives are respectively (1,1,5), (1,2,4), (1,3,3), (1,4,2), (2,2,3); no two are cyclic rotations. For each remaining representative I denote the coefficient at I+s by c_I(s). Deletion gives for every unordered pair the sum of the coefficients of the triples containing that pair. The pair orbits are represented by {0,d}, d=1,2,3.

After complexification expand the three coefficient strings into modes c_I(s)=v_I z^s, z⁷=1. Translation equivariance separates the seven modes. In the stated order of pairs and triples, the entry is the sum of z^s over those shifts for which {0,d}⊂I+s, hence the equations in each mode are M(z)v=0 with
[
 M(z)=\begin{pmatrix}
 1&1&0\\
 0&z^2&1+z^5\\
 z^6+z^3&z^2&z^3
 \end{pmatrix}.
]
Expanding on the first row and reducing by z⁷=1 gives
[
 \det M(z)=z^6+z^5+z^4+z^3-z^2+z-1.
]
At z=1 this equals 3. At any other seventh root, using 1+z+⋯+z⁶=0 gives −2(1+z²), nonzero because no seventh root has square −1. Thus all coefficient strings vanish. This proves the harmonic cubic step over the reals without using the 21-by-21 integer determinant.
