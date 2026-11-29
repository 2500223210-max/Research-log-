# 低靶维也用同一个中点闭合，去掉纤维上的 Wronskian

会话 20261129-2050-6f8bf0bb。作者推导及同组交叉核算，待外会话审阅。$1\le q<n$，测量是固定坐标方向的 $n$ 个平方速度。submersion-speeds.md 由切片普适关系得到 $\ker df\subset\ker dg$，随后沿纤维对 $\partial_1 f\otimes\partial_1 f$ 反复微分。以下避免该附加 Wronskian，低维和高维共用同一个缩减二阶行与中点步骤。对 $q<n$ 标点只需一般 $q(q+1)$ 阶的首端，比较端任意光滑。为完全明确，迭代行包含使用邻域数据，本引理不声称相同的单点有限测量 jet 已给伙伴全等。

对 $j>q$ 仅用切片 $I_j=\{1,\ldots,q,j\}$。该 $q+1$ 维切片上的普适多项式计数和最高阶变分见 submersion-speeds.md。要求在一般首端每个 $I_j$ 的任意 $q$ 个导数列都独立（非空有限开条件）。各切片唯一相依关系 $t=(t_i:i\in I_j)$ 于是处处没有零分量。在标点处原普适方程的非零主符号有
$$\lambda_i(\xi)=R(\xi)t_i/\xi_i,\qquad i\in I_j,$$
其中 $R$ 是共同非零有理函数，各 $\xi_i$ 独立。特别地，这 $q+1$ 个 $\lambda_i$ 在常系数线性关系下独立，因不同变量的倒数线性独立。普适方程对同测量伙伴的每个 $g^b$ 的最高变分分别给 $\sum_{i\in I_j}t_i\partial_i g^b=0$。这些 $n-q$ 个关系恰张满 $\ker df$，在整个好小块成立。因此 $dg^b=a^b\cdot df$，且 $a^b$ 唯一光滑（前 $q$ 列可逆）。到这里不需要解出局部因子 $h\circ f$。

固定一个分量 $b$，简写 $a=a^b$。在 $f$ 端以速度 $\phi a$ 变分，在 $g$ 端以 $\phi e_b$ 变分。沿第 $i$ 个测量的变分差精确等于 $2\phi(\partial_i a)\cdot f_i$，其余正好由 $dg^b=a\cdot df$ 在整个邻域消去。两端普适方程在相同测量值处的微分都杀掉各自变分。在切片标点令 $\phi=(\xi\cdot x)^s/s!$（$s$ 是方程的最高实际阶），即得 $\sum_{i\in I_j}\lambda_i(\xi)(\partial_i a)\cdot f_i=0$。由上述线性独立性，$(\partial_i a)\cdot f_i=0$ 对这个切片所有坐标成立。切片覆盖全部 $i$，故 $g_{ii}^b=a\cdot f_{ii}$。写
$$ e(u)=(du,\partial_{11}u,\ldots,\partial_{nn}u),\qquad E(f)=\operatorname{span}\{e(f^b)\}. $$
所得为逐点 $E(g)\subset E(f)$。$E(f)$ 为 $q$ 维，且因 $df$ 满秩，其第一分量为零的行只有零行。

任一标量 $u$ 满足 $e(u)\in E(f)$，其唯一光滑系数 $a$ 满足 $du=a\cdot df,\ u_{ii}=a\cdot f_{ii}$，即 $(\partial_i a)\cdot f_i=0$。令 $W=(v\cdot f-c)a-uv$。这些对角等式使 $f\pm\epsilon W$ 精确同测量。在任一点取小非零 $\epsilon$，好开条件对首端保持；用刚证的任意伙伴行包含，取行的和差即得 $E(W)\subset E(f)$。令 $c=v\cdot f(x)$。在该点对 $e(W^b)$ 减去两项 $a^b e(v\cdot f)-v^b e(u)$，余行第一分量为零，第二分量的第 $i$ 项是 $2(v\cdot f_i)\partial_i a^b$，故每项为零。各 $f_i$ 非零，可选同一 $v$ 避开所有垂直超平面，因此 $\partial_i a^b=0$ 全部成立。于是标量解是 $f$ 的仿射函数。给定两端任意共同测量，所有弦距缺陷 $u_y$ 的缩减行都在 $E(f)$ 中，且该行和函数值在 $y$ 处均零。满秩使 $u_y\equiv0$，所以有单一环境运动。这一收尾与高靶 directional-lengths.md 完全相同。

在以目标维数划分的三个范围，核识别的内容可以清楚区分：$q<n$ 用切片唯一一阶关系及其 $q+1$ 个标量主符号无常依赖；$q=n$ 用 $n+1$ 方向的满秩标架；$q>n$ 用投影法二次型和 $q+1$ 个方向。三者随后只需“任意伙伴的缩减行包含 + 一对精确正负扰动”的闭合。满仿射秩处的最后弦距一步同时排除离散、远处或在标点奇异的比较映射。本记录针对一般光滑芽；全域仍需强开稠密的好点稠密与过坏集拼接。
