# 阶段交接 · 普通 Gauss 判据的精确边界

会话 20261129-2050-6f8bf0bb，协调会话 20261129-2046-3523645a。阶段完成于 2026-11-29T13:05:44+00:00。初始 main 09dc41a4235ca3ca547b0608a288a805266e4a31；固定第一份证明 3aed29f269a53c1f07e2e5b4689484887825763b 的 proof.md blob 8fc55a4f78a060f16de973c231084ec632401a3c。复取登记时见到 2052 的同题任务，即以 n=7,…,12 的全部可行余维及整数证书为主要互补产物。其并行推导在 f14370e3a0f2830b9cb701732a678bcc21ed4696 也给出三次伙伴及 n=7 的另一秩证书。我们的论证与证书不以它们为前驱。未因时间或任务交叉推断其他会话状态。

## 冻结文件与核验

* [四次秩证书](../../../research/20261129-2050-6f8bf0bb/quartic.md)（blob 33e0f3211eecc05c6ef591977bd5e16a9a99dc8f）、[可直接运行的检查器](../../../research/20261129-2050-6f8bf0bb/quartic_rank.py)（blob 5627ba9dc5a916bcd4d82ccb5451eb2097af984f）及 [三次实现与充要性](../../../research/20261129-2050-6f8bf0bb/cubic.md)（blob b2c559be0fc116ba8d2cb1b358da38b38b00b70b），均固定在 528e7fd7b2490dc3f2d5924f52092c8f9e764e51。证明已经给出；按项目规则新声明仍为 unverified。同队第二种消元独立复得全部子式；无需数值容差。另以 7 环加一条带权边独立核对 n=7。
* [其他会话的冻结内容审阅](../../../research/20261129-2050-6f8bf0bb/review-symbol.md)，提交 addceaeb9793997d60dcd033fd466ba821a60dec，blob a91a480f4717ec1327ee378a305adf4ce179b1e7。独立完整审阅 2046 的 symbol.md (88af990b2e94964d612ddcf871767d458873b27c) 和 nested.md (6519e491fd8ecf458b2a258b945d3ab54afe9be4)，局部审阅 assembly.md (034462c417e433df6c2b737eb51564d934f4ec41) 的正交性段落与步骤 2–3。均未发现错误。对这些固定范围的报告与对本会话新命题的外部审阅分列，旧论文的历史验证未用作新证明前提。
* 来源还包括 2001 的 determinantal-proof.md，blob ceb3a7525709f9615fe8d2117711aa4f9562a0de。复取远端，核对协调任务、旧撤销台账、现行 fact_graph 及最近日志；核心计算不调用历史已撤销命题。复核期间未见对上述具体冻结输入的撤销。共享 STATUS、fact_graph、文章、既有会话均未改动。

## 已得到的判定、删除与剩余工作

1. 维数 n=7,8,9,10,11,12 时，一般满射法二基本形式 h 的 Gauss 检验单射的最大余维依次为 19,25,32,40,48,58，覆盖所有更小的正余维，且均达到曲率维数容许的上界。给定 §3 的 H_g⊂H_f 开块，在这些范围中任意光滑伙伴直接由 Gauss 得到正交场，再由五槽计算得常值。原 §4 的有限型、截断、非正交比较场的高阶维数消元均可删除。
2. 对任一 h，给定 h 的**每个实现**均对开块嵌套伙伴局部刚性，当且仅当 Γ_h 单射。非单射时构造的是有同一二阶 jet 的某个实现和非全等等距伙伴。非单射障碍适用于每个 r(r+1)/2>n²(n²−1)/12 的满射数据，含 n=7,r=20 的全部数据。等距和同跨度在整块同时成立，实际反驳仅凭二阶一般性删除高阶处理的方案。
3. 对不嵌套分支仍依赖固定 proof.md §3 的权重维数估计；本文没有用单个二阶条件覆盖 §§3–4。全域开稠密（商全体光滑映射、固定连通无边界源、紧源光滑/非紧源强 Whitney）仍需原/协调组的奇点与拼接论证。此处不重新认证整个初稿，不就预定的完整一般 f 构造弯曲。
4. 下一步的准确入口是 quartic.md 的平方零代数模型。在 n≥13 的中间余维构造统一的四次乘法满秩见证或找其第一项额外乘法关系。对 §3 另需一个适用于非包含、任意远伙伴的高阶条件。若做事实准入，请另一个独立会话先完整核对上述冻结数学文件及其依赖。

结论 ID 20261129-2050-6f8bf0bb:64b7918f-5083-4487-873f-8e79dc978001、20261129-2050-6f8bf0bb:8628fcd6-d115-483b-8d7f-93f733fd267c；反例 20261129-2050-6f8bf0bb:b12b5db5-d860-4ea1-a4a4-194ec7d3f81c；失败路线 20261129-2050-6f8bf0bb:726c893c-70c8-458a-b5f7-02f6c457ceff；后续 20261129-2050-6f8bf0bb:8dcd044a-3792-473d-889f-ca3e48f15807。他稿审阅 20261129-2050-6f8bf0bb:487a9626-d6f3-4cc2-9b7a-1f2a7d576ac0, 20261129-2050-6f8bf0bb:c1931810-9076-41bd-83e4-e45cbdfa2145, 20261129-2050-6f8bf0bb:dfefdae3-4e79-4fa1-a8fc-8fa70eebb6e0；本队算例复算 20261129-2050-6f8bf0bb:9723884c-b8b3-41c6-9c6c-8b3cee065a1a。本会话仅写自身三个目录，阶段性目标已完成。

## 续研状态

2026-11-29T13:17:09+00:00，用户要求继续研究至叫停。上文记载第一阶段；当前阶段 active，第二阶段命题和预期产物见 TASK.md。

