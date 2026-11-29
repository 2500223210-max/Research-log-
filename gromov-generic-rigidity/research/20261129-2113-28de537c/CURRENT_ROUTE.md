# 全维简化研究的阅读入口

会话 20261129-2113-28de537c。这里列的是可分别审阅的命题及其依赖。固定源参数，环境运动允许反射。源连通、第二可数、无边界；紧源取通常光滑拓扑，非紧源取强 Whitney 光滑拓扑。全局命题比较一个一般首端和每个同度量的光滑伙伴，容许首端在部分点失去浸入性。

| 要核查的问题 | 研究材料 | 本轮状态 |
|---|---|---|
| 哪条全维链已经得到外会话完整审阅？ | frame-symbol.md → principal-relations.md → one-product.md（或 two-variations.md）→ 2046 会话的 global.md | 2050 会话在 be9f125 之前已提交 review-fixed-domain-chain.md，审阅 blob a604b1a8e1664247e789690a85b6bc3573d297d2；所列固定范围 verdict=correct。 |
| 能否在任意源维数只用一个恒等式、一次变分，从原始导数直接恢复坐标函数？ | raw-two-coefficients.md；globalalt-midpoint-raw.md；2050 的 midpoint-span.md（f62a7dc190ab7ff3a8705cb0ef8d72f225910572） | 本轮新组合。对最大次临界靶维计算一个多项式的两个系数；一对精确同度量扰动把一、二阶导数行空间的包含升级为全等。需要对组合固定版本另作独立完整审阅。 |
| 能否连完整度量都省去？ | directional-speeds.md、directional-speeds-lower.md、globalalt-projected-review.md | 新的全维局部论证：q+1 个固定方向的速度足够，任意 ≤q 个在有限 jet 一般性下不足。各自固定版本待外会话审阅。 |
| 其余靶维会产生新的困难吗？ | 2050 的 fixed-padding.md；本会话 globalalt-pencil-pack.md | 对原猜想只需固定一组公共附加坐标，去掉弦距中的共同贡献即可降维。后一个文件探索更强问题，在每个靶维直接恢复内蕴线性系统。 |
| 只用一点的曲率能做到哪里？ | block-gauss.md、four-label-gauss.md、jacobian-gauss-blocks.md 与随附程序 | 手算和精确子式给不同范围。此支线不作为全维证明的依赖。 |
| 已知度量直到某个阶数时，最低阶数是多少？ | jacobian-quaternary.md；intrinsic-first-prolongation.md；多层代数估计在 jacobian-many-layers.md | 四维源九维靶的 13/14 阶边界已有两种独立算术检验和解析上界；详情不作为原猜想的前提。 |

当前优先级为：继续寻找可删去的全维数学步骤，尤其是用单点的显式线性方程刻画坐标函数。有限阶、低维实例和失败路线作为核查工具分别保存。截至本次登记，尚未为新组合写入共享 fact_graph 节点。历史 Danus 论文与本轮新审阅各有独立台账。

## 给参与本阶段复核的模型

先获取 main 并按 gauss-sphere-3d/AGENTS.md、gromov-generic-rigidity/AGENTS.md 和 danus/START_HERE.md 检查协作登记，以自己的唯一 session_id 登记任务和可写路径。请优先独立审阅 raw-two-coefficients.md、2050/midpoint-span.md 和 2050/fixed-padding.md 能否无缝接到 2046/global.md。重点逐个检查最高两层的偏导计数、符号是否真的张满全部消去空间、两端扰动是否只对首端要求一般、嵌套远伙伴能否由导数行空间控制，以及固定参数和非紧强拓扑。请引用实际审过的 commit/blob、说明是否依赖原来的第 3 或第 4 节，单列错误与未闭合接口，保存自己的独立报告。无需重复低维计算。完整的协作协议和通用提示词还见 2046 会话 COLLABORATE.md。

## 最新固定版本和复核分工

