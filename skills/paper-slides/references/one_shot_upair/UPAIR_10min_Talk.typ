// UPAIR (AAAI 2027) — 10分钟中文学术报告
// Distinct "Midnight Indigo & Burnt Terracotta" Architectural 16:9 Slide Deck (11 slides)
// Visual grammar intentionally distinct from RoleMerge (USTC Blue / rounded cards)
// and REFLEX (Ivory / Emerald-Teal / left vertical rail).

#let c-bg           = rgb("#F6F5FA") // 柔和雾紫灰底色
#let c-surface      = rgb("#FFFFFF")
#let c-indigo-dark  = rgb("#1E1B4B") // 主深色：午夜靛蓝
#let c-indigo-mid   = rgb("#312E81")
#let c-indigo       = rgb("#4338CA") // 主强调色：皇家靛蓝（呼应论文动量曲线）
#let c-indigo-soft  = rgb("#EEF2FF")
#let c-indigo-bdr   = rgb("#C7D2FE")
#let c-indigo-light = rgb("#A5B4FC")

#let c-terra        = rgb("#C2410C") // 次强调色：赤陶橙红（呼应论文熵曲线）
#let c-terra-bright = rgb("#F97316")
#let c-terra-soft   = rgb("#FFF7ED")
#let c-terra-bdr    = rgb("#FED7AA")

#let c-sage         = rgb("#15803D") // 正向/就绪态：松针绿
#let c-sage-soft    = rgb("#F0FDF4")
#let c-sage-bdr     = rgb("#BBF7D0")

#let c-rose         = rgb("#B91C1C") // 警示/停滞态：朱砂红
#let c-rose-soft    = rgb("#FEF2F2")
#let c-rose-bdr     = rgb("#FECACA")

#let c-ink          = rgb("#111827")
#let c-body         = rgb("#374151")
#let c-muted        = rgb("#6B7280")
#let c-line         = rgb("#E2E0EC")
#let c-tint         = rgb("#EDEBF5")

#let total-slides = 11

#set page(
  width: 25.4cm,
  height: 14.2875cm,
  margin: 0pt,
  fill: c-bg,
)

#set text(
  font: ("Segoe UI", "Noto Sans SC", "Microsoft YaHei"),
  size: 9.8pt,
  fill: c-body,
  lang: "zh",
)

#set par(leading: 0.62em)
#set list(spacing: 0.42em)
#set enum(spacing: 0.42em)

// ── Distinct Architectural Helpers ──────────────────────────────────────────

// Rectangular architectural badge (distinct from rounded pills)
#let badge(label, bg: c-indigo-soft, fg: c-indigo, bdr: c-indigo-bdr) = {
  box(
    fill: bg,
    stroke: 0.7pt + bdr,
    radius: 2pt,
    inset: (x: 6pt, y: 2pt),
    text(size: 7.4pt, weight: "bold", fill: fg, tracking: 0.5pt, label),
  )
}

// Header-strip architectural card (distinct from plain rounded cards & left-bar panels)
#let strip-card(title, body, accent: c-indigo, head-bg: c-indigo-soft, bdr: c-line, inset: 8pt, width: 100%) = {
  block(
    width: width,
    fill: c-surface,
    stroke: 0.75pt + bdr,
    radius: 4pt,
    clip: true,
    breakable: false,
    [
      #block(
        width: 100%,
        fill: head-bg,
        stroke: (bottom: 0.75pt + bdr),
        inset: (x: inset, y: 4.8pt),
      )[
        #text(size: 9.6pt, weight: "bold", fill: accent)[#title]
      ]
      #block(width: 100%, inset: inset)[#body]
    ]
  )
}

// Clean flat architectural card
#let flat-card(body, fill: c-surface, bdr: c-line, inset: 8pt, width: 100%) = {
  block(
    width: width,
    fill: fill,
    stroke: 0.75pt + bdr,
    radius: 4pt,
    inset: inset,
    breakable: false,
    body,
  )
}

// KPI callout block with crisp bottom accent bar
#let kpi-box(value, label, sub: none, accent: c-indigo, bg: c-surface, bdr: c-line) = {
  block(
    width: 100%,
    fill: bg,
    stroke: (top: 0.65pt + bdr, left: 0.65pt + bdr, right: 0.65pt + bdr, bottom: 2.6pt + accent),
    radius: (top: 4pt),
    inset: (x: 9pt, y: 7pt),
    breakable: false,
    [
      #text(size: 18pt, weight: "bold", fill: accent)[#value]
      #v(1pt)
      #text(size: 9.1pt, weight: "semibold", fill: c-ink)[#label]
      #if sub != none [
        #v(1pt)
        #text(size: 7.9pt, fill: c-muted)[#sub]
      ]
    ]
  )
}

// Smooth linear progress bar for footer
#let progress-track(num) = {
  let ratio = (num / total-slides) * 100%
  box(width: 3.6cm, height: 3.2pt, fill: c-line, radius: 1.6pt, clip: true)[
    #align(left)[#rect(width: ratio, height: 100%, fill: c-terra-bright)]
  ]
}

