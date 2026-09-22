---
name: payments-setup
description: Selects the right payment provider via a decision tree (Merchant of Record vs processor vs China options) and implements the full integration with webhooks, entitlements and customer portal. Use when adding payments/subscriptions to a product, choosing Stripe/Paddle/LemonSqueezy/Polar, or mentions "支付", "收款", "结账", "webhook", "订阅管理", "支付渠道", "Stripe", "Paddle", "怎么收钱". (支付集成/渠道选型/订阅/Webhook)
---

# 支付集成（payments-setup）

## 触发场景

- 产品要收钱了：接入支付/订阅
- 选择支付渠道
- 支付 webhook / 权益发放 / 客户门户实现

## 核心原则

1. **先选渠道再写代码**——渠道决定税务责任、集成方式甚至架构。
2. **MoR（Merchant of Record）的 ~2% 溢价对独立开发者几乎总是值的**：全球 VAT/销售税、发票、合规由渠道承担。自建这些的隐性成本远超手续费差。
3. 支付是**最容易出错也最不能出错**的模块：验签、幂等、测试模式三件事一条都不能省。

## 第 1 步：渠道选型决策树

```
你的买家主要在哪 + 你有什么主体？
├─ 全球市场 + 无海外公司主体（个人）
│    → MoR：LemonSqueezy（年流水 <$250K 友好）或 Paddle（$100K-10M 段）
│      新选项 Polar（开发者体验最佳，新兴）
│      ✗ Stripe 不接受中国大陆个人开户
├─ 全球市场 + 有美国/香港等公司主体
│    → Stripe 直连（费率最低 ~2.9%+30¢），税务自理或配 Stripe Tax
├─ 仅国内市场
│    → 微信/支付宝：个人可用虎皮椒/XORPAY 等聚合；企业走官方商户号
│      小程序内必须用微信支付
└─ 混合（国内外都有）
     → 两套并存：国内官方/聚合 + 海外 MoR，按 IP/币种分流结账页
```

选定后读对应集成方案：
`references/paddle.md` · `references/lemon-squeezy.md` · `references/polar.md` · `references/stripe.md` · `references/china-payments.md`

## 第 2 步：通用集成骨架（所有渠道一致）

### 结账发起

- 服务端创建 checkout session（**产品/价格 ID 存服务端**，前端只传 mode+success URL）
- 成功回跳页只做「处理中」提示——**权益以 webhook 为准，不信回跳**

### Webhook 接收（核心，用 `/tdd-workflow` 实现）

```
必须处理的四个事件（以订阅为例）：
  checkout.completed     → 发放权益（写 user.plan = pro）
  subscription.updated   → 同步升降级/取消状态
  subscription.deleted   → 收回权益（宽限期策略见下）
  invoice.payment_failed → 标记 dunning（催款邮件 + 宽限）

三条红线：
  1. 验签：每个请求校验签名（渠道 SDK 自带方法），失败 401
  2. 幂等：按 event.id 去重（简单表存已处理 ID），重试是常态
  3. 快速返回：先 200 后处理（或入队），别在 handler 里做慢活
```

### 权益模型

- 用户表存 `plan` + `subscription_status` + `current_period_end`
- **宽限期**：扣款失败后给 3-7 天（dunning 邮件 1-2 封），到期仍失败才降级
- 权益检查封装成单一函数（`getEntitlement(userId)`），全站引用这一处

### 客户自助

- 订阅管理交给渠道的客户门户（Paddle/LS/Stripe Billing Portal 均自带）
- 自己只做「管理订阅」按钮跳转，不自建升降级 UI

## 第 3 步：上线前（对接 `/pre-release-qa`）

- 测试模式全流程跑通（测试卡/生命周期模拟 → `/pre-release-qa` 的 `references/payment-qa.md`）
- webhook 用渠道 CLI 本地转发调试（`stripe listen` / `paddle verify`）
- 切换生产密钥 → **打一笔真实小额订单再开放**（真实钱测真实链路，完事退款）
- 收款邮箱、发票抬头、退款政策页就位

## 输入/输出示例

**输入**：「我在国内个人开发，工具站想收全球用户的钱」

**输出**：决策树走「全球+无海外主体」→ 推荐 LemonSqueezy（或 Polar）→ 产出：产品/变体配置清单、checkout 服务端路由、webhook 处理器（验签+幂等+四事件）、权益函数与宽限策略、测试模式验证清单。

## 与其他 skill 的衔接

- **卖数字内容/license key**（独立开发者默认路线，近零成本）→ 优先读
  `references/license-keys.md`：MoR 原生数字交付与在线 validate 骨架、Polar
  终身额度坑、丢 key/退款流程；ed25519 离线租约仅桌面/高客单场景（进阶附录）
- 定价档位来自 `/pricing-design`；沙箱全生命周期测试见 `/pre-release-qa`
- 上线终检（含支付维）由 `/ship-check` 把关