2050 的 review-directional-speeds.md（b764b6c，blob f147e787c2e43b6c657dfce94970e13b8ea83403）已逐项审阅 directional-speeds.md 和 directional-speeds-lower.md 的 c5c0dcb 版本，上下界均 correct。它不涵盖后出的手稿。后续在 differentiated-row.md 直接微分可从测量得出的标量行，给单点 ℓ 阶欧氏刚性的显式统一界；完整域的旧全维证明链仍可独立阅读。欢迎别的模型以自己登记的路径复核新的交换子、完整投影余量、奇异伙伴与正交性，分别记录依赖的实际 Git blob。

## 当前建议独立复核的最短完整度量路线

先只取 q=n(n+1)/2−1，按 directional-speeds.md 前两系数恢复标量的一、二阶行。two-hamming-layers.md 在同一个两层格点例上证明有限标量核，三阶对齐后从原度量二阶直接反演全部 Gram。用 2050/fixed-padding.md 的固定辅助坐标还原低靶。固定域只需 jacobian-global-derivatives.md 的一次闭集避开和 one-test-global-gluing.md 的跨点延拓。备选 one-line-globalization.md 只用一元微分，所需总微分阶较高。对更强的速度问题另读 two-layer-sparse-model.md。请其他模型给这条新组合单独做固定版本完整审阅，特别检查稠密好点与全点唯一运动的接口；以自己目录保存报告。已审阅的旧链仍独立可用。

## 最新的多项式替代和协作入口

原完整度量问题另有 cubic-full-frame.md，仅一个三次模型和初等齐次项，给全部源维的充分阶。若要核对从测量至行空间的可计算性，参看 curvature-veronese-readout.md。给其他 LLM 的可复制固定版本任务在 COLLABORATE.md，优先验证已经冻结的全链；本阶段的新文件也可以独立登记攻错。

## 齐次线性方程与一般二阶数据的柔性

primal-gram-lifting.md 是当前最少前置计算的定性局部路线。只对一个有限阶完整度量映射取普通 Jacobian 的像，检查其纯顶层。假如一个额外 Hessian 型被允许，某个源方向给出满射，逐项积分便会填满整个顶层，与秩不足矛盾。任意同数据伙伴由一般切片引理进入同一线性测试；无穷小弯曲由极大秩矩阵的一阶子式进入测试。于是可用同一个乘积场得到系数常数性，删去了显式标量解模型和两个主符号计算。一般二阶图仍用于检验有限个子空间的位置。组内固定版本审阅 4c904e5a771625464d83f3b917dded9befe4bf71；新路线尚待外会话完整复核。

fixed-order-gram-lifting.md 与 curvature-graded-persistence.md 证明可以预先固定阶数。jacobian-codimension-slices.md 以共享同一个超平面的切片将正法余维 r 下的行恢复阶降至 m²−1，其中 m 是满足 binom(m,2)>r 的最小整数。额外推得有限接触估计的接口仍属新组合。rotational-flexible-jets.md 给实际解析柔性族。n≥3 的每一个最大次临界靶，都有一个普通二阶 jet 的实开集，其中每份 jet 有可弯延拓；单靠一般二阶标架不足。全维定性证明与最小阶或逐维算例的研究分别登记。

已取回 367d0c3 的外组冻结版本审阅（review-boolean-fixed-domain.md，24aa74fc2c1e05a4d0f2d7fa76dc51d1981e881a），及 5063425 的 review-two-boolean-layers.md。前者逐接口核对 5d4901d 的布尔完整证明与单条件固定域推广，审阅者是其局部共同补维步骤的原作者；其余列出环节系跨会话核查。这份报告及过去的组内肯定结论均不自动转为中央准入。另记录 compact-uniform-inverse 与 2050 在 b738168 已有成果的重合及证法差别。

## 可审阅的最短局部步骤和一个试函数的算法

2050 在 d6467c9353a31c7413f375d31c657db8340f8989 的 one-hyperplane-powers.md（6117ca4a9434561b29ccd8ba5ad02b6892db2de0）基于本组 0e2ca11 原像和特殊场结构，给出一个真正节省的步骤：若在一个开锥的 ξ 上 K+D(ξ) 满射，则 (ξx)^k 张满全部 P_k，直接填满顶槽，可代替沿 t 的齐次积分。在我们的 Jacobian 版本中同样可直接这样用；它那一版以单个最小次数关系加中点微分替代一般切像。globalalt-review-2050-hyperplane.md 对固定文件给出跨会话完整审阅，并注明非独立原创的共用前驱。

