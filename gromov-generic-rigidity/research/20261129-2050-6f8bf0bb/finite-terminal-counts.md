# Finite terminal-window consequences of the one-minor lifting construction

Independent endpoint check of the operator lifting proposed by team legacy, with exact finite star-ideal counts. This calculation does not establish the first relation exactly in any newly bounded dimension.

**The finite-Jacobian interface.** Work on a smooth rank chart near the marked point. Writing the metric differential in independent covariance and normal variation fields gives a first-order tangential operator plus pointwise multiplication by the normal Hessian tuple. Quotient the output by this tuple using a moving frame, invertible on all finite jet spaces by a triangular multiplication matrix. This kills the normal block as an operator, including all coefficient derivatives. The resulting (n+1)-by-n system D is first order. Its symbol matrix has signed maximal minors giving a row M and ideal I. A scalar row L of order j with LD of order ≤s annihilates at the mark every tangential variation vanishing through degree s. Thus in the block of rows s,…,K and tangential inputs beginning in degree s+1 the evaluation of L at the point is an actual annihilator. Leading polynomial rows with different orders are independent by triangularity, and independent rows at the same order remain independent.

For clarity, the one-minor step works on actual smooth operators: suppose L has order j with LD of order ≤w. Multiply L on the left by an order-n operator of symbol Δ, a maximal minor. The possible order w+n symbol of the resulting composition is Δ times the order-w symbol R of LD. By the adjugate for the selected n-row submatrix of D there is a row of order ≤w+n−1 whose composition with D has exactly that same order w+n symbol. Subtract it. If w≤j, this correction does not affect the new order j+n leading row Δσ(L). The new residual has order ≤w+n−1. Starting from an order-n lift of M (residual order ≤n), after a minors one gets residual ≤n+a(n−1) and top order n+an. Left multiplication by additional derivatives raises both bounds equally. Degree j therefore gives every highest row I^a_(j−n) M with residual order ≤j−a. All these constructions work for the unrestricted variable-coefficient f on its rank chart. Only the dimension of the homogeneous polynomial space I^a_(j−n) is tested at the special Hessian witness. No accidentally exact differential row at a constant-coefficient model is transferred.

For s=K−t+1≥3 let D_j=binom(j+n−1,n−1), with negative degrees set to zero, and b_j=binom(j+n,n). Restoring the top free normal shell and Euclidean motions gives the codimension lower bound

    p b_K − q b_(K+1) + r D_(K+1) + q(q+1)/2
    + Σ_(j=s,…,K) [nD_(j+1) − (n+1)D_j + dim(I^(j−s))_(j−n)].

The shell term in brackets sums the domain-minus-codomain of the reduced blocks plus the independently constructed annihilators. The eliminated normal variables through degree K are uniquely recovered for zero output from the pointwise independent normal tuple. To count motions separately, high-window solutions vanish in their lower jets and generic first and second derivatives span the ambient space, so no nonzero motion lies in this part of the full kernel.

**Exact star dimension at small powers.** Model I by the products of all but one among the n+1 linear forms (coordinate functions and their sum). First regard them as independent variables z₀,…,z_n. A degree-d monomial belongs to the a-th power J^a of the squarefree product ideal precisely when Σ_i(a−e_i)_+≤a: the a omitted indices can be assigned with multiplicities at least those deficits. For 1≤a<n the ideal is an intersection of ideals (z_i:i∈T)^{a(|T|−1)} with 2≤|T|≤a+1. Indeed the subset inequalities are equivalent to the deficit condition; when it fails some subset of at most a+1 positive integer deficits already has sum >a. Every T is proper. A linear form with all coefficients nonzero is a nonzerodivisor modulo each of these primary ideals (view it as monic in a variable outside T), hence is one modulo J^a. Quotienting by one such relation therefore gives dim (I^a)_d = dim(J^a)_d−dim(J^a)_(d−1), exactly. At a≥n the script instead uses the rigorous subideal supplied by the n minors containing the common last linear form; removing its a-th power leaves the same deficit test in n independent variables at degree d−a. The generic-rank lower bound only needs these dimensions at one star witness because multiplication matrices are polynomial in the initial symbol on the chosen chart.

| n | K | width 1 | width 2 | width 3 | width 4 |
|---|---:|---:|---:|---:|---:|
| 6 | 32 | −120477 | −54558 | −51485 | −84553 |
| 6 | 33 | −49385 | 21203 | 19698 | −25613 |
| 7 | 44 | −5253668 | −2519748 | −1984304 | −2764496 |
| 7 | 45 | −3231690 | −289940 | **166572** | −913388 |
| 8 | 60 | −93674028 | 56832018 | **91138308** | 50723502 |
| 9 | 76 | −7348470615 | 785278167 | **3229863852** | 1976805882 |
| 10 | 94 | −543990299930 | −49427402365 | **124114342880** | 86852353390 |

Run finite_terminal_counts.py (blob fabb173f19735911773673102e7c5d6e00961bec). Relative to the frozen two-shell existence orders (33,46,60,76,95) for n=6,…,10, these windows give (33,45,60,76,94). In particular c₃₂ for n=6 and c₄₄ for n=7 remain undecided by these displayed windows. Negative entries are vacuous lower bounds.
