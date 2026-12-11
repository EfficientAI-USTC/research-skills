# 技能目录

每个技能占用一个独立目录。点击技能名称查看执行步骤、配套资源及使用示例。

| 技能 | 建议提供的输入 | 主要交付物 | 试用状态 | 维护者 |
| --- | --- | --- | --- | --- |
| [paper-reading](paper-reading/SKILL.md) | 本地 PDF 或 arXiv 链接，可指定仅速览、问答或翻译某节 | 完整模式交付主文中文 Markdown 和 HTML、分节笔记、五段式论文卡及原文归档 | 初版可试用 | Hongyu Zhang |
| [research-problem-discovery](research-problem-discovery/SKILL.md) | 具体失败、现实需求、反常现象或相关文献 | 问题契约，说明研究问题、适用范围与待解之处 | 初版可试用，待实际任务验证 | Hongyu Zhang |
| [research-mechanism-diagnosis](research-mechanism-diagnosis/SKILL.md) | 已界定的问题、失败实例及已有观察 | 候选机制、可区分它们的预测、诊断路径和可干预点 | 初版可试用，待实际任务验证 | Hongyu Zhang |
| [research-method-ideation](research-method-ideation/SKILL.md) | 已界定的问题、候选机制、相关方法和约束 | 方法路线、关键操作、与相近方法的差异及最小验证方案 | 初版可试用，待实际任务验证 | Hongyu Zhang |
| [research-direction-positioning](research-direction-positioning/SKILL.md) | 论文切入点或技术组合、候选基线与约束 | 查新结果、关键对照选择、问题形式化与可证伪主张 | 初版可试用 | Hongyu Zhang |
| [research-baseline-reproduction](research-baseline-reproduction/SKILL.md) | 待复现相关工作、统一对比目标与实验约束 | 最小共享底座、两步复现流程与统一对比表规划 | 初版可试用 | Hongyu Zhang |
| [research-quick-validation-plan](research-quick-validation-plan/SKILL.md) | 研究方向、已有实验记录与资源约束 | 对照设计、数据划分、Todo 与阶段交接的验证计划 | 初版可试用 | Hongyu Zhang |
| [research-experiment-review](research-experiment-review/SKILL.md) | 阶段性实验结果、原假设与对照记录 | 有证据边界的阶段复盘、假设更新与下一轮决策 | 初版可试用 | Hongyu Zhang |
| [paper-rebuttal](paper-rebuttal/SKILL.md) | 论文材料、审稿意见、已有实验结果及语言和篇幅限制 | 可直接使用的逐点回复或给领域主席（AC）的说明 | 初版可试用，待独立新论文验证 | Hongyu Zhang |
| [paper-slides](paper-slides/SKILL.md) | 论文 PDF/arXiv/OpenReview 链接、目标时长和风格要求 | 基于 Typst 的 16:9 幻灯片（PDF + `.typ`）、高清插图与逐页讲稿 | 初版可试用 | Hongyu Zhang |
| [research-skill-creator](research-skill-creator/SKILL.md) | 待整理的工作流、已有技能或试用反馈 | 新建或改进的技能包、试用安排及目录更新 | 0.1.0 | — |

论文阅读的提取和渲染脚本使用 Python 3.11+。在项目虚拟环境中按技能说明安装其依赖。研究构思的三个技能各自提供示例，可独立调用，也可依次传递问题定义和诊断结果。[论文阅读依赖](paper-reading/scripts/requirements.txt) · [问题发现示例](research-problem-discovery/references/examples.md) · [机制诊断示例](research-mechanism-diagnosis/references/examples.md) · [方法构思示例](research-method-ideation/references/examples.md)

## 预留目录

以下目录目前仅含 `.gitkeep`。加入技能后可删除占位文件。

| 目录 | 预留用途 |
| --- | --- |
| [research-survey/](research-survey/) | 围绕研究主题开展系统文献综述 |
| [research-ideation/](research-ideation/) | 串联多个研究构思环节 |
| [paper-writing/](paper-writing/) | 组织论文结构、撰写和修改稿件 |
| [paper-review/](paper-review/) | 投稿前以审稿人视角评审本实验室稿件 |

## 单个技能的结构

后续新增技能也直接放在 `skills/<skill-name>/` 下。资源随技能一同维护和分发。

```text
<skill-name>/
├── SKILL.md          # 技能入口
├── references/       # 可选参考资料
├── scripts/          # 可选辅助脚本及相应依赖
└── assets/           # 可选模板及输出资源
```

- `SKILL.md` 的 YAML 头部包含 `name` 和 `description`。名称与目录名一致，描述说明用途和触发场景。
- 正文围绕任务所需输入、工作流和交付物组织，通过相对路径引用技能内资源。
- 新增或更新技能时同步本页和仓库首页，并在 PR 中说明改动。 [贡献指南](../CONTRIBUTING.md)