// Content slide frame: Full-width Deep Indigo Header Band + flush dual-tone accent line + progress-track footer
#let upair-slide(num, sec-label, title, subtitle: none, body) = {
  page(fill: c-bg, margin: 0pt)[
    #stack(dir: ttb, spacing: 0pt,
      // Top deep indigo architectural header band
      block(width: 100%, height: 1.56cm, fill: c-indigo-dark, inset: (left: 1.1cm, right: 1.1cm, top: 0.24cm, bottom: 0.2cm))[
        #grid(
          columns: (1fr, auto),
          align: (left + horizon, right + horizon),
          [
            #text(size: 7.6pt, weight: "bold", fill: c-terra-bright, tracking: 0.8pt)[#sec-label]
            #v(1.5pt)
            #text(size: 15.2pt, weight: "bold", fill: white)[#title]
          ],
          [
            #image("assets/USTC_white.svg", height: 0.82cm)
          ]
        )
      ],
      // Flush dual-tone accent bar directly under header
      grid(
        columns: (28%, 72%),
        rect(width: 100%, height: 2.4pt, fill: c-terra-bright),
        rect(width: 100%, height: 2.4pt, fill: c-indigo),
      )
    )

    // Main content area
    #pad(left: 1.1cm, right: 1.1cm, top: 0.28cm, bottom: 0.62cm)[
      #if subtitle != none [
        #text(size: 8.8pt, fill: c-muted)[#subtitle]
        #v(5.5pt)
      ]
      #body
    ]

    // Architectural footer with continuous progress track
    #place(bottom + left, pad(left: 1.1cm, right: 1.1cm, bottom: 0.22cm)[
      #line(length: 100%, stroke: 0.5pt + c-line)
      #v(3pt)
      #grid(
        columns: (1fr, auto, auto),
        gutter: 10pt,
        align: (left + horizon, right + horizon, right + horizon),
        text(size: 7.7pt, fill: c-muted)[UPAIR · AAAI 2027 · Diagnosing Reasoning States via Uncertainty–Progress Alignment],
        progress-track(num),
        text(size: 7.8pt, weight: "bold", fill: c-indigo-dark)[#if num < 10 [0#num] else [#num] / #total-slides],
      )
    ])
  ]
}

// ============================================================================
// SLIDE 1: 封面页（非对称分栏建筑感排版）
// ============================================================================
#page(fill: c-bg, margin: 0pt)[
  #grid(
    columns: (62%, 38%),
    // Left light editorial canvas
    block(width: 100%, height: 100%, fill: c-bg, inset: (left: 1.3cm, right: 0.95cm, top: 0.85cm, bottom: 0.75cm))[
      #stack(dir: ltr, spacing: 6pt,
        badge("AAAI 2027", bg: c-indigo-dark, fg: white, bdr: c-indigo-dark),
        badge("arXiv:2607.17188", bg: c-indigo-soft, fg: c-indigo, bdr: c-indigo-bdr),
        badge("免训练在线推理控制", bg: c-terra-soft, fg: c-terra, bdr: c-terra-bdr),
      )

      #v(12pt)
      #text(size: 25.5pt, weight: "bold", fill: c-indigo-dark)[UPAIR:]
      #v(2pt)
      #text(size: 17.5pt, weight: "bold", fill: c-ink)[
        Diagnosing Reasoning States via Uncertainty–Progress Alignment for Selective Intervention
      ]
      #v(6pt)
      #text(size: 10.8pt, weight: "medium", fill: c-terra)[
        基于“不确定性–进展对齐”的推理状态在线诊断与选择性干预
      ]

      #v(11pt)
      #grid(
        columns: (3.2cm, 1fr),
        rect(width: 100%, height: 2.2pt, fill: c-terra-bright),
        rect(width: 100%, height: 0.7pt, fill: c-line),
      )
      #v(10pt)

      #text(size: 10.2pt, weight: "semibold", fill: c-ink)[
        Cheng Yan#super[1], Zhijun Fan#super[1], Guangyang Ye#super[1], Fan Xu#super[1], Xiang Xia#super[1], Yawei Wang#super[2], Wuyang Zhang#super[1\*]
      ]
      #v(3pt)
      #text(size: 8.8pt, fill: c-muted)[
        #super[1]中国科学技术大学 (USTC) · #super[2]AWS Agentic AI · 2026 年 12 月 3 日
      ]

      #v(12pt)
      #block(
        width: 100%,
        fill: c-surface,
        stroke: (left: 3pt + c-indigo, top: 0.65pt + c-line, right: 0.65pt + c-line, bottom: 0.65pt + c-line),
        radius: (right: 4pt),
        inset: 8.5pt,
      )[
        #text(size: 9pt, fill: c-body)[
          *一句话核心：*过度思考与思考不足本质上都是*推理状态–动作失配*。*UPAIR* 联合对齐代理答案不确定性与隐空间推理动量，*免训练*识别健康、停滞与就绪三态，实现精准继续、策略切换与验证早停。
        ]
      ]
    ],
    // Right deep indigo architectural sidebar
    block(width: 100%, height: 100%, fill: c-indigo-dark, inset: (x: 0.85cm, y: 0.95cm))[
      #align(right)[
        #image("assets/USTC_white.svg", height: 1.25cm)
      ]
      #v(16pt)
      #text(size: 8.2pt, weight: "bold", fill: c-terra-bright, tracking: 0.8pt)[CORE PRINCIPLE]
      #v(3pt)
      #text(size: 13pt, weight: "bold", fill: white)[三态对齐诊断框架]
      #v(10pt)

      // Three state preview cards
      #block(width: 100%, fill: c-indigo-mid, stroke: 0.75pt + rgb("#4F46E5"), radius: 4pt, inset: 8pt)[
        #text(size: 9.2pt, weight: "bold", fill: c-indigo-light)[Pattern I · Healthy 健康探索]
        #v(2pt)
        #text(size: 8.2pt, fill: rgb("#E0E7FF"))[高不确定性 + 活跃动量 $arrow.r$ *原生继续*]
      ]
      #v(7pt)
      #block(width: 100%, fill: rgb("#3B1D2A"), stroke: 0.75pt + rgb("#C2410C"), radius: 4pt, inset: 8pt)[
        #text(size: 9.2pt, weight: "bold", fill: rgb("#FDBA74"))[Pattern II · Stagnant 推理停滞]
        #v(2pt)
        #text(size: 8.2pt, fill: rgb("#FFEDD5"))[高不确定性 + 动量耗散 $arrow.r$ *策略切换*]
      ]
      #v(7pt)
      #block(width: 100%, fill: rgb("#14332A"), stroke: 0.75pt + rgb("#16A34A"), radius: 4pt, inset: 8pt)[
        #text(size: 9.2pt, weight: "bold", fill: rgb("#86EFAC"))[Pattern III · Ready 推理就绪]
        #v(2pt)
        #text(size: 8.2pt, fill: rgb("#DCFCE7"))[低不确定性 + 动量耗散 $arrow.r$ *验证早停*]
      ]

      #v(1fr)
      #line(length: 100%, stroke: 0.6pt + rgb("#3730A3"))
      #v(7pt)
      #grid(
        columns: (1fr, 1fr),
        [
          #text(size: 13pt, weight: "bold", fill: c-terra-bright)[+16.67pp]
          #v(1pt)
          #text(size: 7.6pt, fill: rgb("#C7D2FE"))[最高准确率提升]
        ],
        [
          #text(size: 13pt, weight: "bold", fill: rgb("#86EFAC"))[< 1%]
          #v(1pt)
          #text(size: 7.6pt, fill: rgb("#C7D2FE"))[在线诊断时间开销]
        ]
      )
    ]
  )
]