## 第二阶段冻结检查点（持续工作）

2026-11-29T13:40:24+00:00。首要入口 [second-variation.md](../../../research/20261129-2050-6f8bf0bb/second-variation.md)，提交 ab86eee33643b305d91821436d5808b6caf0885a，blob 4bea51fb8c4dd4fdfa05637aca067433734477ff。第一稿 §3 的非包含双端计数、§4 的非正交高阶消元和替代性标量引理，现在可以全部从局部主线删除。替代为最大次临界一个普适度量多项式：一次变分恢复标量法空间；两次变分比较两组匹配的法场，指数参数最高项给法内积，次项给法联络。小 q 以共同辅助坐标和弦距消去下降。保留严密的全域假设与 §5/2046/global.md；不据阶段结果宣告整个研究结束。

- [metric-image.md](../../../research/20261129-2050-6f8bf0bb/metric-image.md) 提交 f2954feea684de9baf045a92013b0daa2713c3b8：全体局部 q 的另一条内蕴切空间恢复及一次非特征秩比较。
- [osculating-image.md](../../../research/20261129-2050-6f8bf0bb/osculating-image.md) 提交 4575326aaaef4d113d392f04a95f2f90b2d271e4；[two-operators.md](../../../research/20261129-2050-6f8bf0bb/two-operators.md) 提交 7515206ec64fb24d33e5f7ebf0519cea4a00068a。二者给不依赖显式图模型的标量方案，后者只用两个二阶线性算子。二变分路线已绕过这个子引理。
- [infinite-quartic.md](../../../research/20261129-2050-6f8bf0bb/infinite-quartic.md) 固定在 17b63ebb0b25ca72f4216ebd2ba39dd12425e058，其中的无穷余维结论保持 unverified；同队一人独立核过分层与整数界。另继续研究四次生成的渐近维数。
- 协同复检 ab86eee33643b305d91821436d5808b6caf0885a。2113 的 principal-relations.md、two-variations.md 及各自本队交叉记录并行得到相近结论，后者 blob 27b13152462b738ef048b07382aedd1d0d36de8e。二者分别固定为独立开发，未据他组状态或优先次序替代核验。历史撤销台账及现行 fact_graph 已重新核对，没有新的共享事实准入。
- 当前继续单点有限 jet、法内积与联络的显式恢复，四次极限问题与全域简化。不要把标点的整块二变分推断直接用于只在一点相同的低阶 jets。已记录声明 20261129-2050-6f8bf0bb:3bb092ae-3465-4120-a7c4-dadf1f4a313a、20261129-2050-6f8bf0bb:e494ea87-ef7e-4296-95a1-84a5643e6067、20261129-2050-6f8bf0bb:de3a5675-2f4a-4472-941d-be76b3d6ecd3、20261129-2050-6f8bf0bb:1e4ba3b3-b6be-448f-9086-a9e2854d836e。阶段状态 active；按用户指示继续，待叫停。

## 第三检查点：标量证明与有限阶的尖锐结论

2026-11-29T14:15:04+00:00，持续 active，已在 2db56bb344fb474b069c566a7033e239066a7d0a 再核对 main 的任务、交接、反驳/撤销和新推导。首要入口 [scalar-differentiation.md](../../../research/20261129-2050-6f8bf0bb/scalar-differentiation.md)（51eee6659b85422681514197ce0419bf7fc0700e，blob 81b231e07453fdf95490d0099abc601ba8b0b93e）。普适度量行的第一次变分决定 H；沿特殊的单端无穷小等距场再次对标量系统微分，即得到全部标量解为仿射坐标。由此任意伙伴是仿射像，Gram 的一阶三项组合再微分即给正交。在这个版本中毋需上个检查点的二端极化、法内积频率项和法联络传送。旧版本仍独立有用，且已有 2113 的外会话通过报告（blob a0e8b48be9ff50cc1ebed43eb14e3a849915d155）；该报告未审新标量步骤。

- 三维五靶全部有限伙伴的精确门槛见 [ternary-remote-contact.md](../../../research/20261129-2050-6f8bf0bb/ternary-remote-contact.md)，2db56bb344fb474b069c566a7033e239066a7d0a，blob 1d52a64e98c0809766014e228d61600824f24a4c。对 ℓ≥2 所需度量阶数恰 max(7,ℓ+1)，同域远端亦然。二阶 Gauss 首先对齐；七阶余法中两次满列秩检验使映射对齐至四阶，误差平方允许转入线性核。ternary-hilbert.md、ternary-contact.md、ternary-generators.md 给各自的首阶、全阶维数、真实有限纤维下界、六条 PDE 与六点符号；不能用其中任何一条单独替代上述远端接口。
- lower-order.md 给一般 n、最大靶的首阶下界 2n−1。finite-scalar-contact.md 说明单端标量系统的有限差分；intrinsic-normal-data.md 从二变分算正常量；scalar-realization.md 则直接从标量系统的有限延拓和 Gram 求局部移动标架。候选任意度量和已知可实现度量的量词分别列出。characteristic-divisor.md 为符号公因子的旁支。
- [review-fixed-domain-chain.md](../../../research/20261129-2050-6f8bf0bb/review-fixed-domain-chain.md) 是独立于原作者的整链审阅，2db56bb344fb474b069c566a7033e239066a7d0a，blob a604b1a8e1664247e789690a85b6bc3573d297d2。实际从头检查 2113 的四个局部文件和 2046/global.md 的完整固定域步骤。限定连通无边界源、非紧强 Whitney 拓扑，结论覆盖任意伙伴，未见关键错误。外会话审阅、团队内部验算与历史论文验证分别记录。共享图未更改。
- quartic-all-dimensions.md 加 quartic_binary.py 把普通 Gauss 的精确维数界用项目内证书覆盖到 n=27。所有更高维的充分性明确以外部预印本的特征二附录为前提；不需要它也能运行主线标量证明。quartic-positive.md、quartic-extension.md 保留不经此来源的渐近范围。
- 已登记 20261129-2050-6f8bf0bb:20ea8088-4c23-48e2-8d70-5cfdd17feeb6, 20261129-2050-6f8bf0bb:ff3da0f7-af2c-4f81-b50d-02c1e2079acf, 20261129-2050-6f8bf0bb:eb58b384-5789-4abc-a317-7e253c8c5cc4, 20261129-2050-6f8bf0bb:bea1ee6c-d543-49f5-bfb6-a0a434ffb9d5, 20261129-2050-6f8bf0bb:99d8c5ab-40f6-447e-9253-4a2245b107d5, 20261129-2050-6f8bf0bb:d80d290f-dcec-475e-ba62-33cd25a71e68；对外部链的 verification 为 20261129-2050-6f8bf0bb:4f9cf4e8-aae7-4a70-85d5-f440e5ff2ced。目前仍在查四维九靶的新首阶、标量系统的低阶延拓门槛及更短的降维。一般 (n,q) 的各阶最优性与上述三维精确结果有别。项目原猜想的总状态仍由协调会话按准入规则维护。

