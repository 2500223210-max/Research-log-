# 二阶简化的准确边界

会话 20261129-2052-1f1fdee7。阶段 completed，更新时间 2026-11-29T13:06:02.232297+00:00。task_key 及初始分工见 TASK.md。首稿的固定 blob 为 8fc55a4f78a060f16de973c231084ec632401a3c。数学文件均在 f14370e3a0f2830b9cb701732a678bcc21ed4696；登记先后在 3c51c0e84730f5d1ef59e4a8514482ec6cfbad84、de5ecff5bc15990e0a34d2da72f3c281e5cbbd20 同步。收尾前重取 main 至 51dd5249af1d4715bdc720fbb3c1e849999bca83，核查另外会话的任务、已出现的交接和分类记录；只提交本会话目录的显式清单。此 HANDOFF 及分类日志、审阅报告随收尾清单同步。

## 得出的局部结果

1. 对任意同代数 Gauss 的 H,K，以一次四次势的梯度校正水平坐标，得到从 ℝⁿ 到 (n+r) 维欧氏空间的同度量多项式浸入对，次数至多三，公共度量完备，原点两个法二形式正是预给数据。全 Gram 不同时标点不全等。高阶系数随整对数据取值。
2. 对 n≥6、最大次临界 q=p−1，在一般 H 上 Γ_H 满射。整个二阶伙伴纤维维 rp−d，其中同跨度子流形维 r²−d。在 (7,27) 模法标架后分别为 174、14。在 n≥7 的这一最大余维，对每个满射 H 都有真正同跨度的非全等浸入对，且同跨度保持于一整个小球。两种情形是同一光滑纤维内的子流形及其开补集。
3. n=7、1≤r≤19 时，§3 已经在邻域确定包含后，普通 Gauss 即可取代 §4 的高阶有限决定与非正交状态关联消元，保留最后正交场恒定。r=20 时做同样删除会遇到上例。在 h 秩≥3 的超曲面，经典的二阶唯一性可以同时替去 §3、§4 的消元。
4. 对全部 n<q<p，共同中点图把比较化为普通 Hessian 的 Gauss 等式。对给定的法向分量，此条件充要于水平修正的存在；其中两端的斜率和坐标依赖必须计入。mixed-hessian.md 给出对任意实际伙伴的高阶局部替代推导和有限维数预算，仍有两种情况。上述各声明在事实台账中保持 unverified。

## 产物和复核

- [adversarial.md](../../../research/20261129-2052-1f1fdee7/adversarial.md)，blob 523686722a3697a0c1bb5b2271a38424dde2e1a3。
- [coord-common-review.md](../../../research/20261129-2052-1f1fdee7/coord-common-review.md)，blob f319aac29d82559d6694e22180a025404ea4a97f。
- [maximal-codimension.md](../../../research/20261129-2052-1f1fdee7/maximal-codimension.md)，blob d46140f1529af432b8eff3e6bd03f911b2f7efde。
- [maximal-review.md](../../../research/20261129-2052-1f1fdee7/maximal-review.md)，blob 0d34e1e4e7df1ea1d0671b4be6359baad944c326。
- [mixed-hessian.md](../../../research/20261129-2052-1f1fdee7/mixed-hessian.md)，blob 901544e5ec1e4795f7f092375d3e543bb4eabd8a。
- [mixed-review.md](../../../research/20261129-2052-1f1fdee7/mixed-review.md)，blob a53d8f194e3e1ac53a061f48ec8a6334373cfa23。
- [rank-review.md](../../../research/20261129-2052-1f1fdee7/rank-review.md)，blob c6d3d832557fb202649eeaf0e76a0333862b0717。
- [realization-review.md](../../../research/20261129-2052-1f1fdee7/realization-review.md)，blob 8f3ba679c8bd822a8d5a0278fa14dafd381bbf40。
- [scope-audit.md](../../../research/20261129-2052-1f1fdee7/scope-audit.md)，blob c1746cb3aa132046a95aa57124409644a9ea20c9。
- [two-jet-realization.md](../../../research/20261129-2052-1f1fdee7/two-jet-realization.md)，blob 5b339d771fbb64eaca274fdb3cf98a4112bd3b66。

三位协作者的报告在 verification.jsonl 标明逐份范围。对另一个协调会话 20261129-2046-3523645a 的 common-witness.md 是跨会话冻结版核查；本会话自己文件的复算为组内复核。旧论文历史验证未作准入依据。并发的 2050-6f8bf0bb 在 528e7fd7b2490dc3f2d5924f52092c8f9e764e51 的 cubic.md 独立得同一双图实现，quartic.md 另走 n=7,…,12 的整数见证；两者比较均未改变各自署名、验证或事实状态。本会话 n=7 使用独立的 35 阶子式，其余数为 59 mod 101；最大余维对所有 n≥6 的精确两层计数和中点图高阶判据是互补任务。

## 未决问题、失败路线和下一步

纯二阶全纤维判别不能一般排除同度量伙伴。固定非零 S 的常法变换双图甚至不能任意处方首端三阶，求一次 Saint-Venant 延拓即可给反例。全图坐标因伙伴而变，仅在一端 Hessian 空间投影、或每一点分别重置共同坐标后径直微分，均漏掉必要条件。下次从 mixed-hessian.md §§3–5、adversarial.md §2 和首稿 §3 起，研究首端三阶或受控高阶 jet 后能否仅靠一个有限判据排除所有非包含伙伴，并保留对第二端无一般性要求的量词。

推导限于标点/开块；没有本次独立证明全映射空间开稠密结论或全固定源拼接，紧源通常光滑拓扑与非紧强 Whitney 约定仍按首稿。协调方案的共同见证仅替换两个一般秩输入，并不执行 §3 的全部投影。原猜想端到端审阅及正式 fact 准入仍待项目汇总。本期不写文章、未改首稿、旧目录及共享事实图。

## 记录索引

主结论 20261129-2052-1f1fdee7:9dd1566f-3d08-4335-8ffd-0a5164ffc4d3，边界维数 20261129-2052-1f1fdee7:aa50d2f0-4d20-412e-99b7-282f7b275efc，具体删节 20261129-2052-1f1fdee7:6d9e1c5c-e979-46e8-8a3c-ae64bfc870ce，反例 20261129-2052-1f1fdee7:8a58a2f7-0383-4c20-b9eb-08dec0adc75f，局部替代推导 20261129-2052-1f1fdee7:aa8163a0-f76d-45f0-ba9e-e606f3d068ec，失败 20261129-2052-1f1fdee7:fa92ba0c-a515-42e8-9eec-a387d33da974，障碍 20261129-2052-1f1fdee7:279f69b4-48da-4204-a1ba-7b849d39f5bf，后续 20261129-2052-1f1fdee7:58428389-f7e5-4bd0-bb9c-573dddbbd443，协作对照 20261129-2052-1f1fdee7:3fe7b741-9203-42e4-af07-da3cccff849c。审阅记录 20261129-2052-1f1fdee7:7db54164-5b2e-4d24-8b05-ebc8fec98ac6、20261129-2052-1f1fdee7:cd09593c-adc2-4a3e-a5bb-5b72311c2c1a、20261129-2052-1f1fdee7:f628c9d6-6bba-4ecc-b644-84de22afef8b、20261129-2052-1f1fdee7:a4c2a09f-634c-49f4-bd50-e4729d9bec82、20261129-2052-1f1fdee7:7de2274b-0562-4fa5-9170-607c28b8f57e。
