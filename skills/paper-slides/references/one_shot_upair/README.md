# One-Shot Reference Example: UPAIR (AAAI 2027, 10-Minute Chinese Talk)

本目录保存一份真实完整且经逐页视觉核验的 **one-shot 标杆样例**，用于演示 `paper-slides` 从一次请求直接产出可演讲 PDF、Typst 源码与逐字讲稿的全流程。

## 1. 原始任务输入

- **目标论文**：*UPAIR: Diagnosing Reasoning States via Uncertainty–Progress Alignment for Selective Intervention*（AAAI 2027 / `arXiv:2607.17188`，OpenReview `E2XhpJy1Wd`）
- **参考节奏**：沿用同实验室 10 分钟中文学术报告的信息密度与叙事节奏（11 页，约 50–55 秒/页）
- **核心约束**：视觉格式与排版结构必须与同组两份已有报告显著区分：
  - `RoleMerge`（冷灰蓝 + USTC 蓝 + 全深色封面 + 顶部细蓝线 + 圆角卡片）
  - `REFLEX`（温润象牙底 + 深青墨绿/绛红 + 左侧竖条装饰带 + 左边条面板 + 分段圆点进度条）
- **交付路径**：独立目录，包含 `.typ`、`*.pdf`、`speaker_notes.md` 与 `assets/`。

## 2. 本样例的关键设计决策

1. **视觉防撞版（与论文原图配色自然呼应）**：
   - 配色：柔和雾紫灰底（`#F6F5FA`）+ 午夜靛蓝主深色（`#1E1B4B`）+ 皇家靛蓝（`#4338CA`，呼应动量曲线）+ 赤陶橙红（`#C2410C` / `#F97316`，呼应熵曲线）+ 松针绿（`#15803D`，就绪态）。
   - 封面：非对称 62/38 分栏建筑感布局（左侧浅底排标题/作者/一句话核心，右侧深靛蓝侧栏排白色校徽、三态预览卡与核心 KPI）。
   - 内页骨架：顶部满宽深靛蓝标题带 + 零缝隙双色装饰细线 + 顶栏着色卡片（`strip-card`）+ 底部连续线性进度条。
   - 尾页：浅底三栏顶线总结卡 + 底部满宽深靛蓝致谢横幅。
2. **素材与图表处理**：
   - 优先从 `arxiv.org/e-print/2607.17188` 获取原始矢量 PDF 图（`intro1.pdf`、`framework_final.pdf`、`exp_fi.pdf`），250–300 DPI 光栅化；
   - 将复合图 `exp_fi.pdf` 精确裁分为 `fig3a_diagnosis.png`、`fig3b_dynamics.png`、`fig3c_sensitivity.png`，并在视觉核验中将 `(b)/(c)` 边界从 `0.735` 微调至 `0.722` 以避免纵轴 `Acc(%)` 被切分。
3. **编译后视觉 QA 修复的真实问题**（体现核验闭环价值）：
   - 首次编译出现 12 页（第 3 页右侧三张卡片溢出 1 页）→ 调整图高与卡片间距，严格回归 **11 页**；
   - 首页底部“一句话核心”略微裁边 → 收紧垂直间距留出呼吸感；
   - 顶部深色标题带与双色装饰线之间有默认段落白缝 → 用 `stack(dir: ttb, spacing: 0pt, ...)` 消除白缝；
   - 底部进度条继承右对齐导致反向填充 → 在 `progress-track` 内显式包裹 `align(left)`；
   - 数学模式内 `$S_H^U / S_L^U / S_I^U$` 被 Typst 解析为竖排分数 → 改为逗号分隔 `$S_H^U, S_L^U, S_I^U$`。

## 3. 目录文件

- [UPAIR_10min_Talk.typ](UPAIR_10min_Talk.typ)：完整的 11 页 16:9 Typst 源码（可作为架构、助手函数、版式密度与配色组织的直接参考）。
- [speaker_notes.md](speaker_notes.md)：带逐页时间戳的 10 分钟中文口语化逐字参考讲稿。