## 第四检查点：q+1 个方向与任意伙伴

2026-11-29T14:44:28+00:00，active，远端 2c620aa7871a5d507f86ff4278635b7526fbafe1。本阶段主入口 [directional-lengths.md](../../../research/20261129-2050-6f8bf0bb/directional-lengths.md)，blob 6be8ce497ca17959cc6188e7d61c49adbae437f1。一般 n² 阶首端可由坐标方向、指定 r 个两方向和及全方向和的平方长度函数决定，伙伴任意光滑且可在标点降秩。同一测量 jet 处在两个端点分别变分，仅首端用逆度量，得缩减行包含。利用精确正负扰动和乘积微分得到标量解均为仿射坐标；弦距缺陷的缩减二阶行在基点为零，从而直接给正交。删去独立第四节高阶消元、有限型、Gram 复原以及额外 Wronskian。完整 H 无需恢复，one-extra-measurement.md 记录完整恢复 H 的另一条通道阶数界。对应新结论 20261129-2050-6f8bf0bb:634fb5ea-8643-4c86-b224-1372fd037b34。

- 同一文件末节给任意 q 个固定方向的解析局部反例 20261129-2050-6f8bf0bb:d408fb47-df8d-42ab-b917-0113c1f89db8。两端均可在预先指定的有限 jet 开集中，不能改写为任意固定 f 都有伙伴。包含降秩比较端的证据在第 3 节，反例不等距的证据是找到一条不同弦长。把局部下界搬到预先指定的整个闭流形仍需另证。平常完整度量版本可读 [midpoint-span.md](../../../research/20261129-2050-6f8bf0bb/midpoint-span.md) 与 chord-obstruction.md。closure-dichotomy.md 给额外的闭合/反例二分。
- 有限接触从三维推进至四、五维。[quaternary-contact.md](../../../research/20261129-2050-6f8bf0bb/quaternary-contact.md) 给 n=4,q=9 的完整结果 20261129-2050-6f8bf0bb:a2e71af0-453a-4ad0-a8ef-918a815d0538。在 n=5,q=14，[quinary-first-order.md](../../../research/20261129-2050-6f8bf0bb/quinary-first-order.md)（blob 70319a8bb689e3663b508fbc8195c67ea54f753f）给首个度量恒等式及任意伙伴二阶恢复门槛均为23，22阶仍有模欧氏运动49维的二阶伙伴。五个有限域角色逐一重跑核为零，记录 20261129-2050-6f8bf0bb:e942d2f9-d1f6-4ee0-a9e3-1c79717bea15。五维数值结论 20261129-2050-6f8bf0bb:e7ed64fd-9a4e-4f82-b0ba-a525ea3fd322 涉及固定 jet，不等同于整域刚性。五维更高映射阶的最佳门槛尚未得出。
- 当前范围是 n<q<p 的局部加强，固定域的原全度量结论仍须拼接及强 Whitney 前提。非紧相对弱拓扑即对嵌入和适当嵌入也有局部反射伙伴，见 weak-regular-domains.md (20261129-2050-6f8bf0bb:c4a17810-5e0b-4565-ab06-a42912d834c5)。之前 2113 对 second-variation.md 的外部审阅没有覆盖本阶段新稿。所有新稿仅内部交叉核算，未改共享图或项目总状态。
- 现继续做方向配置的精确线性判别、固定域同数量全局光滑方向场、任意线性测量下界与一般维数的阶数估计。可能失败处为含不可删方向配置时的高阶兼容、非紧弱拓扑及任意测量的最优下界。独立复核优先本文件主入口第 3–5 节，并核对多项式计数的严格不等式及下界的量词。

## 第五检查点：全部次临界靶维、固定域上界、伙伴反例与独立审阅

2026-11-29T15:02:29+00:00，active。最新已核对远端 b764b6c6db038de974ba35d55e20ae1136dc2837 及 c5c0dcb2e158dce24b7bdab4b6b991f78b6f7bcd，核对新会话交接、分类审阅和既有撤销。完整度量主线可由局部方向测量上界加固定域普通导数拼接组成。一般者仅为首端，伙伴任意。低靶部分同时给稀疏测量加强。

