# 任意余量的低收缩秩：归纳审阅、尖锐高支与文献范围

令 $I\subset W$ 维数 $n>0$，$W$ 具非退化复对称型，$c=\dim W-n$；不要求 $I$ 非退化。准确归纳命题需允许独立指标空间 $P$：给线性族 $M_y:I\to W$，其在 $I\times I$ 的配对自伴，并且 $\langle M_yu,M_zv\rangle=\langle M_zu,M_yv\rangle$，则有非零 $u\in I$ 使 $\dim M_Pu\le F(c)=2c^2+c+1$。源对称平坦型且有单射收缩时，用该收缩把源识别为 $I$ 得推论。归纳后的指标空间往往不是 $I$，不能要求仍有正则收缩或仍有源对称性。对实输入此证明只保证复方向。

**四个独立块。** 取 $N=I^\perp$, $U=W/N$。任一自伴延拓的自由为 $\mathrm{Sym}^2 N$；$B_y:N\to U$ 是 $M_y|_N$ 模 $N$，不随延拓变。交换子的混合部分为 $Q_{yz}\in N\otimes U$，Jacobi 投影给 $\sum_{cyc,\alpha} B_x^\alpha\odot Q_{yz}^\alpha=0$。若四个 $B$ 的共 $4c$ 个列向量独立，则一般四元组都有此性质。三指标恒等式模 $E_i+E_j$, $E_i=\operatorname{im}B_i$，令 $Q_{ij}$ 各列落于 $E_i+E_j+E_k$（比较 $E_k\otimes U/(E_i+E_j+E_k)$）；再换第四指标便落于 $E_i+E_j$。由独立性唯一写 $Q_{ij}=B_i a_{ij}-B_j a_{ji}$。Jacobi 的 $E_i\otimes E_k$ 块给 $a_{ij}=a_{kj}^t$，固定 $j$ 与其余三个索引互比得这些矩阵相同且对称。故一般 $x$ 时 $a_{xy}$ 与 $x$ 无关。固定一个一般 $x$ 后从 $Q_{xy}=B_xa(y)-B_ya(x)$ 用固定左逆求出线性的 $a(y)$，恒等延至所有指标。用这组对称矩阵调整延拓消去混合交换子。余部 $R_{yz}\in\bigwedge^2N$。剩余 Jacobi 在 $N\odot W/\mathrm{Sym}^2N$ 中成为三组 $B_i R_{jk}$ 的和。一般三组 $E_i$ 直和，而每个 $B_i$ 单射，所以 $R_{jk}=0$，再由多项式恒等延至所有指标。可换族共同不变的 $c+1$ 平面与 $I$ 有非零交，因此高支界为 $c+1$。$c=0$ 即通常的共同特征线。

**其余情形。** 最多选 $m\le3$ 个块，使全部 $mc$ 列独立；其像和为 $U_0$。模 $U_0$ 后各 $\overline B_y$ 的最大秩 $\rho<c$。在一个取到最大秩的指标 $y_0$，取非零 $\nu\in\ker\overline B_{y_0}$，对曲线 $\overline B_{y_0+t z}$ 的最大子式或常秩定理给 $\overline B_z\nu\in\operatorname{im}\overline B_{y_0}$ 对所有 $z$ 成立。因此 $a:=\dim\{B_y\nu:y\in P\}\le mc+\rho\le4c-1$。若 $\nu\in I$，选 $u=\nu$ 得秩至多 $a+c\le5c-1\le F(c)$（$c\ge1$）。否则取 $P_0=\ker(B^\nu)$，余维为 $a$。自伴性给 $M_{P_0}I\subset\nu^\perp$。若 $\nu$ 非迷向，在非退化 $\nu^\perp$ 中原 $I$ 的余量为 $c-1$，递归再加 $a$，至多 $F(c-1)+4c-1=F(c)$。若 $\nu$ 迷向，$I$ 在 $\nu^\perp/\langle\nu\rangle$ 中仍单射，余量 $c-2$；商前后各内积相同，故平坦与配对自伴保留。取商贡献 $F(c-2)$，抬回损一维，再加 $a$ 得 $F(c-2)+4c\le F(c)$。此种情况必 $c\ge2$。这覆盖任意退化根空间，且不把在商上可取的方向误当作某个余维一的源子空间。可用已证 $c=2$ 的九维界改善后续递推常数，未声称二次一般上界最优。

**高支的实尖锐模型。** 取 $n+c$ 个不同实节点 $t_i$，$V$ 为次数小于 $n$ 的实多项式，$W$ 为通常欧氏空间，$\beta(x,y)_i=x(t_i)y(t_i)$。它对称平坦，常数 $x_0=1$ 的收缩单射。非零复多项式 $e$ 最多消去 $n-1$ 个节点，故其收缩最小秩为 $\min(n,c+1)$，可用恰过 $n-1$ 个节点的多项式达到。尤其这不是由不定度量才产生的障碍。若 $n\ge4c+1$，四块独立分支本身就能实现此尖锐值：令 $w_i=1/\prod_{j\ne i}(t_i-t_j)$，则 $N$ 是各 $(w_i P(t_i))_i$, $\deg P<c$，由 Lagrange 插值的最高次系数恒等式及维数可证。延拓 $M_y$ 取逐节点对角乘法。选 $y=z^c,z^{2c},z^{3c},z^{4c}$，这些块连同 $N$ 正好是加权评价的 $0,\ldots,5c-1$ 次单项式族，节点数足够保证独立。低支是否也总满足 $c+1$ 没有由本递推证明。

**文献定位。** 查得 Moore 的原始工作 “Isometric immersions of space forms in space forms”, Pacific Journal of Mathematics 40 (1972)，第一节直接讨论 exteriorly orthogonal symmetric forms；Dajczer–Florit 的 “A counterexample to a conjecture on flat bilinear forms” 开篇陈述平坦到满值空间 $W^{q,q}$、$q\le5$ 时共同零空间的下界，并研究扩大签名后的反例。可核文本：

- https://msp.org/pjm/1972/40-1/pjm-v40-n1-p17-p.pdf
- https://luis.impa.br/papers/ejemplo.pdf

共同零空间要求同一方向消去全部指标；这里已有单射收缩，本来就不可能有非零共同零方向，结论只给一个低维而可非零的像。这里可不满值、可用非对称指标族，且 $c$ 是指定像对子空间的余量。所查原始文献未检出上述按 $c$ 的二次通用界，也未检出足以推断该界最优的既有反例。此为有限检索范围内的辨别，不作首创断言。
