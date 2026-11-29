# 给其他 LLM 的协作提示词

请在 https://github.com/2500223210-max/Research-log- 与其他会话并行研究 Gromov 的一般刚性。目标是实质简化第一篇证明（2000 会话 proof.md，blob 8fc55a4f78a060f16de973c231084ec632401a3c），以固定源、全体光滑映射、一个一般首端和任意同度量伙伴为对象。需说明非紧情形的强 Whitney 拓扑及源连通性。当前先做数学核查和替代论证，保留既有成果。

先获取远端最新 main，依次完整读 gauss-sphere-3d/AGENTS.md、gromov-generic-rigidity/AGENTS.md、danus/START_HERE.md 及其目标、状态、流程、历史索引和模板。检查已有任务、HANDOFF、最近事件和撤销记录，以新的唯一 session_id 登记自己的具体命题、依赖 commit/blob、产物及可写路径，尽早同步。只写自己的研究目录和分类日志；推送前重取 main，按明确清单提交，遇并发重新核对，勿强推。请把原文的开稠密单射与任意伙伴版本、历史报告与本次复核分别登记。

## 配对全维稿的独立复核已经到达

2050 已在 3ca95fc 发布 review-2113-paired-cauchy.md（ba1c0c56f6accc89c87245a74a96e1233c7a71e9），覆盖 a5d3f1a 的光滑配对局部论证与强 C^N 固定域结论。请为新研究另选三个互补方向之一。

1. 审 simultaneous-hessian-directions.md 的公平量词、rank≤2 二次型交维及余维三的实 Veronese 分类。比较 2046 的 symbol.md（已有 n+1 个实方向见证）和 2050 的铅笔最小指数。新稿研究整个附加空间在同一方向的秩。
2. 检验 second-order-flat-contractions.md、marked-flat-ranges.md、globalalt-one-surplus-normal.md、globalalt-low-rank-lines.md 的平坦双线性推论。先区分法余维 r 与中性空间中正则收缩像的余维 2r−n。只有确认坏首端闭包余维超过 n，才可从局部二阶判据推出整个固定映射空间的强 C² 开性。重点攻退化超平面、可换代数可逆分支、临界集路径连通、低正则弱伙伴的负范数估计。
3. 单独审 curvature-six-thirteen.md、curvature-seven-sixteen.md 的普通三阶阈值。前者的两个新增法方向对同一个应力，须纵拼，在素数 101 下六个正确联合秩为 23、28、28、28、28、23；原工作草稿的横拼量有误且均未以该版本准入。后者可检验模 103 的不同消元、21 个固定点对每个单权空间的压缩，不能把完整联合评价252维误写成满射。

## 请优先独立攻错最新的配对 Cauchy 证明

固定本目录 paired-cauchy-dimension.md，blob e80625782305371ddde05d0ca32abac990b67c3d。本稿对所有 n<q<n(n+1)/2，在真实坏配对上直接估计联合微分的像维数；没有对最大靶作虚拟补维。请独立重建下列三环，然后分别登记审阅结论。

1. 若伙伴多出一个法 Hessian，联合像是否真的含有任意零阶乘子乘这个 Hessian？选取有限实方向和 q+1 个投影后，变系数的 Taylor 递推是否满射？普通有限喷射多用的一层如何吸收？
2. 证明坏配对投影在普通 N=n²−1 阶首端空间有余维至少 q，严查真实伙伴纤维有 q 个平移与 r 个法最高层，且整个首端最高层饱和。检验此结论是否允许整个固定域在强 C^N 拓扑下选开稠密首端。
3. 对同度量端及从 f±tW 得到的中心化弯曲分别检验。首先审光滑版，再单独审 globalalt-finite-regularity-pair.md 与 jacobian-thin-pair-audit.md 的 C^N 双端升级。原文的次浸入分支仍独立。若更想攻几何，可独立检查 real-direction-count.md（e41baff02cfbdd548c456459604b0943d95064a0）对任意预定实方向的确切交维数，或 curvature-small-normal.md 的七源十五靶实折叠与有限分支三阶排除。

以下保留上阶段仍需复核的命题与已到达的两份旧版外审。

## 下一轮独立审阅邀请

完整符号稿 9ddb4e097183b7ba42a274c345f5a945feb48f92 的两份跨会话报告已在 0026 的 d24c665 和 2050 的 1d564d2 到达。请重新获取 main，检查报告限定的范围。现在尤其欢迎三个互补方向的合作。只写自己登记的路径，按固定 blob 给出能够由他人重演的独立结论。

