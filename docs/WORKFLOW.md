# 完整开发流程手册（WORKFLOW）

> 五阶段 × 双漏斗的执行手册：一个想法从出现到变成持续收入的全路径，
> 外加日常碎片会话循环与每周运营例程。

## 目录
- [总览图](#总览图)
- [阶段〇：想法验证](#阶段〇想法验证)
- [阶段一：设计](#阶段一设计)
- [阶段二：开发](#阶段二开发)
- [阶段三：测试](#阶段三测试)
- [阶段四：上线](#阶段四上线)
- [阶段五：运营](#阶段五运营)
- [日常循环（每次会话）](#日常循环每次会话)
- [每周例程（30-60 分钟）](#每周例程)
- [速查表：我想做 X 用什么](#速查表)

## 总览图（v2.1：演化模型）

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

**模式声明约定**：每个项目 CLAUDE.md 顶部声明 `mode: oss | commercial | hybrid`
与 `cost-cap: $10/mo`（mvp-scaffold 第 4 步落章）。所有 skill 读此声明走对应分支，
不再各自推断；模式可以演化（oss → hybrid），演化动作由 `/open-core-strategy` 的
阶梯 runbook 承载，**改声明需同步更新战略一页纸**。

## 阶段〇：想法验证（1-2 周）

**产出**：GO / 迭代 / NO-GO 判定 + 用户原话素材库

1. `/idea-validation` 阶段 0 快速过滤（谁/痛点/渠道/为什么是你）
2. 社区研究：找过去时抱怨、3-5 个访谈
3. `/landing-page` 生成 waitlist 页 → 冒烟测试（15-25% = 强信号）
4. 预售/定金（金标准：1-2 周 5-10 单 = GO）

> 反模式：跳过验证直接写代码「先做出来再说」——那是用 3 个月换一个已知的答案。

## 阶段一：设计（几天）

**产出**：SCOPE.md + 设计令牌 + （商业）定价方案

1. `/scope-cutter`：价值主张 → 关键假设 → 周末测试 → 功能分箱 → `SCOPE.md`
2. **交互存疑时**：`/proto-mock` 单文件原型（≤3 屏，30 分钟丢弃式）让用户先操作验证
3. `/ui-ux-design`：定令牌（色/字/距/角），选字体，防模板脸清单
4. 分叉：
   - **开源**：`/oss-readme` 规划仓库名/description/topics（此刻定，别发布前才想）
   - **商业**：`/pricing-design` 定模式与档位；`/landing-page` 做正式着陆页

## 阶段二：开发（2-4 周）

**产出**：可运行的 MVP（测试全绿）

1. `/mvp-scaffold`：决策树选路线 → 骨架（测试+env 模板+README 三行启动法）
2. `/tdd-workflow`：严格 Red-Green-Refactor 循环，逐条实现 SCOPE 验收标准
   - 功能完成 → 内置 `/code-review`；涉及鉴权/支付 → 内置 `/security-review`
3. **商业项目**：`/payments-setup` 渠道决策树 → 对应渠道集成（验签+幂等+四事件）
4. 里程碑式提交；每天结束 `/session-handoff` 保存进度

## 阶段三：测试（发布前 2-3 天）

**产出**：QA 报告（GO 判定）+ 干净的依赖

1. `/pre-release-qa`：关键路径人工过 → Playwright E2E（5-8 条）→ 跨端视口
   → **支付沙箱全生命周期**（7 场景，Test Clocks 加速）；AI 产品加跑 AI 输出专项（第 5 步）
2. `/dep-audit`：安全漏洞 + License 合规（商业项目 GPL/AGPL = 阻断）+ 未用依赖清理
3. 回归清单逐项打勾（环境变量/会话过期/权限边界/回滚方案）

## 阶段四：上线（1 周）

**产出**：五维全绿的发布 + 多渠道曝光

1. `/ship-check`：五维终检（技术/SEO/分析/合规/商务）→ 全绿才 GO
2. 分叉：
   - **开源**：`/oss-launch` 序列 —— Show HN →（2-3 天后）PH → Reddit/X → awesome lists → 中文渠道 → 长尾铺设 → 复盘二波
   - **商业**：`/product-launch` —— beta 软发布（1-3 周）→ 正式发布日（`references/launch-day.md` 时序）→ T+7 复盘二波
3. 双项目联动时错峰 1-2 天，互相引用

## 阶段五：运营（持续）

**产出**：数据驱动的迭代 + 增长的受众 + 稳定的服务

- `/oss-community`：每周 issue 分诊（20 分钟×2-3 次）、PR 快响应、showcase 积累
- `/growth-analytics`：四数周看板 + 每周回顾（见下）+ 决策规则
  （连续 2 月净 MRR 负 → 停功能修留存）
- `/feedback-loop`：反馈入库分诊 → 双周迭代 → 「你提的已上线」通知
- `/solo-ops`：告警值守 + 月度成本审查 + 季度备份演练
- `/open-core-strategy`：季度漏斗自检（repo→云版→付费转化通不通）

## 日常循环（每次会话）

```
会话开始
  └→ 有 HANDOFF.md？→ 读 → 3 句话汇报 → 从「下一步 1」直接开工
会话中
  └→ 实现功能：/tdd-workflow 循环（Red 检查点 → Green 检查点 → Refactor → commit）
  └→ 临时想法/新功能请求：/scope-cutter 分箱，别顺手做
会话结束
  └→ 「保存进度」→ /session-handoff 覆盖写 HANDOFF.md
```

## 每周例程

固定一个时间（建议周五下午或周一早），60 分钟三段：

```
① 数据回顾（30min）——/growth-analytics
   四数 vs 上周 → 最大异常+假设 → 下周唯一焦点 → 决策规则检查
② 反馈整理（15min）——/feedback-loop
   新反馈入库 → 四分法分诊 → 高优先进下双周迭代
③ 运维巡检（15min）——/solo-ops
   错误趋势 + 存活率扫一眼；（每月）成本审查；（每季）备份演练+依赖审计
```

## 速查表

| 场景 | 用什么 |
|---|---|
| 有个新想法 | `/idea-validation` |
| 想快速做个可点击原型验证交互 | `/proto-mock`（≤3 屏，30 分钟丢弃式） |
| 想开工但功能太多 | `/scope-cutter` |
| 新项目起骨架 | `/mvp-scaffold` |
| 写一个功能 | `/tdd-workflow` → 完成后内置 `/code-review` |
| 界面太丑 | `/ui-ux-design` |
| 怎么收钱 | `/pricing-design` → `/payments-setup` |
| 要上线了 | `/pre-release-qa` → `/dep-audit` → `/ship-check` |
| 发版/打 tag/registry 发布 | `/ship-check`（GO 后走 release-mechanics） |
| 开源没人看 | `/oss-readme` → `/oss-launch` |
| 产品要发布 | `/product-launch` |
| star 涨但没转化 | `/open-core-strategy` |
| 数据不知道看什么 | `/growth-analytics` |
| 用户提了一堆需求 | `/feedback-loop` |
| 半夜告警响了 | `/solo-ops`（runbook） |
| 今天收工 | `/session-handoff` |
