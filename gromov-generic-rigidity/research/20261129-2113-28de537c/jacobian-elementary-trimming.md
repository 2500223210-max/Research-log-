# 源变量与生成元的两种截取，把二次子空间平方的宏观秩提升到实际满秩

以下在实数或复数上。写 $S^dV=\operatorname{Sym}^dV$。只使用 asymptotic-moving-gauss-planes.md 的宏观乘积秩作为输入。

**初等截取引理。** 设 $W\subset S^d V$，$d\ge1$，$0\le t<\dim V$。若一般余维 $t$ 平面 $U\subset V$ 有 $W\cap S^d U\ne0$，则
$$
 \dim W\ge\binom{t+d}{d}.
$$
因此严格小于此数时，一般截面之交为零。证明：在交维数局部恒定的一般 $U$ 取非零 $w\in W\cap S^d U$。取 $\lambda\in U^*$ 使 $w(\lambda)\ne0$，选补空间 $L$，$\dim L=t$。对 $a\in L$ 取 $U_a=\{u+\lambda(u)a:u\in U\}$。一般点所取常秩矩阵子式在 $a=0$ 邻域恒非零，故交空间构成向量丛，可连续选 $w_a\in W\cap S^d U_a$ 且 $w_0=w$。在 $V/\ker\lambda$ 中将 $U$ 的像记成 $\langle e\rangle$，取 $\lambda(e)=1$ 的代表。$U_a$ 映成 $\langle e+a\rangle$，故 $w_a$ 投影为 $(e+a)^d$ 的标量倍数，标量连续且在 0 不为零。对 $a$ 的任一非空开集，这些幂张满整个 $(t+1)$ 变量 $d$ 次齐次层：若一个齐次多项式在 $(1,a)$ 的开集恒零，全部系数均零。故 $W$ 的投影维数已至少为所述数。本引理的数值边界不能改为非严格：取 $W=S^d L_0$，$\dim L_0=t+1$，每个 $U$ 与 $L_0$ 至少交一条线。证明不需要通用初始理想，也没有把一个非零核元误当作在所有截面上不变。

**源变量截取。** 写 $p_n=\binom{n+1}2$，$m_n/n^2\to\alpha$，$0\le m_n\le p_n$。设 $\alpha>\alpha_*:=1/\sqrt{12}$。固定小 $\epsilon>0$ 并取 $\alpha_*<\alpha'<\alpha/(1+\epsilon)^2$。为每个所需整数 $n$，先取 $N=\lceil(1+\epsilon)n\rceil$，$m'=\lfloor\alpha'N^2\rfloor$。一般 $I'\subset S^2V^*$ 在这个源维的乘积余核对偶 $W=((I')^2)^\perp\subset S^4V$ 有 $o(N^4)$ 维。取 $t=N-n$，$\binom{t+4}{4}$ 的首项是正的常数乘 $N^4$，故对所有充分大的 $n$ 可用引理取 $n$ 平面 $U$ 使 $W\cap S^4U=0$。这恰是限制 $I'$ 到 $U$ 之后平方乘法满射，因为限制后的余核由对偶嵌入 $S^4U\hookrightarrow S^4V$ 计算。限制后的二次子空间维数至多为 $m'\le m_n$，可任意补齐。得到一般 $m_n$ 平面的平方严格满 $S^4U^*$，不只是余核次主项。也可从一给定余核维数 $b$ 直接选最小 $t$ 使 $\binom{t+4}4>b$，得到损失 $O(1+b^{1/4})$ 个变量的量化版本。

**生成元截取。** 若 $\alpha<\alpha_*$，在同一 $n$ 取 $\alpha<\alpha'<\alpha_*$、$m'=\lfloor\alpha'n^2\rfloor$。一般 $I'$ 的乘法核
$$
 W=\ker(S^2 I'\longrightarrow S^4V^*)
$$
有 $o(n^4)$ 维，在此应用的是环境空间 $I'$ 本身，而非源 $V$。取 $t=m'-m_n$；$\binom{t+2}2>\dim W$。引理给一般 $m_n$ 平面 $I\subset I'$ 使 $S^2I\cap W=0$，即规定生成元数的原乘法严格单射。若只需给定 $I'$ 的弱亏秩见证转为一个满列见证，损失至多 $O(1+\sqrt{\dim W})=o(n^2)$ 个生成元。两边见证各给非零真实最大子式，从而在完整 Grassmann 流形的非空一般开集成立。$\alpha=\alpha_*$ 的序列未由本引理升级；有无满秩需另看距离和宏观余项的定量关系。

**正 Gauss 几何的精确有限维推论。** 固定一般标点，$I=H^\perp$，$m=\dim I$，$B=\binom{n+3}4$，$b=\binom{m+1}2$。在 rank-$r$ 的实正半定支撑上，局部同 Gauss Gram 总纤维维数为 $B-\dim I^2$，动行空间的局部像维数为 $D=\dim(IS^2)-\dim I^2$，两者之差是固定行的正 Gram 自由度 $e=h_4(n,m)$。这里的“局部”须在一般常秩片使用。因而对每个严格区间的序列、所有充分大**有限** $n$：

* $\alpha>\alpha_*$ 时，$I^2=S^4$，所以一般首端附近 Gauss 的正 Gram 纤维为离散，$D=e=0$。由此不单独断言不存在远端离散伙伴。
* $\alpha_4<\alpha<\alpha_*$，$\alpha_4=(1-\sqrt{2/3})/2$，则 QLLL 的严格阈上给 $IS^2=S^4$，而 $S^2 I\to S^4$ 单射，故 $D=B-b$、$e=0$ 均精确。
* $\alpha<\alpha_*$ 的全侧均有 Gram **总**纤维维数 $B-b$。对于 $\alpha<\alpha_4$，动行维数的精确恒等式是 $D=B-b-h_4(n,m)$；若要把这一层化为只含 $n,m$ 的封闭式，还要确定一般理想的四次 Hilbert 函数的有限值。单由 $I^2$ 满列并不能推出 $IS^2$ 的全部核皆为交换关系。在此处不可用一个仅知归一化极限的 $h_4$ 填进精确公式。

这一精确截取不需要知道宏观亏秩的收敛速率，代价是结论只适用于离临界密度有固定间隔的序列。
