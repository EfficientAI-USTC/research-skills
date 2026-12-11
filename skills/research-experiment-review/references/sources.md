# 方法借鉴与边界

于 2026-11-10 查看以下公开仓库中的 SKILL.md。这里只借鉴分析思路，以新的中文工作流重新组织；未复制对方脚本、模板或整段正文，也未安装这些外部 skill。链接反映查看时的 main 分支，后续内容可能变化；本 skill 不依赖它们在线可用。

| 来源 | 借鉴点 | 本 skill 的取舍 |
| --- | --- | --- |
| K-Dense-AI：[scientific-critical-thinking](https://github.com/K-Dense-AI/scientific-agent-skills/blob/main/skills/scientific-critical-thinking/SKILL.md) | 主张与证据区分；按设计、偏差和不确定性评价结论 | 用具体证据评价，不将临床证据分级表机械套到 ML 实验，也不引入打分体系 |
| K-Dense-AI：[hypothesis-generation](https://github.com/K-Dense-AI/scientific-agent-skills/blob/main/skills/hypothesis-generation/SKILL.md) | 竞争解释、区分性预测、事前与事后假设的区别 | 重点在更新已有假设，让下一步能改变方向，不重启完整研究设计流程 |
| Toadoum：[ai-research](https://github.com/Toadoum/ai-research-skill/blob/main/SKILL.md) | 配置与结果可追溯；诚实处理负结果；研究是循环过程 | 不设统一种子数；经验保留在项目内，不自动修改全局 skill；不接管完整研究生命周期 |
| ShaishavMaisuria：[verify-results](https://github.com/ShaishavMaisuria/research-paper-lifecycle-skills/blob/main/skills/verify-results/SKILL.md) | 将报告主张与实际运行产物对账，区分一致性与独立复现 | 基于现有产物核对，不因复盘自动重跑训练或扩展为投稿 artifact 审查 |
| ShaishavMaisuria：[orchestrate-paper](https://github.com/ShaishavMaisuria/research-paper-lifecycle-skills/blob/main/skills/orchestrate-paper/SKILL.md) | 阶段目标、反思与可持续的决策记录 | 只覆盖实验复盘这一阶段，不引入每步确认、自动投稿或跨阶段编排 |

形式沿用 Auto-Research 的 research-problem-discovery、research-mechanism-diagnosis 与 research-method-ideation：中文入口、按判断任务组织的正文、相对链接和自包含完整示例。延续证据边界、朴素解释、最小判别检查与执行范围的原则。