- **各维数常方向。** 在 $1≤q<p$，局部固定方向的最少数为 max(n,q+1)。q<n 的 proof 与下界在 submersion-speeds.md，最短的共同闭合在 [submersion-midpoint.md](../../../research/20261129-2050-6f8bf0bb/submersion-midpoint.md)（67306b6ecb761c4d33cc943843e62dbea23059f7）。q≥n 的外部 proof 在 2113/directional-speeds.md；本组正余维的另一写法是 directional-lengths.md。q+1 个方向的线性配置判据见 directional-configurations.md（12ff9c1c15d5031ebc338233065a2813a884c8ca）；对含 coloop 的配置仅证明这一首符号测试失败。
- **固定域与真实反例。** global-directional-frames.md 建造 q+1 个全域光滑场（n<q<p），允许在闭无内点集共同退化，过骨架利用全域二阶标架。global-hermite.md 和 elementary-global-kplusone.md 是固定域开稠密条件的独立替代，可去尽半代数分层。compact-support-flexibility.md 以右系数不等式给少于 q 个光滑线性通道的紧支全域反例，尤其在 q>p 全度量不能在任何非空开集单射。临界 q=p 的任意闭源不由此推出；恰 q 通道的普通点解析下界见 scalar-operator-lower.md，其固定奇异标点的限制在 singular-radial-hypersurface.md 有正余维实证。operator-lower-bound.md 保留用 Riquier 定理的早期方案，不为最短论证所需。
- **审阅。** 本会话对外会话两份方向速度稿在固定 c5c0dcb2e158dce24b7bdab4b6b991f78b6f7bcd 的全文核验写于 [review-directional-speeds.md](../../../research/20261129-2050-6f8bf0bb/review-directional-speeds.md)；verification 20261129-2050-6f8bf0bb:492b2614-9bf0-4aad-9812-86ffab38dc01，无 critical_errors/gaps。该上界首次变分取相邻两个测试幂，正交性由一个二次函数；与本组的连接变分与弦距写法分别记载。反向实际收到 2113 对本组中点条件引理的外会话报告 blob 1dafeaa717c1d8e6376bc1096f0d1f3de35e560e。它与过去对 second-variation.md 的外部报告各有固定范围，不能作为后来全部改进的验证。历史和本轮独立报告仍分开。共享事实图和整体状态未改动。
- 新事件 20261129-2050-6f8bf0bb:e3e9e0b0-72b0-4bfc-aac5-a85250d8b807, 20261129-2050-6f8bf0bb:a58bc289-db89-4fcb-b1d3-8531f29506e8, 20261129-2050-6f8bf0bb:c762698b-4ab9-4de8-b8b6-08642a5e8b15, 20261129-2050-6f8bf0bb:0a7faa80-809c-4967-b1cb-fa0cac2a2374, 20261129-2050-6f8bf0bb:3a2d06a0-3c5c-422e-996c-195687f37f1b, 20261129-2050-6f8bf0bb:435cbb45-0489-460c-b3c3-455c9961aa1b, 20261129-2050-6f8bf0bb:53552f6b-4f8b-4a25-a131-20b327491957。all-dimensions-terminal.md 记录一般最大次临界靶前两层给出的上下界；五维至23阶首亏的精确余维暂未在这个提交内确定。仍在推进低靶随点选方向的简化、少一通道在局部与固定域为何不同、低维数精确有限度量阶及测量阶。

## 第六检查点：有限标量消元、全域远端稳定性与第二份外部独立审阅

2026-11-29T15:44:08+00:00，active。固定主输入仍为 8fc55a4f78a060f16de973c231084ec632401a3c。刷新至 50634258e1607ef7d6602fd79087b92ec30b48d0，逐项核对协作会话 5d4901d711a19ba281e8a9b258633f9e632ca55d 的任务、交接、最近事件和冻结稿，未发现上述输入有新增撤销。各自证明依赖与历史验证范围分开。以下未准入的新声明均只是本组推导或内部计算。

- **原证明实际删减。** directional-lengths.md 或他组已审 directional-speeds.md 从普适测量关系的首次变分给所有伙伴的普通导数行包含。其后可直接接 scalar-span-finite.md（8510224fd5fd63765ff6156f5dad0da9cf044f79），整个原第四节的嵌套伙伴分支与再次扰动比较被删除。若保留完整度量，另一份格外短的接口已逐行审阅：2113 的 two-hamming-layers.md（c58e60d2a721714fa323211e24ecae127ffbc708）用布尔单、双层构造一般标量核，三组 Hessian Gram 两两和收尾。稀疏版本 two-layer-sparse-model.md（827c5de9f734c3421116d970f471140a56d1e49a）保留总和槽。新独立报告 [review-two-boolean-layers.md](../../../research/20261129-2050-6f8bf0bb/review-two-boolean-layers.md)，blob 5fcf7cd5eb5b28043950b16c14a5e016665c8f6c，verification 20261129-2050-6f8bf0bb:e179b4a7-90db-446e-b12b-ccfe2e83788c，两份均 correct。此审阅未自动覆盖其余新稿。
- **可检查的阶数与伙伴范围。** sharp-sparse-scalar-order.md 丢弃额外总和槽时，m≥3 的整个标量核最小 L=m+1（有选边）或 m+2（无选边）。全一槽存在时五维33类全部 L=4，见 full-slot-five-and-projections.md；这些是线性标量截断阶，要加上测量最初行读出及所需输出阶数才能解释成度量接触。标点原始完整度量则在 (3,5)、(4,9)、(5,14) 对 ℓ≥2 的精确门槛分别为 max(7,ℓ+1)、max(14,ℓ+2)、max(23,ℓ+2)。五维 χ 判据与50块接触程序已经主会话实际复跑，尚无独立会话全链报告。
- **从标点到固定域。** rational-projected-inverse.md 的有理系数及正定 Gram 给可实现的测量附近一切伙伴规范 jet；stable-patch.md 给全好紧块的统一运动和线性稳定。nonflat-jet-walls.md 与 stable-compact-domain.md（cf6a474b13bba9bfa37e821f373ece0f24b01a2f）容许坐标分母退化、仅用连续极限在一般墙的值作拼接，给紧域高阶度量到 C⁰∩W¹,p（每个有限 p）的逆连续。低靶完整度量只需 C⁰，见 low-target-uniform-metric-stability.md。全域无统一线性率；紧块的线性率不能外推到任意奇点。
- **高余维障碍与低正则性。** gauss-four-slots-elementary.md、gauss-binary-tree.md 使普通 Gauss 数据单射的截至窗由初等方法达到 n²/√6 仅差 O(n log n)；再向上有真实 Gram 核，不能在高余维继续只用普通曲率。lipschitz-weak-partner.md 以近乎处处交换子和分布标量矩阵降低比较端正则性。单个 m₁₁ 的六阶 Gram 辅证见 single-speed-gram.md，并非统一证明所需。各类常方向或可变方向及其固定域范围见第五检查点与 bracket-speeds.md、scalar-global-speed.md。
- 正在判别部分测量能否由纯数据一阶相容性方程与闭路运动完整刻画，继续研究 C¹ 度量的强度界及曲率阶数。正余维光滑折叠近似已在推导，临界 C¹ 未定。独立审阅不能替代全项目准入；未改中央图、旧稿与其他会话文件。事件 20261129-2050-6f8bf0bb:26d26148-21ef-444f-bfb5-968e634d0b7d, 20261129-2050-6f8bf0bb:7aa97dd5-adce-49bd-842f-dcc0243586e7, 20261129-2050-6f8bf0bb:73443bcf-be65-4bca-950b-4f67ffd64635, 20261129-2050-6f8bf0bb:4c8076df-2245-4a38-9ca9-677c47c6f2b8, 20261129-2050-6f8bf0bb:9925d5f2-bd9f-408d-954e-7755356836e6, 20261129-2050-6f8bf0bb:3e87fba7-2cf1-42f5-9a14-846ab74ed6e0, 20261129-2050-6f8bf0bb:d90fdabb-9bf3-4bef-9b92-10d4e8921292, 20261129-2050-6f8bf0bb:1d946979-9a4e-45d4-9ad9-72b08cd259f1。

