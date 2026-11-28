# 可变有理位移的二次抽样大筛与任意共同实位移

令 $D(r)=E(r^2)$。在 Dirichlet GRH 下，对全部 $0\le\tau\le1$ 一致有
\[
\left(R^{-1}\sum_{R\le j\le2R}|D(j+\tau)/(j+\tau)|^2\right)^{1/2}
\ll_\epsilon R^{1/12+\epsilon}. \tag{1}
\]
当 $\tau$ 是一个固定有理数时，[无条件均方根界](17-integer-radius-rms-unconditional.md) 为 $O_{\epsilon,\tau}(R^\epsilon)$。为使常数对任意实数 $\tau$ 一致，这里追踪有理逼近分母的代价。使用有限线性化而不是直接丢弃分子相位。

## 线性化引理在一段整数上的均方

设 $b/c$ 既约、$c\ge1$，$q\asymp N$，每个 $q$ 的互素分子 $a$ 在各自一段长度 $O(B)$ 的整数区间中，$1\le B\ll N$，模 $q$ 的重数有界。令 $z_{a,q}$ 为任意模不超过一的复数。对任意长度 $S\ge1$ 的整数区间 $I$（允许非整数端点），
\[
\frac1S\sum_{j\in I}\left|\sum_{q,a}q^{-3/2}z_{a,q}
       e(a(j+b/c)^2/q)\right|^2
\ll_\epsilon (2cN)^\epsilon
\max_{1\le D\ll N}
\left(1+\frac{cD^2}{S}\right)
\left(\frac B{N^2}+\frac{B^2}{cN^2D}\right).
\tag{2}
\]
允许在右边第二括号附加绝对常数，包括 $c=1$ 时的解释。所得估计可与全 Farey 序列上的一般二次大筛（Zhao；Prakash–Ramana，arXiv:0705.1739）比较；这里使用短分子区间以及每个分子的系数上界。

先吸收常数相位 $e(ab^2/(c^2q))$。将 $e(aj^2/q)$ 在 $j\bmod q$ 展开，连同 $e(2ba j/(cq))$ 的总线性频率形如 $\ell/(cq)$，其中 $\ell\bmod cq$，$\ell\equiv2ba\bmod c$。给定 $\ell$，算术系数为 $q^{-5/2}G(a,-m;q)$，$m=(\ell-2ba)/c$。将 $\ell/q=u/d$ 约分，写 $q=kd,\ell=ku$，$u\bmod cd,(u,d)=1$。零频也包含在 $d=1$ 中。给定 $d,k$ 后，平方和中先控制这组 $u$ 上的系数。

在 $q=q_0 q_1$ 中，$q_0$ 只含 $2c$ 的素因子，$(q_1,2c)=1$。同样写 $d=d_0d_1$，$k=k_0 k_1$。把 $u\bmod cd$ 写为 $u_0+cw$；固定 $u_0\bmod c$ 后，$w$ 走遍模 $d$。再固定 $w\bmod d_0$。由 $kd_0$ 是 $q_0$ 的倍数，$m\bmod q_0$ 对每个 $a$ 已确定，因此坏模数的归一化 Gauss 因子是依赖 $a$ 的有界系数（全部 $q_0$ 直接用 $\sqrt{2q_0}$ 的完全 Gauss 界）。好模数的 CRT Gauss 因子去掉与 $a$ 有关的单位后，
\[
e_{q_1}(-\overline{4 a q_0}\,m^2),\qquad
m\equiv\bar c(ku-2ba)\pmod {q_1}.
\]
展开平方，交叉项只依赖 $u$，最后一项只依赖 $a$。真正的混合项为 $e_v(Cu^2\bar a)$，$v=q_1/(q_1,k^2)=d_1/(d_1,k_1)$，$C\bmod v$ 为单位。固定 $w\bmod d_0$ 后，$u$ 在模 $d_1$ 取遍；实际只用其单位。它的平方在模 $v$ 的每个像至多有 $(2N)^\epsilon d_1/v$ 个原像。

已固定的 $u_0$ 对 $a$ 加上 $2ba=ku_0\bmod c$，故 $a$ 在模 $c/(c,2)$ 的某剩余类。此模数与 $v$ 互素，在模 $v$ 的每个剩余类上有 $O(1+B/(cv))$ 个可用 $a$。用 Parseval 加 Cauchy，若此 $u_0$ 对应 $B_{u_0}$ 个分子，则对每个 $w\bmod d_0$ 的短逆数和的平方和至多
\[
\ll_\epsilon (2N)^\epsilon d_1 B_{u_0}(1+B/(cv)).
\]
每个 $a$ 在所有 $u_0$ 中出现至多两次，因为 $ku_0=2ba\bmod c$ 有解时 $(k,c)\mid2ba$，而 $(a,k)=(b,c)=1$。对 $w\bmod d_0$ 和 $u_0$ 求和，就得短逆数和（已经抽出 $q^{-2}$）在所有 $u$ 上的能量界
\[
\ll_\epsilon (2N)^\epsilon
\left(dB+\frac{B^2}{c}d_0(d_1,k_1)\right). \tag{3}
\]
这是坏素因子和变分母均处理在内的一步。