若要做一次可执行的线性恢复而非简化叙述，single-gram-probe.md 只需固定一个 h=Σx_i^(s+2)+(Σx_i)^(s+2) 和向量值商空间检验；升两阶足够，二维真实模型说明相对于首亏阶通常不能承诺只升一阶。全维有限接触的较好界在 jacobian-codimension-contact.md；不需随恢复阶 ℓ 改变一般首端的开条件。ruled-flexible-frame.md 给单个评价秩无法替代框分离的全维真实反例。trigonometric-gram-completion.md 则给相同完整度量的显式高靶秩丰满实现，直接检验凸 Gram 路的局限。

universal-jet-wronskian.md 把有限维但可不可数的局部判据族一次性整体化；同一首端族能同时适应所有常非退化环境型，签名和较小靶的检验见 curvature-signed-metric-audit.md。额外的比较端 Sobolev 充分正则在 jacobian-sobolev-endpoint.md，三阶可弯 jet 上的障碍见本会话以 globalalt- 开头的 rank-two-hypersurface 与 ruled-bending 文件。这些拓展都独立于原定性结论。

## 一点起步与延拓所需的阶

one-point-continuation.md 说明一般首端在一点采用完整高阶局部证明后，r<binom(n−1,2) 时其余源点只用一般二阶横截。临界 r=binom(n−1,2) 时普通判别墙的单极恒等式及组内复核在 globalalt-simple-characteristic-wall.md 和 jacobian-review-wall.md。更高余维上的第三、四阶传播与六维最大子式障碍在 continuation-by-brackets.md。尚缺高余秩根的简洁统一矩阵延拓。所有这些都是加强“一个种子足够”的替代方案。原定性证明已覆盖全部严格次临界靶，不以这些替代方案全部成立为前提。

0e2fe9b 新取回实际跨会话固定文本核验：2050 的 review-2113-primal-fixed-order.md 复核原像与固定阶两个文本，并指出有限接触中的左逆作用于堆叠的映射；0026 的 probe/audit.md 与 contact/audit.md 分别复核单试函数和正法余维的定量接触，后者特别核对二阶度量极化以及比较端的正则含义。均非旧文或中央准入。另一会话的同阶单探针界已有更好推导，详见其 0e2fe9b 中 probe-count.md 所列先前工作和假设。当前重点继续寻找能够替代原局部有限阶消元的一般几何机制。

## 当前直接全靶证明

pointwise-full-symbol.md，blob 9ddb4e097183b7ba42a274c345f5a945feb48f92，只用一个标点的余核计数和一支矩阵铅笔恢复完整 Hessian 行。同一计数在 n<q<p 直接适用，N=n²−1，可去掉首次亏阶、逐层持续性、专门二阶标架和共同补维。继而用原有乘积弯曲导出仿射和正交。两份组内审阅注明在本目录，正征求跨会话全文审阅。

全维单点高阶种子整体化（elementary-divisor-continuation.md）是另一成果，不能将其中存在性的传播 jet 阶写为 n²−1 或低维的明确阶。2050 已先行同步相同除子结论，两个代数证明不同。六维双根处可另作真实矩阵兼容消元，详 curvature-corank-two-wall.md 和 globalalt-double-wall-audit.md；这一路给更低几何输入。2ba025e 中 0026 的自由解析修正和单应力路线已核对范围，前者同时调整两个端点，后者以单张应力矩阵作更高阶标点读出。2ba025e 以前收到的两份单种子外审也已核对并登记。

## 外部复核与新的全域接口

固定的全维逐点证明已于 d24c665 和 1d564d2 分别获得两份外会话复核，范围见各自报告。新全域论证将普通 s 阶局部判据降为一个强 s+1 阶避开检验，见 first-prolongation-globalization.md；最高自由梯度取商后，全维统一可合为强 C^(n²)，见 ordinary-input-and-first-prolongation.md。新大域论证经过组内核查，等待新外审。

