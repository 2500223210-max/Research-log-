# 一个三次图同时消掉各 n 次余子式：除最后一条对角线外的通用升阶

$n\ge7$，$1\le e\le n-2$，$p=n(n+1)/2$，$q=p-e$，$m=n+e$，$L_0=n(n-1)/2$。只用一个普通三次图，$n$ 阶原始完整度量 Jacobian 满射；保持普通二阶也可修正全部三次起的测量误差。因此一般普通 $n$ 阶首端的每个 jet 可选同一实际解析实现及 $\lfloor L_0/e\rfloor-1$ 个同时解析伙伴，所有端标点法形两两不同。对应 $A,K_0\ge n+1$。在 $e=n-2$、所有 $n\ge27$，再并 uniform-hyperplane-symbols.md 的上侧即
$$
 n+1\le A(n,p-n+2),\ K_0(n,p-n+2)\le n+2
$$
（两指标各自在这两个整数之间）。本构造针对有限特征点／平面产生的兼容方程，保留原 $e=n-1$ 尾线的困难。

**选择可插值的平方框。** 取 $m$ 个一般 $v_i\in V$，$V=\mathbb R^n$，任 $n$ 个独立、平方线性独立，记 $J=\langle v_i^2\rangle,H=J^\perp$。对每个 $h\in H$ 指定一个三线性对称张量 $A_h$，使
$$
 A_h(v_i,v_i,\,\cdot\,)=2h(v_i,v_*)F\qquad(1\le i\le m).
$$
这里 $v_*$ 为一般向量，$F$ 为固定协向量，两者亦是下文开条件的参数。$A_h$ 可对 $h$ 取线性：在配给所有 $m$ 个向量的三次齐式一阶值的映射上选择一个线性右逆。其满射来自 Alexander–Hirschowitz 双点定理，特征零一般 $m$ 个 $\mathbb P^{n-1}$ 的双点对三次式给独立条件，因为 $\binom{n+2}{3}\ge n(2n-2)\ge nm$（$n\ge7$），且三次的唯一异常为 $\mathbb P^4$ 的七个点。普通一阶齐次梯度有 $n$ 个坐标，按 Euler 恒等式恰包含射影点值及各切导数。实非空一般开由有理矩阵的满子式得到。这是本文用到的经典插值输入。参见 Brambilla–Ottaviani, *On the Alexander–Hirschowitz Theorem*, Theorem 1.1, https://arxiv.org/pdf/math/0701409 。后文的 Vandermonde 特殊框仅检验另一张常数矩阵秩；不在这类特殊点上调用双点插值。

取任意基 $h_a$ 的法图 $Z_a(x)=h_a(x,x)/2+A_{h_a}(x,x,x)/6$。故其常 Hessian 为 $h_a$，一次 Hessian 为 $A_{h_a}(\cdot,\cdot,x)$。真实普通伴随的切方程为 $T(\xi)\xi=0$。最高 $n$ 层的法条件给 $T_n(\xi)\in J$；由平方框最大子式（退化恰须至少 $e+1$ 个框一次式同时消失）、Buchsbaum–Rim 复形，低于 $n$ 次的静态余法为零，$n$ 次余法有下列无关系的基。对每个 $|U|=n+1$，取有序列组的带号极大子式 $c_{U,i}$ 并写 $\ell_i(\xi)=\xi(v_i)$，
$$
 T_U(\xi)=\sum_{i\in U}c_{U,i}
 \prod_{j\in U\setminus\{i\}}\ell_j(\xi)\,v_i^2.
$$
因此 $T_n=\sum_U b_U T_U$，系数 $b_U$ 为标量。

**读出单个布尔层的真实约束。** 每个 $|N|=n-1$ 的集合取递增次序，令 $L=N^c$，$|L|=e+1\le n-1$。选 $\xi_L\in V^*$ 消去 $v_L$，且在 $v_N$ 各项非零、$\xi_L(v_*)=1$。这可由一般位置和有限避开同时实现。取 $\eta_N(v)=\det(v_N,v)$。于是 $h_N=\xi_L\odot\eta_N\in H$。在真伴随的 $n-1$ 次法方程中按 $h_N$ 配常数行，代入 $\xi_L$。其中 $h_N:T_{n-1}(\xi_L)=0$ 来自切条件，不依赖下阶未知量。剩下的是准确的
$$
 A_{h_N}:\nabla T_n(\xi_L)=0.