// ============================================================================
// SLIDE 2: 研究背景与问题定义
// ============================================================================
#upair-slide(2, "01 · 研究背景与问题定义", "测试时扩展的双面刃：推理状态–动作失配",
  subtitle: "大推理模型（LRM）通过延长思维链提升能力，但盲目延展同样会加剧过度思考与思考不足")[

  #grid(
    columns: (1.06fr, 0.94fr),
    gutter: 11pt,
    [
      #strip-card("1. 统一视角：推理状态–动作失配（State–Action Mismatch）", accent: c-indigo, head-bg: c-indigo-soft, bdr: c-indigo-bdr)[
        #set text(size: 9.2pt)
        虽然表象相反，两类典型缺陷本质上都是*执行动作与当前前缀状态不匹配*：
        #v(4pt)
        #grid(
          columns: (1fr, 1fr),
          gutter: 7pt,
          flat-card(fill: c-rose-soft, bdr: c-rose-bdr, inset: 7pt)[
            #text(size: 9.4pt, weight: "bold", fill: c-rose)[过度思考 (Overthinking)]
            #v(2pt)
            #text(size: 8.4pt)[答案已收敛或陷入无效循环，却仍继续生成大量冗余 Token，浪费算力甚至改错。]
          ],
          flat-card(fill: c-terra-soft, bdr: c-terra-bdr, inset: 7pt)[
            #text(size: 9.4pt, weight: "bold", fill: c-terra)[思考不足 (Underthinking)]
            #v(2pt)
            #text(size: 8.4pt)[探索尚未充分就过早放弃有效路径，或陷入错误分支后缺乏及时纠偏。]
          ]
        )
      ]
      #v(8pt)
      #strip-card("2. 在线推理控制的形式化定义", accent: c-indigo-dark, head-bg: c-tint, bdr: c-line)[
        #set text(size: 9.1pt)
        给定推理前缀 $C_t = (x, s_1, dots, s_t)$，在线追踪两类互补历史信号：代理熵不确定性 $U_(1:t)$ 与几何进展 $Phi_(1:t)$：
        #align(center)[
          $ a_t = pi(S_t) in cal(A) = {a_"continue", a_"switch", a_"stop"}, quad S_t = D(U_(1:t), Phi_(1:t)) $
        ]
        #text(size: 8.4pt, fill: c-muted)[目标：在不更新模型参数 $theta$ 的前提下，动态优化准确率与 Token 开销前沿。]
      ]
    ],
    [
      #strip-card("3. 现有监控与控制范式的核心瓶颈", accent: c-terra, head-bg: c-terra-soft, bdr: c-terra-bdr)[
        #set text(size: 9.1pt)
        - *仅看置信度 / 熵（DEER, CUSUM, Think or Not）：*\
          低熵既可能是*正确收敛*，也可能是*盲目自信的错误*；无法区分仍在推进的高熵探索与停滞死循环。
        #v(3pt)
        - *仅看隐状态轨迹（Tracing the Traces）：*\
          隐状态变化趋缓既可能意味着*推理完成*，也可能意味着*卡死停滞*，缺乏答案就绪度证据。
        #v(3pt)
        - *有监督激活转向（DynaSteer, SEAL）：*\
          需依赖*带结果标签的回放数据*离线训练探针与转向向量，难以跨模型免训练迁移。
        #v(3pt)
        - *无诊断周期调控（CyclicReflex）：*\
          对所有样本一刀切调制反思词概率，容易*误伤原本正确的推理链*。
      ]
      #v(7pt)
      #flat-card(fill: c-indigo-dark, bdr: c-indigo-dark, inset: 8.5pt)[
        #text(size: 9.3pt, weight: "bold", fill: c-terra-bright)[核心研究问题：]
        #text(size: 9.2pt, fill: white)[
          能否以*免训练、模型无关*的方式，仅凭在线前缀信号精准区分“继续 / 切换 / 停止”？
        ]
      ]
    ]
  )
]

// ============================================================================
// SLIDE 3: 实证发现 — 不确定性与进展的时序对齐
// ============================================================================
#upair-slide(3, "02 · 实证发现", "直觉与实证：不确定性与隐空间进展的时序对齐",
  subtitle: "灵感源自人类解题：如果在得出确信答案之前思考就已停滞，推理过程大概率已经卡死（QwQ-32B @ MATH-500）")[

  #grid(
    columns: (1.28fr, 0.72fr),
    gutter: 11pt,
    [
      #flat-card(fill: c-surface, bdr: c-line, inset: 5pt)[
        #align(center)[
          #image("assets/intro1.png", height: 9.15cm)
        ]
      ]
    ],
    [
      #strip-card("(a) 健康探索 vs. 冗余思考", accent: c-indigo, head-bg: c-indigo-soft, bdr: c-indigo-bdr, inset: 6.5pt)[
        #set text(size: 8.6pt)
        #set list(spacing: 0.32em)
        - *活跃探索期*（Step 8–14）：熵虽高，但思考强度持续爬升 $arrow.r$ *不应打断*！
        - *冗余思考期*（Step 22+）：熵已骤降至低阈值，强度亦趋平 $arrow.r$ *可安全早停*。
      ]
      #v(5.5pt)
      #strip-card("(b) 推理停滞（被动卡死）", accent: c-rose, head-bg: c-rose-soft, bdr: c-rose-bdr, inset: 6.5pt)[
        #set text(size: 8.6pt)
        #set list(spacing: 0.32em)
        - *错位信号*（Step 10–18）：答案不确定性仍居高不下，但思考强度曲线已*提前趋平停滞*！
        - 进展在不确定性消解之前耗散 $arrow.r$ *强烈预示自然生成出错*。
      ]
      #v(5.5pt)
      #flat-card(fill: c-indigo-dark, bdr: c-indigo-dark, inset: 7pt)[
        #text(size: 8.2pt, weight: "bold", fill: c-terra-bright)[跨 3 模型 × 5 基准统一实证规律]
        #v(3pt)
        #grid(
          columns: (1fr, 1fr),
          gutter: 6pt,
          [
            #text(size: 14.5pt, weight: "bold", fill: white)[64.3%]
            #v(0.5pt)
            #text(size: 7.6pt, fill: c-indigo-light)[自然错误样本覆盖率]
          ],
          [
            #text(size: 14.5pt, weight: "bold", fill: rgb("#86EFAC"))[5.4%]
            #v(0.5pt)
            #text(size: 7.6pt, fill: c-indigo-light)[正确样本误报率]
          ]
        )
        #v(2.5pt)
        #text(size: 7.9pt, fill: rgb("#E0E7FF"))[被判定为停滞的轨迹中，*80.3%* 最终自然出错！]
      ]
    ]
  )
]

