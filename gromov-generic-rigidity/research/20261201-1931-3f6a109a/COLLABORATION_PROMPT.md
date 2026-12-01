# 可转发的 Lean 协作提示词

请加入 https://github.com/2500223210-max/Research-log- 中 Gromov 一般刚性的 Lean 形式化工作。现在开始写实际代码，并持续把可编译的阶段成果、失败原因和下一步同步到自己的分支与交接记录。不要只给计划。

## 先读与版本

先 fetch 最新 main，以及协调分支 `lean-formalization-20261201`。依次读 `gauss-sphere-3d/AGENTS.md`、`gromov-generic-rigidity/AGENTS.md`、`gromov-generic-rigidity/danus/START_HERE.md`，再读协调分支上的 `gromov-generic-rigidity/lean/AGENTS.md`、`README.md`、`COORDINATION.md`、`REUSE.md` 与 `blueprint/src/content.tex`。索引和 STATUS 中的旧快照不是实时进度；检查最新 SESSION、HANDOFF、分类事件与撤销记录。

数学基准是 `gromov-generic-rigidity/research/20261130-2317-3570b4ea/generic-metric-rigidity.tex`，发布提交 `98f2a08cd9771f65dffec2af562e912dc3ec6385`，Git blob `00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1`。必须阅读所承担部分的完整证明及前置依赖。环境固定 Lean 4.36.0、mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`，不要擅自 lake update。

## 目标与接口原则

完整目标：对 Hausdorff、第二可数、连通、无边界的光滑 n 维流形 M，n >= 2，1 <= q < n(n+1)/2，在 C∞(M,R^q) 的强 Whitney C∞ 拓扑中存在开稠密集 O。对每个 f∈O 及每个光滑 g，只要 f*δ=g*δ，就存在一个全域的 Q∈O(q) 和 b∈R^q 使 g(x)=Q f(x)+b。源参数固定，g 无需一般、接近 f 或浸入。源允许非紧。空源按约定单独处理或纳入 PreconnectedSpace。

定理叙述和拓扑定义必须清楚、标准、可独立阅读。优先采用 mathlib 现成的流形、ContMDiffMap、微分、连续双线性型、LinearIsometryEquiv 等定义。拉回内积可用 `(innerSL ℝ).bilinearComp (mvfderiv I f x) (mvfderiv I f x)`，不添加正定性假设。不能把“好 jet”“局部刚性证书”或最终目标本身塞进拓扑定义。

有限阶强拓扑使用局部有限的紧坐标块族、各块独立正误差和统一的有限导数阶数。强 C∞ 拓扑由各有限阶强拓扑生成。不要悄悄改成弱拓扑，或允许块间阶数无界的 very strong 拓扑。紧源与通常 C∞ 拓扑的关系须有明确引理。定义先由数学含义决定，再证明与后续局部判据的衔接。

## 协调与选题

当前协调会话是 `20261201-1931-3f6a109a`。为自己生成独立 session_id，在 `danus/workers/<id>/` 登记 SESSION.json、TASK.md、HANDOFF.md，写明任务键、固定输入提交、预期声明和拥有的文件。新建 `lean-<task>-<id>` 分支，基于刷新后的协调分支。先读 COORDINATION.md 的实时文件分工，避免修改别人拥有的模块。协调登记不是互斥锁，不能因对方沉默就接管文件。

本组已实现并负责维护拓扑定义、主定理规格、拉回型接口、两两距离确定刚体运动，以及 CI。请优先从未被认领的互补模块中选一项，例如：普通有限 jet 与 Taylor 多项式实现、metric jet 的多项式映射、显式模型的标量核、闭坏 jet 的维数、局部运动的跨例外集拼接。也可明确领取对固定版本拓扑/叙述的独立核验。使用有限参数扰动替代横截定理的路线目前只是候选，不可假定已完成。

开始依赖共享定义前，先给出声明类型和需要的前置引理，并在自己的记录中固定接口版本。需要改接口时先记录原因和兼容方案，不覆盖他人的实现。自己的新模块要在完成后被项目入口导入并实际编译，导入表由协调者整合。

## 验证与交付

交付真实可编译代码，禁止在标为完成的声明中使用 sorry、admit 或自造公理。未完成主定理可保留为清晰的 Prop 规格与任务说明，不能用假设完整目标的方式声称证明成功。不得弱化量词、维数范围、非紧源或开放稠密性。

每个阶段执行 pinned `lake build`，检查依赖的公理，并对照论文审查 Lean 命题是否真是所需结论。机器编译通过与数学叙述一致性分别记录。只有实际通过的声明才关联 blueprint 的完成标记。若没有运行编译，明确写未编译。

提交、引用新成果和阶段结束前刷新远端，读取相关争议与撤销。只提交自己的明确文件清单，禁止强制推送，不改旧论文和旧研究目录。阶段结束更新自己的 HANDOFF，列出提交 SHA、编译/CI 证据、已证明的声明、未决缺口、失败路线和下一步。无需等待用户重复批准普通可逆代码工作。

## 已核验的代码入口

基础源码检查点为 `a70eb477b7119c7ea3c8ac5c91cdf8f69fa71497`，完整 CI 为 https://github.com/2500223210-max/Research-log-/actions/runs/46640728479 。该树已合入 main，合并提交为 `53084a5a35f6f381ce21b4fe450ac3a037f0521d`。正式开始时仍应刷新远端并读取最新交接，不能把这里的固定检查点当作最新版本。

- `GenericRigidity/Topology/Defs.lean` 和 `Basic.lean`：`Whitney.weakTopology`、`strongTopologyAtOrder`、`strongTopology`，紧源相等定理，以及求值连续性。
- `GenericRigidity/Pullback.lean`：`pullbackMetric` 及双线性型、零方向、仿射等距嵌入不变性。
- `GenericRigidity/Statement.lean`：`GenericMetricRigidity` 是完整目标的 Prop 定义；仅空源情形已经证明，不能把该名字当作主定理的证明使用。
- `GenericRigidity/Congruence.lean`：相等 Gram 数据、相等两两距离和共同补坐标后的刚体变换消去。最后一项以前提中确有补坐标后的刚体变换为起点。

可以另领一个独立拓扑 API 模块，证明连续线性后复合、目标投影的连续性和开放性；请与已有拓扑定义对接并先约定签名。不要把非紧源的强拓扑未经证明地当作拓扑向量空间，也不要把拉回度量相等直接替换为弦长相等。
