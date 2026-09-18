---
name: feedback-loop
description: Closes the user feedback loop — collect from all channels, triage with a revenue-first priority rule, ship, then notify requesters with "you asked, we shipped" changelogs that drive retention. Use when handling user feedback/feature requests, planning iteration priorities, writing changelogs or release notes, or mentions "用户反馈", "需求收集", "功能请求", "changelog", "更新日志", "迭代计划", "roadmap". (反馈闭环/迭代优先级/更新日志)
---

# 用户反馈闭环（feedback-loop）

## 触发场景

- 收到用户反馈/功能请求，决定做不做
- 规划下个迭代
- 写 changelog / release notes

## 核心原则

1. **反馈是免费的产品顾问**，但执行顺序不能被它绑架——用户说想要 X，痛点往往是 Y。
2. **「你提的已上线」是独立开发者性价比最高的留存动作**：被听见的感觉直接转化为续费与好评。
3. 反馈必须**闭环**：收集 → 决策 → 上线 → 通知提出者。断在任何一环，下一条反馈就没了。

## 第 1 步：收集（把散落的反馈归拢）

渠道与归宿：

| 渠道 | 归宿 |
|---|---|
| 支持 email / 站内反馈入口 | 统一转发到反馈库 |
| GitHub issue（`enhancement`） | 自动归位 |
| 社区（Discord/微信群） | 每周人工搬运入库 |
| 退订/取消问卷 | 单独标记（churn 原因） |

轻量反馈库选项：GitHub Projects 看板 / Featurebase / UserJot（免费层够用）。
每条记录统一格式：`[原话] [谁说的/是否付费用户] [渠道] [日期]`。

## 第 2 步：分诊（四分法）

```
反馈 →
1. 🐛 bug             → 立即进修复队列（付费用户的 bug 最高优先）
2. 🧱 摩擦            → 现有功能用得难受 → 上手/交互优化，优先级高
3. 💡 请求            → 新功能诉求 → 进评估（见第 3 步）
4. 💌 表扬            → 回信感谢 + 请求评价/推荐（社会证明素材）
```

## 第 3 步：优先级（收入阻塞优先）

评估功能请求的三个问题（问数据不问嗓门）：

1. **阻塞收入吗**？（付费用户/高意向用户说「有 X 我就买/续费」→ 最高）
2. **多少人要**？（≥3 个独立来源的同类请求才立项；1 个用户的强烈请求 ≠ 需求）
3. **契合主航道吗**？（`/scope-cutter` 的核心假设方向；不契合的礼貌进冰箱）

输出公开 roadmap（三列：做过的 / 在做的 / 考虑的），用户能看到自己的反馈出现在「考虑中」——闭环的中间态也是留存。

## 第 4 步：上线 + 通知（闭环的临门一脚）

changelog 条目结构：

```markdown
## v1.4.0 —— 2026-09-XX
### ✨ 你提的，上线了
- **批量导出** —— 来自 @userA、@userB 等 5 位的请求（#102, #131）
### 🛠 改进
- 上传大文件时进度条不再假装卡住（摩擦类）
```

- **安全修复措辞红线**：客户可见的 changelog 只写「修复安全问题」，**不写漏洞细节**（防被用于定位攻击面 → `/ship-check` release-mechanics）
- **逐个通知提出者**：邮件/站内信「你 3 月提的批量导出上线了」——这是转化率最高的一封邮件
- 工具自动化：Feedback 类工具多自带「shipped 通知」；手动维护则用反馈库标签触发
- changelog 固定 URL（`/changelog`）+ 订阅入口；release notes 同步 GitHub Releases

## 迭代节奏（对接其他 skill）

```
每周（30min）：反馈入库 + 分诊（/growth-analytics 回顾同场做）
每两周：迭代计划（优先级三问）→ 进入 /tdd-workflow 开发
每次发版：changelog + 提出者通知 + ship-check 增量过检
每季：冰箱清点（用户还在要吗？要 → 解冻；不要 → 删除）
```

## 反话处理（用户说的 ≠ 用户要的）

| 用户说 | 通常真实含义 | 对策 |
|---|---|---|
| 「加个导出 Excel」 | 我要把数据拿走/给别人看 | 通用导出或分享链接可能更对 |
| 「能不能便宜点」 | 价值感知不足，不一定是价格 | 强化价值展示/改档位，先别降价 |
| 「做个 App 吧」 | 移动场景用得难受 | 响应式 PWA 先验证 |
| 「要是有 XX 功能就好了」 | 顺手一说 | 等第二次独立出现再评估 |