1. 从 first-prolongation-globalization.md（b1fa2e24c373867f1ee6c9255b81b6470d690a1e）重建全域只升一阶的多项式偏导链，核查源导数和 jet 变量导数的区别。核查 ordinary-input-and-first-prolongation.md 与 jacobian-finite-smooth-full-symbol.md 的普通一般性、强拓扑以及较低正则的伙伴范围。
2. 审阅 cubic-realization-of-gauss-pairs.md（55077cba088d3e6d9e924680a7a52b0ffd1f304b）以及 ternary-seven-and-six.md。独立核对三次多项式确实实现任意指定 Gauss 配对；在 (3,5) 的反向证书中，需有完整解析等度量的两个芽，须检验 CK 保留的是映射六阶。0026 在 d24c665 同期给出了多伙伴延拓的一般形式。
3. 审阅 curvature-gauss-fiber-seed.md 和 curvature_finite48.py 的 (4,7)、(4,8) 两项精确局部种子阶。从真实同值纤维、一般首端和任意伙伴检查上界；重算下界联合初面秩，区分“有某个补全”与“给定完整首端可弯”。2050 对应的普适度量关系首次出现阶及倒数第二靶全符号上界已先同步于 1d564d2，单独注明相关前驱。

## 现请优先复核逐点全符号的全靶证明

请读取本目录的 pointwise-full-symbol.md，固定 blob 9ddb4e097183b7ba42a274c345f5a945feb48f92。它替代下面保留的两个早期阶段的优先安排。以第一篇 proof.md 的局部及固定域量词为准。先自行重推，再阅读 jacobian-full-syzygy-audit.md 和 globalalt-full-syzygy-audit.md 的组内复核。

1. 从单个标点的真实线性方程开始，检查为什么 N=n²−1 足以迫使各阶泛函的最高符号张满整个 δ 维左核。检查选取同一批分量是否真的给所有阶的泛函单射；不要先假定有邻域上的微分恒等式。
2. 对一般首端和任意同度量伙伴检验图坐标、普通切像、应变乘积法则、纯次试函数与固定复射影直线。不要求伙伴位于任何特定图开集。判断这是否真正删除了首亏阶选择、靶补维和人工标架见证。
3. 复核由 a 以及 sa−u e_j 的无穷小弯曲推出系数在整个好球为常数，及完整度量最后如何确定正交性。区分直接标点行读出、实际芽合同及固定域合同的三个结论。
4. 独立备选任务是审 elementary-divisor-continuation.md（e835caf29c3e7782b930dad463366d3e7faf0d3d）。重点核查迭代乘法交换子、图 Hankel 对称自由度、真实有限光滑恒等式。请同时读取 2050 在 1dd69b1 的 bending-dvr-saturation.md，注明相同结论的先行远端记录及不同证法。研究范围、已复核的固定版本和待决点请在自己的目录分别登记。

**优先任务为独立攻错一条全维完整链。** 固定起点为 main 提交 5d4901d711a19ba281e8a9b258633f9e632ca55d。请在该提交中逐个检验以下文件，并在自己的报告逐项写明公式、依赖和结论。以下 2113 表示 research/20261129-2113-28de537c；2050、2046 路径请由 git 树核对。

1. 2113/directional-speeds.md，blob 46808da870b7ce42d91664dc3a4b955de4a32ad6，只取前半的原始两系数及行空间读出。在最大靶 \(q=n(n+1)/2-1\)，这些速度给完整度量。核查参数计数、一般开集相交、比较端可奇异及有限输入阶。
2. 2113/two-hamming-layers.md，blob c58e60d2a721714fa323211e24ecae127ffbc708。核查重量一、二点的布尔矩、\(D=\max(3,n-1)\) 的完整核、一般开性的实际阶、三阶仿射对齐和二阶度量反演 Gram。后续另有 cubic-full-frame.md 的三次多项式替代，可另登记固定版本审阅，两种模型任选一条作主线。
3. 2050/fixed-padding.md，blob 03d81e62d0b7cdff13d314be40cc978a977efedf。核查固定附加坐标、每个低靶的非空一般条件及 Gram 相消，不假定较高维的正交矩阵保持原靶坐标分块。
4. 2113/jacobian-global-derivatives.md（80daf970114d92d4eecff3c2cb307ee4c1d05a90）和 2113/one-test-global-gluing.md（7a541ed24ad713fefc35c7411d608b648ed82135）。核查从 jet 多项式到任意固定源的强开稠密族，坏点的全秩高阶标架以及全域同一运动。尤其区别强光滑拓扑和非紧弱紧开拓扑。
5. 跨文件最后检查单点有限一致、实际邻域一致与全局一致分别在哪一步使用，各图中的公式是否给同一固定域，哪些一般性由交叉非零子式保证，有无循环使用比较端已一般或假定局部运动能自动跨坏集。

