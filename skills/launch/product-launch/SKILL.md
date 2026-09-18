---
name: product-launch
description: Runs the commercial product launch sequence — beta soft launch, public launch day, and the retrospective second wave — with launch-day checklists and monitoring. Use when launching a paid product or SaaS to the public, going from beta to GA, or mentions "产品发布", "正式上线", "beta", "软发布", "launch day". (商业产品发布/软发布/发布日)
---

# 商业产品发布（product-launch）

## 触发场景

- 商业产品（SaaS/付费工具）准备开放注册/开卖
- beta 转正式版

## 核心原则

1. **先软后硬**：beta 软发布暴露问题 → 修复 → 正式发布放大。跳过软发布 = 用最大流量测试最脆弱版本。
2. **发布日是数据起点不是终点**：当天只求不炸+接住流量，转化优化看次周数据（`/growth-analytics`）。
3. 商业发布的成败变量多了支付与信任——`/ship-check` 商务维不过关不发布。

## 三段式流程

### 第 1 段 · Beta 软发布（正式前 1-3 周）

- 渠道：友好小圈子（waitlist 前 20-50 人/熟人社区/Discord），**不扩散**
- 目标：跑通真实支付 5-10 单（对接 `/idea-validation` 阶段 4 的预售用户）
- 收口：修掉 P0/P1 问题；收集 3-5 条可用作社会证明的反馈（征得同意）
- beta 专属权益锁定早期用户（终身折扣/徽章）

### 第 2 段 · 正式发布日

对照 `references/launch-day.md`（完整时序清单），骨架：

**发布前夜**：
- [ ] `/ship-check` 五维全绿（尤其支付真实订单已验证）
- [ ] 版本三处一致 + tag/CHANGELOG 就绪（→ `/ship-check` 的 release-mechanics）
- [ ] `/pre-release-qa` 全量通过，回滚方案演练
- [ ] 素材齐：发布文案（PH/HN/社媒三版）、截图、早鸟价生效时间确认
- [ ] 告警上线：uptime + 错误率 + webhook 失败告警（对接 `/solo-ops`）

**发布日（按 PH 时区 0 点起）**：
- [ ] PH 提交 + maker 首评；支持者名单逐一通知
- [ ] HN（可选，产品类用 Show HN 讲解决问题过程）
- [ ] 社媒/邮件列表/waitlist 全量通知（错开 1-2 小时避免同一来源刷屏判定）
- [ ] **全天值守**：评论 30 分钟内回复；监控面板每小时看一眼
- [ ] 流量超预期预案：临时扩容/排队页（哪怕只是「限流+道歉文案」）

**发布日红线**：
- 发现支付/数据问题 → 立刻下购买入口，修好再开（丑闻 < 数据事故）
- 不当场改价格；异常数据先记录后分析

### 第 3 段 · 复盘与二波（发布后 1-2 周）

1. 数据复盘：流量来源 × 转化漏斗 × 首周留存（`/growth-analytics` 接管）
2. 用户首周反馈集中分诊（`/feedback-loop`）
3. **复盘文**：「我是如何发布 X 的（数据全公开）」——发 indiehackers/X/社区，稳定带来第二波流量
4. 未转化访客的召回动作：改进首屏价值主张 → 邮件通知 waitlist「大更新」

## 发布节奏速查

```
T-3周  beta 软发布（小圈子）
T-1周  收口：修复+证明素材+早鸟定价
T-1天  ship-check 全绿 + 告警 + 素材
T-0    PH/HN/社媒序列 + 全天值守
T+1周  数据复盘 + 反馈分诊 + 复盘文（二波）
T+2周  转入常规运营节奏（/growth-analytics 每周例程）
```

## 与其他 skill 的衔接

- 前置链：`/pricing-design`（档位）→ `/payments-setup`（支付）→ `/pre-release-qa` → `/ship-check` → 本 skill
- 发布后：`/growth-analytics`（数据）+ `/feedback-loop`（迭代）+ `/solo-ops`（值守）
- 若有开源版导流 → 与 `/oss-launch` 错峰 1-2 天，互相引用
