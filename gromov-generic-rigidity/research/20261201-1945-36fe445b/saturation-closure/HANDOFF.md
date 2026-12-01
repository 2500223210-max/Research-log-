# Saturation certificate soundness

Source SHA256 62e27a686f6443e27edc84b825b86d6cd7300331fc0d77cdf77a6b05e14d4cb3. Pinned target build completed cleanly (3839 jobs). This is the author's implementation and self-check. A separate author's review can be recorded independently.

On regularZero F S, evaluation kills every generator F i and hence its entire generated ideal. Nonvanishing of S cancels S^m at each such point even when m=0. The polynomial zero set of P is closed, so the equality extends across all limits, including points where S becomes zero. An explicit sum identity supplies the ideal membership. No existence of an identity is inferred.

For finitely many patches the product of the supplied nonzero polynomials is nonzero in the integral domain of real multivariate polynomials. Each point of the union kills one factor. Continuity extends that product relation to the closure of the union. The final theorem combines this with the separate saturated ideal certificates on every patch and also admits an empty index family.

For the paper's Z_j one could take S to be the lifted next descent polynomial and F to consist of the lifted current polynomial and its total derivatives. An application still requires actual relations certified in the corresponding saturation and a separate dimension argument. This file does not furnish either.

The pinned audit finished successfully. All five public declarations use only propext, Classical.choice and Quot.sound. Two compiled consumer examples test xy=0 on x≠0 (the closure still satisfies y=0) and the empty family of patches (product 1).