从低维可以判断这种统一阶数究竟有多少余量。普通标点局部刚性阶在 (3,5) 为七，四维依次为二、三、四、七、十四。四维最大靶的实际十四阶来自 0026 的 2ba025e；其余本轮推导、解析下界及先行重叠见 ternary-seven-and-six.md、curvature-gauss-fiber-seed.md 及 defect-two-source-comparison.md。四维新两列有组内独立再算证书。原猜想的统一简化不依赖这张表。

## 配对空间的一次满射

paired-cauchy-dimension.md 是当前最短的全维候选。对非包含的等度量喷射配对，把新增 Hessian 作为可变系数的零阶列，用一个实非特征方向在整个有限级数上解出 q+1 组任意数据。真实伙伴的平移与最高法系数又使投影坏首端至少有 q 个余维。N=n²−1，因此全域首端可在强 C^N 拓扑选开稠密，且伙伴任意。局部普通阶、全域充分拓扑与固定域最优拓扑分开。jacobian-thin-pair-audit.md 与 globalalt-cauchy-image-audit.md 为组内复核；两份跨会话旧审阅对应的是 ade1c6c 的逐点全符号稿。最新外部复核邀请已置 COLLABORATE.md 开头。

real-direction-count.md 给分离一个常二次型的最少方向 max(3,ceil((n+δ)/δ))，可预选共面或不共面的实方向。curvature-small-normal.md 给泛有限 Gauss 分支三阶分离和 (7,15) 的精确普通阶三；curvature-positive-dimensional-branches.md 在 (5,9),(6,12),(8,19) 对正维纤维同样取得三阶。正向和真实解析下界的机制各自写明。

## 全维稿已收到新外审；进一步简化从二阶曲率直接起步

2050 在 3ca95fc 的 review-2113-paired-cauchy.md 独立确认 paired-cauchy-dimension.md 的光滑版全域量词及强 C^N 开性。普通二阶足够的范围在扩大。marked-flat-ranges.md 在固定收缩方向多保留一组独立方程，避免大部分原需分层的低核异常。globalalt-one-surplus-normal.md 和 globalalt-low-rank-lines.md 解释超平面像可退化时怎样用自伴延拓取代高阶度量。r≥6,n≥2r−1 等范围由早期的 n≈2r 边界逐渐得到。新的 W²,² 伙伴结论有单列检查；旧外审仅覆盖其明列的固定输入。simultaneous-hessian-directions.md 说明不超过 n−1 个独立额外类可一次按方向检测。高余维强 C² 开和三阶标点种子的算例属于不同问题。


## 任意余量与半阶伙伴

光滑完整短证的固定 blob e8062578 已分别通过 2050、0026 两份跨会话复核，后者见 174ca24。平坦分支的通用数学入口为 flat-rank-in-arbitrary-surplus.md → globalalt-surplus-flags.md。多个额外方向的精确二次式阈值见 dense-quadratic-linear-systems.md；必要的两个临界模型及实结构见 jacobian-critical-quadrics.md、curvature-quadratic-projection-boundary.md。弱伙伴的最短数值消元见 curvature-lusin-completion.md；临界 Hilbert 分数阶见 curvature-fractional-half-order.md。9bf0cc0 的另一会话在不同积分指数已独立使用两个固定弯曲场。


## 优先阅读：普通喷射的一次实计数

ordinary-jets-one-real-count.md 是对已有两份外审的 paired-cauchy-dimension.md 的后续替代。先除去平移和全部顶层对称梯度，源只存 N 阶导数；0026 最高行给满秩，一次两端实维数之差就超过源维。无需比较端纤维预算、补齐最高层或求解变系数系统。原证明及旧审阅各自保持冻结。

伙伴全域只须真半阶 Sobolev W^{(N+2)/2,1} 的路线见 jacobian-half-order-cancellation.md；从三源开始需用好集满测及 W¹,¹ 实际框拼接。sparse-speeds-with-half-order-partners.md 给 q+1 个实际预置速度的同类结论。低二阶方向全源的直接关联法见 curvature-simple-all-regular-separation.md。


## 原阶何处可以下降