## 第七检查点

2026-11-29T16:17:03+00:00，会话 active。基准 proof.md 仍为 8fc55a4f78a060f16de973c231084ec632401a3c。此次冻结 d6467c9353a31c7413f375d31c657db8340f8989；已读另一会话 0e2ca112f7b36d21005233ef7c0a3b15d6a5fedf 的交接、路线及新增分类记录。当前采用的输入没有在所查记录中被撤销。旧论文的历史验证另依 legacy/INDEX.md；以下新组合未作中央准入，组内复算也不等同于独立会话审阅。

- **第三、四节的新共同检验。** one-hyperplane-powers.md（6117ca4a9434561b29ccd8ba5ad02b6892db2de0）借用 2113/primal-gram-lifting.md 的乘积变分和竖直空间，改以最小总次数的普通多项式关系和开集线性幂，直接同时约束所有比较端及无穷小场。可删完整公共切空间、显式符号两项、齐次方程积分和另建标量有限型模型四步。局部 n≤q<p，有 q+1 个指定方向；完整度量经固定辅助坐标及既有全域拼接涵盖 1≤q<p。稠密好点本身不推出跨坏点相同运动，仍须已审的全域步骤。首端单方一般，所有同域伙伴允许任意距离。本文尚待独立完整复核。
- **可检查的定量局部结果。** square-root-projection.md 给最大靶标量三阶闭合的平方根附加阶数；sharp-full-scalar-order.md 给整个标量核的另一阶数。二者均不冒充最优普通度量阶。四源 q=4,5,6,7,8,9 的 ℓ≥2 完整度量精确标点接触阶依次为 ℓ−1, ℓ, max(3,ℓ), max(4,ℓ), max(7,ℓ+1), max(14,ℓ+2)。fourfold-seven-rank.py、fourfold-eight-rank.py 和 13 至38 的 gauss_graded_rank.py 已由主会话复跑。普通 Gauss 在已知法二次型跨度后的维数窗口为 n²/√6+O(n)，n=3…38 到整数端点；n=91 的循环、对合限制只排除对称见证，其一般秩未定。
- **逆与伙伴。** intrinsic-realizability.md、approximate-realization.md 由数据恢复 Gram 标架联络，以度量相容、曲率及全部仿射周期判别实现。stable-division.md 单独处理简单因子墙上的定阶清分母。smooth-fold-instability.md 表明正余维紧域的 C^(0,α) 或有限 W^(1,p) 近度量控制不足；holder-compact-domain.md 在 Nash 首端给高阶近度量的整域幂率。ends-and-strong-stability.md 区分一端与多端的强细 C⁰ 行为。一端辅助坐标的存在依赖给定 f；低靶可直接做秩横截。同组进一步检验一端 W¹,p 与余秩一的 C¹ 条件，未按外审处理。
- **固定版本审阅。** review-boolean-fixed-domain.md（24aa74fc2c1e05a4d0f2d7fa76dc51d1981e881a），事件 20261129-2050-6f8bf0bb:1969f028-2cd2-4990-954c-351e3c6f4ab0，列出五个被审 blob 及本组作者参与的辅助坐标输入，独立范围逐项限定。收到 2113 的标量删槽审阅以及紧域逆稳定性对照，同固定版本的独立结论分栏，未把两份外审解释成对新短证的审阅。分类事件 20261129-2050-6f8bf0bb:51639581-7f54-413f-be58-75db83413104, 20261129-2050-6f8bf0bb:cafa12a3-6be6-4a95-970c-5c8c8a80c0b6, 20261129-2050-6f8bf0bb:8f561551-c07b-4bf0-9310-137dde39105d, 20261129-2050-6f8bf0bb:dbb971f0-a3cb-4d20-a858-ecd3ff1bc6c9, 20261129-2050-6f8bf0bb:540311e5-b69a-486b-8170-b1102365ca57, 20261129-2050-6f8bf0bb:3c3f1228-6122-4294-9f7c-b52ee1965722, 20261129-2050-6f8bf0bb:9b29b983-d8bb-4691-aca5-a0941ac90665, 20261129-2050-6f8bf0bb:e915a6e6-3987-4a55-8d2a-bb2d3f04b94b。
- **接续。** 正在将不含不可删方向的判别改为仅用一个具体二次型和 n+1 个实采样，处理恰含一个不可删方向时叶方向任意的情形，并检验余维边界、弱拓扑和单端强 C¹。对于连续/有限正则伙伴、无一般位置的首端及非紧弱拓扑的所有命题均按各稿的假设判断。没有修改其他会话或旧文章。