// ============================================================================
// SLIDE 4: 核心定义 — 两大在线观测信号
// ============================================================================
#upair-slide(4, "03 · 核心信号定义", "双通道在线观测：几何推理进展与代理前瞻熵",
  subtitle: "分别刻画“隐空间语义是否仍在演化”与“候选答案分布是否已经收敛”")[

  #grid(
    columns: (1fr, 1fr),
    gutter: 11pt,
    [
      #strip-card("通道 A：几何推理进展 Φₜ（分析末尾 25% Transformer 层）", accent: c-indigo, head-bg: c-indigo-soft, bdr: c-indigo-bdr, inset: 8pt)[
        #set text(size: 9pt)
        *1. 全局思考强度（Global Thinking Intensity）*：步内语义流形路径曲折度
        $ I_t = frac(sum_(l = L-m+1)^(L-1) delta(h_t^l, h_t^(l+1)), delta(h_t^(L-m+1), h_t^L)) $
        #text(size: 8.3pt, fill: c-muted)[其中 $h_t^l$ 为第 $l$ 层序列均值表征，$delta(dot, dot) = arccos("cos")$ 为角度距离。]
        #v(4pt)
        *2. 局部语义增益（Local Semantic Gain）*：跨步语义质心速度
        $ G_t = delta(z_t, z_(t-1)), quad z_t = frac(1, m) sum_(l = L-m+1)^L h_t^l $
        #v(4pt)
        *3. 净推理动量（Net Reasoning Momentum）*：
        #flat-card(fill: c-indigo-soft, bdr: c-indigo-bdr, inset: 5.5pt)[
          #align(center)[
            $ Phi_t = underbrace(G_t, "语义速度") + lambda dot underbrace(|I_t - 2 I_(t-1) + I_(t-2)|, "思考强度二阶波动") $
          ]
        ]
        #v(3pt)
        #text(size: 8.4pt, fill: c-body)[
          *收敛动力学：*进入不动点或停滞时 $h_t^l approx h_(t-1)^l$，导致 $G_t arrow.r 0$ 且 $Delta^2 I_t arrow.r 0$，从而驱动 $Phi_t arrow.r 0$（窗内连续 $Phi_tau < epsilon$ 判定为*进展耗散* $S_D^Phi$）。
        ]
      ]
    ],
    [
      #strip-card([通道 B：代理前瞻熵 $U_t$（解耦轻量代理模型 $M_phi$）], accent: c-terra, head-bg: c-terra-soft, bdr: c-terra-bdr, inset: 8pt)[
        #set text(size: 9pt)
        *1. 代理前瞻熵（Proxy-based Lookahead Entropy）*：
        $ U_t = - frac(1, |cal(Y)_t|) sum_(y in cal(Y)_t) P_phi (y | C_t) log_2 P_phi (y | C_t) $
        #text(size: 8.3pt, fill: c-muted)[
          采用轻量模型 $M_phi$（默认 1.5B，$|phi| << |theta|$）基于当前前缀 $C_t$ 评估候选答案分布，兼顾低开销并避免目标模型自评的*自我强化偏差*。
        ]
        #v(4pt)
        *2. 双锚点边界条件*：
        - 理论上界（均匀分布）：$U_max = (log_2 |cal(Y)_t|) \/ |cal(Y)_t|$
        - 初始先验（前 $k <= 5$ 步均值）：$U_"init" = frac(1, k) sum_(t=1)^k U_t$
        #v(4pt)
        *3. 滑动窗口（$w = 2$）持久不确定性状态*：
        #flat-card(fill: c-terra-soft, bdr: c-terra-bdr, inset: 6pt)[
          $ cases(
            S_L^U (t) <==> forall tau in [t - w + 1, t]\, quad U_tau < alpha U_max quad ("持续低不确定性"),
            S_H^U (t) <==> forall tau in [t - w + 1, t]\, quad U_tau > U_"init" quad ("持续高不确定性")
          ) $
        ]
        #v(3pt)
        #text(size: 8.4pt, fill: c-body)[
          *物理意义：*$S_H^U$ 表示概率质量仍分散于多候选答案；$S_L^U$ 表示分布已坍缩至主导候选答案。
        ]
      ]
    ]
  )
]

