---
name: mvp-scaffold
description: Picks the right scaffold for an MVP via a decision tree (static site, TS fullstack SaaS, library, mobile, desktop, browser extension, or AI app), then generates the project skeleton with tests and env templates configured. Use when starting a new project, choosing a tech stack, or mentions "新项目", "起项目", "脚手架", "技术选型", "初始化项目", "scaffold", "桌面应用", "浏览器扩展". (项目脚手架/技术选型/新项目初始化)
---

# MVP 脚手架（mvp-scaffold）

## 触发场景

- 新项目立项（`/scope-cutter` 产出 SCOPE 之后）
- 技术选型纠结
- 生成项目骨架快速开工

## 核心原则

1. **MVP 选型服务于 2-4 周交付**，不服务于简历。选你最熟的，不选最潮的。
2. **复杂度预算**：能静态不动态，能单体不分服务，能托管不自建。
3. 骨架完成 = 「跑得起来 + 测试就位 + 环境变量模板 + README 有跑法」四件事齐。

## 第 1 步：选型决策树

```
这个 MVP 的形态是？
├─ 展示/内容/工具站（无登录无支付）
│    → 静态路线：Astro 或 HTML+Tailwind，零构建依赖更佳
│      托管：Cloudflare Pages / Vercel / GitHub Pages（免费层）
│
├─ SaaS（有账号/订阅/数据库）
│    → 全栈路线：Next.js + Supabase + Tailwind
│      认证/数据库/存储/RLS 一站式，免后端运维
│      托管：Vercel；邮件：Resend；错误：Sentry
│
├─ 库/CLI/SDK
│    → TS 包路线：tsup 构建 + Vitest 测试 + changesets 版本
│      发布：npm；文档：README 起步，有用户再上 docs 站
│
├─ 移动应用
│    → Flutter（一套代码双端，个人维护成本最低）
│      纯 iOS 且重原生体验（相册/摄像头/小组件类）→ SwiftUI 单端起步更省
│      后端按需：Supabase 或轻量 NestJS
│
├─ 桌面应用（本地数据/强离线/高客单）
│    → Tauri（Rust 壳 + Web 前端，体积内存远优于 Electron）
│      分发：官网安装包 + 更新 feed；应用商店（MS Store/MAS）按需再进
│      对应 /open-core-strategy 阶梯的 L3 离线租约场景
│
├─ 浏览器扩展（轻量工具/流程增强，商店自带分发流量）
│    → WXT 框架或原生 Manifest V3，Chrome/Edge 同构，Firefox 按需
│      商店：Chrome Web Store（$5 一次性注册）+ Edge Add-ons；审核约 1-7 天
│
└─ AI 应用（调用大模型 API）
     → 在全栈路线上叠加：AI SDK（Vercel）统一多模型
       密钥走服务端代理，永远不下发前端
       成本控制/prompt 管理/非确定性 QA → references/ai-app.md
```

选型冲突时问一句：**「哪条路线让我下周就能给真实用户演示？」**

## 第 2 步：生成骨架（以全栈路线为例）

> 开工守卫：目标目录已存在同名项目 → **停下来问用户，严禁覆盖**。

1. `create-next-app`（TS + App Router + Tailwind）或等价脚手架
2. Supabase 项目 + `supabase/config.ts` 客户端封装；`.env.example` 写全所有变量
3. 认证中间件 + 受保护路由示例页（可跑通的样板）
4. Vitest + Testing Library 就位，一个示例测试证明管线通
5. `README.md`：`本地跑起来` 三行命令以内
6. git init + 首次提交；`.gitignore` 覆盖 `.env*` + 非必要本地文件（`CLAUDE.md`、`HANDOFF.md`、`tools/`、`google*.html`——只留本地，不入版本库）
7. `.github/workflows/ci.yml`（lint + test 最简流水线）——**commercial 同样必须有**：私有仓没人看见挂掉，没 CI 风险更大；留意 Actions 免费分钟配额
8. 目录约定（保持浅层）：

```
src/
├── app/          # 路由与页面
├── components/   # UI 组件（shadcn/ui 优先复制引入）
├── lib/          # 业务逻辑（纯函数，便于测试）
└── tests/        # 测试
```

## 第 3 步：启动即埋的三个钩子

- **错误上报**：Sentry（或自托管 GlitchTip）DSN 进 `.env.example`
- **分析**：Plausible/Umami 一行脚本位（上线前 `/ship-check` 会终检）
- **HANDOFF.md**：首次交接笔记占位（对接 `/session-handoff`）

## 第 4 步：开工检查

- [ ] **模式声明**：项目 CLAUDE.md 顶部写 `mode: oss | commercial | hybrid` 与
      `cost-cap: $10/mo`（模板见 indie-dev-skills `templates/`；hybrid 的工程实现
      指向 `/open-core-strategy` 的成本阶梯，**默认 L0，不预建变现基建**）
- [ ] **描述三件套已生成**：建仓粘贴包（仓库名候选 + 中英 description + topics）已产出，供 GitHub 网页建仓时粘贴；README/package.json 已写入 canonical 版（公式与模板 → `/oss-readme` 的 `references/description-kit.md`）
- [ ] License 按模式处置：oss → 生成 `LICENSE` 全文（默认 MIT）；commercial → **不放 LICENSE 文件**，README 注明 `Proprietary — All rights reserved`
- [ ] `npm run dev` 本地跑通
- [ ] 测试命令跑通（1 个示例测试）
- [ ] `.env.example` 与 README 三行启动法齐全
- [ ] git 首次提交完成
- [ ] 从 SCOPE.md 挑第一个功能 → 进入 `/tdd-workflow`

## 输入/输出示例

**输入**：「做个会员制的周报聚合工具」

**输出**：判定 SaaS 形态 → Next.js+Supabase 全栈路线 → 生成含认证样板+示例测试+env 模板的骨架 → 指出第一个 TDD 目标（「抓取一个 RSS 源并去重」）。

## 与其他 skill 的衔接

- 上游：`/scope-cutter`（范围）；下游：`/tdd-workflow`（实现循环）
- 商业项目随后接 `/payments-setup`；开源项目随后接 `/oss-readme`
