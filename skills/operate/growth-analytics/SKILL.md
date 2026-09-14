---
name: growth-analytics
description: Sets up the metric system and weekly review routine for both commercial products (net MRR, churn cohorts, activation, funnel) and open-source projects (star velocity, PR merge rate, repo-to-paid conversion). Use when deciding what to track, installing analytics, reviewing weekly numbers, diagnosing growth or churn problems, or mentions "指标", "数据", "转化率", "churn", "留存", "MRR", "埋点", "增长". (指标体系/数据回顾/增长分析/留存诊断)
---

# 增长指标与数据回顾（growth-analytics）

## 触发场景

- 给产品定指标体系 / 设计埋点
- 每周数据回顾例程
- 「数据不行，问题出在哪」的诊断

## 核心原则

1. **指标服务决策**：每个指标必须挂一个「如果它变坏我会做什么动作」。挂不上动作的指标是装饰。
2. 单人产品的看板就四个数，多了是自欺。**少而关键 > 全而没人看**。
3. 数据回顾是周例程不是情绪波动源：固定时间、固定格式、先记录再判断。

## 指标体系

详细定义与基准见 `references/metrics.md`。速览：

### 商业产品周看板（四数）

| 指标 | 回答 | 危险信号 |
|---|---|---|
| **净 MRR 变化**（新增-流失-降级+升级） | 本周真的在增长吗 | 连续 2 月为负 |
| **churn**（按注册队列看） | 产品留得住人吗 | 月 churn > 5%（早期） |
| **激活率**（注册→完成核心动作） | 新用户上手顺吗 | < 40% 说明 onboarding 有坑 |
| **转化漏斗**（访客→注册→激活→付费） | 哪一步漏得最狠 | 逐周对比找突变 |

### 开源项目周看板（四数）

| 指标 | 回答 | 危险信号 |
|---|---|---|
| star 增速（周新增，看趋势不看总量） | 曝光→兴趣转化 | 发布 4 周后归零=无长尾 |
| clone / 下载量 | 真实使用意愿 | star 涨 clone 不涨=围观型项目 |
| PR 合并率 + 重复贡献者占比 | 社区健康 | 重复贡献者 < 30% |
| repo → 付费页/云版 转化 | 引流漏斗通不通 | 有流量零点击=衔接断（→ `/open-core-strategy`） |

### 关键决策规则（写死，对抗情绪）

- **连续两个月净 MRR 负增长 → 冻结新功能，全力修留存**（对照 churn 队列找流失原因）
- 激活率 < 40% → 优先改 onboarding，不做拉新（漏桶先补洞）
- 每次问新付费用户「怎么找到我们的」——积累暗漏斗数据

## 埋点设计（防膨胀）

- 工具：Plausible / Umami（轻+隐私友好）或 PostHog（要漏斗细查时）
- **只埋关键事件**：注册、激活（完成核心动作）、升级付费、取消。别超过 10 个事件
- 命名规范：`对象_动作`（`project_created`），不造同义事件（`signup` vs `user_registered`）
- 事件定义记在 `docs/metrics.md`，防止半年后自己看不懂

## 每周回顾例程（30 分钟，固定模板）

```markdown
# 周数据回顾 <日期>
## 四数（vs 上周）
- 净 MRR：$X（↑/↓$Y）
- churn：x%（队列 N 的流失集中在第_周）
- 激活率：x%
- 漏斗：访客 A → 注册 B (A的x%) → 激活 C → 付费 D
## 本周最大异常 + 我的解释（假设）
## 下周唯一焦点（一个）：
  例：激活率掉到 31% → 假设是注册邮件延迟 → 下周修+观察
## 决策规则触发情况：未触发 / 已触发（动作）
```

回顾产物存 `docs/reviews/` 目录，月度回看假设命中率。

## 诊断流程（数据差时）

1. 定位漏斗断点（访客少 = 获客问题 → `/oss-launch`/内容；激活低 = 上手问题；付费低 = 价值/定价问题 → `/pricing-design`）
2. churn 诊断：按队列×流失周数画表——集中第 1 周流失 = 期望错配（营销过度承诺）；第 4-8 周 = 价值不足或竞品迁移
3. 退订/取消时弹一个可选单选题（太贵/用不上/换 X/其他），季度汇总

## 与其他 skill 的衔接

- 埋点在 `/ship-check` 分析维终检；发布后数据回收进本例程
- OSS 指标的社区部分 ↔ `/oss-community`；转化衔接 → `/open-core-strategy`
