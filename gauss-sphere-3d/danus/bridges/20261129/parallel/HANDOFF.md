# parallel-bb794c 历史衔接
固定仓库：2500223210-max/Research-log-；提交：47c801fc9c9c00fc26ed2bc307a327747c6325e5。
会话作者：bridge-20261129-parallel。文档整理；没有执行脚本、运行证书、复核证明或开展新数学推理。产物由协调者统一提交。

## 阅读覆盖与边界
递归 Git 树返回 truncated=false，本目录共 229 个 blob，全部列入 catalog.json。full 1（README），excerpt 20，index-only 113，filename-only 95。full 仅指导航文本全文阅读，不代表证明精读。excerpt 指读取开头/末尾与声明、障碍、范围相关段，未覆盖中间全部内容。index-only 表示只读 README 链接标签/叙述，未读取该文件正文；filename-only 仅看到树中的路径及 SHA。脚本和保存输出均未执行；未读代码的用途只据导航或文件名，不能当作代码行为确认。目录完整编目不等于全部文档精读。

## 路线与源报告成果（全部 reported）
变量为平方半径 X，R=√X；N(X) 包含闭球 |v|²≤X，E(X)=N(X)−4πX^(3/2)/3。目标是任意 ε>0 的逐点 1/2+ε，README 明示仍开放。以下是源报告，不是本轮的数学确认。

1. 条件整球指数线：README 以 invariant-curvature-strip.md 为当前入口，报告 Dirichlet GRH 下 19697/31817；依赖相邻团队七条规则与前序解析链。源文同时保留“完整论证尚待独立审阅”“工作稿结论”。程序“30 个六维顶点”、端点余量、从 Git 重新下载复跑，均为原作者报告，本轮没有复跑。前序导航列 9517/15373、3985/6437、257/415、379/612、2933/4736，以及 57/92、83/134、493/796。
2. 固定迹锐壳线：thin-determinant-criterion.md 为等价归约入口，README 用 C_t(J)=Σ[d=1..J]r3(t²−d)，1≤J≤4t、误差 t^(1+ε) 描述目标；端点约定须回原文。continuous-spectrum/discrete-packet 区分连续谱、固定参数和增长尖点谱。combined-return-ranges 与 mirrored-density-audit 报告 GRH 下平滑谱带至 t^(1/2−δ)，另有无条件 9/19 候选；原尖壳仍要至 K≈t，不能把部分平滑贡献当成完整逐点结论。
3. 辅助整数时间线：quadratic-time-anchor 报告常数谱 O(R log R)、GRH 下连续谱 Oε(R^(1+ε))；固定尖点形式可用负位移定理，但随 R 增长的有符号族仍未估计。one-band-signed-anchor 只指固定比例谱带；README 明说该带增长尖点谱和未估出。wide-anchor-sphere 与 wide-anchor-eisenstein 报告两个半径一次项相抵；高谱重新出现平方根相位，不能推断整球目标完成。
4. 极长时间与 Mellin 线：README 将 polylogarithmic-trace-spectrum、exact-cubic-log-annulus、上下截核对及 chordal 审读串联。报告对数平方到对数立方实谱环带与连续谱逐个 h 重建 r3(h)，代价是长 Hecke 求和/参数 R^(2M)，非恒谱承担体积主项。long-anchor-mellin-filter 报告对半整权尖点谱的压制；metaplectic-quarter-resonance 与 quarter-resonance-weight-range 指出连续谱 quarter residue、增长负权和两个 cusp 行尚须合并。README 明说总留数系数及合成锐壳误差尚未算出。
5. 径向有符号波与平均线：README 区分全角标记绝对值、近平方频段、整数/有理半径短平均、局部例外集。全区间缺不同 j 间有符号消去。H≥T^(3/5+ε) 的短平均、GRH 下 7/13 等属于平均范围，不能改写为逐点球界。radial-wide-band 末段明称全宽绝对值路线没有改善其所比较的已发表指数。
6. 四平方、Hecke 邻格、Mellin/Epstein、局部互易与纯扭曲是历史起点。pure-twists 的更强逐波充分条件未建立，且源文区分与除数问题猜想的蕴含。spectral-audit 区分文献的 GRH 输入、额外指数对假设和未处理解析项；本轮不外查其引用文献或认可其文献判断。

## 源文明示的接续、版本与复核措辞
仅记录原文关系，不自行建立依赖图；records 的 predecessors 一律空。
- invariant-curvature-strip 末节明确：19697/31817 是同一方法更好闭端点；1227/1982 是宽松不等式所得“独立中间校验点”。不是宣告中间稿被撤销。
- README 明称 9517/15373 为“前一个经核对的整球条件指数”，379/612、2933/4736 为上一阶段。前序关系为 reported 时间/路线叙述，不等于逐篇证明替代。
- conic-cover-audit 自称核对参数、曲线类别及有理覆盖，“没有给出目标 1/2”；README 称三个入口核对解析规则参数覆盖。padic-conic-red-team、anisotropic-red-team、curved-strip-short-gap-audit 等标题含 audit/red-team，仅保留来源措辞。
- curved-strip-short-gap-audit 明确局部短长间隙兼容性检查不等于外层覆盖或前序解析规则验证。
- exact-cubic-log-annulus 明说随阶数 Cauchy 圆处理“replaces the earlier order-independent upper bound on the smaller circle”；这只是该局部论证陈述的更换，不推断全路线撤销。
- 全部超过文献的逐点指数，README 统一称工作稿、未经外部审查。目录没有被本整理提升为 verified。

## 原文明示的障碍与失败尝试
- 全球 1/2 目标未证明；增长尖点谱有符号总和、全径向频率消去、原尖壳完整高频仍未完成。
- odd-cubic-test：光滑误差改善但测量噪声放大，所需 K 违反 L≪H，因此没有数值改进；仅针对文中测试。
- ratio-strip-spacing：理想左近对替换后 431/696 只是当前有限充分规则的诊断，不构成其他方法下界。
- trace-scale-mellin-obstruction：绝对加权 Mellin 平均有下界，但源文明示不能推出原球误差下界，其他因子仍可小或有积分消去。
- quarter-resonance-weight-range：固定低权投影虽小，−k≈r² 的增长负权与两 cusp 行未合并前不能估计总共振。
- pure-twists：逐多项式消去尚未建立，强通用假设的除数问题蕴含不能归到球猜想本身。

## 建议阅读路径（仅历史导航）
先 README → baseline-and-assumptions；条件逐点线读 invariant-curvature-strip → curved-strip-short-gap-audit → 其引用前序及邻组七规则；脚本留待另行授权核验。原目标线读 thin-determinant-criterion → continuous-spectrum/discrete-packet → combined-return-ranges/mirrored-density-audit。时间线读 quadratic-time-anchor → one-band-signed-anchor → exact-cubic-log-annulus → long-anchor-mellin-filter → metaplectic-quarter-resonance → quarter-resonance-weight-range。径向线按 README 对 angular、near-square、short-window 的分组。完整未读清单见 catalog 中 index-only/filename-only；不得以此交接替代原始证明阅读。

## 产物语义
catalog.json 逐文件 path/blob_sha/kind/read_level/topic/declared_status/notes；declared_status 是已读来源的 reported 说明，unknown 表示未读正文。records.jsonl 仅 11 条关键历史声明/障碍，数学声明 unverified，判断 open，fact_id=null；evidence 指固定提交的源文，不是新验证证据。选段留存在本次本地工作产物中，仓库使用固定提交的原始文件引用，避免重复复制正文。

## 固定版本来源链接

完整来源入口见 [NAVIGATION.md](NAVIGATION.md)。
