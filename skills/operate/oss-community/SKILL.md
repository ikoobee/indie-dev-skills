---
name: oss-community
description: Builds and runs the open-source community layer — CONTRIBUTING guides, issue triage workflow, good-first-issue labeling, contributor recognition, and a showcase page that compounds adoption. Use when managing issues/PRs/contributors for an open-source project, writing community files, or mentions "社区", "贡献者", "issue 处理", "CONTRIBUTING", "PR 审查", "开源运营". (开源社区运营/贡献指南/issue分诊)
---

# 开源社区运营（oss-community）

## 触发场景

- 开源项目发布后，issue/PR 开始进来
- 搭建社区文件（CONTRIBUTING/模板/行为准则）
- 想把用户变成贡献者、把项目变成生态

## 核心原则

1. 开源项目的复利资产不是代码，是**社区**——issue 响应速度和 PR 合并率直接决定第二个贡献者会不会来。
2. **第一个贡献者的体验决定第十个**：好第一贡献（good first issue）+ 明确指南 + 快速友好 review。
3. showcase 页是隐藏增长引擎：用户的作品反向给你引流（内容复利）。

## 社区文件套件（一次性搭好）

```
.github/
├── CONTRIBUTING.md        # 怎么提 issue/PR、开发环境、行为预期
├── CODE_OF_CONDUCT.md     # 行为准则（模板即可，但必须有）
├── SECURITY.md            # 支持版本表 + 私密报告渠道（优先 GitHub private security reporting）
├── ISSUE_TEMPLATE/
│   ├── bug_report.md      # 复现步骤/环境/期望实际
│   └── feature_request.md # 场景优先：遇到什么问题，而非要什么功能
└── PULL_REQUEST_TEMPLATE.md  # 改了什么/为什么/测试/截图
```

CONTRIBUTING 写作要点：**短**（一屏内）+ 命令可复制 + 「不确定就直接开 issue 问」的低门槛邀请。
两条硬规则：① **必须含 "inbound = outbound" 授权声明**（贡献按现有 license 授权给你——为未来商业化/再许可保留灵活性，细节见 `/open-core-strategy` derivation-modes）；② 环境/测试命令**从项目真实 README/Makefile/package.json scripts 提取，禁止编造**——贡献者跑不通第一条命令就不会有第二条。

## issue 分诊流程（每周 2-3 次，每次 20 分钟）

```
新 issue → 五分法：
1. 🐛 bug 且可复现      → 标 bug + 优先级，能 30 分钟修的当场修
2. 🤔 信息不足          → 请模板补全，标 awaiting-info，14 天无回应自动关
3. 💡 功能请求          → 标 enhancement，回复「进 roadmap 评估」不承诺
4. ❓ 使用问题          → 回答后转 discussion（GitHub Discussions 开起来）
5. 🗑️ 重复/无效         → 礼貌关闭并链接原帖

响应速度目标：48 小时内至少有一个人工回复（哪怕是「本周看」）。
```

## PR 审查姿态

- 24-48 小时内响应；小 PR（文档/测试）**快速合并**给贡献者正反馈
- Review 三层反馈分开标：🚧 阻断（必须改）/ 💬 建议（可不改）/ 🤩 赞赏
- 不符合模板 → 给模板链接引导重提，不直接关
- 自己改不如教对方改：「这里建议 X，你可以试试」——培养长期贡献者

## good first issue 机制

- 常备 3-5 个打 `good first issue` 标签的任务（文档错字/小 bug/缺测试）
- 描述写到「新人可独立完成」的程度：背景 + 改哪里 + 验收标准
- 贡献指南互相引用（issue 里直接贴 CONTRIBUTING 链接）

## 贡献者认可（低成本高回报）

- README 的 Contributors 墙区（自动生成：`all-contributors` bot）
- Release notes 按贡献者署名（`git log --format='%an'` 汇总）
- 年度/里程碑感谢帖（X/博客），点名感谢活跃贡献者

## Showcase 页（内容复利引擎）

- README/docs 建「谁在用」区：用户提交 PR 添加自己项目（一行：logo+名称+一句话）
- 提供提交模板降低门槛；主动邀请典型用户上榜
- 每收录一个 = 一个潜在的自来水传播者

## 运营节律（对接 `/growth-analytics`）

- 每周看：新增 issue/PR 数、首响应时长、PR 合并率、重复贡献者占比（30%+ 健康）
- 每月：newsletter/release notes 汇总进展，喂给订阅者