// ============================================================================
// SLIDE 5: 核心假说 — 不确定性-进展对齐与三态诊断矩阵
// ============================================================================
#upair-slide(5, "03 · 核心假说", "不确定性–进展对齐假说与三态诊断矩阵",
  subtitle: "单一信号存在天然歧义，唯有两者的“相对跃迁时序”能唯一确定下一步应执行的推理动作")[

  #flat-card(fill: c-surface, bdr: c-line, inset: 8pt)[
    #text(size: 9.8pt, weight: "bold", fill: c-indigo-dark)[联合状态诊断表：$S_t = D(U_(1:t), Phi_(1:t))$ 与动作映射 $a_t = pi(S_t)$]
    #v(5pt)
    #set text(size: 9pt)
    #table(
      columns: (1.25fr, 1.05fr, 1.05fr, 1.55fr, 1.2fr),
      inset: (x: 6pt, y: 6pt),
      align: (left + horizon, center + horizon, center + horizon, left + horizon, center + horizon),
      stroke: (x: 0.5pt + c-line, y: 0.6pt + c-line),
      fill: (_, row) => if row == 0 { c-indigo-dark } else if row == 1 { c-indigo-soft } else if row == 2 { c-rose-soft } else if row == 3 { c-sage-soft } else { c-bg },
      text(fill: white, weight: "bold")[诊断模式 / 状态],
      text(fill: white, weight: "bold")[代理熵状态 $U_t$],
      text(fill: white, weight: "bold")[几何动量 $Phi_t$],
      text(fill: white, weight: "bold")[推理动力学含义],
      text(fill: white, weight: "bold")[目标干预动作 $a_t$],

      [*Pattern I · 同步对齐*\ #text(fill: c-indigo, weight: "bold")[$S_"Healthy"$（健康探索）]],
      [持续高不确定性\ $S_H^U (t)$],
      [进展活跃\ $S_A^Phi (t)$],
      [答案尚未定型，但隐空间轨迹仍在积极探索推进，无阻塞迹象。],
      badge("原生继续 a_continue", bg: c-indigo-soft, fg: c-indigo, bdr: c-indigo-bdr),

      [*Pattern II · 时序错位*\ #text(fill: c-rose, weight: "bold")[$S_"Stagnant"$（推理停滞）]],
      [持续高不确定性\ $S_H^U (t)$],
      [进展耗散\ $S_D^Phi (t)$],
      [答案分布仍高度分散，但隐状态已停止演化——陷入无效循环或死胡同！],
      badge("策略切换 a_switch", bg: c-rose-soft, fg: c-rose, bdr: c-rose-bdr),

      [*Pattern III · 推理就绪*\ #text(fill: c-sage, weight: "bold")[$S_"Ready"$（收敛就绪）]],
      [持续低不确定性\ $S_L^U (t)$],
      [进展耗散\ $S_D^Phi (t)$],
      [答案不确定性已消解且隐空间轨迹稳定，满足早停候选条件。],
      badge("验证早停 a_stop", bg: c-sage-soft, fg: c-sage, bdr: c-sage-bdr),

      [#text(fill: c-muted)[未显式干预态]],
      [#text(fill: c-muted)[$S_L^U (t)$]],
      [#text(fill: c-muted)[$S_A^Phi (t)$]],
      [#text(fill: c-muted)[低熵但轨迹仍在变化，不提供明确动作信号，默认保持原生生成。]],
      [#text(fill: c-muted)[默认 $a_"continue"$]],
    )
  ]

  #v(7pt)
  #grid(
    columns: (1fr, 1fr),
    gutter: 10pt,
    flat-card(fill: c-terra-soft, bdr: c-terra-bdr, inset: 7.5pt)[
      #text(size: 9.2pt, weight: "bold", fill: c-terra)[为什么仅看高熵（$S_H^U$）不行？]
      #v(2pt)
      #text(size: 8.6pt)[无法区分 *Pattern I（健康探索）* 与 *Pattern II（推理停滞）*——过早干预会打断正在走向正解的深度推理！]
    ],
    flat-card(fill: c-indigo-soft, bdr: c-indigo-bdr, inset: 7.5pt)[
      #text(size: 9.2pt, weight: "bold", fill: c-indigo)[为什么仅看低动量（$S_D^Phi$）不行？]
      #v(2pt)
      #text(size: 8.6pt)[无法区分 *Pattern II（卡死停滞）* 与 *Pattern III（收敛就绪）*——把卡死当成完成早停，将直接导致错误输出！]
    ]
  )
]

// ============================================================================
// SLIDE 6: 方法总览 — UPAIR 三阶段框架与选择性干预
// ============================================================================
#upair-slide(6, "04 · 方法总览", "UPAIR：事件触发联合诊断与可扩展选择性干预",
  subtitle: "全程免训练、模型无关：轻量熵监控常驻，仅在状态跃迁时按需触发几何计算")[

  #flat-card(fill: c-surface, bdr: c-line, inset: 4.5pt)[
    #align(center)[
      #image("assets/framework_final.png", height: 6.15cm)
    ]
  ]
  #v(5.5pt)
  #grid(
    columns: (1fr, 1fr, 1.25fr),
    gutter: 8pt,
    strip-card("Step 1 · 轻量实时熵监控", accent: c-indigo, head-bg: c-indigo-soft, bdr: c-indigo-bdr, inset: 6.5pt)[
      #text(size: 8.4pt)[
        按 `\n\n` 切分推理步，由 1.5B 代理模型维护三态有限状态机（$S_H^U, S_L^U, S_I^U$）；仅检测到持续高/低不确定性时*事件触发*诊断。
      ]
    ],
    strip-card("Step 2 · 几何进展联合诊断", accent: c-terra, head-bg: c-terra-soft, bdr: c-terra-bdr, inset: 6.5pt)[
      #text(size: 8.4pt)[
        按需提取末尾 25% 隐藏层表征计算 $I_t, G_t, Phi_t$，与当前熵状态对齐，精准判定 $S_"Healthy", S_"Stagnant", S_"Ready"$。
      ]
    ],
    strip-card("Step 3 · 状态条件干预策略 π(Sₜ)", accent: c-sage, head-bg: c-sage-soft, bdr: c-sage-bdr, inset: 6.5pt)[
      #text(size: 8.3pt)[
        - *$a_"switch"$（$S_"Stagnant"$）*：支持中性自检提示或*反思词 Logits 调制*（仅作用于停滞样本的检测步之后）。
        - *$a_"stop"$（$S_"Ready" and E_t and V_t$）*：需同时满足含 `</think>`（$E_t$）且连续 $w$ 步代理 Top-1 答案一致（$V_t$）。
      ]
    ],
  )
]