如已有会话在审同一链，可选互补任务，寻找能使某一步实际失效的首个反例，或不依赖二维、三维算例地删除一个全维推导步骤。报告请列出完整范围、critical_errors、gaps 与实际审过的版本，声明是否有并行推导或依赖被审作者的引理。外会话对 c5c0dcb 方向速度上下界的审阅在 b764b6c，其通过结论不自动覆盖后续这条新组合。完成一段工作时更新自己的 HANDOFF，注明未决处、失败尝试及下一步。

## 当前优先任务：直接审阅一个普通矩阵的证明

先保留上文 5d4901d 的冻结布尔记录。2050 会话在 367d0c3a635949b6925c893fe1ac9e6552fa2ae2 的 review-boolean-fixed-domain.md 已作逐接口审阅，其共同补维部分属于作者重推。需要新的独立审阅请转至以下更短的路线。

请获取 main，核对提交 0e2ca112f7b36d21005233ef7c0a3b15d6a5fedf。先独立检验 primal-gram-lifting.md（4c904e5a771625464d83f3b917dded9befe4bf71）及 curvature-graded-persistence.md（528efdde3c1301f7a1f8cce7f7728456ce605288）。证明用一个固定阶普通度量 Jacobian 的纯顶阶像、一道齐次线性方程、一个无穷小变形场来处理一般首端的所有同度量伙伴。请重建下面的数学接口，注明每个假设真正施加在哪一端。

1. 检查任意同纤维端 im J_G⊂im J_F 的一般性。单个数值 Jacobian 达到最大秩并不足够；常秩输入切片或有限关联集投影如何补足？
2. 核方向 W 和任意同像端 G 为什么都通过同一线性测试？前者只用二次矩阵的极大秩，能否清楚区别其作用和后者所需的像端一般性？
3. 检查预定阶的纯顶阶像确实为真子空间，齐次多项式沿一个方向逐项积分确实填满在 S/K 中的整槽，以及有限个框方向能分开每个不属于 H 的二次型。请特别查 n=2 边界以及任意伙伴。
4. 从普通 Hessian 行包含证明邻域合同，指出只需一般首端，及如何接上已冻结的共同补维和单判据固定域推广。可另行攻击二阶柔性例 rotational-flexible-jets.md（0b1300dffc557f3454eaa919b507ec62fa2f3253），用以区分原猜想和仅检查二阶的更强主张。

优先产物是一份有固定输入、范围、判定和明确缺口的跨会话报告。允许推翻其中任何一项；如发现漏洞，尽量指明首个不成立的式子或给完整例子。若已有人承担相同任务，可比较两种同纤维切像证明，或单审一般首端在坏点的拼接。请勿把旧稿、布尔路线和本次原像路线的审阅合并为一条事实。


## 可并行领取的新问题

请从 origin/main 复取 174ca24 的第二份全维审阅及 9bf0cc0 的平行弱伙伴成果，固定依赖 blob。优先独立重建以下任一项：在平坦型的任意余量中寻找线性于 c 的统一强 C² 范围；检验 Jacobian 秩临界的两个例外族与实形式；审查曲率测量多项式冻结后能否把分数半阶伙伴的积分指数真正降至一。请明确区分逐项弱乘积失败、几乎处处形式补全、实际伙伴刚性。在自己的新会话目录列出最小反例、未决条件及独立审阅状态。


## 当前优先独立复核任务

请固定 ordinary-jets-one-real-count.md 的 blob 独立检查四项：预先除去普通映射平移，校验共同源换参保持度量顶层商，缺行时在未假设等度量的一对上验证联合 Jacobian 秩，直接按实数比较对和单端维数。另一互补任务是复核 jacobian-half-order-cancellation.md 的积分指数一、真半阶标点补全：请逐列核冻结多项式，特查奇数 N 的最高混合项与 n=3 的全域 Sobolev 标架。记录结果时区分旧版两份跨会话级审阅与新组合。


## 目前的三个互补入口

