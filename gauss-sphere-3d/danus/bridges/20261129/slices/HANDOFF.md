# slices 历史衔接
固定仓库 2500223210-max/Research-log-，提交 47c801fc9c9c00fc26ed2bc307a327747c6325e5。本轮仅文档桥接；不检查证明、不运行脚本/证书、不作新数学推理。

## 覆盖和边界
99 个源文件：84 篇 Markdown、15 个 Python。README 全文导航阅读；其他 83 篇开头 1–22 行声明摘录；66、71、72、73、0310、0317 另定位其结论与限制。工具返回的推导不作检查。所有脚本仅文件名识别，未读代码、未运行；没有数据重算。catalog 的 excerpt 不表示全文审阅。

## 来源报告的路线和范围
README 主线为二平方公式切片及带符号二次剩余和。E(x) 使用平方半径，D(r)=E(r²)，闭球含边界。
01–11：切片、平移、Farey 单元、整数/半整数偏差、短壳频谱及矩。04 原文 “Working proof for independent checking”；03 明示 local reduction，不求和完整 Farey 分割。
12–25：离散 RMS、平方附近最大值、共同平方偏移、连续四阶平均、谱短窗。README 报固定有理位移 RMS 无条件 R^ε；任意共同实位移 GRH 下 R^(1/18+ε)，另报无条件一致指数1/9。21 报连续及全部整数平方半径四阶平均 X^(2+ε)。平均允许例外端点，不能当成全端点界。
26–49：有限尺度矩、低频分布、Hecke/谱权、临界壳、曲率间距、Fourier、互反与共振。26 是既存数值报告，未重算；38 另有辅助扭曲平均。23 原文说独立核查仍在进行；25 要求与23的归一化/均方假设合读。29 不把普通对应自动认作完整球系数。49 的外部“GRH证明”仅作源文历史叙述，未访问核验，不因此移除其他文档GRH假设。
50–64：整数半径短窗、光滑终端、类数分离、曲率分箱。README 报52无条件短窗及64在GRH下 R^(5/11+η) 光滑/硬窗延伸稿。
65–73：实半径局部 signed-offset、规则障碍、闭球前端两块审阅和联合候选。README 当前报告候选3985/6437，依赖Dirichlet GRH及两组解析工作稿；原复核措辞：“全部迭代 Poisson、间距与双大筛的解析链条仍需整体验证”。
continuations 十篇：近平方带、平方自由核、有理高偏移、signed completion、Gauss互反、Zagier竖线、真实导子Fricke、除数问题蕴含、平方轨道均值。0250明示未控制更大平方自由核；0317明示仅轨道平均，无剩余波逐点界。全部数学声明保持unverified。

## 源文明示关系（reported，非本轮判断）
09说加强04；14说替代12的quadratic-sampling步骤；17说以均方截断替代16逐点截断去除GRH。23起于19，25起于23并要求合读。63说refine62。69明确“combines, but does not supersede”57与65；65依赖22。0300沿用0254；0310、0317引用0300。
71明确联合六规则与邻组ratio-strip；源文报告依赖blob：ratio-strip-spacing=2ca745eeebf53bb3cf40b91d5d7f9a193f6986ce；verify-strip-cover=368d8b4152e45a06643ff55e3bb4e71ff16a399f；本组六规则脚本=acbcef55bd369019ea70dcb1c5c8198222bab198；邻组verify-padic-cover=9accbf5940151dc4e83907d9327b96f3cc45850a。未核验这些依赖。
README明示当前3985/6437、先前629/1016、中间493/796、213/344、317/512、499/806、564/911；只记阶段报告，不自行建立替代图或正确性关系。

## 未决事项
README：“本目录尚无对所有 x 的 Oε(x^(1/2+ε)) 证明”。66障碍限指定六规则；72说旧单移位可去掉其见证，但不改善实际接触点；不能推广为一般不可能性。73在H₀增长时仍有幂次成本。0310是逐个局部packet猜想界蕴含除数猜想的条件声明，不从聚合球余项界推出，允许packet间消去。0317先固定H,v,s取X→∞再H→∞，不是单中心或联合短窗渐近。未推断任何会话停止/活跃状态。

## 主题阅读导航（不表示依赖/替代）
固定来源入口：[原 README](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/slices-c2891c/README.md)。
先读README；平均读17/21；短窗读52/64/69；条件逐点候选读68/70/71；障碍范围读66/72；实半径局部包读65/67/73；续记按其显式引用读0254→0300→0310/0317。catalog 每个 path 与仓库固定提交路径组合可定位；records已给完整固定版本链接。本导航不安排数学复核。


## 直接阅读入口

- [平均结果](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/slices-c2891c/17-integer-radius-rms-unconditional.md)
- [连续四阶矩](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/slices-c2891c/21-continuous-fourth-moment.md)
- [联合候选](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/slices-c2891c/71-joint-ratio-strip.md)
- [障碍适用范围](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/slices-c2891c/72-one-shift-obstruction-crosscheck.md)
- [真实半径局部包](https://github.com/2500223210-max/Research-log-/blob/47c801fc9c9c00fc26ed2bc307a327747c6325e5/gauss-sphere-3d/slices-c2891c/73-real-radius-divisor-estimate.md)