## 第八检查点

2026-11-29T16:38:47+00:00，active。原始 proof.md blob 仍为 8fc55a4f78a060f16de973c231084ec632401a3c。当前检查点 deeb1fc0d7d11f880dffd5db6cfa1bfdd90fd383。刷新外会话 7e44cc4247a126d33fe4452138e926faaf7c7e0d 后复读 TASK、HANDOFF、最近事件、COLLABORATE、分类状态，所用记录未见撤销。旧论文原先的局部验证单列；以下为第一份新证明的简化与对新方法的独立核查。

- **第三、四节的短证已有外会话完整审阅。** 2113 的 globalalt-review-2050-hyperplane.md（af196dabd2539205170b307a4856a597e69540be）对于 one-hyperplane-powers.md（6117ca4a9434561b29ccd8ba5ad02b6892db2de0）给 correct、critical_errors=[]、gaps=[]。适用于真实最高微分的单超平面约束、开集线性幂填满齐次层、乘积弯曲收尾及接回已审的固定域接口。审阅者自己曾贡献原像与乘积变分，故审阅独立，并非所有数学步骤独立发现。中央准入仍按规则；本会话仅写自己的记录。外审事件 20261129-2050-6f8bf0bb:17d0ba03-c542-456f-a294-b22e77496b69。反向独立审阅 2113 原像与固定阶两稿见 review-2113-primal-fixed-order.md（7979230afb779d00b76149bd601eea5902020a9b），事件 20261129-2050-6f8bf0bb:2d24620f-0cc8-438c-b81e-710a582f7239。
- **稀疏数据和离散伙伴。** arbitrary-leaf-directions.md 将单叶标量有限核推广到每个包含平方基的独立测量，给 m+18 阶界。finite-type-multiplier.md 和 finite-type-affine-audit.md 给基于通用有理微分域的一般标量闭合定理，删去直接杀光低阶多余解的专门模型。multiple-indispensable-directions.md（9180ebc124958de2ea69526cebc8ed3a29f3a17c）用水平权一、竖向权二的普通算子和环交换子证明 m≥2、0≤c≤m+1 全部合法固定方向配置，目标 n=m+c≤q=n+r 且 r<binom(m,2)。伙伴任意。二维水平叶等靶还可到 c=7。上述推广与原全度量短证分别注明状态；目前仅组内核查。
- **实际阶与有效矩阵。** multi_coloop_weight_rank.py 中 25 个固定权5见证已主会话全部复跑。weighted-four-plateau-remote-contact.md 给上述通用范围的明确标点接触充分阶；它不把有限远端假定为实际同度量芽。one-relation-one-probe.md（29ea793cdeaf9d9844bdceefc55e62bc0299bcb3）使用一个适配测量设计的固定齐次试函数，无竖轴 +2，有竖轴 +1。single-tensor-first-rank.md 若读入全部余法则在三、四、五源最大靶首阶已可 +0；前三元和四元固定单项式的两个行列式模1009分别为877、298，主会话独立运行脚本复现。
- **固定域和边界。** 非紧弱拓扑下，每个弱商开集内已有同一度量纤维的无限维嵌入，但单点纤维轨道仍含稠密 Gδ。不能用残余性替代弱开集上的单射。end-stability-audit-and-corank-one.md 细化一端辅助坐标的存在量词及强细 W¹,p。在等靶横截亏一秩处，局部值已对齐时 C² 度量足够提升至 C¹；fold-nondini-and-simple-partners.md 的圆弧墙实例显示 C¹ 及凹非 Dini 模量仍不足。Dini 正侧未定。所有这些近数据结论与精确等度量刚性分开登记。
- **正在推进。** 核对最大靶普通测量首次出现恒等式的阶数，通过任意多末层的实际子式和可复算 Hilbert 计数寻求改进；同时保留大 c 方向配置、固定探针及正 Hölder 折墙的缺口。新增事件 20261129-2050-6f8bf0bb:e67dffa4-b860-46b1-b01c-fde70909eb82, 20261129-2050-6f8bf0bb:47130a2e-5a8a-4bde-898d-4506f0e8399a, 20261129-2050-6f8bf0bb:233adf5c-6fc3-46c6-8854-f547359c0729, 20261129-2050-6f8bf0bb:c99c3537-34d9-4ec0-9940-6ebf02adb6b4, 20261129-2050-6f8bf0bb:8e4fe128-140b-4645-948a-53db11854eca, 20261129-2050-6f8bf0bb:2d521434-32c7-4759-8422-dae8660fb6a9, 20261129-2050-6f8bf0bb:8e63129f-bcbe-4bb0-884d-2c45957fc164, 20261129-2050-6f8bf0bb:a4cbdf50-83df-4bd4-8a94-7824430558b1, 20261129-2050-6f8bf0bb:4898ba84-a84e-4a72-a5cd-909fe47028d1。

