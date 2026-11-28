# GRH 下每个整数平方附近一段端点的最大余项之均方

写 $E(x)=\#\{v\in\mathbb Z^3:|v|^2\le x\}-4\pi x^{3/2}/3$。在 Dirichlet GRH 下，对 $R\ge2$、$1\le L\le R^{3/7}$ 有
\[
\left(\frac1R\sum_{R\le j\le2R}\sup_{|h|\le L}
\left|\frac{E(j^2+h)}{\sqrt{j^2+h}}\right|^2\right)^{1/2}
\ll_\epsilon R^\epsilon\big(R^{1/14}+L^{1/4}\big).
\tag{1}
\]
$h$ 可取一切实数。特别是在同时考察 $|h|\le R^{2/7}$ 的整个区间时，均方根仍是 $O_\epsilon(R^{1/14+\epsilon})$。每个 $j$ 的最大值可以在各自不同的 $h$ 处取得。本文用[整数平方抽样的大筛引理](14-square-sampling-large-sieve.md)和[基础截断、空间平滑和间距估计](12-integer-radius-rms.md)。它控制一族稀疏区间的最大值；对 $j$ 仍取平均。

## 允许任意固定的实数平方偏移

对每个 $j,h$ 令 $s=s(j,h)=\sqrt{j^2+h}$。用基础证明的空间上下界，两个半径偏移 $\pm R^{-1}$ 都并入频段的光滑权，使时刻变量仍为 $s$。在 $1\le M\le R$ 的二进频段记
\[
F_M(s)=\sum_{v\ne0}\frac{W_M(|v|/M)}{|v|^2}e(s|v|),\qquad H=R/M.
\]
以下估计对 $W_M$ 的固定有限阶半范数一致。设 $\|\,\cdot\,\|_2$ 是 $j\asymp R$ 上归一化的、光滑加权的均方根，上界权可取为 $[R,2R]$ 指标的一个主函数。只要 $|h|\le R$，反向 Poisson 后时间相位为
\[
e((a/q-k)s^2)=e(aj^2/q)\,e((a/q-k)h).
\]
所以任意固定实数 $h$ 只改变线性化引理允许的各个分子权。先对别名 $k$ 保留相位再求和即可。慢变振幅 $B_{a/q-k}(s(j,h))$ 对 $j/R$ 的所有固定阶导数仍满足该引理要求，因为在有效区间 $s\asymp R$，且 $\partial_j^m s\ll_m R^{1-m}$。第 14 份记录的应用节给出
\[
\|F_M(s(\cdot,h))\|_2\ll_\epsilon R^\epsilon(1+H^{3/4}R^{-1/4}). \tag{2}
\]
对 $H\partial_h F_M(s)$ 同样成立。事实上导数在原始波和中将振幅乘以 $\pi i(R/s)(|v|/M)$，前者是有界的慢变标量，后者是合法的频段符号。

还有一个对任意 $s\asymp R$ 的逐点上界
\[
|F_M(s)|\ll_\epsilon R^\epsilon H^{1/2}. \tag{3}
\]
在基础证明的平滑 GRH 奇异级数逼近中取 $Q=H$。壳核的截断误差为 $O(R^\epsilon H/\sqrt Q)$。给定 $2\le q\le2H$，对 $a$ 及所有整数别名 $k$ 的绝对和至多
\[
\ll_B q^{-3/2} H \sum_{b\in\mathbb Z\setminus\{0\}}
(1+H|b|/q)^{-B}
\ll_B q^{-3/2}H(q/H)^B .
\]
按 $q$ 加总为 $O_B(\sqrt H)$。$q=1$ 的零别名由两个消失矩消去，其余别名有界。该估计在 (1) 的实数端点上完全一致。

## 将每个端点的均方升级为整段的最大值

取 $M\le R^{4/7}$ 与 $|h|\le L\le R^{3/7}$，则 $M|h|/R\le1$。在直接展开平方和中记 $t=\sqrt n-\sqrt m=O(M)$。因
\[
s(j,h)-j=h/(s(j,h)+j),
\]
因子 $e(t(s-j))$ 对 $j/R$ 的各固定阶导数一致有界。故原间距计数和时间 Poisson 仍给
\[
\|F_M(s(\cdot,h))\|_2+\|H\partial_h F_M(s(\cdot,h))\|_2
\ll_\epsilon R^\epsilon(1+M/\sqrt R). \tag{4}
\]
导数波和的符号仍在同一类。此时 $L\le H$；在 $h$ 上用微积分基本定理和 Minkowski，(4) 直接控制最大值，成本 $O_\epsilon(R^{1/14+\epsilon})$。

当 $M>R^{4/7}$，用 (2) 及其导数版本，把 $[-L,L]$ 分为 $O(1+L/H)$ 个长度至多 $H$ 的区间。每段先用微积分基本定理，再将最大值的平方用各段最大值的平方和控制，得
\[
\|\sup_{|h|\le L}|F_M(s(\cdot,h))|\|_2
\ll_\epsilon R^\epsilon
\min\{\sqrt H,\ (1+L/H)^{1/2}(1+H^{3/4}R^{-1/4})\}. \tag{5}
\]
这里 (3) 给出第一项。若 $H\ge L$，因为 $H\le R^{3/7}$，第二项至多 $O(R^{1/14})$。若 $H<L$，其有增长的部分为
\[
\sqrt L\,H^{1/4}R^{-1/4}\le L^{3/4}R^{-1/4}\le R^{1/14}.
\]
对其余部分用 $\min(\sqrt H,\sqrt{L/H})\le L^{1/4}$。这证明每个频段均满足 (1)。$M>R$ 的频段用反向 Poisson 的短壳绝对值估计即可，因壳宽小于一而有 $O_B(R^\epsilon(1+M/R)^{-B})$，一致于所有端点。将剩余 $O(\log R)$ 个频段相加，夹逼时的体积变动除以 $s$ 后只为 $O(1)$，得到 (1)。

举例，对固定 $\delta>0$，在 $R\le j\le2R$ 中，存在 $|h|\le R^{2/7}$ 使 $|E(j^2+h)|>R^{1+1/14+\delta}$ 的整数 $j$ 只有 $O_{\delta}(R^{1-\delta})$ 个（在 (1) 取足够小的 $\epsilon$）。指数目标要求对所有 $j$、所有端点的 $O_\epsilon(R^{1+\epsilon})$。
