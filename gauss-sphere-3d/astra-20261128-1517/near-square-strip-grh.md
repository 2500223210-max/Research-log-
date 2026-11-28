# GRH 下近平方条带的进一步扩展

在 [无条件条带估计](near-square-strip.md) 中引入光滑二进模数块 $q\asymp Q$，记 $F=RJ/S$。由 [模数平均定理](../large-numerators.md)，对固定 $s,j$，该块的密度 $\sum_{q\asymp Q}V_q(q/\sqrt{s^2+j})D_q(s^2+j)$ 在 Dirichlet GRH 下为 $O_\epsilon(R^\epsilon Q^{-1/2})$。它随 $Q/S$ 快降，模数权的固定导数范数一致。$S$ 项的外权各为 $O(1/S)$，每个 $j$ 贡献 $O_\epsilon(R^\epsilon/\sqrt Q)$。

无条件推导对 $Q\gtrsim S/F$ 的模数块给出 $O_\epsilon(R^\epsilon J\sqrt{QF}/S)$；其小 $Q$ 部分已经由对 $j$ 求和控制在 $R^\epsilon$ 内。取两界较小者，在 $Q=S/\sqrt F$ 处相等。因此总区块满足
$$Z\ll_\epsilon R^\epsilon\left(1+\frac{J F^{1/4}}{\sqrt S}\right)=O_\epsilon\left(R^\epsilon\left[1+\left(\frac{R J^5}{S^3}\right)^{1/4}\right]\right).$$
若交点小于 1 就对全体模数用 GRH 界；这时右侧已经包含该花费。于是对任意实半径、上述光滑子带，$J\lesssim (S^3/R)^{1/5}$ 的部分达到逐点 $R^\epsilon$。当 $S\asymp R$，宽度是 $R^{2/5}$。当 $S\gg R^{1/3}$，已有正幂宽度。这个估计不能单独推出全局球余项的猜想。
