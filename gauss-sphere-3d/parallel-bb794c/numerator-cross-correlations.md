# 只在模数方向作 Cauchy 后的分子交叉项

令 $P=(A\sqrt Q)^{-1}\sum_{a,q} C_a(q)w(a/A,q/Q)e(-na/q)$，$C_a$ 有界且周期 $8a$。令 $c>0$ 为足够小的常数，$1\le J\le cQ/A$，以非负光滑 $\beta(i/J)/\sum_i\beta(i/J)$ 平均所有平移 $q\mapsto q+8ai$。只对 $q$ 施用 Cauchy，将 $(a,i)$ 同时留在内和。放大 $q$ 的求和截断并取等于一的光滑覆盖，得到
$$
 |P|^2\ll \frac1{A^2J^2}\sum_{a,b,i,j,q}
   C_a(q)\overline{C_b(q)}\,w_0(a,b,i,j,q)
   e\left(n\left[\frac b{q+8bj}-\frac a{q+8ai}\right]\right).       \tag{1}
$$
右边在按 $q$ 合并时为非负数；单个交叉项为复数。$w_0$ 含归一化为常数级的移位权。所有位移碰撞 $ai=bj$ 的绝对贡献为
$$ \ll_\epsilon Q/(AJ)\,R^\epsilon .$$
事实上这样的四元组只有 $O_\epsilon(AJ R^\epsilon)$ 个，这是乘积 $ai$ 的约数二次平均。因此即使取最大的允许 $J\asymp Q/A$，此处的对角障碍只有常数。$a=b$ 的整组可以先按 $a,q$ 保留内和绝对平方，利用 $|C_a(q)|^2\ll1$ 去掉该权，再作两平移差的展开；实际得到以往 [整体周期差分](joint-difference-bound.md) 同型的上界乘 $1/A$。不同分子 $a\ne b$ 的交叉项仍需带符号分析。

在奇、无平方因子且 $(a,b)=1$ 的代表性子族中，模 8 因子分开后 $C_a(q)\overline{C_b(q)}$ 的奇部是单个原始实特征 $(q/(ab))$，没有 $q$ 的平移。对 $i,j$ 先作 Poisson 的连续驻相也可精确算出。以符号 $-na/(q+8ai)-\ell i$ 为例，换 $x=q+8ai$ 后相位为
$$ -na/x-\ell x/(8a)+\ell q/(8a),$$
故有效 $\ell>0$，中心量级 $\ell\asymp K=(RA/Q)^2$，作用量为 $-\sqrt{n\ell/2}+\ell q/(8a)$。另一变量给其共轭，留下线性 $q$ 相位 $(\ell/(8a)-m/(8b))q$。两个中心 $q_a(\ell)=\sqrt{8n a^2/\ell}$、$q_b(m)=\sqrt{8n b^2/m}$ 必须相距 $O(AJ)$ 才有同时的真正临界点。在曲率尺度 $K A J^2/Q\gg R^\delta$、支集平滑时，驻相可按固定阶展开；靠近支集边界用扩大覆盖。此时得到近似重合条件
$$ |\sqrt\ell/a-\sqrt m/b|\ll (RAJ/Q^2) .$$
这个条件也可直接由原始平移驻点方程得到。未平移的原始特征 Fourier 系数使双频率的算术核可显式写成一次 Gauss 和；若 $AJ\gg ab\,R^\delta$，$q$ 的局部 Fourier 积分通常只允许最靠近的完整余类模式，经过二次互反会恢复分离的字符 $(\ell/a)(m/b)$ 及固定局部相位。此项说明新表示与原先的对偶表述相容。对不同分子近重合频率的单点总和目前没有达到目标的估计。
