# 固定离对角距离时保留最后一层真实余法

固定整数 $d\ge2$，令 $e=n-d$、$q=n(n+1)/2-e$。以下各界对每个固定 $d$、所有充分大的 $n$ 成立，起始维数可依 $d$。令 $s\ge1$ 也是固定整数，$K=n+s$。沿用 [second-diagonal.md](second-diagonal.md) 的真实余维下界 $L_K$。取 $Y_s$ 分布为
$$
 \Pr(Y_s=j)=2^{-s-1-j}\binom{s+j}{j},\qquad j\ge0 .
$$
写 $f(s,d)=\mathbb E(Y_s-d)_+$，$f(-1,d)=0$。因 $\mathbb EY_s=s+1$，只需有限个有理项
$$
 f(s,d)=s+1-d+\sum_{j=0}^{d-1}(d-j)\,2^{-s-1-j}\binom{s+j}{j}.
$$
[uniform-hyperplane-symbols.md](uniform-hyperplane-symbols.md) 给有限总体逐点收敛；以上有限和及有限总体均值收敛使正部期望也收敛。$S_e(K;D)=S_e(K;B)-S_e(K-1;B)$，并且 $B_{K-1}/B_K\to1/2$。于是
$$
 L_K/B_K\ \longrightarrow\ \lambda(s,d)
     = (s-d)/2+f(s,d)-f(s-1,d)/2 .
$$
其中首项来自 $e-(n+e)n/(2n+s)$。若 $\lambda>0$，就有 $K_0\le n+s$。因 [boolean-cubic-mates.md](boolean-cubic-mates.md) 给 $a_n=0$，若所有纯层仍落在适当超平面，则上界为 $S_{e-1}(K;B)-S_{e-1}(n;D)$。两项除 $B_K$ 的极限分别是 $f(s,d+1)$ 和 $2^{-s-d-1}$，后一项由 $\binom{2n-d-1}{n+1}/B_{n+s}$ 直接得。因此若
$$
 \gamma(s,d)=\lambda(s,d)-f(s,d+1)+2^{-s-d-1}>0 ,
$$
则一般普通 $n+s$ 阶首端的每个光滑实现对任何同度量光滑伙伴标点邻域合同。

| $d$ | 给 $K_0\le n+s$ 的 $s$ | $\lambda$ | 给 $A\le n+s$ 的 $s$ | $\gamma$ |
|---:|---:|---:|---:|---:|
|2|1|1/8|2|5/32|
|3|2|7/32|3|5/128|
|4|3|19/64|5|265/1024|
|5|4|187/512|6|763/4096|
|6|5|437/1024|7|1993/16384|
|7|6|1979/4096|8|1027/16384|
|8|7|4387/8192|9|2129/262144|

**全距离的首关系推论。** 每个固定 $d\ge2$ 都有 $K_0\le n+d-1$。更一般，整数 $1\le u<d$ 满足
$$
 2u<1+d\binom{2d}{d}/4^d
$$
时有 $K_0\le n+d-u$。确实 $Y_s$ 是 $s+1$ 个独立、均值一的几何变量之和，因而 $f(s,d)$ 随 $s$ 增、每一步至多增一。若 $s=d-u$，则
$$
 \lambda(s,d)\ge -u/2+f(s,d)/2
 \ge \big(1-2u+f(d-1,d)\big)/2 .
$$
对于 $Y_{d-1}$ 的概率 $p_j$，$(j-d)p_j=2[jp_j-(j+1)p_{j+1}]$；从 $j=d$ 向上求和得到 $f(d-1,d)=2dp_d=d\binom{2d}{d}/4^d$。此表达随 $d$ 严增，$d=4$ 时已大于一，覆盖 $u=1,d\ge4$，表中另处理 $d=2,3$。特别，对每个 $0<c<1/(2\sqrt{\pi})$ 与全部充分大的固定 $d$，可取 $u=\lfloor c\sqrt d\rfloor$。这些是先固定 $d$ 后让 $n$ 充分大的结论，没有给出依 $d$ 一致的起点。$d=2$ 的精确起点、首关系与普通刚性阶的区别见 [second-diagonal.md](second-diagonal.md)。

**全距离的普通刚性推论。** 对每个充分大的固定 $d$，一旦 $n$ 充分大就有
$$
 A\le n+d+\left\lceil \sqrt{2d\log d}\right\rceil.
$$
仍是先固定 $d$ 的极限，不对任意 $(n,d)$ 的联合极限作主张。取 $s=d+u$，上述比较量还可写为
$$
 \gamma(s,d)=\Pr(Y_s\ge d+1)-\tfrac12\mathbb E(d-Y_{s-1})_++2^{-s-d-1}.
$$
这是把 $f(s,d)-f(s,d+1)=\Pr(Y_s\ge d+1)$ 与 $f(s-1,d)=s-d+\mathbb E(d-Y_{s-1})_+$ 代回。$Y_{s-1}$ 为 $s$ 个均值一的几何变量 $G$ 之和，其对数矩母函数 $\psi(t)=\log\mathbb E e^{-t(G-1)}=t-\log(2-e^{-t})$ 对 $t\ge0$ 满足 $\psi(0)=\psi'(0)=0$ 且 $\psi''(t)=2e^{-t}/(2-e^{-t})^2\le2$。指数矩于是给
$$
 \Pr(Y_{s-1}\le s-b)\le e^{-b^2/(4s)},\qquad b\ge0.
$$
从 $b=u+1$ 起累加，利用 $(u+h)^2\ge u^2+2uh$ 得
$$
 \mathbb E(d-Y_{s-1})_+\le (2s/u)e^{-u^2/(4s)}.
$$
取 $u=\lceil\sqrt{2d\log d}\rceil$，$u^2/(4s)=(\log d)/2+o(1)$，故右边 $O((\log d)^{-1/2})$。同时 $Y_s\ge Y_{s-1}$ 的自然耦合给 $\Pr(Y_s\le d)\le e^{-u^2/(4s)}=o(1)$，于是 $\gamma(s,d)\to1$。这仅将十分靠近对角的固定距离上界写成 $d+o(d)$ 的显式余量。
