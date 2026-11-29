# 新增 Hessian 同一方向的近三角数判据；含固定文本外审

审阅 c12dce5 中 2113/simultaneous-hessian-directions.md（ea4cc19933cd879381826e41cfebbe0bf3b8970c）、并对照 jacobian-simultaneous-cauchy-audit.md（f01cfcd4d9ac5018af1793751c583b2ef02d7823）。原文给小新增空间的确切秩及一个三角数边界。此处先核查原命题，再扩充到整个临界带。扩充所用二次多项式代数分类是 Michiel de Bondt 已有的 Theorem 2.1；另给一个适合本题实数、复数的短证与普通 Grassmann 检验。原论文 [arXiv:1711.00904，第 2 节](https://arxiv.org/abs/1711.00904)。

**一、原结论与量词。** 令 $p=\binom{n+1}2$，$H\subset S=S^2V^*$ 为一般 $r$ 平面，$m=p-r=n+\delta$。任给 $d$ 维新增商空间 $B=T/H$，考察 $B\to S/(H+D_\xi)$ 的一般方向秩 $t$。对一般 $H$，先固定 $H$ 后允许每个 $B$ 选不同的实 $\xi$。记 $a=\dim(T\cap D_\xi)$ 的一般值，则 $t=d-a$。若 $a>0$，线性形式分解至多两种次序，故 $\mathbf P T$ 中的可分二次型至少有一支维数 $n+a-2$。一般 $\mathbf P H$ 与全部秩至多二二次型簇的交维至多 $2n-2-m=n-\delta-2$。当 $d\le n-1$ 时，前支维数至少 $d$，以余维 $d$ 的 $\mathbf PH$ 切它必须得到维数至少 $n+a-2-d$ 的非空交，故 $a\le d-\delta$。若 $H=0$ 则直接与 $\dim\mathbf P T=d-1$ 比较。结合维数下界得 $t=\min(d,\delta)$。大 $d$ 取子空间得 $t\ge\min(d,\delta,n-1)$；当 $\delta\ge n$ 取 $B$ 为固定 $D_\eta$ 的像，$d=n$，每个一般 $\xi$ 都漏一个 $\eta\xi$，故普适初始范围最优。交维在复数上判断，最终非零实系数子式也给实方向。固定整个 $d$ 层不能直接扣除可能被降维的复伙伴纤维，本组 leading-row-replacement.md 的最高行论证给此层联合秩下界 $(q+t)B_s$。

**二、三角数及其邻带。** 令 $J=T^\perp\subset S^2V$，$\ell=\dim J=m-d$。对 $x\in V^*$，令 $U_x=\{Ax:A\in J\}\subset V$，其一般维数为 $h$。二次映射 $x\mapsto(x^\top A x)_{A\in\text{基}}$ 的一般 Jacobian 秩就是 $h$；对偶给精确式 $t=d-n+h$。以下同时给 $\ell\le\binom{h+1}{2}$。若 $h\ge3$ 且
$$
                       \ell\ \ge\ \binom h2+2,
$$
则存在固定 $h$ 平面 $U\subset V$ 使 $J\subset S^2U$。等号 $\ell=\binom{h+1}{2}$ 时自然有 $J=S^2U$，恢复 2113 的 Veronese 情形；$h=2,\ell=3$ 也成立，见后面。相邻下界 $\ell=\binom h2+1$ 已有反例，取 $h-1$ 个变量的所有二次式，再添 $x_hx_{h+1}$。一般 Jacobian 秩为 $h$，但诸形式的全部像张满 $h+1$ 维，无法只用 $h$ 个变量。

**三、实或复特征零的直接证明。**

1. 工作在 $U_x$ 维数恒 $h$ 且某 $x^\top A x\ne0$ 的坐标开，置 $E_x=U_x\cap\ker x$，其维 $h-1$；$J_x=\{A\in J:Ax=0\}$ 维 $\ell-h$。若 $A\in J_x$，沿任一 $z$，$A(x+\tau z)=\tau Az$，所以固定向量 $Az$ 在每个非零小 $\tau$ 属于 $U_{x+\tau z}$。取极限并用对称性有 $\operatorname{im}A\subset E_x$。因此 $J_x\subset S^2E_x$，维数相减立即给三角数上界。其余维为 $c=\binom{h+1}{2}-\ell$。
2. 若 $c\le h-2$，一般 $z|_{E_x}$ 使 $\{Az:A\in J_x\}=E_x$。否则有非零 $\eta\in E_x^*$ 使 $(z|_{E_x})\odot\eta$ 落入 $J_x^\perp$。在 $S^2E_x^*$ 中，投影的 $c$ 维空间的可分二次型至多有 $c-1$ 维，每个非零式仅给有限个线性因子方向。因 $c-1<h-2=\dim\mathbf P(E_x^*)$，其因子不足以覆盖一般 $z$；$c=0$ 时为空。
3. 记 Grassmann 微分为 $L_z:U_x\to V/U_x$。第一步对 $A\in J_x$ 的常向量 $Az$ 还给 $L_z(Az)=0$。由第二步，一般 $z$ 有 $L_z(E_x)=0$，再由 $L_z$ 对 $z$ 线性得到对**每个** $z$ 都成立。另一方面对任意 $A\in J$，沿 $x+\tau z$ 微分 $A(x+\tau z)\in U_{x+\tau z}$，得 $L_z(Ax)=[Az]$。若 $x^\top A x=0$，则 $Ax\in E_x$，上式迫 $\operatorname{im}A\subset U_x$。这项结论在整个所选坐标开逐点成立。
4. 对任何 $z$，在 $E_x\cap\ker z$ 取非零 $w$（$h\ge3$），选择 $A\in J$ 使 $Ax=w$。另取 $A_0$ 使 $Q_0(x)\ne0$，其中 $Q_A(y)=y^\top A y$。令
$$
 A(\tau)=A-\frac{Q_A(x+\tau z)}{Q_0(x+\tau z)}A_0 .
$$
由于 $x(w)=z(w)=0$ 且 $A$ 对称，$A(\tau)=A+O(\tau^2)$。第三步在 $x+\tau z$ 保证 $\operatorname{im}A(\tau)\subset U_{x+\tau z}$，微分得 $L_z$ 消去整个 $\operatorname{im}A$。而 $\operatorname{im}A$ 不全含于 $\ker x$，否则由对称性 $Ax$ 必为零。结合它已消去 $E_x$，即 $L_z=0$。有理 Grassmann 映射在一般处微分为零，特征零给常值 $U$；也可在实小球取常值，再以多项式恒等外推。于是所有 $A$ 的像恒在 $U$ 中，证毕。

当 $h=2,\ell=3$，可另用 2113 的 Veronese 证明或 de Bondt 的定理。前者取一般二维线性片（含所选的标点向量，以 Euler 公式把它扩为微分满秩基），限制恰给全部三支二元二次式。整个二次映射的射影像即一条非退化圆锥曲线。其有理逆给互素同次的 $P,Q$，所有三支输出在适当实坐标中成比例于 $P^2,PQ,Q^2$；公因子为一迫比例为多项式，次数比较迫 $P,Q$ 线性。原文在任意三角数的同一论证也成立。实点时取一般实片，得到实有理逆，因此相应实平面存在，不能只由复平面数目作实结论。

**四、实际配对上的新检验。** 对给定的 $\ell$ 令 $h$ 为 $\binom{h+1}2\ge\ell$ 的最小整数，且 $0\le c=\binom{h+1}2-\ell\le h-2$。有一个 $\ell$ 平面 $J\subset H^\perp$ 其一般 Jacobian 秩恰为 $h$，当且仅当有 $h$ 平面 $U\subset V$ 使 $H\to S^2U^*$ 的限制秩至多 $c$。必要性用上述分类，充分性是在 $H^\perp\cap S^2U$ 中取 $\ell$ 平面并用三角数下界。实数版等价需要实 $U$；由复不可存在当然能推出实不可存在。固定 $U$ 时限制是任意矩阵，秩至多 $c$ 的条件余维为 $(r-c)\ell$（$r\ge c$ 且在满 $r$ 行图上取开）。所以
$$
                    (r-c)\ell>h(n-h)
$$
即足以在一般 $H$ 上排除所有这类 $U$；对**每个**余维 $\ell$ 的新增空间 $B$ 均得 $t\ge d-n+h+1$。未反推在相反不等式时必有实平面；实正定二次型自身就能妨碍全零限制。

例如 $n=6,q=14,r=8,m=13,\delta=7$。若远端添满 $d=8$ 个独立类，则 $\ell=5,h=3,c=1$，左式 $35>9$，故一次方向至少同时检测六个类，联合微分秩至少 $20 B_s$。只用 $d\le n-1$ 的通用截断及三角数粗界均只保五个。同一结论不预设确有这样一个等度量远端，也不声称其八个新增类全能一起读出。若 $d=1$，首篇统一简化仍只需 leading-row-replacement.md。

外审判定为上述量词下无致命错误或缺口；原文关于 $d=m-3$ 的判别正是 $h=2,\ell=3$ 的实平面。因子簇法和直接 Grassmann 证明均单独重建。de Bondt 给出整个分类的先行发表，本文的用途在于配对增量秩与普通 Hessian 开片上的统一排除。