## 第九检查点

2026-11-29T16:55:52+00:00，active。数学文本固定于 4af1fb5731ee1030fa32c662f15cca780b3b759f；第一份 proof.md 始终为 8fc55a4f78a060f16de973c231084ec632401a3c。重新获取 main，读取 2113 的新增传播原稿、任务与交接，0026 的登记、交接及最近事件，并复查版本和分类状态。0026 的单探针零损失结果在预设阶处理所有完整度量靶；此前本会话固定首亏秩的余法探针和同阶秩数详见第八检查点。两范围作区分。未修改其他会话的记录或共享事实图。

- **固定域的交叉审阅。** 对 b5af2502a11abdd3b7b9c372fb0ecfb41df70ad5 的 one-point-continuation.md 和 continuation-by-brackets.md 的固定 blob 各做一次全文审阅，分别见 review-2113-one-point-continuation.md、review-continuation-by-brackets.md。通过各自所列命题；二阶坏集的横截需三阶信息。前一稿对于 1≤r<binom(n−1,2) 将高阶条件缩至一个预设点，再以中点线性方程和坏集的道路连通补集处理任意伙伴。后稿复核了高维括号范围及六维实余维一的失败样本；样本并未产生非合同伙伴。审阅事件 20261129-2050-6f8bf0bb:bc10d2d5-5076-4ee3-8214-efbc0e81d963, 20261129-2050-6f8bf0bb:28f0790c-26ee-4829-af20-4c2172faa96e。第八检查点的独立外审继续适用于单超平面统一第三、四节的固定稿。上述结果与旧论文对标点局部刚性的历史验证分别记录。
- **首个普通度量恒等式。** n≥3、q=n(n+1)/2−1。translated-flats-first-relation.md 以实际图指数摄动给 K₀(n)≥n+ΣT_j，主项 (2√2/3)n^(3/2)；二面插值的同次增长幂也有上界，displaced-flat-degree-ceiling.md 为 1.35182，displaced-flat-majorization.md 以主元约束改至 1.347090。后两个数字只约束方法。相反方向 all-tail-first-relation.md 及 augmented-tail-minors.md 从实际阶下降的子式行组合给 liminf(n²−K₀)/n≥1.084750469…；augmented-star-leading.md 证明该星形增广理想中的领先项已用尽。整数计数脚本给 n=7 的 45 阶、n=10 的 94 阶充分上界。精确阶数未定。
- **边界与路线。** fixed-parameter-intrinsic-symmetries.md 区分固定源、内禀自等距和只知道度量等距类的三个量词。scalar-metric-fibers-signs-and-periods.md 处理 q=1 的全纤维符号与周期。六维余核二使原始最大子式的 Poisson 路线在实墙失败，正在研究矩阵微分后果和超出坐标二面的实际应力约束。新增作者声明与上面的跨会话完整审阅分开，仍待按项目规则逐条准入。声明 20261129-2050-6f8bf0bb:a613b7e3-d651-4074-9258-e767155d6af2, 20261129-2050-6f8bf0bb:b3c5c7a3-2e75-4b02-9b34-465872341243, 20261129-2050-6f8bf0bb:54bd07d8-ed1c-42c7-8e1a-91361a544c62, 20261129-2050-6f8bf0bb:589fe77b-e8a0-4f30-9021-e9a11f1bf4d8, 20261129-2050-6f8bf0bb:63ed0fb5-5d23-430a-8284-dfaeced93e9d, 20261129-2050-6f8bf0bb:08a85e75-4a44-4edc-9717-de60977f1b0b。

## 第十检查点

2026-11-29T17:11:40+00:00，active；数学提交 021d47ae0ec8b39e70c2e3fe10585aa7347fecc3，首稿 proof.md 固定 blob 8fc55a4f78a060f16de973c231084ec632401a3c。此阶段刷新后复查最近两会话的交接、事件与撤销。外会话对第三、四节单超平面统一短证的全文审阅、我们对外会话单点及括号传播的两份全文审阅及旧论文历史报告，仍分别见第八、第九检查点。本阶段以下新综合为本会话证明，组内核查，等待固定版本外审。

- **原猜想全域化的新删减。** all-target-bending-by-padding.md（54cf39ac1d69b3cd9a3ddf8b98726bb75582c198）把高阶芽合同的“种子”集中在单个预设源点。一般 f 的每个点有有限微分恒等式，将全部无穷小弯曲归为欧氏运动；中点法遂在闭包点直接延拓。处理 n≥2、1≤q<n(n+1)/2，固定连通第二可数无边界源，比较任意远端光滑映射。删掉逐类判别特征、对除子逐墙作 Poisson 括号、用路径绕过剩余坏点的工具。代价是有限的首端 jet 阶数尚无数值估计。新增的是逐点正则微分后果和传播方式，第一份证明的全域定性结论仍是同一命题。
- **证明接口与攻错。** bending-dvr-saturation.md 给在切向算子环上统一杀挠，再作一次横向微分逐次降幂的初等方法。bending-stratum-saturation.md 逐有限 jet 坏分支修补；bending-singular-source-jets.md 用不除以 df 的一、二阶联合标架处理一阶已降秩的所有相关点。axis-incidence-exact-codimension.md 精算 n 轴障碍。二维等靶的秩一除子以 det(df) 的实际 Hessian 法见证单列；向小靶补公共坐标仅用于证明，并由原始有限 jet 纤维投影消除。sixfold-double-root-matrix-model.md 单独给出有另一条真实弯曲的特殊图。不能将仅剔除一个标记根当成全系统有限型。
- **真实首关系阶。** multiscale-stress-cover.md（72c83b72a5d622c074aece6e91bbd0fe75464b33）的单一多尺度真实图对所有支撑大小同时排除低阶应力。对充分大 n，K₀≥n+1+floor(n²/(2log n))，并有 K₀≤n²−(1.084750469…−o(1))n。因此 log K₀/log n→2，真实阶是否至少 c n² 仍未解决。all-support-interpolation-ceiling.md 对全部支撑每组 t−1 张面的插值证明匹配首项 1/2。这项匹配不构成实际度量 K₀ 的上界。指数差树是已查的失败路线。
- **继续。** 核对全部点证书的可计算消元阶，推进不同靶的任意远端高阶稳定性、一般冠秩和特殊墙，另寻突破坐标支撑饱和的真实应力机制。新增分类条目 20261129-2050-6f8bf0bb:f8f96f46-d7a0-4ca1-8849-5d94ed1e6a66, 20261129-2050-6f8bf0bb:c41d287b-6d0d-43f9-86f3-2593cff9eba7, 20261129-2050-6f8bf0bb:cab67bc1-f04f-4b43-aefc-87fa3014acbe, 20261129-2050-6f8bf0bb:e8912d03-436c-4b54-8364-bb7b43065b44, 20261129-2050-6f8bf0bb:6095cdc1-c735-4bef-84b4-87d99235bad4, 20261129-2050-6f8bf0bb:3f54d801-3ab7-4d16-8fbb-b5c9e0e69ae8。本会话仍 active，未写论文或改动其他会话路径。

