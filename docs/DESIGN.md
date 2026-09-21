# 整体方案 —— 独立开发者 Skills 体系设计文档

> indie-dev-skills · v2（全生命周期版）
> 一套覆盖 **设计 → 开发 → 测试 → 上线 → 运营** 全流程的 Claude Code Agent Skills，
> 支撑「**开源项目引流 + 商业项目变现**」双漏斗战略。

---

## 1. 为什么需要这套体系

独立开发者的根本处境：**一个人扮演产品、设计、开发、测试、运维、市场、客服全部角色**。
没有团队分工兜底，质量靠流程，方向靠验证，收入靠漏斗。

三个最典型的失败模式：

1. **功能蔓延**——做了 3 个月，上线时发现没人要 → 缺「验证 + 裁剪」前置
2. **发布翻车**——忘记环境变量、漏掉支付 webhook、没有隐私政策 → 缺「测试 + 上线」检查
3. **发布即失联**——上线后不看数据、不收反馈、不管告警，产品慢慢死掉 → 缺「运营」层

本体系按软件生命周期五阶段组织 21 个 Skill，每个 Skill 对抗一种具体失败模式。

## 2. 核心架构：五阶段 × 双漏斗

```
                ┌─────────── 想法池 ───────────┐
                │  /idea-validation 验证淘汰     │
                └──────────────┬───────────────┘
                               ↓
               /open-core-strategy 模式判断与衔接
                  ↓                          ↓
          【引流漏斗·开源项目】          【变现漏斗·商业项目】
          目标: 受众/信任/长尾流量        目标: 收入/可持续
   ┌─────────────────────────┐   ┌─────────────────────────┐
   │ 设计 /scope-cutter       │   │ 设计 /scope-cutter       │
   │      /ui-ux-design       │   │      /ui-ux-design       │
   │      /oss-readme(门面)   │   │      /pricing-design     │
   │                          │   │      /landing-page       │
   │ 开发 /mvp-scaffold       │   │ 开发 /mvp-scaffold       │
   │      /tdd-workflow       │   │      /payments-setup     │
   │                          │   │      /tdd-workflow       │
   │ 测试 /pre-release-qa     │   │ 测试 /pre-release-qa     │
   │      /dep-audit          │   │      (含支付沙箱)          │
   │                          │   │                          │
   │ 上线 /ship-check         │   │ 上线 /ship-check         │
   │      /oss-launch         │   │      /product-launch     │
   │                          │   │                          │
   │ 运营 /oss-community      │   │ 运营 /growth-analytics   │
   │      /growth-analytics   │   │      /feedback-loop      │
   │      (开源自指标)          │   │      /solo-ops          │
   └───────────┬──────────────┘   └────────────▲─────────────┘
               ↓                                │
               └────── 受众沉淀 ──转化───────────┘
        （/session-handoff 贯穿所有碎片化会话）
```

**双漏斗关系**（战略层 `/open-core-strategy` 承接）：

- 开源漏斗的产出不是 star，是**受众**：下载者 → 使用者 → 布道者
- 商业漏斗的入口往往是开源受众：核心永远免费，**付费墙设在规模化/合规/省心处**
- 转化路径：OSS 用户成功 → 成为内部布道者 → 需要规模/企业功能 → 付费

## 3. 21 个 Skill 清单与依据

### core/ 贯穿全流程（4 个）

| Skill | 对抗的失败模式 | 核心机制 |
|---|---|---|
| `idea-validation` | 做 3 个月没人要 | 验证阶梯：社区研究 → waitlist 冒烟（15-25% 转化=强信号）→ fake-door → 预售（金标准） |
| `scope-cutter` | 功能蔓延 | 怀疑型 PM 人格：关键假设 / 周末测试 / 功能分箱（MVP·v1·v2·冰箱） |
| `tdd-workflow` | 无 QA 兜底、回归失控 | 强制 Red-Green-Refactor + 每步人工检查点（扭转先写实现的默认倾向） |
| `session-handoff` | 碎片化时间、上下文丢失 | 会话结束写结构化交接笔记，下次秒恢复 |

### design/ 设计阶段（4 个）

