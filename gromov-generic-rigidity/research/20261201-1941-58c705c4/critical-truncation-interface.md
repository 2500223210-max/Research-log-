# Critical truncation and ambient lift interface v1

Owner root; new Jets/CriticalTruncation.lean. Inputs: compiled CriticalSymbol from stage4 6b48a4bf and new support-factorization PolynomialTruncation (target checked, stage5 audit pending). The polynomial descent deliberately selects a maximum across all active variables, as proved in stage3.

For an ambient order-s jet polynomial P, select (a,α) whose evaluated partial is nonzero and whose order t bounds every active coordinate of P. Factor P through actual order t. The new theorem is to construct an ambient order-(s+1) jet v with any prescribed change in its n total derivatives, preserving P and every coordinate except possibly component a at exact order t+1. This repairs the actual-order/ambient-order gap identified by the distinct-author CriticalSymbol review. It must prove the extension, not merely invoke naturality with the zero ambient top symbol.

The module is a concrete finite-displacement lemma. External HighestOrderBlock/RawCriticalDimension still own their rank/manifold/dimension proof path. No codimension of any closed set is claimed.