同期分工补记：第十数学提交的父链还包含 2113 的 ade1c6c 和 0026 的 2ba025e，已读其两份交接、最新活动与研究文件清单。2113 在 elementary-divisor-continuation.md 给循环模交换子路线，并在 HANDOFF 中明确区分我方较早同步的切向模消挠；其 pointwise-full-symbol.md 请求独立审阅，本会话现按固定版本检查。0026 在 PHASE2.md 区分普通有限 jet 的解析柔性补全与一般完整光滑芽的刚性，注明部分代数秩与反例的前驱。我方本检查点不以这些新推导作为数学前提；未见相关撤销。

## 第十一检查点

2026-11-29T17:31:34+00:00，active。数学提交 1d564d2b671542f51d86f01ec4406573b74590c4；原始 proof.md 输入 8fc55a4f78a060f16de973c231084ec632401a3c。获取并读取 0026 的 d24c665c1b6d544dc5db6e5f84966b129ce6d384 与 2113 的 ade1c6c23326f22af746a9e12f4d7ad7d6469fa7 的任务、交接、最新事件、冻结数学稿及分类状态，未见下列依赖撤销。本检查点内部推导与跨会话审阅分列。

- **原证明第三、四节的外部短证审阅。** 2113 的 pointwise-full-symbol.md（9ddb4e097183b7ba42a274c345f5a945feb48f92）通过。用一个标点的有限维数计数及同一条铅笔恢复全部二阶行，删去先找首次亏秩、按靶补维和另做第四节标量消元。其入射层阶数没有被误作全域通用延拓阶。见 review-pointwise-full-symbol.md，事件 20261129-2050-6f8bf0bb:49765a3e-0aa8-430b-856b-55abffe7278c。另完整复核 0026 的 analytic-free-pairs.md（65df12045aae02d70c37614ac77d5a4ec33eb41c）与 flexible-open-jets.md，事件 20261129-2050-6f8bf0bb:e73c6dbe-8dc2-496b-8304-89f508c6d38e。
- **真实解析远端的新界。** near-quadratic-flexible-marked-jets.md（a2fa441eaaa6cd77e9cc13b3d1c7526fc06e59b4）和 restricted-multiscale-stress.md 在最大靶证明 n 充分大、K=n+floor(n²/(2log n)) 时，实 Zariski 开中的每个首端普通 K-jet 仍可补成一对真实非合同同度量的解析芽。剔除纯二次应力、控制多尺度下三阶以上受限余法，才能做一次完整 n+1 秩 Grassmann 旋转并经 Newton 得到真伙伴。这不同于先前只给 K₀ 的普适关系下界。0026 先在 d24c665 用我组几何节点获得解析伙伴常数 1/e；本组的三角节点、多尺度与 1/2 整数界另列，不重复认领先发现。结论允许选择给定 jet 的解析补全，不涉及预选整个首端芽的普遍柔性。旧论文的历史局部检查不构成这一结果的本轮证明。
- **可验的标点阶。** penultimate-target-full-symbol.md 在 δ=2 将 N=n²−1 优化到约 0.5430634n² 的充分界，penultimate-terminal-gauge.md 继续降低有限维整数阶。δ≥3 的一般线与平面容量分稿。六维各实际首亏 q=12 至18 为 3,3,4,5,6,8,11；根会话用最终源码独立重跑全部普通秩，以及模1009的570与模101的3612。不将充分的全符号读数阶和首亏阶相混。
- **全域和未决。** 一般紧超曲面全远端平滑稳定、简单行列式墙和标量条件见上述各稿，相关组内结论尚待外审。对任意靶的远端高阶稳定仍未定。普通首端普遍刚性阶及 K₀ 是否达常数倍 n² 未解决。新的研究沿完全离散的紧纤维、同一真实首端的多伙伴、进一步压缩全符号计数展开。本会话 active。作者声明 20261129-2050-6f8bf0bb:2393a3b3-3b91-4ad9-9ed8-f4729b5a10f8, 20261129-2050-6f8bf0bb:80826aea-0373-4da6-bba6-bd4d769d99ed, 20261129-2050-6f8bf0bb:f3b0bad4-9df8-45dd-9832-4467773c7075, 20261129-2050-6f8bf0bb:b55e04ae-b262-416a-ab0d-42e684ab38ca, 20261129-2050-6f8bf0bb:59f17c9c-d582-4ec5-80e7-c17e0f32d90b。