| Skill | 对抗的失败模式 | 核心机制 |
|---|---|---|
| `ui-ux-design` | 程序员审美、AI 模板脸 | 设计令牌（色/距/字/角）+ 字体关系比例 + 单色优先 + 状态设计清单 |
| `proto-mock` | 想法没验证就写码 / 客户需求返工 | 单文件交互原型：一个问题 ≤3 屏、假数据真交互、30 分钟丢弃式 |
| `pricing-design` | 拍脑袋定价、订阅疲劳误判 | 模式选型（订阅/买断/混合）+ ≤3 档 + 年付默认 + 价值指标 |
| `landing-page` | 有产品没门面 | 痛点→方案→CTA 结构 + waitlist 冒烟一体化（与验证闭环） |

### develop/ 开发阶段（2 个）

| Skill | 对抗的失败模式 | 核心机制 |
|---|---|---|
| `mvp-scaffold` | 选型纠结、脚手架耗时 | 决策树：静态站 / TS 全栈 / 工具库 / 移动端 四路线 |
| `payments-setup` | 支付集成翻车、税务踩坑 | 渠道选型决策树（MoR vs 直连 vs 国内）+ 5 渠道集成方案 |

### test/ 测试阶段（2 个）

| Skill | 对抗的失败模式 | 核心机制 |
|---|---|---|
| `pre-release-qa` | 上线后核心路径坏 | 关键路径 E2E + 跨端视口 + 支付沙箱全生命周期（Test Clocks/测试卡/webhook） |
| `dep-audit` | 依赖带毒、License 传染 | 安全漏洞扫描 + License 合规矩阵 + 必要性审计 |

### launch/ 上线阶段（4 个）

| Skill | 对抗的失败模式 | 核心机制 |
|---|---|---|
| `oss-readme` | star 少不是因为代码差 | README 即着陆页：一句话价值 + GIF + badges + <2min quickstart + GitHub SEO |
| `ship-check` | 忘配置/漏处理/合规缺失 | 五维清单：技术 / SEO / 分析 / 合规 / 商务 → GO·NO-GO 报告 |
| `oss-launch` | 发布了没人知道 | 多渠道序列：Show HN → PH → Reddit/X → awesome lists → V2EX/掘金 |
| `product-launch` | 一次硬发布即事故 | beta 软发布 → 正式发布 → 复盘二波流量 |

### operate/ 运营阶段（4 个）

| Skill | 对抗的失败模式 | 核心机制 |
|---|---|---|
| `oss-community` | 贡献者流失、Issue 沼泽 | 社区文件 + issue 分诊 + 贡献者认可 + showcase 页 |
| `growth-analytics` | 凭感觉迭代 | 指标体系（净 MRR/churn 队列/激活率；OSS: star 增速/PR 率）+ 每周回顾例程 |
| `feedback-loop` | 反馈石沉大海、用户流失 | 收集 → 优先级（阻塞收入优先）→「你提的已上线」changelog 闭环 |
| `solo-ops` | 挂了不知道、账单失控 | 监控告警 + 错误分诊 + 一人事故响应 + 成本月审 + 备份 |

### strategy/ 衔接战略（1 个）

| Skill | 对抗的失败模式 | 核心机制 |
|---|---|---|
| `open-core-strategy` | 开源和商业两张皮 | 变现模式选型矩阵 + 付费墙位置设计 + License 选择 + 漏斗衔接检查 |

## 4. P0/P1/P2 渐进装载

一次装 21 个 skill 会稀释每个的触发精度。按优先级装载：

| 优先级 | 时机 | Skills | 覆盖 |
|---|---|---|---|
| **P0** | 第 1 周 | scope-cutter · tdd-workflow · ship-check · session-handoff | 做什么 / 怎么写 / 怎么发 / 怎么续 |
| **P1** | 第 2-3 周 | idea-validation · mvp-scaffold · pre-release-qa · landing-page（商业）或 oss-readme（开源） | 新想法 / 起项目 / 发布质量 / 门面 |
| **P2** | 按需 | 其余专项 | 支付、定价、双 launch、三运营、战略、依赖审计 |

## 5. 与内置能力的关系（不重复造轮子）

Claude Code 内置了 `code-review`、`security-review`、`simplify` 等，本体系**直接引用不复制**：

