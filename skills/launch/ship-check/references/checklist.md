# 部署前五维检查清单（checklist）

> 可打勾执行版。首次上线全量过；日常发布过【每次】标注项。

## 维度一：技术【每次】

- [ ] 环境变量：生产值逐项就位，与 `.env.example` 对照，无占位符/测试值残留
- [ ] 密钥未入库：`git log -p | grep -iE "(secret|key|token)"` 抽查 + secret 扫描
- [ ] 错误处理：全局 error boundary / 500 页 / API 统一错误格式
- [ ] 错误上报：Sentry DSN 已配，**先手动触发一笔测试事件确认通路**
- [ ] 限流：登录/注册/找回密码/API 写接口有限流（至少 IP 级）
- [ ] 安全 headers：HTTPS 强跳、X-Content-Type-Options、CSP 基线、CORS 白名单
- [ ] 输入校验：所有 API 入参 schema 校验（zod/valibot）
- [ ] 数据库：迁移已演练、自动备份开启、连接池上限确认
- [ ] 回滚：上一版 tag/镜像在，回退步骤 ≤3 步并写下来

## 维度二：SEO【每次新增页面】

- [ ] 每页独立 `<title>`（≤60 字符）+ meta description（≤160，含关键词自然句）
- [ ] OG image（1200×630 真图）+ twitter:card
- [ ] `sitemap.xml` 更新 + `robots.txt` 不封错路径
- [ ] canonical 无重复/冲突
- [ ] favicon 全套：favicon.ico + apple-touch-icon + 192/512 png
- [ ] 结构化数据：产品页 Product/SoftwareApplication、文章 Article
- [ ] Google Search Console 验证 + sitemap 提交 + 主要页面请求收录
- [ ] 移动端友好：Lighthouse SEO ≥ 90

## 维度三：分析与隐私【首次+重大改动】

- [ ] 分析工具上线（Plausible/Umami/GA4），自检事件（自己的访问排除/标记）
- [ ] 关键事件就位：注册、激活、付费（事件名对照 `/growth-analytics` 埋点规范）
- [ ] **隐私政策页 `/privacy` 上线且内容与实际收集一致**
- [ ] **服务条款页 `/terms` 上线**
- [ ] cookie 追踪有同意机制（有欧盟流量则必须；纯必要 cookie 可豁免但要有说明）
- [ ] 数据最小化核对：表单/日志里没有多余的敏感字段

## 维度四：合规【商业项目每次】

- [ ] 退款政策页 + 与结账页承诺一致
- [ ] 定价页 = 结账页 = 实际扣款 三处一致（货币/周期/金额）
- [ ] 大陆机房域名：ICP 备案号在页脚
- [ ] 用户数据：可导出（PIPL/GDPR 基线）、删除请求有处理路径
- [ ] 收据/发票邮箱正确（MoR 渠道代开则确认模板）

## 维度五：商务与交付【涉及支付时每次】

- [ ] 生产支付链路：真实小额订单打通过并退款（全链路见 `pre-release-qa`）
- [ ] webhook 生产端点验签通过、日志无失败重试堆积
- [ ] 事务邮件四件套：欢迎 / 收据 / 密码重置 / 取消确认
- [ ] 邮件送达：发件域名 SPF+DKIM 配置，自测不进垃圾箱
- [ ] 支持渠道：页脚邮箱/群入口可达，有人发信能收到
- [ ] 状态页或公告渠道准备（出事时用，详见 `/solo-ops`）

## 判定

- 任一维度有未勾选且标记为阻断 → **NO-GO**
- 全部勾选 → **GO**，报告存 `docs/ship/<日期>.md`，之后增量对照
