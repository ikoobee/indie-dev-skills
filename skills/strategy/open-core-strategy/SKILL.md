---
name: open-core-strategy
description: Designs the bridge between free open-source adoption and commercial revenue — monetization model selection (open-core, hosted cloud, sponsorware, templates, dual licensing), the L0-L3 cost ladder for engineering it (content delivery by default, license keys, private pro repo only when needed), paywall placement, license choice, and the OSS-to-paid funnel. Use when deciding how to monetize an open-source project, converting audience to revenue, choosing project licenses for future commercialization, or mentions "开源变现", "open core", "商业化", "付费墙", "收费功能", "双许可", "赞助", "怎么赚钱". (开源商业化/变现模式/成本阶梯/漏斗衔接/License策略)
---

# 开源→商业衔接战略（open-core-strategy）

## 触发场景

- 「这个开源项目怎么变现」
- 新项目立项时决定开源/闭源/混合路线
- 已有开源项目想做商业层

## 核心原则

1. **开源的产出是受众，商业的入口是受众**——衔接层的唯一任务：让免费用户中的布道者自然长成付费者。
2. **付费墙放在「规模化/合规/省心」处，永远不放核心价值处**。核心收费 = 开源承诺破产。
3. License 是商业设计的一部分，不是法律补丁——立项时就要选对。

## 第 1 步：变现模式选型

读 `references/monetization-models.md`（完整矩阵+案例数据），速查决策树：

```
你的项目形态是？
├─ 基础设施/开发者工具（自部署有门槛）
│    → ① 托管云版（开源可自部署，云版收费）
│      参考：Plausible（$3.1M ARR/5人）、Cal.com
├─ 库/框架（嵌入用户产品）
│    → ② open-core：核心开源 + 企业特性付费（SSO/审计/RBAC/支持）
│      或 ③ 双许可：AGPL 免费自用 + 商业授权收费
├─ 高人气单人维护的包
│    → ④ sponsorware：赞助达标解锁新特性（Caleb Porzio 模式）
├─ 有受众后的方法论沉淀
│    → ⑤ 模板/脚手架销售（警示：受众先行，市场已饱和）
└─ 不想商业化 / 只求可持续
     → ⑥ 赞助（GitHub Sponsors/爱发电）+ 付费支持
```

## 第 2 步：工程实现——变现成本阶梯（宪法：L0 起步，按证据升档）

模式选型回答「卖什么」，阶梯回答「用什么工程形态卖」。读
`references/monetization-ladder.md`（四档完整实施细节），速查：

| 档 | 形态 | 开发成本 | 升档触发 |
|---|---|---|---|
| **L0 数字内容交付（默认）** | MoR 卖内容商品，原生交付，站点零改动 | ≈0 | 盗版扩散且实际影响收入 |
| L1 在线 key 解锁 | License API validate 解锁功能，~50 行 | 极低 | 需解锁功能/被破解且心疼 |
| L2 双仓保密 | `X`+`X-pro` 私有仓，加密包→R2 | 中 | 保密成刚需（B 端/高客单） |
| L3 离线租约 | ed25519 时限租约 | 高 | 桌面/强离线/客单 >¥100 |

**纪律**：不为想象中的盗版预建基建（「¥9.9 卖便利不卖保密」）；
先证据后基建——付费意向 ≥3 独立来源 + waitlist 冒烟通过，才动 L0。

> 阶梯回答「**何时**建 pro 仓」；建仓时「**怎么派生**」——A 依赖引用 / B 复制分叉 /
> GPL 阻断、上游同步纪律、外部贡献者授权边界 → `references/derivation-modes.md`。

## 第 3 步：付费墙位置设计（open-core 核心技艺）

**永远免费（开源侧）**：核心功能、个人/小团队规模、社区支持
**收费（商业侧）**，按优先级排：

| 收费点 | 逻辑 | 买单者 |
|---|---|---|
| 托管云（不用自己部署运维） | 省心溢价 | 想用不想管的团队 |
| SSO / 审计日志 / RBAC | 合规刚需 | 有采购流程的企业 |
| 规模上限（席位/用量） | 随成功付费 | 成长起来的用户 |
| 优先支持 / SLA | 风险对冲 | 不敢出事的关键业务 |
| 商业许可（去 AGPL 义务） | 法律避险 | 法务把关的公司 |

检验标准：**免费版用户越成功 → 越自然撞上收费点**（规模/合规/省心），而不是被人为掐脖子。

## 第 4 步：License 选择（立项即决定）

| License | 适用 | 商业影响 |
|---|---|---|
| MIT / Apache-2.0 | 想最大化传播采用 | 任何人可闭源商用（包括云厂商）——纯托管云模式够用 |
| AGPL-3.0 | 防云厂商白嫖服务化 | SaaS 使用也须开源衍生 → 逼需要闭源集成的客户买商业许可（双许可） |
| 双许可（AGPL + 商业） | open-core 主流 | 社区免费 + 企业付费双收 |
| Elastic/BSL 类 | 源可见但竞争限制 | 更激进，社区观感有成本 |

配套：CLA/贡献协议（保证双许可可行性——贡献授权给你）；仓库根 `LICENSE` + 商业版询价入口。

## 第 5 步：漏斗衔接检查（季度自检）

```
开源流量 → 商业转化的管道通不通？
[ ] README/docs 有商业版入口（但克制：1-2 处，别满屏推销）
[ ] 开源版内自然出现「需要 SSO/更大规模？」的升级提示点
[ ] repo → 定价页 点击有埋点（/growth-analytics 的转化指标）
[ ] 有一封自动邮件：重度使用者（N 天活跃）收到云版/Pro 介绍
[ ] 案例飞轮：开源 showcase 里的企业用户 → 商业版案例
```

**节奏建议**：先纯开源积累 3-6 个月受众与信任，再亮商业层——顺序反了社区会觉得被钓鱼。
商业层从 **L0 内容交付**起步（见第 2 步阶梯），按升档触发条件逐级演进。
发布时同步亮出路线（「核心永远开源，付费的是内容/省心/规模」），透明比事后解释便宜一百倍。

## 第 6 步：输出战略一页纸

```markdown
# 商业化战略：<项目>
模式：<选型 + 理由一句话>
工程档位：L<0-3>（<形态>；升档条件：<客观触发>）
免费侧：核心 + 个人规模 + 社区支持
付费侧：<收费点清单> · 定价档位（→ /pricing-design）
License：<选择> · CLA <是/否>
受众→付费漏斗：曝光(_) → 采用(_) → 活跃(_) → 云版试用(_) → 付费(_)
当前阶段：纯开源积累期 / 商业层预热 / 正式商业化的第 _ 季度
红线：核心价值永不收费 · 社区承诺透明 · 月固定成本 ≤ $10
```
