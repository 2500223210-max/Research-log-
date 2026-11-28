# 利用分母最高素数幂重复约束控制高阶共振

2026-11-28。沿用 [壳方差](shell-variance.md) 的记号。以下推论无条件。它们量化壳和的例外集合，未给出单个半径的所求界。

对 $1\le H$ 为整数以及整数 $k\ge2$，令 $L=\log(2H)$、$s_k=2k^2+k$。可得
$$
 \limsup_{T\to\infty}\frac1T
 \#\{1\le n\le T: |S_H(n)|\ge\lambda\}
 \ll_k \frac{L^{s_k}}{\lambda^{2k}},\qquad \lambda>0. \tag{1}
$$
在单个有限区间还有对一切 $1\le H\le T$ 一致的界
$$
 \frac1T\#\{T\le n\le2T: |S_H(n)|\ge\lambda\}
 \ll_k\frac{L^{s_k}}{\lambda^{2k}}+
       \frac{H^2 T^{-1/(2k)}}{\lambda^2}. \tag{2}
$$
较大的 $H$ 宜配用壳方差的一致二阶界，而 (2) 在 $H\ll T^{1/(4k)-\delta}$ 时余项分子有幂次节省。固定 $H$ 先取 $T\to\infty$，(2) 也给出 (1)，无须把高阶矩直接与极限交换。

## 有限有理频率集合的 Haar 均值

有限集合上的 Haar 均值就是在所有分母最小公倍数的完整周期上平均。置 $F_{U,H}(n)=\sum_{1<q\le U}\sum_{a\bmod q}^* t_{a/q}e(-an/q)$，
$t_\alpha=c_\alpha D_H(-\alpha)$。以上频率也可取自其任意子集。因 $|D_H(x)|\le2/|1-e(x)|$，
$$
 \sum_a^* |t_{a/q}|\ll q^{-1/2}\log(2q).
$$
展开其 $2k$ 阶矩，仅保留 $\sum_{i=1}^{2k}\pm a_i/q_i\in\mathbb Z$ 的项。对任一素数 $p$，只要 $p\mid\operatorname{lcm}(q_i)$，最大 $v_p(q_i)$ 至少出现两次。否则乘最小公倍数后，唯一达到最大者的分子项模 $p$ 非零，其他项均为零。这使用了各分数既约。

于是去掉分子间的其余限制，提取 $(C\log(2U))^{2k}$ 后，剩余至多为
$$
 \prod_{p\le U}
 \sum_{\substack{e_1,\ldots,e_{2k}\ge0\\
        \max e_i=0\ \mathrm{or\ attained\ at\ least\ twice}}}
 p^{-(e_1+\cdots+e_{2k})/2}.
$$
局部总指数为 1 的项被排除，总指数为 2 的情形只有两个不同位置各为 1。总指数 $j\ge3$ 的向量数至多 $\binom{j+2k-1}{2k-1}$，故局部因子为 $1+\binom{2k}{2}p^{-1}+O_k(p^{-3/2})$。由 Mertens 估计，得到
$$
 \|F_{U,H}\|_{2k,\mathrm{Haar}}^{2k}\ll_k(\log(2U))^{s_k}.
 \tag{3}
$$
相同证明允许 $t_{a/q}$ 中乘以任意模不超过 1 的权。

对 $J<q\le2J$, $J\ge H$，Haar 二阶能量 $\ll H/J$；见壳方差的 (2)，或注意 $\sum_{a\bmod q}|D_H(a/q)|^2=qH$ 对 $q\ge H$ 成立。以 $1/(2k-1)$ 的权重在此 $L^2$ 范数及 (3) 的 $L^{4k}$ 范数之间插值。在 $J>H^2$ 的二进块求和时所得
$$
 \sum_J (H/J)^{1/(2(2k-1))}(\log(2J))^{2k+1/2}\ll_k 1.
$$
确切地说 $H$ 增大时该项为 $O_k(H^{-1/(2(2k-1))}(\log(2H))^{2k+1/2})$，其上确界有限。$q\le H^2$ 直接用 (3)。故每个截断，以及其 Haar 空间中的全级数极限，均有
$$
 \|F_{U,H}\|_{2k,\mathrm{Haar}}^{2k}\ll_k L^{s_k},
 \tag{4}
$$
对 $U$ 一致。该证明不需要取遍分子的随机相位假设。

## 有限半径处的转移及可量化余项

令 $Q=\lfloor T^{1/(2k)}\rfloor$。展开 $F_{Q,H}^k$ 后归并相同频率，各不相同频率的既约分母至多为 $Q^k$，故圆周间隔至少 $Q^{-2k}\ge T^{-1}$。对归并后的和应用大筛（或一维光滑 Poisson 求和并取 Schur 界），有
$$
 \frac1T\sum_{T\le n\le2T}|F_{Q,H}(n)|^{2k}
 \ll \|F_{Q,H}\|_{2k,\mathrm{Haar}}^{2k}.
$$
归并频率的系数平方和正是这里的 Haar 积分，不等式不要求所有 $2k$ 个分母的最小公倍数小于 $T$。

为控制 $S_H-F_{Q,H}$，先证明对 $Q\le T^{1/4}$，
$$
 \frac1T\sum_{T\le m\le3T}
 \left|f(m)-\sum_{q\le Q}\sum_{a\bmod q}^* c_{a/q}e(-am/q)\right|^2
 \ll Q^{-1}+T^{-4/9}. \tag{5}