- `tdd-workflow` 完成功能后 → 建议运行内置 `/code-review`
- `ship-check` 安全维 → 建议运行内置 `/security-review`
- 代码整洁 → 内置 `/simplify`

## 6. 与用户参考文档的差异（设计决策记录）

参考文档提供了三层结构（通用/开源/商业），本体系的演进：

| 参考文档 | 本体系 | 原因 |
|---|---|---|
| Skills 按项目类型分组（开源层/商业层） | 按生命周期五阶段分组 | 独立开发者的真实痛点是阶段性的（今天在写代码，下周在发布），不是项目类型性的；同一 skill 跨项目类型复用（如 ship-check） |
| 缺少运营层 | 新增 4 个运营 skill | 「上线即失联」是独立产品最大杀手；参考文档止步于发布 |
| 缺少设计层 | 新增 ui-ux-design，收拢 pricing/landing | 独立开发者无设计师，观感直接影响转化 |
| 缺少发布前 QA | 新增 pre-release-qa | TDD 只覆盖单测；E2E/支付沙箱/跨端需要专门流程 |
| quick-mvp 预设 Next.js+Supabase+Stripe | mvp-scaffold 做决策树 + payments-setup 做渠道选型 | 用户明确要求支付不预设；技术栈应匹配项目形态（静态站/全栈/工具库） |
| 无装载优先级 | P0/P1/P2 + install.ps1 按级安装 | 全部装齐会稀释触发精度，渐进装载 |

## 7. 附录 A：与既有个人工作区（D:\Workspace）skill 的关系

> 本章仅对本人有意义，对外部使用者可忽略。

| 既有 skill（D:\Workspace） | 本体系对应 | 关系 |
|---|---|---|
| `new-project` | mvp-scaffold + scope-cutter | 泛化拆分；原 skill 保留 workspace 侧 |
| `release` | ship-check + product-launch / oss-launch | 泛化拆分；发版机械步骤已补入 ship-check（release-mechanics.md，见附录 A3） |
| `license-check`（references/matrix.md） | dep-audit（references/license-matrix.md） | 泛化（内容重写为通用版）；EUPL/多生态命令/UNKNOWN 已回补（附录 A3） |
| `secret-scan` | —— | 安全红线类，保留 workspace 侧，不外发 |
| `open-core` | open-core-strategy | 泛化扩展（补模式矩阵与漏斗）；派生模式轴已补入（derivation-modes.md，见附录 A3） |
| `sync-projects` | —— | workspace 治理专属，不外发 |
| `oss-community` / `oss-docs` | oss-community / oss-readme+docs 思路 | 泛化对齐；SECURITY.md/inbound=outbound/双语同步/examples 规范已回补（附录 A3） |
| `pro-guard` / `pro-delivery` | payments-setup（license 签发）+ CLAUDE-commercial 模板 | 思路泛化；授权校验三条纪律已提入 license-keys（附录 A3），L2+ 主体按成本宪法延后保留原处 |

**原则**：本仓库 = 可开源发布的通用体系；D:\Workspace = 个人生产环境（含身份、项目治理、安全红线）。
两者可并存：本仓库按级安装到 `~/.claude/skills`，workspace 级 skill 继续留在项目目录。

## 8. 附录 A2：v2.1 修订记录（2026-09-15，成本宪法驱动）

**新增宪法**（用户追加，最高优先级）：最小化开发/维护成本，避免「能开发但前期
运营困难」，可少量花钱买省事。四条落地：默认全免费层 / 月固定成本上限 ≈$10 /
先证据后基建 / 能外包给 MoR 的绝不自建。

**修改清单**：
1. `open-core-strategy`：新增第 2 步「工程实现——变现成本阶梯」（L0 内容交付默认
   → L1 在线 key → L2 双仓保密 → L3 离线租约）+ 新 reference `monetization-ladder.md`；
   战略一页纸加「工程档位」与成本红线
2. `payments-setup`：新 reference `license-keys.md`（MoR 原生数字交付 + 在线 validate
   骨架 + Polar 终身额度坑 + ed25519 离线租约进阶附录）
