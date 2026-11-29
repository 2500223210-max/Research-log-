# A fourteen-dimensional target for breaking the 91-cycle symmetry

For V the regular C91 representation, prescribe H=37 Reg ⊕ E, where E contains the following thirteen weights once each:

    A = [3,11,20,22,25,26,32,45,51,52,55,57,66]

The virtual character Sym²H − S_(2,2)V is Sym²E − Reg. Indeed the characters agree away from the identity by the formula in gauss-equality-symmetry.md, and both sides have dimension zero. Thus each source surplus is the number of unordered sums a+b of that weight (including a=b), minus one. The total forced kernel dimension equals the number of weights omitted from A+A. The actual kernel can exceed this forced surplus. The count is independently verified by

    assert len({(a+b)%91 for a in A for b in A}) == 77

Each edge weight has 45 distinct squarefree pairs. The quotient by coordinate-square generators allows 38 surviving dimensions in weights A and 37 elsewhere, corresponding to 7 and 8 more generators respectively. If the resulting cyclic multiplication blocks all have their largest ranks allowed by these dimensions and their skew relations, one obtains cokernel and kernel of dimension 14 after removing those skew relations. The affine-graph derivative in gauss-equality-symmetry.md then asks for invertibility of one 14×14 matrix. Its coefficients depend on the same shared deformation parameter in all entries. Neither rank assertion has been verified.

For another inexpensive character check, a real order-three symmetry of V has trace s=91−3b with 0≤b≤45, and trace h on H satisfies h≡3380 (mod 3). Since p₂=s and p₃=91, invertibility implies 6h(h+1)=s⁴+3s²−364s. Checking the forty-six choices by the square discriminant 1+4(s⁴+3s²−364s)/6 leaves the nonscalar cases (s,h)=(7,−1),(−5,20), as well as the scalar case (91,3380). This last restriction uses real representations.