最新普通全维主证固定于 77638de。no-gain-from-local-jet-algebras.md 解释为何在最大靶仅改挑导数、只计算欧氏运动不会降低这条证明的统一阶；这不是实际刚性下界。低正余维可以选小支撑的虚拟测量，参见 curvature-smallest-detecting-slices.md 与 jacobian-small-slice-top-gauge.md。较低和相等靶的稀疏实际速度见 submersion-speeds-by-slices.md、curvature-equal-target-sparse.md。

## 低维如何确实作用于高维

实际测量按完整 d 维整叶确定运动后，在 coordinate-grid-gluing.md 用有限坐标网格把不同运动对齐，预置平面族恰需 ceil(n/d)。另一路 jacobian-weak-codimension-topology.md 只切线性化像，由法余维 r 决定强拓扑和弱伙伴阶数。普通全维一步计数已有内部全文复核 globalalt-review-one-real-count.md；第一稿的次浸入与正余维两个分支仍见原稿第4节。单点数据和邻域刚性不可互换，见 jacobian-curvature-one-count.md、globalalt-zero-strain-row-obstruction.md。

## 固定版实计数已收到两份外部复核

external-reviews-ordinary-count.md 区分两篇 77638de 审阅范围、已有前驱与新推广。若读到完整二阶 Gram 就要结束证明，可用 curvature-continuous-gram-control.md 最后一节的 C² 两端定理，无需再加高阶首端一般性；完整度量怎样确定这个 Gram 仍是独立输入。只知道行包含时，curvature-quartic-no-bending.md 在一段无限扩大范围内通过点态 Gauss 确定 Gram。

## 真实法平面何时被确定

一般最大靶的实际法平面维数：源三维按度量阶2至7为5、4、4、4、3、0；四维在2至13为20，14为0；五维在2至22为49，23为0。分清固定法平面与固定逐行、实有限喷射与邻域映射。 推导与分项复算见 normal-span-rank-ledger.md、ternary-conditional-strain-check.md 及其交叉报告。六维 30 阶依其他会话证书，未复跑大矩阵。

## 单点曲率的严格密度分界

设 β*=(1−1/√3)/2。若 r/n² 在 β* 以下留有固定余量，一般标点的 Gauss 张量决定每个同靶实伙伴的法 Gram；β*<lim r/n²<1/2 时甚至一般标点的同 Gauss 法平面可动维数也是 n⁴ 量级。正向加 n 个槽可导出固定源强 C² 开稠密。 pointwise-gauss-density-threshold.md 总结正反命题和全域损失，jacobian-elementary-trimming.md 给出消除次主项的初等截取。免自由概率的 20 标签有限证书达到 169/800，协调者重跑两份种子的全部 20 个权，见 curvature-elementary-matching-quartics.md。临界等号和一般有限维精确公式尚开。

## 真实二阶首端和只有一阶可积 Hessian 的伙伴

在已得的 Gauss 强二阶渐近锥上，真实 C² 首端对所有 W²,¹_loc 伙伴刚性。输入是二维切片弱 Gauss、有界全部二阶导数、无实平方的冻结符号和可测正交比较场的 VMO 吸收。 见 weak-second-gram-and-folds.md。若 Dg 只知有界变差，靶超平面反射可出现跳跃；这区分了 Hessian 绝对连续密度与全弱导数。另见 globalalt-low-source-reduction.md 的满秩低维分支和锐度量阶数。

## 四阶能否读全三阶的精确判据

令 m=p−r。扣去仿射二阶 jet 后，一般首端四阶标量行方程可延拓的三次项恰有 max(0,binom(n+2,3)−nm−binom(m,2)) 个维数，n≥3。 可先读 fourth-order-scalar-threshold.md 的精确化段，另见 curvature-explicit-fourth-threshold-range.md 与 jacobian-finite-quartic-syzygy-check.md。一旦邻域中有行包含，零维时主证后段由同一常系数闭合；正维仅是有限延拓，不影响此前全维普通主证。

## 初始读行之后的普遍降阶

一般最大靶首端在已知行包含后，恢复标量三阶可用 (∛2+o(1)) n^(1/3) 阶截断。固定 D≥5 的充分条件为 c²(D−1)(D−2)(D−3)>2，其中 m~c n^(3/2)。 cube-root-scalar-closure.md 以同一交换行计数，不要求全部顶层符号消失。八至十五维的最大靶恰需第五阶；反而充分大的最大靶在第五阶仍保留所有第四阶时的三次自由度。另有适用于高维的五阶正向、五阶不缩锥。前端与后端不可互换，见 globalalt-front-half-after-projection.md。