3. `mvp-scaffold`：开工检查加「模式声明」——项目 CLAUDE.md 写 `mode:` + `cost-cap:`
4. `solo-ops`：成本月审并入四条成本原则
5. `WORKFLOW.md`：双漏斗 → 演化模型（oss→hybrid 阶梯路径）+ 模式声明约定
6. `templates/`：两模板加 `mode:`/`cost-cap:` 行

**被推翻方案留痕**：v2.0 曾设计「混合项目一步到位：双仓+AES 加密包+R2+CI+ed25519
三层租约」。推翻原因：为 ¥9.9 商品预建重基建违反成本宪法；浏览器 B2C 用不到离线
验证。业界依据：solo dev 主流「按需分仓」，Plausible/Cal.com 的重结构是规模化产物。

## 8a. 附录 A3：Workspace 规则回迁记录（2026-09-19）

> 项目迁移（D:\Workspace → d:\dev）前的配套动作：把泛化时被丢弃的实战规则按
> 「优先级迁移」力度回迁。三个 commit：`1f95d9b`（derivation-modes）、
> `02bdf44`（release-mechanics）、`39e9abb`（一行级批量）。

**新增 reference ×2**：
1. `open-core-strategy/references/derivation-modes.md`——派生模式轴（A 依赖引用 /
   B 复制分叉 / C 一般否决）、GPL 阻断、CODE_SOURCES.md、外部贡献者再许可陷阱、
   上游同步纪律、feature-matrix 先于代码、-pro/-cloud 命名。补齐阶梯之外的
   「怎么派生」维度（classroom-seating ↔ seating-pro 即 A 型实例）。

> 注：本补丁与项目迁移同会话执行（2026-09-21）。
2. `ship-check/references/release-mechanics.md`——发版机械步骤：版本三处一致、
   CHANGELOG 轮转、tag/gh release、registry 不可撤销性表、回滚阶梯、商业仓加严
   （可见性验证/客户 changelog 措辞/RELEASE.md 升级回滚两段/每客户可吊销链接）。

**一行级回迁**（编辑既有文件）：
- dep-audit：多生态审计命令表、UNKNOWN≠可用、替代升级序（等价→买授权→隔离最后）、
  license-matrix 补 EPL/EUPL 弱传染行
- oss-community：SECURITY.md（支持版本表+私密报告渠道）、CONTRIBUTING 必须
  inbound=outbound 条款、命令取自真实文件禁编造
- oss-readme/section-spec：双语同步纪律（英文事实源+commit 标注）、examples/ 目录
  规范、赞赏规范四条（母版隔离/docs/donate 相对路径防 camo 缓存/变体规则/双语分工、
  259 号文补注）
- mvp-scaffold：CI 私有仓也必须有、同名目录碰撞守卫、commercial 无 LICENSE+
  Proprietary 声明
- payments-setup/license-keys：授权校验工程纪律三条（判定单模块/到期只降级不毁数据/
  防盗版现实预期+构建水印）
- templates/CLAUDE-commercial.md：上述纪律后两条进商业红线

**明确不迁**（维持附录 A 原判）：secret-scan、sync-projects（永留 workspace）；
个人身份内容（ikoobee 邮箱、FUNDING 身份、SSH URL）不进可发布仓。

**延后**（L2 触发再写）：pro-guard 主体（离线签名 key 结构/机器指纹/激活服务对比）、
pro-delivery 主体（交付形态选型表/签名更新 feed 工程实现）。

## 9. 附录 B：主要调研依据

- Claude Code Skills 官方规范：code.claude.com/docs/en/skills；anthropics/skills 仓库（skill-creator 惯例）
- OSS 增长：RZLT《Open Source Marketing》、GitHub SEO 实践、PH/HN 发布 playbook
- 变现模式：Plausible（$3.1M ARR/5 人）、Sponsorware（Caleb Porzio）、ShipFast 案例（受众优先警示）
- 支付渠道：Stripe/Paddle/LemonSqueezy/Polar 对比（MoR 决策）；中国大陆个人卖家限制
- 指标体系：micro-SaaS 单人周看板（净 MRR/churn 队列/激活率）
- 设计：shadcn/ui + Tailwind 令牌刻度、字体关系比例、防 AI 模板脸
- 支付 QA：Stripe Test Clocks / 沙箱仿真 / 测试卡清单
- 反馈闭环：UserJot/FeaturePing 等「you asked, we shipped」工具实践