固定 $d\asymp D$，用 Cauchy 合并相同 $u/(cd)$ 的 $k\asymp K=N/D$。需用
\[
\sum_{d\asymp D,k\asymp K}d_0(d_1,k_1)
\ll_\epsilon (2cN)^\epsilon DK .
\]
固定 $d_0$，把 $(d_1,k_1)$ 放大为 $(d_1,k)$，用通常的平均公因子估计，成本 $O(DK\log(2N))$。可用 $d_0$ 的个数为 $O_\epsilon((2cD)^\epsilon)$，因为 $\sum_{p|s\Rightarrow p|2c}s^{-\delta}=\prod_{p|2c}(1-p^{-\delta})^{-1}\ll_\delta(2c)^\delta$，再取足够小的 $\delta>0$。于是 (3) 乘 $K/N^4$ 后得到 (2) 右端第二个括号的能量。不同既约 $u/d$ 经除以 $c$ 后在单位圆上的间隔至少 $\gg 1/(cD^2)$，包括跨过零的间隔；普通大筛适用于任意位置的时间区间。最后将二进 $D$ 的均方根相加，证明 (2)。

## 两次截断与实数位移

对 $1\le M\le R$ 用[对偶波](12-integer-radius-rms.md)的记号 $F_M$，$H=R/M$。选既约 $b/c$，写 $\delta=\tau-b/c$，记 $\mathcal C=c(1+M|\delta|)$。原始奇异级数截断长度为 $Y$ 时，参照[二次积分](16-integer-radius-rms-target.md)，有限项变成 $e(h(j+\tau)^2/d)$，$d\asymp HP$，$h\asymp P$，$P\le2Y$。将 $j$ 的区间分成长度可比 $S=R/(1+M|\delta|)$ 的片段。对 $j+b/c$ 的二次相位外，线性差相位 $e(2\delta j h/d)$ 在每一片段归一化变量上的固定阶导数一致有界，因为 $|h/d|\ll1/H$。其余慢变振幅同样，故在局部尺度作 Fourier 分离可直接用 (2)。片段上的归一化均方再按长度加权，成本不会再乘以段数。在 (2) 中取 $N\asymp HP,B\asymp P$，外振幅 $H$，得到不超过
\[
R^\epsilon(1+\mathcal C H^2 Y/R)
\]
的均方平方上界（四项依次为 $1/P,\,1/(cD),\,\mathcal C D^2/(RP),\,D/S$，取 $D\ll HP$ 即可）。允许 $c,N$ 是 $R$ 的固定幂。原侧 GRH 截断误差的均方根仍为 $O_\epsilon(R^\epsilon(1+M/\sqrt R)/\sqrt Y)$，因为在算术级数 $j+\tau$ 上，直接的间距证明与位移无关。优化选 $Y=M^2/(R\sqrt{\mathcal C})$，当该量小于一时原波直接用间距估计，得到
\[
\|F_M\|_2\ll_\epsilon R^\epsilon(1+\mathcal C^{1/4}).
\tag{4}
\]

再从[物理短壳的一侧](14-square-sampling-large-sieve.md)截断 $q\le2Q$。对居中分子 $a$ 和整数别名 $l$，新相位是 $e((a/q-l)(j+\tau)^2)$。取 $q\asymp N, |a|\asymp B$，设 $x=HB/N$。因 $e(-l j^2)=1$，二次有理部分可用 $a/q$ 的相位，保留 $e(-2l\tau j)$ 为对所有 $a,q$ 相同的调制。不影响范数的常数相位一并吸收。将 $S$ 再取小 $O(1+x)$ 倍，即可分离差相位 $e(2\delta ja/q)$；这使大筛间距代价至多增加 $O(1+x)$ 倍，由壳核的 $H(1+x)^{-B_0}$ 快降吸收。不能直接删去 $l$ 后合并所有别名；逐个处理，$l\ne0$ 的振幅可再抽出任意次 $(1+|l|)^{-1}$，最后求和。若形式上的片段长度小于一，改取长度一；将该额外线性相位在一个样本上视为常数，(2) 的上界仍成立。$q=1$ 的主积分按两个消失矩处理。应用 (2)，各分子、分母块的均方平方至多 $O_\epsilon(R^\epsilon(1+\mathcal C NH/R))$，相应截断误差在所有端点逐点为 $O_\epsilon(R^\epsilon H/\sqrt Q)$。取 $Q=\sqrt{RH/\mathcal C}$，得到
\[
\|F_M\|_2\ll_\epsilon R^\epsilon
(1+R^{1/2}M^{-3/4}\mathcal C^{1/4}).
\tag{5}
\]
下文所取的 $\mathcal C$ 保证 $Q\gg1$，边界可取 $Q\ge1$。

Dirichlet 逼近给出 $1\le c\ll\sqrt M$ 与 $c|\delta|\ll1/\sqrt M$，故 $\mathcal C\ll\sqrt M$。在 (4)、(5) 分别得到 $R^\epsilon(1+M^{1/8})$ 和 $R^\epsilon(1+R^{1/2}M^{-5/8})$，交于 $M=R^{2/3}$，共同的增长幂为 $R^{1/12}$。空间夹逼与 $M>R$ 的频段同[基础证明](12-integer-radius-rms.md)，界均对 $\tau$ 一致，得到 (1)。

不依赖 GRH 的补充：第 (4) 式亦可无条件保留。按记录 17 的频率分组估计，原侧截断余量的归一化均方平方为 $O_\epsilon(R^\epsilon(1+(1+M^2/R)/Y))$；均方和上确界的输入均无条件。有限主项沿用 (2)。因此对所有实位移均匀地有 $\|F_M\|_2\ll R^\epsilon(1+M^{1/8})$。反向的物理短壳逐点给 $O(R^\epsilon H)$，两者在 $M=R^{8/9}$ 相交，故原实位移定理的无条件版本为归一化均方根 $O_\epsilon(R^{1/9+\epsilon})$。