// ============================================================================
// SLIDE 7: 主要实验结果
// ============================================================================
#upair-slide(7, "05 · 主要实验结果", "3 大模型 × 5 跨领域基准：全面拓展精度–效率帕累托前沿",
  subtitle: "覆盖数学（MATH-500, AIME24/25）、科学（GPQA-Diamond）与代码（LiveCodeBench-v5），3 次独立运行平均")[

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 9pt,
    kpi-box("15 / 15", "全部设置准确率第一", sub: "12 / 15 设置 Pareto 支配最强基线 Oracle", accent: c-indigo, bg: c-surface, bdr: c-indigo-bdr),
    kpi-box("+16.67pp", "最高端到端精度跃升", sub: "QwQ-32B @ AIME25（50.0% → 66.7%）", accent: c-terra, bg: c-surface, bdr: c-terra-bdr),
    kpi-box("-29.64%", "最高相对 Token 削减", sub: "Qwen3-8B @ MATH-500 较 Oracle 省 33.4%", accent: c-sage, bg: c-surface, bdr: c-sage-bdr),
  )

  #v(6pt)
  #flat-card(fill: c-surface, bdr: c-line, inset: 6.5pt)[
    #text(size: 9pt, weight: "bold", fill: c-indigo-dark)[代表性端到端对比（Table 1 精炼汇总：准确率 % ↑ / 平均生成 Token 数 ↓）]
    #v(3pt)
    #set text(size: 8pt)
    #table(
      columns: (1.32fr, 1.05fr, 1.0fr, 1.02fr, 1.02fr, 1.0fr, 1.02fr),
      inset: (x: 4pt, y: 2.5pt),
      align: (left, left, center, center, center, center, center),
      stroke: (x: none, y: 0.45pt + c-line),
      fill: (_, row) => if row == 0 { c-indigo-dark } else if row in (3, 6, 9) { c-indigo-soft } else { white },
      text(fill: white, weight: "bold")[模型],
      text(fill: white, weight: "bold")[方法],
      text(fill: white, weight: "bold")[MATH-500],
      text(fill: white, weight: "bold")[AIME24],
      text(fill: white, weight: "bold")[AIME25],
      text(fill: white, weight: "bold")[GPQA-D],
      text(fill: white, weight: "bold")[LCB-v5],

      [Qwen3-8B], [Vanilla], [93.8 / 4.46k], [72.2 / 11.99k], [52.2 / 12.90k], [48.5 / 8.30k], [41.9 / 12.35k],
      [], [Oracle (最强基线)], [94.6 / 4.71k], [76.7 / 13.86k], [56.7 / 14.50k], [52.0 / 9.57k], [41.9 / 12.35k],
      [], [*UPAIR (Ours)*], [*95.0 / 3.14k*], [*77.8 / 9.60k*], [*60.0 / 11.57k*], [*53.0 / 7.35k*], [*43.1 / 11.32k*],

      [R1-Distill-14B], [Vanilla], [89.9 / 3.62k], [62.2 / 11.08k], [50.0 / 12.08k], [49.5 / 5.85k], [38.9 / 12.85k],
      [], [Oracle (最强基线)], [91.2 / 6.43k], [64.4 / 9.42k], [53.3 / 14.48k], [51.7 / 9.21k], [38.9 / 12.85k],
      [], [*UPAIR (Ours)*], [*92.3 / 2.56k*], [*66.7 / 9.84k*], [*56.7 / 10.58k*], [*53.2 / 5.17k*], [*40.7 / 11.74k*],

      [QwQ-32B], [Vanilla], [93.4 / 4.52k], [63.3 / 10.97k], [50.0 / 12.51k], [60.7 / 7.35k], [54.5 / 11.65k],
      [], [Oracle (最强基线)], [95.1 / 7.33k], [66.7 / 10.14k], [56.7 / 15.35k], [62.3 / 6.33k], [54.5 / 11.65k],
      [], [*UPAIR (Ours)*], [*95.6 / 3.49k*], [*70.0 / 10.66k*], [*66.7 / 11.43k*], [*65.7 / 6.55k*], [*56.3 / 10.86k*],
    )
    #v(3pt)
    #text(size: 8.1pt, fill: c-muted)[
      • 相比*有监督联合基线 DynaSteer*（Qwen3-8B 四任务）：UPAIR 精度高 *+0.40–3.33pp* 且 Token 骤降 *20.2%–33.4%*。\
      • 相比*无诊断调控 CyclicReflex*：15/15 精度全面领先（QwQ-32B AIME25 从 *40.0% 跃升至 66.7%*）。
    ]
  ]
]

// ============================================================================
// SLIDE 8: 机制解析 — 为什么 UPAIR 有效？
// ============================================================================
#upair-slide(8, "06 · 机制解析", "为什么 UPAIR 有效？精准筛错与可解释的动量恢复",
  subtitle: "联合对齐消除单信号歧义，并在相同干预算子下实现“只修错题、不伤对题”")[

  #grid(
    columns: (0.92fr, 1.08fr),
    gutter: 10pt,
    [
      #flat-card(fill: c-surface, bdr: c-line, inset: 5.5pt)[
        #align(center)[
          #image("assets/fig3a_diagnosis.png", height: 5.45cm)
        ]
        #v(3pt)
        #text(size: 8.2pt, fill: c-body)[
          *图 3(a) 跨基准停滞检出纯度与覆盖率：*\
          被判定停滞的样本中 *57.7%–94.7%* 为自然错误；覆盖 *46.0%–83.7%* 的全部错误，仅触及 *2.3%–8.8%* 正确样本。
        ]
      ]
      #v(6pt)
      #flat-card(fill: c-indigo-soft, bdr: c-indigo-bdr, inset: 6.5pt)[
        #text(size: 8.4pt, fill: c-ink)[
          *单信号消融对比（R1-14B @ AIME25）：*\
          仅用熵 $text("UPAIR")_"entropy"$ 检出错误纯度 *73.3%*，仅用动量 $text("UPAIR")_"momentum"$ 为 *75.0%*；*联合对齐跃升至 91.7%*（正确误报降至 8.3%）。
        ]
      ]
    ],
    [
      #flat-card(fill: c-surface, bdr: c-line, inset: 5.5pt)[
        #align(center)[
          #image("assets/fig3b_dynamics.png", height: 5.45cm)
        ]
        #v(3pt)
        #text(size: 8.2pt, fill: c-body)[
          *图 3(b) 纠错动力学（Qwen3-8B GPQA 样本 57）：*\
          停滞触发 $a_"switch"$ 后，*动量迅速回升*并在熵降后平滑收敛，最终由 $a_"stop"$ 完整截断；原生轨迹动量持续低迷无法自救。
        ]
      ]
      #v(6pt)
      #flat-card(fill: c-terra-soft, bdr: c-terra-bdr, inset: 6.5pt)[
        #text(size: 8.4pt, fill: c-ink)[
          *同算子状态迁移对比（QwQ-32B @ AIME25，30 题，Vanilla 对 15 题）：*\
          • *CyclicReflex*（盲目调制）：2 次 W$arrow.r$C，但造成 *5 次 C$arrow.r$W*（总对 12/30 = 40.0%）。\
          • *UPAIR*（诊断后触发）：*5 次 W$arrow.r$C，0 次 C$arrow.r$W*（总对 20/30 = *66.7%*）！
        ]
      ]
    ]
  )
]

