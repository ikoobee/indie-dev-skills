# Stripe 集成方案（支付处理器直连）

> Stripe 是**处理器**（~2.9%+30¢，Stripe Tax +0.5%），不是 MoR：
> 全球 VAT/销售税注册申报由**你自己**承担。
> 前提：有美国/香港/新加坡等受支持主体的公司（或个人）账户。
> ⚠️ 中国大陆个人无法开户。

## 何时选 Stripe

- ✅ 有海外主体 + 想要最低费率与最大控制力
- ✅ 复杂计费（用量计量/metered/大客户发票）
- ⚠️ 税务自担：全球销售要么配 Stripe Tax 自动计算，要么限制销售区域
- ❌ 无主体个人 → 转 MoR（Paddle/LS/Polar）或国内渠道

## 集成步骤（Checkout + Billing 订阅）

1. **账户准备**：公司账户 → 拿 API key（test/live 两套）→ 开通 Billing
2. **产品与价格**：

```bash
stripe products create --name="Pro" 
stripe prices create --product=prod_xxx -u monthly --currency=usd --unit-amount=1900
stripe prices create --product=prod_xxx -u yearly --currency=usd --unit-amount=19000
```

3. **结账 session**（服务端）：

```ts
import Stripe from 'stripe';
const stripe = new Stripe(process.env.STRIPE_SECRET_KEY!);

const session = await stripe.checkout.sessions.create({
  mode: 'subscription',
  line_items: [{ price: 'price_xxx', quantity: 1 }],
  customer: cus.id,                    // 已登录用户先建/查 customer
  success_url: 'https://yoursite.com/thanks?sid={CHECKOUT_SESSION_ID}',
  cancel_url: 'https://yoursite.com/pricing',
  subscription_data: { trial_period_days: 14 },   // 可选试用
});
res.json({ url: session.url });
```

4. **webhook**：

```ts
router.post('/api/webhooks/stripe', async (req, res) => {
  let event;
  try {
    event = stripe.webhooks.constructEvent(req.rawBody, req.headers['stripe-signature'], process.env.STRIPE_WEBHOOK_SECRET!);
  } catch { return res.status(400).end(); }              // 验签失败即 400
  if (await seen(event.id)) return res.json({ received: true });  // 幂等
  switch (event.type) {
    case 'checkout.session.completed':  /* 首购发放 */ break;
    case 'customer.subscription.updated': /* 升降级/取消标记 */ break;
    case 'customer.subscription.deleted': /* 权益收回 */ break;
    case 'invoice.payment_failed':      /* dunning：stripe 会自动重试 3-4 次 */ break;
    case 'invoice.paid':                /* 续费成功 */ break;
  }
  await mark(event.id);
  res.json({ received: true });
});
```

5. **客户门户**（不自建订阅管理 UI）：

```ts
const portal = await stripe.billingPortal.sessions.create({
  customer: cus.id, return_url: 'https://yoursite.com/settings',
});
res.redirect(portal.url);
```

## 本地调试与测试

```bash
stripe listen --forward-to localhost:3000/api/webhooks/stripe   # 转发+给 whsec
stripe trigger invoice.payment_failed                            # 手动触发事件
```

- 测试卡：`4242 4242 4242 4242` 成功、`4000 0000 0000 9995` 拒付、`4000 0000 0000 0341` 资金失败（dunning）
- **Test Clocks** 加速订阅生命周期（试用/续费/到期），详见 `/pre-release-qa` 的 payment-qa
- 详细全场景清单 → `skills/test/pre-release-qa/references/payment-qa.md`

## 税务要点（处理器与 MoR 的本质差异）

- 全球销售触发各国 VAT/销售税注册义务（欧盟 IOSS、英国、澳洲…）——**这是 MoR 收 ~5% 的原因**
- 缓解：开 Stripe Tax（自动计算代收，但**申报仍是你**）或限制只卖低风险区域
- 大陆开发者的常见组合：Stripe（海外主体收全球）+ 微信支付宝（国内），按 IP 分流结账

## 踩坑清单

- webhook 验签需**原始 body**（`express.raw({type:'application/json'})` 在 json 中间件前）
- `checkout.session.completed` 后别急着发永久权益——订阅可能随后失败，以 subscription 状态为准
- 价格 currency 确认（usd/eur），改币种=新建 price
- 测试数据与生产数据完全隔离；test 模式订阅 90 天自动清理
