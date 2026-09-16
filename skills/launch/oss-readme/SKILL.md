---
name: oss-readme
description: Engineers the README as a conversion-optimized landing page for open-source projects — one-sentence value, GIF demo, badges, sub-2-minute quickstart, and GitHub SEO (repo name, description, topics, bilingual). Use when creating or improving a README for an open-source repo, optimizing GitHub visibility, or mentions "README", "开源项目门面", "GitHub SEO", "star 少", "仓库描述", "topics". (README工程/GitHub SEO/开源门面)
---

# 开源 README 工程（oss-readme）

## 触发场景

- 新开源项目写 README / 老 README 重构
- star 少、搜索不到、转化差
- 规划仓库名、description、topics

## 核心原则

1. **README 是 star 转化率最高的页面**——访客 10 秒内决定去留，首屏决定一切。
2. **GitHub SEO 三件套 = 仓库名 + description + topics**。这是 GitHub/Google 索引的真实来源，README 里的 meta 标签无效。
3. **Quickstart 必须 2 分钟内可复制粘贴跑通**。跑不起来的 star 是无效社交货币。
4. 英文主版本 + `README.zh-CN.md`（或反之），顶部放语言切换链接。

## 第 1 步：GitHub SEO

- **仓库名**：可搜索的关键词组合（`nextjs-boilerplate` 型），不是项目绰号（`magic-tool` ✗）
- **description**：一句「是什么 + 给谁 + 最大卖点」，含目标搜索词（≤120 字符）
  - ✗ `A cool tool` → ✅ `Calculate optimal container loading plans — cut shipping costs 15% (CLI + Web)`
- **topics**：5-10 个，混合大类（`cli`、`tool`）与精确词（`container-loading`、`logistics`）
- **About 栏**：填 website（docs/官网）+ releases，它是仓库页唯一的出站链接位
- **建仓粘贴包**：立项/建仓时 AI **主动**生成「仓库名候选 + 中英 description + topics」供网页建仓粘贴，一处生成四处同步（GitHub/README/package.json/PROJECTS.md）→ `references/description-kit.md`

## 第 2 步：README 结构模板

````markdown
# <项目名>

> <一句话价值主张：帮谁、干什么、凭什么比现有方案好>

[badges: CI 状态 | 版本 | license | star]

![](docs/demo.gif)          ← 15-30 秒真实操作录屏，比千字说明有效

三段式卖点（每条一个 ✦，说结果不说功能）

## Quick start（≤2 分钟，可复制）

```bash
npx your-tool init
```

（安装失败的兜底说明一行：Node ≥ 20 / 常见问题链接）

## Why <项目名>（与主流替代品的差异表，3-4 行）

## Documentation（链接到 docs 站或 /docs）

## Contributing（指向 CONTRIBUTING.md，标注 good first issue）

## License · Roadmap · Sponsors/支持
````

> 完整规范自检表：章节必备矩阵（按库/CLI/Web 分型，License 必须最后一节）、截图是否需要的判定、赞赏双体系 → `references/section-spec.md`

## 第 3 步：内容红线

- ❌ 首屏放长篇「为什么我做这个」的故事（挪到底部或博客）
- ❌ 徽章超过一行、GIF 超过 3 个（加载慢=流失）
- ❌ Quickstart 前置任何非必需配置（账号/密钥能免则免）
- ✅ 截图/GIF 用真实界面，不用概念图
- ✅ 差异表诚实，不贬低竞品
- ❌ 仓库出现战略文档、内部交接、收入数据、凭据等商业/敏感内容——README、docs、git 历史都算，六类禁放清单与自检命令 → `references/sanitization.md`

## 第 4 步：配套文件

- `CONTRIBUTING.md`、issue 模板 → `/oss-community`
- docs 站（可选）：GitHub Pages/Astro，**教程型内容会被 Google 索引**，是长尾流量入口；初起步用 `/docs` 目录+索引页即可
- `FUNDING.yml`：赞助入口（GitHub Sponsors）；中文受众加微信/支付宝双码——位置与克制原则见 `references/section-spec.md`

## 输入/输出示例

**输入**：「我的集装箱装载计算 CLI，功能挺强但 star 只有 23」

**输出**：诊断（首屏无 GIF、quickstart 要配环境变量、description 是空的）→ 重写 description 与 topics → 产出新 README（demo GIF 占位 + 30 秒 quickstart + 差异表）→ 建议发布动作转 `/oss-launch`。

## 与其他 skill 的衔接

- README 就绪是 `/oss-launch` 的前置条件
- docs 站教程 → 长尾 SEO；showcase 页 → `/oss-community`
