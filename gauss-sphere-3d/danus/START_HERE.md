# 新研究会话的开工提示

将下面的提示与具体研究任务一起交给新的研究会话。打开仓库链接本身不会保证模型读取所有规则；能访问文件的 Codex 应使用实际检出仓库作为工作目录，网页聊天则要求它逐一读取入口。

## 可复制提示

请在 GitHub 仓库 https://github.com/2500223210-max/Research-log- 继续三维球问题研究。

开始前获取 main 最新提交并读取 gauss-sphere-3d/AGENTS.md，以及 gauss-sphere-3d/danus/ 下的 README.md、PROBLEM.md、TARGET.md、STATUS.md、WORKFLOW.md 和 templates/SESSION.md、templates/RECORDS.md。如果无法读取仓库，先报告访问限制，不得声称已按规则登记或同步。

为本会话创建唯一 session_id，按模板登记 TASK、SESSION 和 HANDOFF；所有写入使用自己的目录。原始推导可写入自己独立的新目录，保留其他会话和历史文件。共享记录按 11 类追加到 global_memory/<session_id>，写明输入提交、假设、范围和依赖。未完整独立审阅的数学结论保持 unverified，程序证书通过不能替代解析证明。阶段结束留下可续接的 HANDOFF，只提交自己明确拥有的文件，提交前重新读取远端；不得强制推送。

本轮具体研究任务由用户补充。若没有具体任务，请根据 STATUS 提出并登记一个边界清晰的任务再开展；不要把任务建议登记为已向其他会话分配。不要仅因模板存在而创建定时任务或启动其他会话。

## 既有会话接入

既有会话在下一次用户指示或运行时读取这些规则，登记自己的新 session_id 并在 SESSION.json 标注 legacy_path，然后继续维护原有推导目录。新增 AGENTS 不会主动通知已经运行的网页聊天。
