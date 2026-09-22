---
name: ship-check
description: Final pre-deployment gate checking five dimensions — technical config, SEO, analytics, legal/compliance, and commerce — before anything goes live. Use right before every deploy or release, when the user says "准备上线", "部署前检查", "发布检查", "上线清单", "ship it", or after pre-release QA passes. (部署前检查/上线清单/发布终检)
---

# 部署前检查（ship-check）

## 触发场景

- 每次部署/发版前的最后一道闸门（`/pre-release-qa` 通过之后）
- 用户说「准备上线」「检查一下能不能发」

## 核心原则

1. 独立开发者最常见的翻车不是大 bug，是**「忘了配置环境变量」「漏了错误处理」「没有隐私政策」**这类机械遗漏——清单就是解药。
2. 五维全绿才 GO；任何一维有阻断项 = NO-GO，修完重跑。
3. 检查的是**配置与存在性**，行为正确性归 `/pre-release-qa`。

## 检查流程

对照 `references/checklist.md`（可打勾的完整版）逐维过：

### 维度一：技术

- [ ] 环境变量：生产值逐项就位（`.env.example` 对照，无占位符残留）
- [ ] 错误处理：全局 error boundary + 上报（Sentry DSN 已配，先发一笔测试事件）
- [ ] 限流：登录/注册/API 路由有限流（简单内存/IP 级即可）
- [ ] 安全 headers：HTTPS 强跳、CSP 基线、CORS 白名单（非 `*`）
- [ ] 备份：数据库有自动备份（托管商默认 or cron dump）
- [ ] 回滚：上一版本 tag/镜像在，回退步骤 ≤3 步

### 维度二：SEO

- [ ] 每页独立 title + meta description（非全站同文案）
- [ ] OG image + twitter card（1200×630，真图不是占位）
- [ ] `sitemap.xml` + `robots.txt`，canonical 无冲突
- [ ] favicon 全套（含 apple-touch）
- [ ] Google Search Console 验证 + 提交 sitemap
- [ ] 结构化数据（产品/文章 schema）

### 维度三：分析与隐私

- [ ] 分析就位：Plausible/Umami/GA4（自托管优先考虑 GDPR）
- [ ] 关键事件埋点：注册/激活/付费（对接 `/growth-analytics` 的指标体系）
- [ ] **隐私政策 + 服务条款页面上线**（法律必需，非可选；最小可用骨架与 PIPL/GDPR 基线 → `references/legal-templates.md`）
- [ ] cookie 用于追踪时有同意提示（欧盟流量）
- [ ] 数据处理与声明的用途一致（收集最少化）

### 维度四：合规（商业项目加严）

- [ ] 开源项目加严：仓内与 git 历史无战略文档/内部文档/收入数据/凭据等商业内容（六类禁放清单 + 自检命令 → `/oss-readme` 的 `references/sanitization.md`）
- [ ] 退款政策页 + 定价页与结账页一致
- [ ] 国内服务：ICP 备案号放页脚（域名在大陆机房必须）
- [ ] 用户数据：PIPL/GDPR 基线——明示收集项、可导出、可删除
- [ ] 发票/收据流程（渠道自带则确认邮箱正确）

### 维度五：商务与交付

- [ ] 支付生产链路：真实小额订单打过一笔并退款（对接 `/payments-setup` 第 3 步）
- [ ] 事务邮件四件套：欢迎/收据/重置密码/取消确认（发件域名 SPF/DKIM 配好，进收件箱不进垃圾箱）
- [ ] 支持渠道可达：邮箱/Discord/微信群至少一个，页脚有入口
- [ ] 状态页或监控告警接线（对接 `/solo-ops`）

### 每次发布都跑 vs 首次上线才跑

- **每次**：维度一全项 + 改动相关项
- **首次**：五维全量（首次通过后，把结果存为 `SHIP-CHECKLIST.md` 供后续增量对照）

## 输出：GO / NO-GO 报告

**双态判定**（实测教训）：区分「本地 GO」（代码与配置就绪）与「公网 GO」（可公开访问）。
大量场景是前者就绪、后者还差部署资产（favicon/域名/GSC）——分开判定避免
「GO 了却忘了其实还没上线」或「因为没部署而反复重跑全量检查」。

```markdown
# Ship Check：<项目> <日期/版本>
## 五维结果：技术 ✅ · SEO ✅ · 分析 ⚠️ · 合规 ✅ · 商务 ❌
## 阻断项（必须修复）：
  1. 隐私政策页 404 → 阻断，路径 /privacy 未创建
## 建议项（可带病发布，记录跟进）：
  1. apple-touch-icon 缺失
## 判定：本地 GO / 公网 NO-GO（差部署资产清单）→ 补齐后只重跑相关项
```

## 发版执行（GO 之后）

GO 只回答「能不能发」；怎么切版本见 `references/release-mechanics.md`：
版本三处一致（包元数据 = CHANGELOG = tag）→ CHANGELOG 轮转 → tag + GitHub Release
→ registry 发布（先看不可撤销性表）→ 回滚走阶梯（未传播删 tag 重打 / 已传播补 patch）。
商业仓加严：发版前 `gh repo view --json visibility` 验证私有；客户 changelog 安全修复只写「修复安全问题」。

## 与其他 skill 的衔接

- 上游：`/pre-release-qa`（行为）→ 本 skill（配置）→ 下游：`/oss-launch` / `/product-launch`
- 发版机械步骤（GO 之后）→ `references/release-mechanics.md`
- 安全维可加跑内置 `/security-review`
