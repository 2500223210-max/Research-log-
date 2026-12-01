# Independent source review of SaturationClosure

Reviewed GenericRigidity/Exceptional/SaturationClosure.lean SHA-256 62e27a686f6443e27edc84b825b86d6cd7300331fc0d77cdf77a6b05e14d4cb3. All four theorems were checked against their definitions and proof dependencies.

On the regular locus every generator evaluates to zero, hence its ideal span lies in the evaluation kernel. Membership of S^m P in this span gives S(z)^m P(z)=0; S(z)≠0 on that locus permits cancellation for every natural m, including m=0. The zero set of P is closed by continuity, so vanishing persists at all closure points, including those on S=0. Certificates with finitely many generators give this membership by ideal closure; no radical or real Nullstellensatz converse is assumed.

Finite patch products are nonzero as formal polynomials since each supplied factor is nonzero and the real polynomial ring is a domain. At a point of the union one factor vanishes; continuity again extends the product equation to the closure. Empty families give product 1 and empty union, consistently. The source accepts arbitrary variable index sets.

The paper's closure of differential critical loci requires codimension at least n+1. A supplied nonzero polynomial containing the closure proves containment in a proper algebraic set; these declarations neither construct the patch certificates nor bound the codimension by n+1. The scope is correct. No issues found.
