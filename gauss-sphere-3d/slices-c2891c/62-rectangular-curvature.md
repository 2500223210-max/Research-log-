# Partitioning both short shifts in the exact terminal spacing

The starting point is the inverse graph in [the preceding inverse-graph calculation](41-inverse-spacing.md), including its centered expansion $z_1=\alpha z_2+A/z_2+O_{C^j}(L^4/H^3)$, where $L=T+C$ and $\alpha=(t_1/t_2)^{1/2}(c_1/c_2)^{2/3}$. Only values of this expansion, not derivatives of its remainder, are needed below: absorb $L^4/H^4$ directly into a relaxed normalized tolerance.

Split each of the two log coordinates $t/T,c/C$ into $O(P)$ intervals of length $1/P$. Apply Cauchy to the signed terminal sum over these $O(P^2)$ bins before applying its double large sieve. Thus the effective first-group pair count is bounded by $O(P^2)$ times the aggregate of all same-bin positive pair counts. Bin cutoffs may be hard at this last step. Same-bin pairs have both logarithmic ratios $O(1/P)$; as $B(t,c)$ is a fixed linear combination of $t^2,c^2$, the exact formula for $A$ now gives $|A|\ll L^2/P$.

Write $E_0$ for the allowable error in the dual ratio condition $|\alpha-m/k|\ll E_0$. Let the comparison dyad have $|m|,|k|\asymp K$. The number of pairs satisfying this condition together with the two logarithmic short-ratio requirements is
\[
 \ll R^\epsilon[D+D E_0\max(T,C,K)+(D E_0/P)\max(TC,TK,CK)+D^2 E_0/P^2],\quad D=TCK .
\]
Use three Fourier majorants in logarithmic coordinates, with normalization $E_0/P^2$, the variables $|u|\ll1/E_0$, $|v_1|,|v_2|\ll P$, and the three Dirichlet polynomials at $u/2+v_1$, $2u/3+v_2$ and $-u$. Apply the dyadic smooth RH bounds. One selected polar factor in the squared magnitude integrates to $O(P^2)$: in the first two cases $u$ is confined to $O(P)$ modulo rapid decay, and the free other variable has length $P$; the case of the last factor is direct. Two selections integrate to $O(P)$ and all three to $O(1)$, since the three forms are independent. This proves the bound even for unbalanced dyadic lengths. When $T,C,K\ge P$ the final two-pole and one-pole terms are absorbed by the last term. The zero-mode count without $k,m$ is directly $O((TC)^2/P^2)$ for $T,C\ge P$ by counting the short intervals.

In the inverse-graph proof take
\[
 \xi=\max(\Delta,L^{2/3}/(P^{1/3}H^2),L^4/H^4),\qquad W=H\xi .
\]
Assume $1\le P\le \min(T,C,1/(H\Delta),H^{3/2}/L,H^3/L^4)$. Then $1/W\ge P$ and the Poisson frequency truncation is $K\ll R^\epsilon/W$. On a stratum $|A|/H\asymp D'$, the graph perturbation is now exactly $A/z$, because its Taylor remainder was added to $\xi$. Thus the stationary Fourier integral is $O(H(1+KD')^{-1/2})$, with retained ratio tolerance $E_0\ll R^\epsilon(1+KD')/(KH)$. Include $A=0$ as the case with unit stationary saving. After multiplying by $WH(1+KD')^{-1/2}$, all the resulting terms are nondecreasing functions of $K$ up to constants (a constant plus a positive power of $K$ bounds each one). At the maximal $K\asymp R^\epsilon/W$ the length tests absorb all the one-pole and two-pole terms into the generic diagonal and joint-pole estimates. Equivalently one can bound the small $K<P$ ranges first with the full displayed ratio count and use $P\le1/W$ in their totals. The same-bin sum has resulting size
\[
 \ll R^\epsilon\left[HTC+\frac{(TC)^2}{P^2}
       \left(HW+1+\sqrt{\frac{L^2}{HPW}}\right)\right].
\]
Our choice of $W$ absorbs the square root into $HW$, and $HW\ge1$ unless $L=O(1)$ and all curvature contributions can be treated directly. Specifically if $HW<1$, the $1$ term contributes $H^{-2}$ only and $P\le L$ makes $L^{2/3}/P^{1/3}\ge1$, so this case cannot occur at the chosen $W$. Multiplying by $P^2$ gives an effective normalized large-sieve count
\[
 R^\epsilon\left[ \frac{P^2}{HTC}+\Delta+\frac{L^{2/3}}{P^{1/3}H^2}+\frac{L^4}{H^4}\right].
\]
No improved positive near-pair count for the full unpartitioned set is asserted.

Optimize with $P_0=(L^{2/3}TC/H)^{3/7}$, clipped below by 1 and above by the five admissible lengths. A convenient uniform upper bound is $R^\epsilon$ times the sum of $(HTC)^{-1}$, $\Delta$ and
\[
 \frac{L^4}{H^4},\quad \frac L{H^{5/2}},\quad \frac{L^2}{H^3},\quad
 \frac{L^{4/7}}{H^{13/7}(TC)^{1/7}},\quad
 \frac{L^{2/3}}{H^2T^{1/3}},\quad \frac{L^{2/3}}{H^2C^{1/3}}.
\]
The clip at $1/(H\Delta)$ contributes no more than $\Delta+L/H^{5/2}$, by weighted AM-GM. If $1/(H\Delta)<1$, then $\Delta\ge1/H$ already absorbs the unpartitioned curvature floor. If $H^3/L^4<1$, the quartic floor does the same. If $P_0<1$ that floor is already bounded by $(HTC)^{-1}$. Thus using the prior unpartitioned estimate in any such edge case gives the same displayed uniform list.

Substitute these six powers for $L=T+C$ into the four one-dimensional h-shift large-sieve terms, as in the previous post-Poisson section. With $a=2p$ at the top c-shift and $d=2g$ at the top t-shift, the extra two tests for every log floor $y$ are $6p-s-e+b+y\le0$ and $4p+y\le0$. Both follow from multiplying the terminal squared bound by the squared short-shift share before taking maximal dyads. The negative $a/3,d/3,(a+d)/7$ exponents in some floors are dominated by the shares and the positive $p$ coefficients; each test is nondecreasing in $a,d,e$ at fixed $s$, and then in $s$ at the full endpoint. Replacing $L$ by $T$ and by $C$ separately handles its sum at a constant cost.

Together with [the two-component terminal](61-two-component-terminal.md) and the earlier arithmetic bounds these conditions give the project candidate 564/911 under Dirichlet GRH. The [standalone certificate](verify-564-911.py) verifies the parameter coverage. External verification of the analytic reductions is outstanding.
