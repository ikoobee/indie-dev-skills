# indie-dev-skills

> 独立开发者的 Claude Code Skills 全生命周期体系 —— **开源项目引流 + 商业项目变现**，
> 覆盖 设计 → 开发 → 测试 → 上线 → 运营 五个阶段，21 个开箱即用的 skill。

**为什么存在**：独立开发者一个人扮演产品、设计、开发、测试、运维、市场、客服全部角色。
这套 skills 把每个角色里「最不该靠临场发挥」的部分固化成流程——对抗功能蔓延、发布翻车、上线即失联三大失败模式。

## 快速开始（2 分钟）

```powershell
git clone <本仓库> && cd indie-dev-skills
.\install.ps1 -Level p0     # 第一周只装 4 个核心
```

安装到 `~/.claude/skills/`，新开会话即生效（无需重启 Claude Code）。
想一次装全：`.\install.ps1`；卸载：`.\install.ps1 -Uninstall`。

## 架构：五阶段 × 双漏斗

```
                ┌─────────── 想法池 ───────────┐
                │  /idea-validation 验证淘汰     │
                └──────────────┬───────────────┘
                               ↓
               /open-core-strategy 模式判断与衔接
                  ↓                          ↓
          【引流漏斗·开源项目】          【变现漏斗·商业项目】
   设计  /scope-cutter /ui-ux-design  设计  /scope-cutter /ui-ux-design
         /oss-readme                        /pricing-design /landing-page
   开发  /mvp-scaffold /tdd-workflow  开发  /mvp-scaffold /payments-setup
   测试  /pre-release-qa /dep-audit   测试  /pre-release-qa(含支付沙箱)
   上线  /ship-check /oss-launch      上线  /ship-check /product-launch
   运营  /oss-community               运营  /growth-analytics /feedback-loop
         /growth-analytics                  /solo-ops
               ↓                                ↑
               └────── 受众沉淀 ──转化──────────┘
```

## 21 个 Skill

| 阶段 | Skill | 一句话 | 级 |
|---|---|---|---|
| core | `scope-cutter` | 怀疑型 PM 裁剪 MVP，对抗功能蔓延 | P0 |
| core | `tdd-workflow` | 强制 Red-Green-Refactor，独立开发没有 QA 兜底 | P0 |
| core | `session-handoff` | 碎片化时间秒恢复上下文 | P0 |
| launch | `ship-check` | 部署前五维终检（技术/SEO/分析/合规/商务） | P0 |
| core | `idea-validation` | 验证阶梯：社区研究→waitlist 冒烟→预售 | P1 |
| develop | `mvp-scaffold` | 选型决策树 + 骨架生成，2-4 周可交付 | P1 |
| test | `pre-release-qa` | 关键路径 E2E + 支付沙箱全生命周期 | P1 |
| design | `landing-page` | 痛点→方案→CTA + waitlist 冒烟一体化 | P1 |
| launch | `oss-readme` | README 即着陆页 + GitHub SEO | P1 |
| design | `ui-ux-design` | 设计令牌/字体比例/防 AI 模板脸/状态六态 | P2 |
| design | `proto-mock` | 单文件交互原型：验证想法/流程，30 分钟丢弃式 | P2 |
| design | `pricing-design` | 订阅/买断/混合选型 + ≤3 档定价页 | P2 |
| develop | `payments-setup` | 支付渠道选型决策树 + 5 渠道集成方案 | P2 |
| test | `dep-audit` | 依赖安全 + License 合规 + 必要性 | P2 |
| launch | `oss-launch` | Show HN→PH→Reddit/X→awesome→中文渠道序列 | P2 |
| launch | `product-launch` | beta 软发布→正式发布→复盘二波 | P2 |
| operate | `oss-community` | 社区文件/issue 分诊/贡献者认可/showcase | P2 |
| operate | `growth-analytics` | 四数周看板 + 埋点 + 每周回顾例程 | P2 |
| operate | `feedback-loop` | 反馈分诊→「你提的已上线」changelog 闭环 | P2 |
| operate | `solo-ops` | 监控告警/事故 runbook/成本月审/备份 | P2 |
| strategy | `open-core-strategy` | 开源→商业衔接：变现模式/付费墙/License | P2 |

## 渐进式装载（重要）

不要一次装满 21 个——稀释每个 skill 的触发精度。

| 阶段 | 动作 |
|---|---|
| 第 1 周 | `-Level p0`：scope-cutter / tdd-workflow / ship-check / session-handoff |
| 第 2-3 周 | `-Level p1`：+ idea-validation / mvp-scaffold / pre-release-qa / landing-page 或 oss-readme |
| 之后 | 按项目痛点 `-Category operate` 等按需补齐 |

完整流程手册：[docs/WORKFLOW.md](docs/WORKFLOW.md) · 设计文档：[docs/DESIGN.md](docs/DESIGN.md)

## 新项目怎么用（最短路径）

1. 复制 `templates/CLAUDE-oss.md` 或 `templates/CLAUDE-commercial.md` 到项目根目录并填写
2. 按流程走：验证 → 裁剪 → 起项目 → TDD 循环 → QA → 上线检查 → 发布 → 运营例程
3. 每次会话结束说「保存进度」触发 `/session-handoff`

## 约定

- Skill 正文中文；`name`/`description` 英文（保证触发准确）+ 中文触发词
- 与内置能力不重复：代码审查用内置 `/code-review`，安全用 `/security-review`
- 想改内容：直接编辑对应 `skills/<类目>/<名>/SKILL.md`，重新 `install.ps1` 覆盖即可

## License

MIT