// ============================================================================
// SLIDE 9: 鲁棒性与代理模型缩放分析
// ============================================================================
#upair-slide(9, "07 · 鲁棒性分析", "超参数高度稳健，且 1.5B 轻量代理反而优于大模型",
  subtitle: "验证阈值系数 α, ε 的宽广稳定区间，并揭示代理模型规模与前缀诊断选择性的内在关系")[

  #grid(
    columns: (0.95fr, 1.05fr),
    gutter: 11pt,
    [
      #flat-card(fill: c-surface, bdr: c-line, inset: 6.5pt)[
        #align(center)[
          #image("assets/fig3c_sensitivity.png", height: 6.8cm)
        ]
        #v(4pt)
        #text(size: 8.3pt, fill: c-muted)[
          *图 3(c) QwQ-32B @ MATH-500 敏感性扫描（$[0.01, 0.10]$）：*\
          • 扫描 $alpha$：精度变化仅 *$-1.34$ 至 $0.00$ pp*，Token 波动 *$-2.5\%$ 至 $+5.5\%$*（因早停还需动量耗散独立确认）。\
          • 扫描 $epsilon$：精度变化仅 *$-1.40$ 至 $0.00$ pp*，动量自然趋零使有效工作区间天然收敛。
        ]
      ]
    ],
    [
      #strip-card("代理模型规模缩放实验（跨全模型 × 全基准固定其余配置）", accent: c-indigo, head-bg: c-indigo-soft, bdr: c-indigo-bdr, inset: 8pt)[
        #set text(size: 8.9pt)
        #table(
          columns: (1.25fr, 1.05fr, 1.05fr, 1.0fr),
          inset: (x: 5pt, y: 5pt),
          align: (left, center, center, center),
          stroke: (x: none, y: 0.5pt + c-line),
          fill: (_, row) => if row == 0 { c-indigo-dark } else if row == 1 { c-sage-soft } else { white },
          text(fill: white, weight: "bold")[代理模型 $M_phi$],
          text(fill: white, weight: "bold")[自然错误覆盖↑],
          text(fill: white, weight: "bold")[正确样本误报↓],
          text(fill: white, weight: "bold")[综合性价比],
          [*1.5B（默认）*], [*82.1%*], [32.9%], badge("最优", bg: c-sage-soft, fg: c-sage, bdr: c-sage-bdr),
          [7B], [80.3%], [33.1%], [略降],
          [14B], [76.7%], [30.1%], [覆盖下降],
        )
        #v(6pt)
        #text(size: 8.8pt, fill: c-body)[
          *反直觉发现：更大的代理模型并未带来诊断增益！*
        ]
      ]
      #v(8pt)
      #strip-card("原因剖析：前缀评估 ≠ 独立解题", accent: c-terra, head-bg: c-terra-soft, bdr: c-terra-bdr, inset: 8pt)[
        #set text(size: 8.9pt)
        - 代理模型的职责是*基于目标模型已生成的前缀 $C_t$ 暴露出的证据*来估计不确定性，而非自行重解题目。
        - 14B 代理携带更强的*自身参数化知识先验*，反而会覆盖前缀本身的信号，降低对自然错误的敏感度。
        - 因此 *1.5B 轻量代理*同时实现最强诊断选择性与极低计算开销！
      ]
    ]
  )
]

// ============================================================================
// SLIDE 10: 系统效率与墙钟时间分解
// ============================================================================
#upair-slide(10, "08 · 系统效率", "真实端到端加速：<1% 诊断开销换取 12.7% 墙钟提速",
  subtitle: "在全部 2,775 条跨模型跨任务样本上实测 NVIDIA A100 80GB 端到端墙钟时间（Table 2）")[

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 9pt,
    kpi-box("0.88%", "总在线诊断开销", sub: "代理 1.44s + 几何 0.78s（相对 252.81s 解码）", accent: c-indigo, bg: c-surface, bdr: c-indigo-bdr),
    kpi-box("-12.68%", "平均端到端墙钟下降", sub: "292.06s（Vanilla）→ 255.02s（UPAIR）", accent: c-sage, bg: c-surface, bdr: c-sage-bdr),
    kpi-box("5.44 次", "每样本平均几何调用", sub: "事件触发机制大幅低于 15.0 次代理监控", accent: c-terra, bg: c-surface, bdr: c-terra-bdr),
  )

  #v(8pt)
  #grid(
    columns: (1.08fr, 0.92fr),
    gutter: 11pt,
    [
      #strip-card("单样本平均墙钟时间分解（Table 2 · 全部 2,775 样本）", accent: c-indigo-dark, head-bg: c-tint, bdr: c-line, inset: 8pt)[
        #set text(size: 9pt)
        #table(
          columns: (1.35fr, 0.9fr, 0.9fr, 0.9fr, 0.95fr),
          inset: (x: 4.5pt, y: 5.5pt),
          align: (left, center, center, center, center),
          stroke: (x: none, y: 0.5pt + c-line),
          fill: (_, row) => if row == 0 { c-indigo-dark } else if row == 1 { c-indigo-soft } else { white },
          text(fill: white, weight: "bold")[阶段 / 指标],
          text(fill: white, weight: "bold")[目标解码],
          text(fill: white, weight: "bold")[代理监控],
          text(fill: white, weight: "bold")[几何诊断],
          text(fill: white, weight: "bold")[端到端 E2E],
          [*UPAIR 耗时 (s)*], [252.81], [1.44], [0.78], [*255.02*],
          [Vanilla 耗时 (s)], [292.06], [—], [—], [292.06],
          [每样本平均调用], [—], [15.00], [5.44], [—],
        )
        #v(5pt)
        #text(size: 8.4pt, fill: c-body)[
          *为何净耗时显著减少？*$a_"stop"$ 提前截断就绪样本，$a_"switch"$ 阻止停滞样本陷入冗长无效循环，节省的解码时间远超 2.22s 诊断成本。
        ]
      ]
    ],
    [
      #strip-card("分模型与分任务真实墙钟降幅", accent: c-sage, head-bg: c-sage-soft, bdr: c-sage-bdr, inset: 8pt)[
        #set text(size: 9pt)
        - *Qwen3-8B：*墙钟耗时降低 *15.57%*
        - *DeepSeek-R1-Distill-Qwen-14B：*降低 *13.82%*
        - *QwQ-32B：*降低 *11.10%*
        - *跨 5 大基准区间：*全线下降 *6.88% – 25.01%*
        #v(5pt)
        #flat-card(fill: c-surface, bdr: c-sage-bdr, inset: 6.5pt)[
          #text(size: 8.5pt, fill: c-sage)[
            *系统部署优势：*无需重训练目标模型、无需标注回放数据、无需定制 CUDA 算子，即插即用！
          ]
        ]
      ]
    ]
  )
]