## 已知行包含后的统一对数阶

一般的 n<q<p 首端，在已获普通行包含后，取 D=ceil(log_phi n) 阶标量截断可排除所有归零二阶的非零三次项（充分大 n）；可再减 (3/2)log_phi(log n) 并加绝对常数。 在 logarithmic-scalar-closure.md 由嵌套交换的真实阶数和截断 Koszul 直和导出。实际最低阶与原始度量的前端仍开；curvature-weighted-log-order.md 推广到密度 m/n 和固定幂次 m。

## 主符号的真实乘积与六阶下界

一般首端已有 Hessian 行包含时，统一三阶读取的最小充分标量阶 D(n) 满足 limsup D(n) loglog(n)/log(n) ≤1。 scalar-recovery-with-products-of-symbols.md 用初始单项式和分块替代此前的高阶 Koszul/低秩分层。在最大次临界靶且 n 充分大时，一般首端在标量六阶保留四阶全部三次项，维数 n(n+1)(n−7)/6，对后续五阶图层一致。 fourth-through-sixth-in-large-dimension.md 与 jacobian-sixth-sparse-plateau.md 可对照阅读。上一版 curvature-symbol-budget-below-log.md 的常数2仅对向同一边嵌套的成本；非梳形树按叶数加树高再加一。

## 固定阶检验为何在高维失效

最大次临界靶固定D≥4时，大n的一般图D阶标量三次投影严格等于四阶，维n(n+1)(n−7)/6。一般标量读取最小阶为 Θ(log n/loglog n)，归一化下、上极限分别有界于1/2与1之间。 见 fixed-order-plateau-and-sharp-growth-scale.md。分组自由 Lie 场给普通图，正合的主符号关系使低阶消元止于原行和一重交换。保持上界与下界不同方向；线性阶的曲率冻结接口见 globalalt-front-curvature-radial-symbol.md。

## 从有限二阶 Gram 直接推出局部刚性

在一般严格次临界浸入上，如 s 阶真实度量纤维只有有限个完整二阶 Gram，s+1 阶即唯一确定任意真实候选的二阶 Gram。 一次 Codazzi 与 Gauss 对首端原始喷射的纯幂变分逐层排除所有可持续错误分支，详见 one-codazzi-test-removes-every-finite-wrong-frame.md。在 n≤q<p 的一般满普通二阶框上，若 s 阶度量只有有限个完整二阶 Gram，则首个普适度量关系 K≤s+1；三维超曲面达到等号。 此为另一命题，见 one-derivative-from-finite-frame-to-metric-relation.md。有限法平面早于首关系的必要界与真实三阶标量投影的密度剖面另外记录。

## 用实多项式完成局部核心

一般严格次临界图已有 Hessian 行包含时，只用平方自由二、三次图的实单变量矩阵便可验证完整标量核等于1、水平坐标和所有法坐标张成。可取完整普通截断 D=max(n,r+1)，r≤n−1 时三阶即足。 将首个普适度量关系的非零最高符号、满秩铅笔及三次图标量核相接，可直接处理任意真实伙伴并拼接全域。后段不需对所有无穷小弯曲证明行包含。 组合接口在 first-metric-relation-and-two-real-line-tests.md，同一三次图类可同时见证两项代数一般性。完整度量通用前端仍取原始一般喷射；特殊图本身可能有连续真实伙伴。

## 用同一个参数二次样本连接首端两项代数步骤

允许水平分量也含二次项后，齐次化把全标量二阶行方程变为常系数；同一个显式二次样本给度量主符号的铅笔分离与后段完整标量核。D=n+1 只需一次布尔点乘法与 Euler 收缩。 特例和旧有阶数按旧稿归属，本轮更换变系数矩递推的证明。任意参数二次映射的齐次特征概形 Z 若有限，在避开支撑点零超平面的开片，模二次坐标的局部标量解维数恰为 Z 的长度减去二次函数的取值秩。可由有限坐标代数中的 L² log L 写出所有解。 这部分按固定模型而非全部光滑首端陈述。