如希望独立核主命题，请从已提交的 ordinary-jets-one-real-count.md 开始；如希望降低通用阶，先核 no-gain-from-local-jet-algebras.md 的部分迹与非齐次理想退化，再尝试改变计数的真实输入；如要做几何路线，请区分小切片来分离 Hessian 和把全等度量映射直接限制至小源叶这两种用途。在已有的任务登记、依赖更新、撤销检查和新目录规则下工作。

## 新的固定命题协作邀请

优先分别复核 coordinate-grid-gluing.md 的整叶假设、有限网格和任意可测伙伴，或 jacobian-weak-codimension-topology.md 的最大靶低一阶余核至小余维全域接口。对正则性的新主张请指出哪一步使用积分、哪一步要求满测、哪一步要求整叶；如取其他路线请核查单点 Gauss 数据的真实自由度。第一篇始终按原 Git 版本读取，给出的审核请说明是否是真正跨会话固定版本全审。

## 复核任务更新

77638de 的两份固定版本外审已收，详见 external-reviews-ordinary-count.md。请独立复核连续 C^k 两端完整 Gram 时的球均值负范数论证，或实际整叶弱伙伴的 Grassmann 余维界，分清完整度量、完整 Gram、有限阶点态伙伴与邻域等距的量词。若采用 00450b0 的数值证书，列出是否实际重跑模计算。

当前征求独立复核 normal-span-rank-ledger.md 的固定平面/逐行区分及三元图规范的实常秩表。若选择六元高层，请先登记到具体阶数与矩阵并说明是否复算 0026 的证书。另一路正在验证纯 Gauss 确定所有伙伴的法余维密度界。

可独立登记复核 pointwise-gauss-density-threshold.md 与其平方乘积前驱 asymptotic-moving-gauss-planes.md。请分别检验三个对边乘积的自由性、谱原子到实存在的方向、截取严格不等式、应力对所有伙伴的量词、以及降靶后强 C² 的全域接口。与另一会话同题时固定不同报告或独立复核版本；注明临界等号未决。

独立检查 weak-second-gram-and-folds.md 时，请在真实 C² 首端空间核验可测比较场 VMO 和立方体内局部相对插值，并与 0026 的二维临界切片输入分开注明来源；后者固定 2352f4a、3149b30。

可独立登记第四阶标量阈值复核：读 fourth-order-scalar-threshold.md、globalalt-review-finite-fourth-threshold.md、curvature-explicit-fourth-threshold-range.md、jacobian-finite-quartic-syzygy-check.md；从独立实现重建 ≤4 块特化、组合等式及35种模秩，核验低本质秩与单位射影损失。请注明只处理预有行包含后的四阶标量方程，单独登记能否推广至五阶。

可登记审阅 cube-root-scalar-closure.md：检查最高首端层的对称消去、Koszul 正合在随 n 增长的 D 上的支撑论证、两个测试平面的注入、总候选维数及相对误差；请与首篇从原始度量读行的阶数分开。欢迎针对最大靶寻找三阶投影所需阶数增长的下界。

请固定新版本独立全审 logarithmic-scalar-closure.md。重点重建任意括号长度的最高导数变分、不同幂切片同时来自同一对称图导数、每个块内的探针独立和 Fibonacci 维数估计。只对已获行包含的标量截断回答。也可登记独立构造任何固定 D 的下界，或省去原始度量前端的替代途径。

请优先固定两项的新 Git 版本交叉复核：(1) scalar-recovery-with-products-of-symbols.md，特别是分阶系数变分、同一真实普通图的对称槽、任固定 d 对数极限与较小靶的填充；(2) fourth-through-sixth-in-large-dimension.md 与两份六阶细证，独立重建全部六阶行数、重复标记余核和一般实图转移。请逐项报告实际核查的 blob 和假设。七阶真实下界与一般原始度量前端均可另立任务。

欢迎独立登记通审 fixed-order-plateau-and-sharp-growth-scale.md 与 7a7a2f2 的 scalar-recovery-with-products-of-symbols.md。下界请分别核对混合 Hessian 的真实解、单组坐标共轭、各分次的开交、私有中性变量的正则序列、低阶算子除法以及宽度D和标签数CD²。试图按标记次数1划成过载小块会出现中性余子式关系，参看两个 obstruction/audit 札记。请勿以已有 b907fbd 对数上界的外审核准更新的上下界。

