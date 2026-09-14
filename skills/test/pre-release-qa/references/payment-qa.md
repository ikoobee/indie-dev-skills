# 支付沙箱测试速查（payment-qa）

> 各渠道测试卡、生命周期仿真工具、必验 webhook 事件。

## 目录
- [通用必验场景](#通用必验场景)
- [Stripe 系（含 Test Clocks）](#stripe-系)
- [Paddle](#paddle)
- [LemonSqueezy / Polar](#lemonsqueezy--polar)
- [国内支付](#国内支付)

## 通用必验场景

无论渠道，以下 7 个场景全过才准切生产：

| # | 场景 | 断言 |
|---|---|---|
| 1 | 成功支付 | webhook 到达 → 权益发放 → 收据邮件 |
| 2 | 支付失败/拒付 | 失败页展示、订单状态、权益不发放 |
| 3 | 试用到期转付费 | 时间加速后自动扣款正确 |
| 4 | 续费扣款失败（dunning） | 宽限期标记 + 催款邮件 + 期末降级 |
| 5 | 升级/降级 | proration 金额正确、权益即时切换 |
| 6 | 取消订阅 | 语义正确（立即 vs 期末）、状态同步 |
| 7 | webhook 重复投递 | 同 event.id 重放不重复发放（幂等表验证） |

## Stripe 系

**测试卡（test mode）**

```
4242 4242 4242 4242    成功（任何未来有效期/CVC）
4000 0000 0000 9995    卡被拒（declined）
4000 0000 0000 0341    扣款成功但资金失败（attach 成功/charge 失败——测 dunning 核心）
4000 0000 0000 9995    3DS 验证流程：4000 0027 6000 3184
```

**Test Clocks（时间加速，订阅测试神器）**

```bash
# 创建时钟（冻结当前时间）
stripe test_clocks create
# 用 test_clock 创建客户 + 订阅
stripe customers create --test-clock=clock_xxx ...
# 推进 30 天（试用到期/续费立即发生）
stripe test_clocks advance clock_xxx --offset 2592000
```

> 2025 起 Stripe 力推 Sandbox（隔离副本）+ Dashboard 内「Run simulation」可直接仿真订阅场景；test clock 数据 90 天自动清理。

**本地 webhook 调试**

```bash
stripe listen --forward-to localhost:3000/api/webhooks/stripe
# 输出 whsec_xxx 填入本地 .env（验签密钥每个会话不同）
stripe trigger customer.subscription.updated   # 手动触发事件
```

**必验 webhook 事件**：`checkout.session.completed`、`customer.subscription.updated`、`customer.subscription.deleted`、`invoice.payment_failed`

## Paddle

- Sandbox 环境：独立于生产的 paddle.com/sandbox 账号，产品/价格需在 sandbox 重建
- 测试卡：`4242 4242 4242 4242` 成功；`4000 0000 0000 0002` 拒付
- 本地调试：Paddle CLI（`paddle verify` / `paddle trigger` 转发与触发事件）
- 必验：`transaction.completed`、`subscription.updated`、`subscription.canceled`、 webhook 验签（`paddle-signature` header，SDK `parseWebhook`）
- 金额验证注意：Paddle 是 MoR，价格含税展示逻辑（tax inclusive/exclusive）要专门过一遍

## LemonSqueezy / Polar

**LemonSqueezy**
- Test mode 开关在 Settings → 商店级；测试卡同 Stripe 系（4242…成功 / 4000…0002 拒付）
- 本地调试用 `ngrok`/`localtunnel` 暴露 webhook + LS CLI（`ls listen`）
- 必验事件：`order_created`、`subscription_updated`、`subscription_cancelled`、`subscription_payment_failed`
- 「订阅取消」默认语义是期末取消，立即取消要单独处理 `subscription_expired`

**Polar**
- Sandbox 模式（playground 环境）+ 极简 API；webhook 签名用其 SDK 的 `validateEvent`
- 订阅场景仿真需 sandbox 内手动推进或联系支持加速；MVP 阶段至少手测 1/2/6/7 四场景

## 国内支付

- 微信支付：沙箱环境（signkey 错误注入测试）；扫码/JSAPI 分端各测一单
- 支付宝：沙箱 alipaydev，买家测试账号固定额度
- 聚合（虎皮椒等）：后台自带测试模式，验证回调签名与金额篡改防护
- **必测**：异步通知（notify）重试容错、金额校验（以服务端查询订单为准，不信回调金额）、掉单补单任务

## 切生产前最后一击

1. 生产密钥替换 → webhook 端点指向生产 URL 并验签通过
2. **打一笔真实小额订单**（真实卡/真实扫码），全链路验证后退款
3. 确认 webhook 日志面板里无持续失败重试
