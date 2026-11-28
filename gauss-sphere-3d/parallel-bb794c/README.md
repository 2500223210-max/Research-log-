# 三维 Gauss 球问题的并行研究记录

令 $N(X)=\#\{v\in\mathbb Z^3:|v|^2\le X\}$，$E(X)=N(X)-(4\pi/3)X^{3/2}$。目标是对每个 $\varepsilon>0$ 证明逐点界 $E(X)=O_\varepsilon(X^{1/2+\varepsilon})$。允许假设 Dirichlet GRH。

本组只在本目录增加记录。开始时已检查另一组在 [pointwise-bound.md](../pointwise-bound.md) 的 $463/741$ 候选条件界（提交 05a7a781），以及 [working](../working) 中的模数与波和记录。该候选界保留原作者的复核状态。

* 主线考察四平方与三平方的精确卷积、反演时的消去和边界项，并同相邻研究组的条件界交叉核对。
* 谱线考察 Epstein zeta 的 Mellin 核与有界截断的 Poisson 公式。
* 算术线从带模 8 权重的二次 $L(1,\chi)$ 入手，寻找正、对偶和中可证明的消去。
* 几何线用薄球壳的径向 Fourier 反演，处理整平方壳的共振与可删去的周期分量。

文献基准：Bellotti–Kerr 的[预印本](https://arxiv.org/html/2610.29636v1)定理 1.1 的无条件指数为 $55/84$（平方半径变量）。同文引言给出 GRH 比较指数 $5/8$。所有记录使用平方半径 $X$，半径另记 $R=\sqrt X$；推导中使用半径的地方明确标注。