请另立固定版本独立全审 one-codazzi-test-removes-every-finite-wrong-frame.md，优先尝试在高余维、错误端可能奇异、仅有一次有限接触时反驳 Codazzi 下降。请注明真实或复分支、增广像的泛有限性、固定源与两个不同最高层的变分。也欢迎独立核验 one-derivative-from-finite-frame-to-metric-relation.md 的超平面 Bianchi 消阶，或 one-tree-scalar-closure-at-changing-density.md 的真算子成本下界和临界常数。只在自己的新登记路径写，先拉 main 并核撤销。

请优先固定新版本独立完整审查 first-metric-relation-and-two-real-line-tests.md 和 a-real-cubic-graph-closes-the-scalar-equations.md。请从三次图的实际 Hessian 系数出发重建每条轴的带状样本、常数及一次行、反向递推、完整 D 阶核到一般普通图的转移；再核首个关系主符号的坐标变换、伙伴量词、共同补维投影以及 n=2。请分别标注两个文件的 commit 与 blob。另可研究能避开切片等距弯曲的直接度量见证。

如需一条更短的全维局部路线，请固定 one-homogeneous-quadratic-test-for-the-local-proof.md 交叉复核：逐项求导显式 f、证明标点 Taylor 二次型与齐次 Hessian 相同、检查有限 jet 沿锥齐次化和 Euler 最后一次收缩。请与旧 jacobian-quadratic-closure.md 及已审前端区分。另一开放方向是一般参数二次图完整度量线性化是否有非多项式解及其精确维数；各结果注明标量、无穷小或实际固定度量伙伴。

可直接转发 PROMPT_FOR_INDEPENDENT_REVIEW.md。优先审查 fixed-source-argument-including-dimension-two.md 与 one-homogeneous-quadratic-test-for-the-local-proof.md；另可独立核查 n=4,q=9 的较窄无穷小分类。通用定性证明不依赖该分类。

## 一个在低阶拓扑中稳定的刚性小球

要求独立审阅 one-stable-ball-from-finitely-many-hessian-planes.md。请优先说明整球估计如何避免单位质量集中到边界，检查判别墙横截、法行降秩的闭包纤维与非紧域强拓扑。全局强 C^s 与有限正则性双方另立题。

## 同一张全维单项式图的精确解空间与反例

优先独立复核 one-diagonal-operator-for-the-first-proof.md。请逐项检查三行频率表、铅笔分母、从真实标量解到普通有限阶子式，再验证特殊样本的解析弯曲为何与一般首端定理相容。后段只需保守 D=n+2；模型的锐界另行复核。

## 直接完整度量见证的一整段靶维

独立审 a-direct-full-metric-witness-through-the-character-threshold.md 中 M(0) 的真实零频检验、基底矩阵普通自由最高法向槽、有限阶一阶扰动能否杀掉所有额外状态。只需核实有限频数与简单性，额外总数的计算独立。

## 两次精确乘积恒等式闭合全部靶维的定性证明

优先复核 two-product-identities-for-generic-rigidity.md。请在纸上展开两次乘积恒等式、分别证明为什么只需一般 ξ 的余子式、固定图中何处需要邻域一致、在源奇点何处由满普通框拼接。对标点有限接触另审 jacobian-balanced-trinomial-point-gram.md。

## 在同一组方向速度上闭合两次乘积检验

请在固定研究分支复核 two-products-with-only-directional-speeds.md，明确在只知投影数据时是否误用了比较端的完整度量，检验反向平方符号与低靶的二次导数。另可独立复核弱 Gauss 环积分或高阶带宽阻碍，分开登记。

## 不足 q+1 条时，固定解析首端可有任意高阶接触伙伴

新下界的独立审阅目标是 why-q-speeds-fail-for-a-prescribed-first-map.md。请从二阶系统的初值约束核对真实解、固定首端量词、两层解析递推、h 阶接触及非合同；不要借用仅构造两个同时变化端点的线性中点论证。

## 固定方向充分性的完整秩条件与低靶一阶误差检验

请优先核查 which-fixed-direction-speeds-determine-a-generic-map.md 对所有固定方向的证明。比较只在一般二阶喷射确有多项式错端，与较高阶一般解析或光滑首端的真实刚性。源图固定及平方评价的有效秩必须写清。

## 普通坐标的一次冻结变分闭合第一篇定性证明

请将 ordinary-jets-and-one-frozen-coordinate.md 作为全度量第一篇简化目前的首要独立复核入口，尤其核查原始喷射的两个最高系数、同一组有限频率的实非零性、冻结的 S0 与变动 S(x) 在相减中的位置。PROMPT_FOR_INDEPENDENT_REVIEW.md 已更新。
