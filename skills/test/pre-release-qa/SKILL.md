---
name: pre-release-qa
description: Runs the pre-release QA pass every solo developer needs before shipping — critical-path E2E tests, mobile/cross-browser checks, payment sandbox lifecycle testing, and a regression checklist. Use before any deployment or release, when the user says "上线前检查", "发布前测试", "E2E", "回归测试", "QA", or asks what to test before launch. (发布前QA/E2E/支付测试/回归清单)
---

# 发布前 QA（pre-release-qa）

## 触发场景

- 任何部署/发版前（本地测得好 ≠ 线上跑得对）
- 用户问「上线前要测什么」
- 支付/登录等关键路径改动后

## 核心原则

1. **独立开发者的 QA = 测关键路径，不追覆盖率**。注册→核心功能→付费这条链断了才致命。
2. E2E 只写 5-8 个「如果坏了用户会走」的场景，其余交给单测（`/tdd-workflow`）。
3. **支付必须走完整个生命周期**，不是只测一次成功付款。
4. 输出是 GO / NO-GO 报告，不是一堆好看的测试日志。

## 第 1 步：关键路径清单（先人工过一遍）

按产品写死 5-8 条，示例（SaaS）：

1. 注册 → 邮箱验证 → 登录 → 登出 → 再次登录
2. 忘记密码 → 收邮件 → 重置 → 新密码登录
3. 核心功能完整闭环（SCOPE.md 的 MVP 验收标准）
4. 免费用户撞天花板 → 看到升级引导
5. 付费：checkout → 成功 → 权益生效
6. 付费：取消订阅 → 期末降级
7. 移动端 375px 视口走通 1-3
8. 弱网/断网重连后状态不崩

## 第 2 步：E2E 自动化（Playwright）

- 只自动化上面的清单，**用 codegen 录制再修**，不手写选择器
- 选择器优先 `data-testid`，避免 UI 改版连坐
- 每个场景一个 spec 文件；CI 或发布前本地全跑
- 登录态用 storageState 复用，不要每个测试都注册新号

```bash
npx playwright codegen http://localhost:3000   # 录制
npx playwright test                             # 运行
```

## 第 3 步：支付沙箱全生命周期（重点，勿跳过）

读 `references/payment-qa.md`（含各渠道测试卡与仿真工具），必须覆盖：

| 场景 | 验证点 |
|---|---|
| 成功支付 | webhook 收到 → 权益发放 → 收据邮件 |
| 拒付卡支付 | 支付失败页 + 订单状态 + 不发放权益 |
| 试用到期 | 自动转付费（Test Clock 加速模拟） |
| 扣款失败（dunning） | 宽限期标记 + 催款邮件 + 期末降级 |
| 升级 / 降级 | proration 金额 + 权益即时切换 |
| 取消订阅 | 立即取消 vs 期末取消语义正确 |
| webhook 重发 | 同一 event 重放不重复发放（幂等） |

Stripe 系用 **Test Clocks** 加速时间；所有渠道的 webhook 必须验签。

## 第 4 步：跨端与可访问性快查

- 视口：375 / 768 / 1280 三档过关键路径（DevTools 设备模拟即可）
- 浏览器：Chrome + 一门非 Chromium（Firefox/Safari 挑一）
- Lighthouse 跑一次：Performance/SEO/Best Practices ≥ 90，Accessibility 无红色项
- axe DevTools 扫关键页：对比度、alt、键盘可达

## 第 5 步：AI 功能专项（产品含 AI 输出时）

- 断言结构不断言全文：JSON schema 校验 + 关键字段存在/类型
- 同一输入跑 5 次抽检一致性；降级路径（超时/超限/拒答）有用户可见兜底
- 工程细则 → `/mvp-scaffold` 的 `references/ai-app.md` 第 4 节

## 第 6 步：回归清单（历史坑免疫）

- [ ] 环境变量：生产值全部就位（`.env.example` 逐项对照）
- [ ] 会话过期后操作 → 跳登录而非报错
- [ ] 权限边界：A 用户访问 B 用户资源 → 403/404 而非泄露
- [ ] 空状态页面正常渲染（新账号首登路径）
- [ ] 数据库迁移在生产副本上演练过
- [ ] 回滚方案：上一版本可一键回退（tag/镜像在）

## 输出：QA 报告

```markdown
# QA 报告：<版本/日期>
## 自动化：X 通过 / Y 失败（失败明细+截图）
## 支付生命周期：7 场景逐项 ✅/❌
## 跨端与可访问性：Lighthouse 分数 + axe 结果
## 回归清单：逐项勾选
## 判定：GO / NO-GO（阻断项列表——空则 GO）
```

## 与其他 skill 的衔接

- 单测质量由 `/tdd-workflow` 保障；本 skill 是发布前的最后一道人肉+自动化闸门
- GO 之后 → `/ship-check`（部署配置五维终检）→ `/oss-launch` 或 `/product-launch`