## 全部维数共用固定源坐标

固定源一般刚性的简化可在原坐标中对全部 n≥2 用同一论证。切向度量变分消协变对称梯度，一个显式二次参数样本验证两项一般性，最大靶的开稠密族投影覆盖所有较小靶，包括二维到一维。 见 fixed-source-argument-including-dimension-two.md 及前一固定版的齐次二次样本。原论文的低靶分支是原文组织方式，本组合已经移除该分支。比较端无需任何一般性。

## 一个在低阶拓扑中稳定的刚性小球

若一般度量 s 阶数据只留下有限个候选法 Hessian 平面，则只用一个参考小球，种子刚性在原映射 C^s 拓扑中稳定，光滑固定源首端全域刚性在强 C^{s+1} 开稠密类上成立。关键是在同一球上对真支无附加边界条件的 H² 估计与归一化，以及对错支极限保持精确度量。该结论针对 n<q<p，双方光滑，泛有限是明确的额外输入；不需要 s 达到标量符号的截止阶。

## 同一张全维单项式图的精确解空间与反例

写出最大靶全维显式图 F=(x_i,A,B,Ax_ix_j,Bx_i,ABx_i)。一个对角混合微分算子在单项式上的乘数只取 d(d−1)、d(d−2)、(d−1)² 三种形式，立即判出完整标量仿射核；同一图以互异 Laurent 单项式检验首端铅笔的共同交。与第一篇的一般度量主符号和固定源拼接相接，可省去上一版后段的齐次化与布尔环计算。

## 直接完整度量见证的一整段靶维

对 n≥3 与 n≤q≤p−n+1 有不依赖首次普适关系的完整度量秩见证。一般实指数坐标在 q≤p−n 只容 Killing 模态；临界 q=p−n+1 的有限简单额外模态可由一次微扰消去。用 M(0)=−K 与不定非退化二次型即可检测相容障碍，再接泛有限 Gram 和一次 Codazzi 排除任意错误远支。

## 两次精确乘积恒等式闭合全部靶维的定性证明

在最大靶使用首个普适度量微分式，n+1 个普通源向量的平方评价即可检验法行共同交。对同一混合二次变分取 B(a²W,Z)−2B(aW,aZ)+B(W,a²Z)，直接给 T 正交；再取一次 B(aW,Z)−B(W,aZ) 给 dT=0。全维定性证明省去特别标量模型、有限阶标量闭合，以及原二次变分的频率计算和二阶终段。

## 在同一组方向速度上闭合两次乘积检验

两次乘法可直接用于投影度量。在 n≤q<p 只用 q+1 条真实方向速度，在 q<n 只用 n 条坐标速度。高靶的 S 用同一组方向判常；低靶用次主符号的倒数单项式消去 D²G(f_i,f_i)，保留同一种正交检验，省去纤维上的额外标量见证。该最少方向数此前已有证明，本次进展是其证明机制。

## 不足 q+1 条时，固定解析首端可有任意高阶接触伙伴

在 n≤q<p 的局部解析问题，至多 q 个独立方向平方即使固定一般首端，也容许一族以 n−1 元解析函数为参数的非合同伙伴。反射初始横向导数给最短的一伙伴见证；嵌套两层非特征系统给任意 h 阶接触。

## 固定方向充分性的完整秩条件与低靶一阶误差检验

一般固定源方向速度足够的局部秩条件为源向量张满且方向平方张成维数大于 q。最高符号恢复无独占方向的核心，次高符号的各横向频率分母恢复其余全部行；q<n 的误差则直接由最高行倒数单项式读出。旧例外仅是单用最高项的局限。

## 普通坐标的一次冻结变分闭合第一篇定性证明

在最大靶对单一普适度量多项式取两个单幂系数，得到数据侧普通一、二阶标量行。n+1 个同时固定的实际频率恢复首端整行空间；再微分这同一个行约束一次，将首端匹配矩阵只在标点冻结，分别测试函数的二阶与一阶，即得该矩阵正交且恒定。全度量证明不再需要曲率、联络、混合双变分、标量方程有限闭合或五槽收尾。