$$
固定低二阶时该次数也严格高于二；同一约束仍有效。此处没有忽略扰动参数或在不同图间拼接伴随。

若 $U$ 未包含 $N$，则 $U$ 至少有三个 $L$ 中的元素；每项的一阶微分都还含一个消失因子。若 $U=N\sqcup\{i,j\}$，取 $i<j$，只剩 $v_i^2$ 项对 $\ell_j$ 和 $v_j^2$ 项对 $\ell_i$ 的微分。除去行公共非零因子 $\prod_{k\in N}\ell_k(\xi_L)$，得到
$$
 c_{U,i} A_{h_N}(v_i,v_i,v_j)+c_{U,j} A_{h_N}(v_j,v_j,v_i).
$$
因为 $i,j\in L$、$\xi_L(v_*)=1$，上述插值令 $2h_N(v_i,v_*)=\eta_N(v_i)$。记 $\epsilon_{Nij}$ 为把元组 $(N,i,j)$ 排成 $U$ 的符号，$\Delta_{N,i}=\det(v_N,v_i)$，则所余条目在一个全局符号下为
$$
 \epsilon_{Nij}\,\Delta_{N,i}\Delta_{N,j}\,[F(v_j)-F(v_i)].
$$

**满列是一个单独的开条件。** 上述矩阵条目是 $v_i,F$ 的多项式。取 $v_i=(1,t_i,\ldots,t_i^{n-1})$，实数 $t_i$ 互异，取 $F(v_i)=t_i$。每一有序子集 $B$ 的 Vandermonde 乘积记 $\mathrm V_B$，允许 $|B|$ 不同。则
$$
 \Delta_{N,i}=\mathrm V_N\prod_{k\in N}(t_i-t_k),\qquad
 \epsilon_{Nij}\Delta_{N,i}\Delta_{N,j}(t_j-t_i)
       =\mathrm V_N\mathrm V_U.
$$
因而经非零行列缩放，得到无符号包含矩阵 $\mathbf1_{\{N\subset U\}}$。在大小 $k$ 的子集上取正交标准基，$D$ 降一次，$U_+$ 为其转置。直接数删加同一元素或不同元素，$DU_+-U_+D=(m-2k)I$。因此在 $k>m/2$ 上 $D$ 单射（$\|Dx\|^2=\|U_+x\|^2+(2k-m)\|x\|^2$）。$m\le2n-2$ 时，$n+1$、$n$ 两层都严格大于中点；$D^2/2$ 即上述包含矩阵，所以满列。转回一般实框，满列开与三次一阶插值开、一般位置开同时取交。于是所有 $b_U=0$。

余下低于 $n$ 的最高项自上而下均由静态无低次余法排除，受限问题则止于三次；二阶及以下的必然规范不影响高误差。故真实 $n$ 阶原始满、固定二阶也满。接 vandermonde-mates.md 的低阶移动开、实 IFT 与 multi-ck.md 的多配对保阶解析实现，就得开头的普通首端量词。若 $e=n-1$，$|L|=n$，一般独立框没有非零 $\xi_L$ 同时消去全部 $v_L$；也正合 diagonal-perturbation-limit.md 所算 $\kappa_{n-1}=0$。

**边界。** $n=7,e=5$ 时 $\dim\operatorname{Sym}^3(\mathbb R^7)^*=84=7\cdot12$，十二个双点落于 $\mathbb P^6$；该等维情况不属于 $\mathbb P^4$ 的唯一三次异常。$e=1$ 时 $m=n+1$，恰有一个 $U$，布尔矩阵是全一的单列，二次框满足所用一方向核条件，读数没有空列。在 $n<7$，同一证明仍覆盖 $e\le\min(n-2,\lfloor(n-1)(n-2)/6\rfloor)$ 且 $(n,m)\ne(5,7)$ 的参数；这只是双点输入在该具体形式下的有效范围，较低维另有更强专门结果。其他组员已单独复查特征点测试、两项符号、布尔矩阵与 Hermite 开的接口。
