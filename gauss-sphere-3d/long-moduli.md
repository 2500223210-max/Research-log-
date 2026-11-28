# 长模数处有一个必须配平的平方项

2026-11-28 23:21 起草（北京时间）。下文为独立推导。记 $\chi_n(m)=\left(\frac{-4n}{m}\right)$ 为 Kronecker 符号。按 $n\bmod 8$ 令 $c(n)$ 在 $1,2,5,6$ 上为 24，在 3 上为 16，其余为 0。其周期平均值为 14。

## 一个可以无条件证明的渐近公式

取固定非负、非零的 $W\in C_c^\infty((1,2))$，定义

$$
D_W(X,M)=\sum_{1\le n\le X}c(n)
\sum_{\substack{m\ge1\\m\ {\rm nonsquare}}}\frac{\chi_n(m)}m W(m/M).
$$

对 $M\ge4X$，任意 $A>1$，有

$$
D_W(X,M)=-C_W X M^{-1/2}
+O_{W,A}\left(X(4X/M)^A+(X/M+M^{-1/2})\log(2M)\right),
\qquad C_W=\frac{28}{3\zeta(2)}\int_0^\infty\frac{W(t^2)}{t^2}\,dt>0.
$$

特别地，取 $M=X^{3/2}$ 并选择 $A$ 足够大，这个模数段实际上为 $-C_W X^{1/4}+o(1)$。若将归一化类数问题拆成许多模数段，再要求每个非平方段均为 $O_\varepsilon(X^\varepsilon)$，则这个要求有反例。

**计算。** 每个 $\chi_n$ 都是模 $q=4n$ 的非主特征，因为 $\chi_n(-1)=-1$。令 $V(t)=W(t)/t$。对全体 $m$ 求和，用模 $q$ 的 Poisson 求和。零频率为零，其他频率的完整特征和绝对值至多 $q$，故

$$
\left|\sum_m \frac{\chi_n(m)}m W(m/M)\right|
\le \sum_{h\ne0}|\widehat V(Mh/q)|\ll_{W,A}(q/M)^A .
$$

这里没有用到特征的本原性或 GRH。另一方面，$m=b^2$ 时，$\chi_n(b^2)=1$ 当且仅当 $(b,4n)=1$，否则为零。对奇数 $b$，用 Möbius 反演以及模 8 的周期性求得

$$
\sum_{\substack{n\le X\\(n,b)=1}}c(n)=14X\frac{\varphi(b)}b+O(\tau(b)).
$$

而对 $B\ge2$，

$$
\sum_{\substack{b\le B\\ b\ {\rm odd}}}\frac{\varphi(b)}b
=\frac B2\sum_{d\ {\rm odd}}\frac{\mu(d)}{d^2}+O(\log(2B))
=\frac{2B}{3\zeta(2)}+O(\log(2B)).
$$

将此式分部求和，得到平方段为 $C_W X/\sqrt M$，加上上面所列误差。全体减去平方即得结论。

**对原问题的意义。** Gauss 的本原三平方表示公式给出 $\pi R_3(n)/\sqrt n=c(n)L(1,\chi_n)$。平方 $m$ 的全部谐和级数正好给出本原平均的主项（累计误差 $O(1)$）。原猜想等价于所有非平方 $m$ 合并后仅剩 $O_\varepsilon(X^\varepsilon)$，自然顺序取和。上式说明大模数和小模数之间必有重要抵消，故赋予每个模数段独立的“平方根抵消”会误判目标。上述反例只针对这种逐段要求，原猜想仍待证明。

参考：[Chamizo–Iwaniec，公式 (1.1)–(1.2)](https://ems.press/content/serial-article-files/37876)；[Bellotti–Kerr，公式 (3.1)](https://arxiv.org/html/2610.29636v1)。