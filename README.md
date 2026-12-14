# 🔬 EfficientAI Research Skills

**EfficientAI-USTC 实验室共用的 Codex 科研技能库。** 已收录论文精读与翻译、研究构思、审稿回复和技能维护工具。

## ✨ 技能一览

| 方向 | 技能 | 适合什么时候使用 |
| --- | --- | --- |
| 📚 文献调研 | [paper-reading](skills/paper-reading/SKILL.md) | 已有 PDF 或 arXiv 链接，需要精读、翻译或归档论文 |
| 💡 研究构思 | [research-problem-discovery](skills/research-problem-discovery/SKILL.md) | 有具体失败、现实需求或反常现象，需要界定值得研究的问题 |
| 💡 研究构思 | [research-mechanism-diagnosis](skills/research-mechanism-diagnosis/SKILL.md) | 问题已明确，需要比较候选机制并设计能区分它们的诊断 |
| 💡 研究构思 | [research-method-ideation](skills/research-method-ideation/SKILL.md) | 已有研究问题与候选机制，需要构思方法和最小验证方案 |
| 💡 研究构思 | [research-direction-positioning](skills/research-direction-positioning/SKILL.md) | 已有切入点或技术组合，需要定向查新、选定关键对照并收敛可证伪主张 |
| 💡 研究构思 | [research-baseline-reproduction](skills/research-baseline-reproduction/SKILL.md) | 需要规划相关工作/基线复现实验并建立统一对比参照系 |
| 💡 研究构思 | [research-quick-validation-plan](skills/research-quick-validation-plan/SKILL.md) | 需要将研究方向与实验记录转为小规模可执行验证计划 |
| 💡 研究构思 | [research-experiment-review](skills/research-experiment-review/SKILL.md) | 需要在实验迭代中做阶段复盘、更新原假设并确定下一轮方向 |
| ✍️ 审稿回复 | [paper-rebuttal](skills/paper-rebuttal/SKILL.md) | 已收到审稿意见，需要写逐点回复或给领域主席（AC）的说明 |
| ✍️ 论文汇报 | [paper-slides](skills/paper-slides/SKILL.md) | 已有论文链接或 PDF，需要生成 Typst 16:9 学术报告幻灯片与逐页讲稿 |
| 🛠️ 技能维护 | [research-skill-creator](skills/research-skill-creator/SKILL.md) | 将工作流整理成可复用的技能包，或改进已有技能 |

试用状态、输入和交付物见[技能目录](skills/README.md)。文献综述、通用论文写作、投稿前模拟审稿各有预留目录，进展见同一目录页。

## 🔄 科研工作流

研究构思可以从当前遇到的环节开始，也可以把上一环节的产出交给下一环节。

```mermaid
flowchart LR
    A["问题发现"] -->|问题定义与适用范围| B["机制诊断"]
    B -->|候选机制与可干预点| C["方法构思"]
```

论文阅读可独立使用，也可为研究构思提供材料。收到审稿意见后，可用审稿回复技能把论文和已有实验结果组织成逐点回复。

## 📦 使用方式

在 Codex 对话中提供所需技能的 `SKILL.md` 路径和任务材料，请 Codex 按该文件执行。复制技能时保留完整目录，以便读取配套模板和脚本。

- **论文精读与翻译**。提供本地 PDF 或 arXiv 链接。默认交付主文的中文 Markdown 和 HTML、分节笔记、五段式论文卡，并在项目的 `papers/` 中归档。处理脚本使用 Python 3.11+，HTML 公式由 MathJax 渲染。
- **研究构思与实验规划**。从具体案例、论文或当前问题开始，按需要选择问题发现、机制诊断、方法构思、方向定位、基线复现、快速验证计划或阶段实验复盘。各技能均附示例或模板。
- **审稿回复**。一次提供审稿意见、论文材料、已完成的补充实验结果、语言及篇幅限制。技能内提供可直接填写的输入模板。
- **学术报告幻灯片**。提供论文 PDF/arXiv/OpenReview 链接、目标时长和风格要求，生成 Typst 16:9 幻灯片（`.typ` + PDF）、高清插图与逐页讲稿。

## 🤝 参与贡献

新增或维护技能时，可参考技能创建工具和仓库的协作约定。每个技能直接位于 `skills/<skill-name>/`，入口为 `SKILL.md`。[贡献指南](CONTRIBUTING.md) · [技能目录与结构](skills/README.md)

仓库展示与组织方式参考 [EvoScientist/EvoSkills](https://github.com/EvoScientist/EvoSkills)。
