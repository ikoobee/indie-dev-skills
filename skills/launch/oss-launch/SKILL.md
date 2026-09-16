---
name: oss-launch
description: Executes the multi-channel open-source launch sequence — Show HN, Product Hunt, Reddit/X, awesome lists, and Chinese channels (V2EX, Juejin) — with per-channel copy templates and timing. Use when about to launch or promote an open-source project, seeking stars/traffic, or mentions "发布开源项目", "Show HN", "Product Hunt", "推广", "引流", "宣传项目". (开源发布/多渠道推广/引流)
---

# 开源项目发布（oss-launch）

## 触发场景

- 开源项目准备公之于众（README 已由 `/oss-readme` 就绪）
- 想要第一波 star/用户/反馈

## 核心原则

1. **发布是序列战不是单点**：同一周内多渠道依次引爆，互相导流。
2. **讲问题，不讲产品**：所有渠道的文案核心是「我遇到了 X 痛苦，这样解决的」——开发者社区对营销腔零容忍。
3. **发布后 48 小时是全程响应窗口**：每条评论都回，诚恳+具体。
4. PH/HN 的流量尖峰衰减快，**长尾靠 awesome lists + docs 教程 + 搜索**，两波都要做。

## 前置检查（缺一不发布）

- [ ] `/oss-readme` 完成：首屏一句话价值 + GIF + 2 分钟 quickstart
- [ ] **脱敏通过**：战略/交接/凭据等商业内容不在仓内**也不在 git 历史**（清单与自检命令 → `/oss-readme` 的 `references/sanitization.md`）
- [ ] LICENSE 存在；repo 公开；description/topics 填好
- [ ] 有一个可演示的活入口（demo 站/在线 playground/GIF）
- [ ] 基础 issue 模板在（来的流量会变 issue）

## 发布序列（建议一周节奏）

### 第 1 站 · Hacker News「Show HN」（周二~周四早晨，美东时间）

读 `references/hacker-news.md`（标题公式与应答策略）：

- 标题：`Show HN: <做了什么> — <解决什么问题>`，平实无形容词
- 首评自己补：为什么做、技术选择、局限
- **每条质疑认真回**，被踩也别争

### 第 2 站 · Product Hunt（HN 后 2-3 天，错峰）

读 `references/product-hunt.md`（物料清单与当日流程）：

- 物料：70 字 tagline、5 张截图、1 个 GIF/视频、maker 故事
- 提前 1-2 天约好 3-5 个真实支持者（不买票，刷票会被封）
- 当天 0 点起全程值守，maker 首评讲故事

### 第 3 站 · Reddit + X（与 PH 同期）

读 `references/reddit-x.md`：

- Reddit：先看版规！r/SideProject、r/selfhosted、领域细分版；发「开发故事」帖，链接放正文不在标题
- X：build-in-public 线程——过程截图 + 数据 + 教训，比「我发布了」有效 10 倍

### 第 4 站 · 中文渠道（面向国内用户时）

读 `references/china-channels.md`：

- **V2EX**：分享节点发开发故事（技术选型/踩坑），**社区极度反感硬广**，链接只在文末自然给出
- **掘金/SegmentFault**：技术深度文（实现原理向），不是产品文
- OSCHINA/电鸭等按需

### 第 5 步 · 长尾铺设（发布周之后持续）

- awesome lists PR：找 5-10 个相关 awesome 列表，按各自格式提 PR（一行描述+链接）
- docs 站 2-3 篇场景教程（Google 索引 → 长期流量）
- GitHub Profile README 挂上项目；相关 issue/discussion 里在**真正解决问题时**提及

### 第 6 步 · 复盘二波

发布一周后写复盘（「我如何拿到 1.2k star」），发到 indiehackers/X/V2EX——复盘文是可靠的第二波流量。

## 渠道文案适配表（同一件事的三种说法）

| 渠道 | 语气 | 结构 |
|---|---|---|
| HN | 克制技术流 | 问题→尝试→方案→局限 |
| PH | 产品故事流 | 痛点场景→演示→差异化→roadmap |
| Reddit/社区 | 平等分享流 | 我踩了坑→这么解决的→开源了，求拍砖 |

## 与其他 skill 的衔接

- 前置：`/oss-readme`；发布后流量消化：`/oss-community`（issue 分诊、贡献者）
- 数据回收：`/growth-analytics` 的 OSS 指标（star 增速、clone、转化）
- 若项目同时承载商业漏斗 → `/open-core-strategy` 决定发布时是否同时亮出云版/Pro 版
