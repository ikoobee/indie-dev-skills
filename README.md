# indie-dev-skills

> 独立开发者的 Claude Code Agent Skills 全生命周期体系 ——
> **想法验证 → 设计 → 开发 → 测试 → 上线 → 运营 → 商业化演化**，21 个开箱即用的 skill。

![skills](https://img.shields.io/badge/skills-21-blue) ![stages](https://img.shields.io/badge/stages-6-green) ![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)

<!-- daily-tip:start -->
## ⭐ 今日一技（2026-12-17）

> 安全扫描命令速查：npm audit --production / pip-audit / govulncheck / cargo audit；跨语言统一提交锁文件到 osv.dev 批量扫。

—— 出自 [`dep-audit`](skills/test/dep-audit/SKILL.md)，每日自动轮换 · [往期归档](daily/archive/)
<!-- daily-tip:end -->

**为什么存在**：独立开发者一个人扮演产品、设计、开发、测试、运维、市场、客服全部角色。
这套 skills 把每个角色里「最不该靠临场发挥」的部分固化成流程，对抗三大失败模式：

1. **功能蔓延** —— 做 3 个月上线发现没人要 → 验证与裁剪前置
2. **发布翻车** —— 忘环境变量、漏支付 webhook、没隐私政策 → 测试与上线闸门
3. **上线即失联** —— 不看数据、不收反馈、不管告警 → 运营层例程

## 快速开始（2 分钟）

```powershell
git clone <本仓库> && cd indie-dev-skills
.\install.ps1 -Level p0     # 第 1 周只装 4 个核心（推荐渐进式）
```

安装到 `~/.claude/skills/`，新开会话即生效。一次装全：`.\install.ps1`；
按类目装：`.\install.ps1 -Category launch`；卸载：`.\install.ps1 -Uninstall`
（按安装清单精确卸载，不影响第三方 skill）。

## 架构：五阶段 × 演化模型（v2.1）

```
想法 ──/idea-validation──→ GO ──/open-core-strategy──→ 选定模式并声明
                                                    ├─ 引流型（开源）─┐          ┌─────────────┐
                                                    └─ 变现型（商业）─┤──五阶段──→│ 混合型（演化）│
  设计 /scope-cutter /ui-ux-design (+oss-readme | +pricing-design /landing-page)  └─────────────┘
  开发 /mvp-scaffold（声明 mode+cost-cap）/tdd-workflow (+payments-setup)
  测试 /pre-release-qa /dep-audit
  上线 /ship-check → /oss-launch | /product-launch
  运营 /oss-community /growth-analytics /feedback-loop /solo-ops
        ↓ 留存信号 + ≥3 付费意向（/growth-analytics 判定）
        ↓
  【演化：纯开源 → 混合】/open-core-strategy 成本阶梯
     L0 数字内容交付（默认，≈0 成本）→ L1 在线 key → L2 双仓保密 → L3 离线租约
     每档升位都由收入/压力证据触发，月固定成本全程 ≤ $10
```

**模式声明**：每个项目 CLAUDE.md 顶部写 `mode: oss | commercial | hybrid` 与
`cost-cap: $10/mo`，所有 skill 据此走对应分支，不再各自推断。

## 全部 21 个 Skill

### core/ 贯穿全流程（4 个）

| Skill | 一句话 | 核心机制 | 级 |
|---|---|---|---|
| `scope-cutter` | 怀疑型 PM 裁剪 MVP，对抗功能蔓延 | 关键假设 / 周末测试 / 功能分箱（MVP·v1·v2·冰箱）→ `SCOPE.md` | P0 |
| `tdd-workflow` | 强制 Red-Green-Refactor，独立开发没有 QA 兜底 | 每步人工检查点；没有失败的测试就不写实现 | P0 |
| `session-handoff` | 碎片化时间秒恢复上下文 | 覆盖写 `HANDOFF.md`：在哪/卡在哪/下一步 | P0 |
| `idea-validation` | 验证阶梯：社区研究→waitlist 冒烟→预售 | 注意力≠付费意愿；15-25% 冒烟转化=强信号；判定落盘 `VALIDATION.md` | P1 |

### design/ 设计阶段（4 个）

| Skill | 一句话 | 核心机制 | 级 |
|---|---|---|---|
| `ui-ux-design` | 设计令牌/字体比例/防 AI 模板脸 | 单色优先 + 六态清单 + 眯眼测试；`references/tokens.md` | P2 |
| `proto-mock` | 单文件交互原型，30 分钟丢弃式 | ≤3 屏、假数据真交互、固定输出位（`docs/prototypes/` 或工作区 `prototypes/`） | P2 |
| `pricing-design` | 订阅/买断/混合选型 + ≤3 档定价页 | 价值指标优先；年付默认；`references/models.md` | P2 |
| `landing-page` | 痛点→方案→CTA + waitlist 冒烟一体化 | 首屏 5 秒测试；三事件埋点；与验证闭环 | P1 |

### develop/ 开发阶段（2 个）

| Skill | 一句话 | 核心机制 | 级 |
|---|---|---|---|
| `mvp-scaffold` | 七路线选型决策树 + 骨架生成 | 静态/全栈/库/移动/桌面(Tauri)/浏览器扩展/AI；开工检查含模式声明与 License 处置；AI 路线配 `references/ai-app.md`（成本两口径/密钥代理/prompt 版本化/非确定性 QA） | P1 |
| `payments-setup` | 支付渠道选型决策树 + 5 渠道集成 | MoR 优先；验签+幂等+四事件+权益单函数；`references/`：stripe·paddle·lemon-squeezy·polar·china-payments·license-keys | P2 |

### test/ 测试阶段（2 个）

| Skill | 一句话 | 核心机制 | 级 |
|---|---|---|---|
| `pre-release-qa` | 关键路径 E2E + 支付沙箱全生命周期 | 5-8 条 E2E + 支付 7 场景（Test Clocks）+ AI 输出专项（第 5 步）+ 回归清单 → GO/NO-GO | P1 |
| `dep-audit` | 依赖安全 + License 合规 + 必要性 | 三关：安全→合法（GPL/AGPL 阻断）→必要；多生态命令表 + license 矩阵 | P2 |

### launch/ 上线阶段（4 个）

| Skill | 一句话 | 核心机制 | 级 |
|---|---|---|---|
| `ship-check` | 部署前五维终检（技术/SEO/分析/合规/商务） | 双态判定（本地 GO/公网 GO）；GO 后走 `release-mechanics.md`（版本三处一致/tag/回滚阶梯/商店发布）；`legal-templates.md` 法务骨架 | P0 |
| `oss-readme` | README 即着陆页 + GitHub SEO | 一句话价值 + GIF + <2min quickstart；`references/`：description-kit·sanitization（六类禁放清单）·section-spec | P1 |
| `oss-launch` | 多渠道发布序列 | Show HN → PH → Reddit/X → awesome lists → 中文渠道 → 长尾 → 复盘二波；每渠道文案模板 | P2 |
| `product-launch` | 商业产品三段式发布 | beta 软发布 → 发布日（全天值守+红线）→ T+7 复盘二波；`launch-day.md` 时序清单 | P2 |

### operate/ 运营阶段（4 个）

| Skill | 一句话 | 核心机制 | 级 |
|---|---|---|---|
| `oss-community` | 社区文件/issue 分诊/贡献者认可/showcase | issue 五分法 + 48h 首响应 + inbound=outbound 条款 + good first issue | P2 |
| `growth-analytics` | 四数周看板 + 每周回顾例程 | 商业（净MRR/churn/激活/漏斗）与 OSS（star 增速/clone/PR 率/转化）双看板；决策规则写死 | P2 |
| `feedback-loop` | 反馈分诊 →「你提的已上线」changelog 闭环 | 四分法分诊；收入阻塞优先；反话处理表（用户说的≠用户要的） | P2 |
| `solo-ops` | 监控告警/事故 runbook/成本月审/备份 | 监控三层 + 事故五步 + 成本四原则月审 + 备份 3-2-1 季度演练 | P2 |

### strategy/ 衔接战略（1 个）

| Skill | 一句话 | 核心机制 | 级 |
|---|---|---|---|
| `open-core-strategy` | 开源→商业衔接：变现模式/付费墙/License/成本阶梯 | 六模式选型 + L0-L3 阶梯（L0 内容交付默认）+ 派生模式（A/B/C）+ 季度漏斗自检 + 战略一页纸 | P2 |

## 完整使用流程

### 从想法到收入（全生命周期）

**阶段〇 · 验证（1-2 周）** —— `/idea-validation`
快速过滤四问 → 社区研究（过去时抱怨）→ `/landing-page` waitlist 冒烟（15-25%=强信号）
→ fake-door（可选）→ 预售（金标准，5-10 单=GO）。交互存疑加 `/proto-mock`（≤3 屏原型）。
**产物**：`VALIDATION.md`（或想法阶段 `prototypes/<主题>/RESEARCH.md`）

**阶段一 · 设计（几天）** —— `/scope-cutter` + `/ui-ux-design`
一句话价值主张 → 关键假设 → 周末测试 → 功能分箱；令牌（色/字/距/角）定稿。
分叉：开源走 `/oss-readme`（此刻定仓库名/description/topics）；商业走 `/pricing-design` + `/landing-page`。
**产物**：`SCOPE.md` + `tokens.css` + 定价方案

**阶段二 · 开发（2-4 周）** —— `/mvp-scaffold` + `/tdd-workflow`
决策树选路线 → 骨架（测试+env+CI+三行启动法）→ 开工检查（模式声明/License/建仓粘贴包）。
实现严格 Red→Green→Refactor 循环；商业项目接 `/payments-setup`。
每天收工 `/session-handoff` 覆盖写 `HANDOFF.md`。
**产物**：可运行 MVP（测试全绿）

**阶段三 · 测试（发布前 2-3 天）** —— `/pre-release-qa` + `/dep-audit`
关键路径 E2E → 支付沙箱 7 场景全生命周期 → AI 专项（有 AI 功能时）→ 跨端/可访问性 →
回归清单；依赖三关审计（安全/License/必要）。
**产物**：QA 报告（GO 判定）+ 干净依赖

**阶段四 · 上线（1 周）** —— `/ship-check` → `/oss-launch` 或 `/product-launch`
五维终检全绿（双态判定：本地 GO + 公网 GO）→ release-mechanics 切版本 →
开源走多渠道序列 / 商业走 beta→发布日→复盘二波。
**产物**：五维全绿的发布 + `SHIP-CHECKLIST.md` + tag/CHANGELOG

**阶段五 · 运营（持续）** —— 四个 operate skill
每周例程（下表）；数据驱动迭代；告警值守。
**产物**：`docs/metrics.md` 周看板 + `docs/reviews/` + 公开 roadmap/changelog

**演化 · 纯开源 → 混合** —— `/open-core-strategy`
触发条件：留存信号（star/clone 持续增长）+ ≥3 独立付费意向。
阶梯：**L0 数字内容交付**（默认，≈0 成本，MoR 原生交付）→ L1 在线 key 解锁（~50 行）
→ L2 双仓保密 → L3 离线租约（ed25519）。每档升位由收入/压力证据触发。

### 例程（装好之后怎么用）

| 频率 | 动作 | 用什么 |
|---|---|---|
| 每次会话 | 开始读 HANDOFF 3 句汇报；收工说「保存进度」 | `/session-handoff` |
| 每天 2min | 扫一眼告警渠道，无告警即走 | `/solo-ops` |
| 每周 60min | ①数据回顾 30min ②反馈整理 15min ③运维巡检 15min | `/growth-analytics` → `/feedback-loop` → `/solo-ops` |
| 每月 15min | 成本审查（对照四原则；成本>收入30%预警） | `/solo-ops` |
| 每季 | 备份真恢复演练 + 依赖审计 + 冰箱清点 + 漏斗自检 | `/solo-ops` `/dep-audit` `/feedback-loop` `/open-core-strategy` |

## 使用方法

### 三种触发方式

1. **说人话（推荐）**：直接描述场景，skill 自动命中——「这个想法值得做吗」「帮我裁剪 MVP」「准备上线了检查一下」。每个 skill 的 description 里登记了中英文触发词。
2. **斜杠命令**：`/scope-cutter`、`/tdd-workflow` 等（输入 `/` 可见已装列表）。
3. **场景自动**：会话开始检测到 `HANDOFF.md` 自动读取汇报；新依赖引入前自动过 `/dep-audit`。

### 速查表（我想做 X 用什么）

| 场景 | 用什么 |
|---|---|
| 有个新想法 | `/idea-validation` |
| 想快速做个可点击原型验证交互 | `/proto-mock`（≤3 屏，30 分钟丢弃式） |
| 想开工但功能太多 | `/scope-cutter` |
| 新项目起骨架 | `/mvp-scaffold` |
| 写一个功能 | `/tdd-workflow` → 完成后内置 `/code-review` |
| 界面太糙 | `/ui-ux-design` |
| 怎么收钱 | `/pricing-design` → `/payments-setup`（卖内容/key 先读 license-keys） |
| 要上线了 | `/pre-release-qa` → `/dep-audit` → `/ship-check` |
| 发版/打 tag/商店发布 | `/ship-check` GO 后走 release-mechanics |
| 开源没人看 | `/oss-readme` → `/oss-launch` |
| 产品要发布 | `/product-launch` |
| star 涨但没转化 | `/open-core-strategy` |
| 数据不知道看什么 | `/growth-analytics` |
| 用户提一堆需求 | `/feedback-loop` |
| 半夜告警响了 | `/solo-ops`（runbook 五步） |
| 今天收工 | `/session-handoff` |

### 渐进式装载（重要）

不要一次装满 21 个——稀释每个 skill 的触发精度：

| 阶段 | 命令 | 装什么 |
|---|---|---|
| 第 1 周 | `-Level p0` | scope-cutter / tdd-workflow / ship-check / session-handoff |
| 第 2-3 周 | `-Level p1` | + idea-validation / mvp-scaffold / pre-release-qa / landing-page / oss-readme |
| 之后 | `-Level p2` 或 `-Category` | 按项目痛点补齐专项 |

### 修改与更新

- 改内容：直接编辑 `skills/<类目>/<名>/SKILL.md`，重新 `.\install.ps1` 覆盖即可
- 自检：`pwsh scripts/skill-lint.ps1`（frontmatter/引用完整/checkbox/数量对账/SSH 占位符七项；CI 同款）
- 新项目起手：复制 `templates/CLAUDE-oss.md` 或 `templates/CLAUDE-commercial.md` 到项目根目录填写（含 `mode:`/`cost-cap:` 声明位）

## 与 Claude Code 内置能力的关系（不重复造轮子）

代码审查用内置 `/code-review`，安全用内置 `/security-review`，代码精简用内置 `/simplify`——
本体系只做内置能力不覆盖的**流程与角色**层。

## 仓库结构

```
skills/<类目>/<名>/SKILL.md     21 个 skill 正文（中文，frontmatter 英文）
skills/<类目>/<名>/references/  27 份深化参考（渠道集成/法务骨架/发布序列等）
docs/DESIGN.md                  设计文档（架构决策与修订记录）
docs/WORKFLOW.md                流程手册（本 README 的完整版）
templates/                      项目级 CLAUDE.md 模板（oss/commercial 双版）
scripts/skill-lint.ps1          静态自检（CI 同款）
install.ps1                     安装/卸载（渐进装载 + 清单式卸载）
```

完整流程手册：[docs/WORKFLOW.md](docs/WORKFLOW.md) · 设计文档：[docs/DESIGN.md](docs/DESIGN.md)

## License

MIT
