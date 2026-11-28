# 有理频率和中较大分子的逐点估计

2026-11-28 北京时间 23:33。这个估计使用 Dirichlet GRH 对二次特征的推论。取 $n\asymp X$，$1\le Q\le\sqrt X$；令 $\Psi,\psi$ 为支集在 $(1,2)$ 中的固定光滑函数。以 $1\le A\le Q/8$ 为例，选择正分子 $a\asymp A$，加入分母权 $\Psi(q/Q)$。相应的有限和为

$$
P_{Q,A}(n)=2\pi\sum_q\Psi(q/Q)\sum_{a\bmod q}^*
  \frac{G(a,q)^3}{q^3}\,\frac{\psi(a/A)e(-an/q)}{1-e(a/q)}.
$$

则

$$
|P_{Q,A}(n)|\ll_{\varepsilon,\Psi,\psi} X^\varepsilon \frac{\sqrt Q}{A}.
\tag{1}
$$

负分子可以取共轭处理。分子与分母同阶且远离分母的整数倍时，换成支集远离整数的光滑角向权，证明相同。于是 $A\ge\sqrt Q$ 的这部分已经满足所需逐点尺度。这里估计的是有限有理频率模型的一部分。

## 模数方向的带权特征和

设 $k>0$，并记
$$
D_q(k)=q^{-3}\sum_{a\bmod q}^*G(a,q)^3e(-ak/q).
$$
对支于 $(1,2)$ 的光滑 $U$，在上述假设下
$$
\sum_q D_q(k)U(q/Q)\ll_\varepsilon (kQ)^\varepsilon Q^{-1/2}.
\tag{2}
$$
常数受 $U$ 的有限多个导数范数控制。对奇数 $q$ 写 $q=db^2$，$d$ 无平方因子。可有 $(d,b)>1$。由奇数二次 Gauss 和公式和 Möbius 反演，
$$
D_{db^2}(k)=\frac1{db}\sum_{\substack{h\mid b,\ (h,d)=1\\b^2/h\mid k}}
\frac{\mu(h)}{h}\left(\frac{-hk/(b^2/h)}{d}\right).
\tag{3}
$$
事实上，$\left(\frac{a}{q}\right)=\left(\frac{a}{d}\right)$ 在 $(a,b)=1$ 上成立；写 $h\mid(a,b)$ 后，剩余的完整和模 $d(b^2/h)$，仅在 $b^2/h\mid k$ 时非零。这时它等于 $(b^2/h)\sqrt d\,\epsilon_d$ 乘以相应的二次特征，而 $\epsilon_q^3\epsilon_d=1$。当 $d=1$ 同样成立。

固定 $b,h$ 并令 $D=Q/b^2$。由于分子 $-hk/(b^2/h)<0$，关于奇数 $d$ 的 Kronecker 特征为非主特征。额外的互素条件可由该符号本身或删去有限个 Euler 因子处理。用
$$
\sum_{d\ {\rm squarefree,odd}}\frac{\chi(d)}{d^s}
=\frac{L^{(2)}(s,\chi)}{L^{(2)}(2s,\chi^2)}
$$
在 $\Re s=1/2+\varepsilon$ 上的广义 Lindelöf 界与 Mellin 反演，有
$\sum_{d\ {\rm squarefree,odd}}\chi(d)U(d/D)/d\ll (kQ)^{O(\varepsilon)}D^{-1/2}$。
若 $D$ 有界，平凡估计足够。式 (3) 中每对 $b,h$ 的贡献至多 $(kQ)^{O(\varepsilon)}/(h\sqrt Q)$。因 $h\mid b$ 且 $b^2/h\mid k$，有 $b\mid k$，从而用约数上界可求和。最后，由 CRT 有 $D_{2^j q}(k)=D_{2^j}(k)D_q(k)$（$q$ 奇），而二次 Gauss 和给出 $|D_{2^j}(k)|\ll 2^{-j/2}$。求和于 $j$ 得 (2)。

## 对分子作离散 Fourier 展开

把分子权 $\psi(a/A)/(1-e(a/q))$ 当作模 $q$ 的光滑周期函数。其连续 Fourier 系数可写成
$$
\omega(q,h)=\frac{A}{q}\int_{\mathbb R}
\frac{\psi(u)e(hAu/q)}{1-e(Au/q)}\,du,\qquad h\in\mathbb Z .
$$
因此
$$
P_{Q,A}(n)=2\pi\sum_{h\in\mathbb Z}
  \sum_q D_q(n+h)\Psi(q/Q)\omega(q,h).
$$
对于任意固定 $B,j$，在 $q\asymp Q$ 上
$|(q\partial_q)^j\omega(q,h)|\ll_{B,j}(1+|h|A/Q)^{-B}$，由分部积分即可证明。有效平移数为 $O(1+Q/A)$。用 (2) 求和得到 (1)；$|h|>n/2$ 的尾部用快速衰减和平凡 Gauss 和估计即可。由于 $Q\le\sqrt X$，此处可以任取足够大的 $B$。

## 保留下来的困难

若 $A\ll\sqrt Q$，这个方法会损失 $\sqrt Q/A$。损失发生在对 $h$ 取绝对值，来源是不同负判别式 $-(n+h)$ 的相关性。对单个 $L$ 函数的零点位置已有充分输入。小分子的叠加和有限模型之外的逐点余项均需进一步研究。