$$
其中 $q=1$ 项约定为 $2\pi$。取光滑非负覆盖权 $W(m/T)$，紧支于 $(0,\infty)$。Choi–Kumchev–Osburn 对 Müller 的渐近式确定了常数，每 $\sum_{n\le x}r_3(n)^2$ 的误差为 $O(x^{14/9})$。分部求和给出 $f^2$ 加权均值为完整有理频率能量乘 $\int W$，误差 $O_W(T^{-4/9})$。在 $q\le Q\le T^{1/4}$ 时，陪集上的三维 Poisson 给出
$$
 \frac1T\sum_m W(m/T) f(m)e(am/q)
 =c_{a/q}\int W+O_{W,B}(q^{-3/2}(q/\sqrt T)^B)
$$
对任意 $B>3$ 成立；详见 [有理频率近似](../rational-approximation.md) 的相关项计算。截断多项式自身的方差同样由一维 Poisson 给出，其非对角项因间隔至少 $T^{-1/2}$ 具有任意强的幂次节省。展开平方，主项为 $\int W\,\sum_{q>Q,a}^*|c_{a/q}|^2\ll Q^{-1}$。这证得 (5)。

由 (5) 及三角不等式，$S_H-F_{Q,H}$ 在 $[T,2T]$ 的归一化均方至多 $O(H^2(Q^{-1}+T^{-4/9}))$。以 $\lambda/2$ 分开两个偏大集合，分别用 $2k$ 阶和二阶 Markov 不等式，得到 (2)。取固定 $H$，再作二进覆盖即可得 (1)。

**输入文献。** S. K. K. Choi, A. V. Kumchev and R. Osburn, [On sums of three squares](https://maths.ucd.ie/~osburn/threefinal.pdf)，第 2 页列出 Müller 的 $14/9$ 余项。其余只用二次 Gauss 和、大筛、Poisson 求和及 Mertens 的经典估计。

## 在两个不同分母阈值处分开高矩和均方

(2) 中的第二项还能加强。在 $H\le Q=\lfloor T^{1/(2k)}\rfloor$ 的范围，
$$
 \frac1T\#\{|S_H(n)|\ge\lambda:T\le n\le2T\}
 \ll_k \frac{L^{s_k}}{\lambda^{2k}}
    +\frac{H T^{-1/(2k)}+H^2T^{-4/9}}{\lambda^2}. \tag{6}
$$
这对 $k\ge3$、$H\le Q$ 给出余项 $O(H T^{-1/(2k)}/\lambda^2)$。证明只须在 (5) 中先取 $U=\lfloor T^{4/9}\rfloor$。其实 (5) 对任何固定 $\eta>0$ 及 $U\le T^{1/2-\eta}$ 成立，理由是 Poisson 中 $U/\sqrt T\le T^{-\eta}$，且一维非对角线的频率差至少 $U^{-2}\ge T^{-1+2\eta}$，所有多项式损失均由任意大的光滑次数吸收。因此 $S_H-F_{U,H}$ 均方为 $O(H^2T^{-4/9})$。对 $Q<q\le U$ 的中间块，直接对整块 $F_{U,H}-F_{Q,H}$ 作二阶大筛，其均方至多为相应 Haar 能量的常数倍。用 $q>Q\ge H$ 得后者 $\ll\sum_{q>Q} H/q^2\ll H/Q$。最后对低分母块仍用 $2k$ 阶估计。这样避免在所有模数上同时支付 $H^2$ 的三角不等式代价。

## 固定壳宽时，普通高阶矩也达到 Haar 极限

对每个固定 $H$ 和 $k\ge2$，进一步有
$$
 \lim_{T\to\infty}T^{-1}\sum_{n\le T}|S_H(n)|^{2k}
 =\|F_{\infty,H}\|_{2k,\mathrm{Haar}}^{2k}
 \ll_k(\log(2H))^{2k^2+k}. \tag{7}
$$
其证明需要消除稀疏大值对矩收敛的影响。先在 $[T,2T]$ 上讨论。由 $f(n)\ll_\epsilon n^\epsilon$，固定 $H$ 时实际壳和的上界为 $O_{H,\epsilon}(T^\epsilon)$。在 (2) 中用 $k'=k+1$，把例外密度乘以 $2k\lambda^{2k-1}$，从任意固定 $B>1$ 积分到这一实际最大值（并计入 $B^{2k}\Pr(|S_H|>B)$）。第一项所得 $O_{k,H}(B^{-2})$。第二项所得 $O_{k,H,\epsilon}(T^{-1/(2k')}T^{(2k-2)\epsilon})$，选够小的 $\epsilon$ 即趋于零。因此该平均下 $|S_H|^{2k}$ 一致可积。另一方面无限有理频谱的均方完备性使 $S_H$ 的自然分布收敛到 $F_{\infty,H}$ 的 Haar 分布：对有界 Lipschitz 测试函数，先逼近固定有限周期多项式，取 $T\to\infty$，再令截断趋于无穷。截断测试函数与上述大值控制即给出普通矩的收敛。由二进求和，结论同样对 $n\le T$ 成立；(4) 给出声称的 $H$ 一致常数。
