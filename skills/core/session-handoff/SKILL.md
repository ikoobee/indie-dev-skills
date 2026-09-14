---
name: session-handoff
description: Creates and reads structured session handoff notes so fragmented work sessions resume instantly without re-explaining project state. Use at the start and end of any working session, when the user says "save context", "wrap up", "下次继续", "交接", "保存进度", "恢复上下文", or when resuming work on an ongoing project. (会话交接/上下文恢复/进度笔记)
---

# 会话交接笔记（session-handoff）

## 触发场景

- **会话开始**：项目根目录存在 `HANDOFF.md` 时，主动读取并汇报状态
- **会话结束**：用户说「今天先到这」「下次继续」「保存进度」
- **任务中断**：长任务被截断，需要留存断点

## 核心原则

独立开发者的时间是碎片化的（通勤 20 分钟、晚上 1 小时、周末半天）。
每次重新解释「我做到哪了」消耗 10-15 分钟和大量上下文——这笔账累积起来非常可观。
**结构化交接笔记 = 把恢复成本降到 1 分钟以内。**

## 笔记格式

写入项目根目录 `HANDOFF.md`，**每次覆盖更新**（笔记是快照不是日志）：

```markdown
# HANDOFF —— <项目名>
> 更新时间：YYYY-MM-DD HH:mm · 会话时长：约 X 小时

## 现在在哪（一句话）
例：登录+许可证验证已完成，卡在支付 webhook 的重试验证

## 已完成（本会话）
- [x] 完成了什么（提交 hash / 文件位置）
- [x] 决定了什么（决策 + 一句理由）

## 进行中（未完成）
- 具体到文件/函数/行：`src/payments/webhook.ts:42` 的重试逻辑写了一半
- 当前卡点：是什么阻塞了（技术/待确认/等外部）

## 下一步（按优先级）
1. 立即要做的第一件事（具体到可直接动手）
2. 之后 2-3 件

## 关键决策记录（本会话新增）
- 选了 A 而不是 B，因为……（防止下次重新讨论）

## 环境与注意事项
- 需要/修改过的环境变量、测试账号、沙箱状态
- 已知但未修的坑（先跑得起来，回头再修）
```

## 工作流

### 会话开始时（检测到 HANDOFF.md）

1. 读取笔记
2. 向用户用 3 句话汇报：在哪 / 卡在哪 / 建议先做什么
3. 确认后直接从「下一步 1」开工，不重新探索项目

### 会话结束时

1. 回顾本会话实际发生的：完成/决定/遗留
2. 按上述格式**覆盖写** `HANDOFF.md`
3. 提示用户：笔记中是否含敏感信息（测试密钥等）→ 有则脱敏或加入 `.gitignore`（提供两者选项）
4. 一句话收尾：「下次会话直接说『继续』即可。」

### 长任务中断时

任务被压缩/截断前，主动留一份简化版笔记（哪怕只有「进行中」和「下一步」两节）。

## 使用建议

- `HANDOFF.md` 是否入库：单人项目建议**入库**（换机器也能续）；含敏感内容则 gitignore
- 与 `/scope-cutter` 的 `SCOPE.md` 分工：SCOPE 记录「该做什么」，HANDOFF 记录「做到哪了」
- 养成习惯：每个工作块结束（哪怕只干了 20 分钟）都花 1 分钟更新