// ============================================================================
// SLIDE 11: 总结与问答（浅底三栏 + 底部深靛蓝致谢横幅）
// ============================================================================
#page(fill: c-bg, margin: 0pt)[
  // Top thin dual accent line
  #grid(
    columns: (28%, 72%),
    rect(width: 100%, height: 3.5pt, fill: c-terra-bright),
    rect(width: 100%, height: 3.5pt, fill: c-indigo-dark),
  )

  #pad(left: 1.2cm, right: 1.2cm, top: 0.75cm, bottom: 0.5cm)[
    #badge("SUMMARY & TAKEAWAYS", bg: c-indigo-soft, fg: c-indigo, bdr: c-indigo-bdr)
    #v(6pt)
    #text(size: 20pt, weight: "bold", fill: c-indigo-dark)[关于 UPAIR 的三个核心结论]
    #v(12pt)

    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 11pt,
      block(width: 100%, height: 6.0cm, fill: c-surface, stroke: (top: 3pt + c-terra, left: 0.7pt + c-line, right: 0.7pt + c-line, bottom: 0.7pt + c-line), radius: (bottom: 4pt), inset: 10pt)[
        #text(size: 16pt, weight: "bold", fill: c-terra)[01]
        #v(2pt)
        #text(size: 11pt, weight: "bold", fill: c-ink)[问题重构与统一规律]
        #v(6pt)
        #text(size: 9.2pt, fill: c-body)[
          将过度思考与思考不足统一为*推理状态–动作失配*；提出*不确定性–进展对齐假说*，跨模型检出 *64.3%* 自然错误且仅误报 *5.4%* 正确样本。
        ]
      ],
      block(width: 100%, height: 6.0cm, fill: c-surface, stroke: (top: 3pt + c-indigo, left: 0.7pt + c-line, right: 0.7pt + c-line, bottom: 0.7pt + c-line), radius: (bottom: 4pt), inset: 10pt)[
        #text(size: 16pt, weight: "bold", fill: c-indigo)[02]
        #v(2pt)
        #text(size: 11pt, weight: "bold", fill: c-ink)[免训练联合诊断与干预]
        #v(6pt)
        #text(size: 9.2pt, fill: c-body)[
          *UPAIR* 将 1.5B 代理前瞻熵与事件触发净推理动量 $Phi_t$ 耦合，精准区分健康 / 停滞 / 就绪三态，选择性执行继续、策略切换与验证早停。
        ]
      ],
      block(width: 100%, height: 6.0cm, fill: c-surface, stroke: (top: 3pt + c-sage, left: 0.7pt + c-line, right: 0.7pt + c-line, bottom: 0.7pt + c-line), radius: (bottom: 4pt), inset: 10pt)[
        #text(size: 16pt, weight: "bold", fill: c-sage)[03]
        #v(2pt)
        #text(size: 11pt, weight: "bold", fill: c-ink)[精度、效率与可解释性兼得]
        #v(6pt)
        #text(size: 9.2pt, fill: c-body)[
          全部 *15/15* 设置夺冠（最高 *+16.67pp* 精度、*-29.64%* Token），在线诊断仅占 *0.88%* 开销，带来 *12.68%* 真实端到端加速。
        ]
      ],
    )
  ]

  // Bottom full-width deep midnight-indigo thank-you banner
  #place(bottom + left, block(width: 100%, height: 3.45cm, fill: c-indigo-dark, inset: (left: 1.2cm, right: 1.2cm, top: 0.55cm, bottom: 0.5cm))[
    #grid(
      columns: (1.15fr, 0.95fr, auto),
      gutter: 12pt,
      align: (left + horizon, left + horizon, right + horizon),
      [
        #text(size: 19pt, weight: "bold", fill: white)[感谢聆听！欢迎提问交流]
        #v(4pt)
        #text(size: 9.4pt, fill: c-indigo-light)[
          Cheng Yan et al. · 中国科学技术大学 (USTC) · AAAI 2027
        ]
      ],
      [
        #block(fill: c-indigo-mid, stroke: 0.75pt + rgb("#4F46E5"), radius: 4pt, inset: 8pt)[
          #text(size: 8.8pt, fill: c-terra-bright)[*arXiv:* ]
          #text(size: 8.8pt, fill: white)[`arxiv.org/abs/2607.17188`]
          #v(3pt)
          #text(size: 8.8pt, fill: c-indigo-light)[*OpenReview:* ]
          #text(size: 8.8pt, fill: rgb("#E0E7FF"))[`openreview.net/forum?id=E2XhpJy1Wd`]
        ]
      ],
      [
        #image("assets/USTC_white.svg", height: 1.25cm)
      ]
    )
  ])
]
