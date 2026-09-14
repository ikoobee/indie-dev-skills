# Paddle 集成方案（MoR）

> Merchant of Record：Paddle 是法定卖方，代缴全球 VAT/销售税。费率 ~5%。
> 适合年流水 $100K–10M 的成熟阶段产品。

## 何时选 Paddle

- ✅ 无海外主体、面向全球收订阅
- ✅ 客户以 B2B/企业为主（发票/税务要求高）
- ⚠️ 个人小额工具（<$250K/年）LemonSqueezy/Polar 上手更快

## 核心概念映射

| Paddle | 常见对应 |
|---|---|
| Product | 你的一款产品（一个站点一个够了） |
| Price | 档位×周期（monthly/yearly 各一个 price） |
| Checkout | 托管收银台（无需自建页面） |
| Customer Portal | Paddle 托管的订阅管理页 |
| Webhook | 事件通知（签名头 `Paddle-Signature`） |

## 集成步骤

1. **账号与沙箱**：注册后在 Settings → 取 API key；先用 sandbox.paddle.com 全流程跑通
2. **建目录**：Dashboard 建 Product + Prices（或用 API/`paddle` CLI 同步），记录 `priceId`
3. **发起结账**（两种方式）：

```ts
// 方式一：Paddle.js Overlay（最简，前端直接起）
import { initializePaddle } from '@paddle/paddle-js';
const paddle = await initializePaddle({ environment: 'sandbox', token: CLIENT_SIDE_TOKEN });
paddle.Checkout.open({
  items: [{ priceId: 'pri_xxx', quantity: 1 }],
  customer: { email: userEmail },
  successUrl: '/thanks?processing=1',
});

// 方式二：API 创建 payment link / checkout session（服务端主导，适合定制）
```

4. **webhook 接收**（核心）：

```ts
import { unmarshal, verifySignature } from '@paddle/paddle-node-sdk';

router.post('/api/webhooks/paddle', async (req, res) => {
  const raw = JSON.stringify(req.body);              // 必须用原始 body
  const signature = req.headers['paddle-signature'];
  if (!verifySignature(raw, signature, PADDLE_WEBHOOK_SECRET)) return res.status(401).end();
  const event = unmarshal(raw);
  if (await events.seen(event.eventId)) return res.status(200).end();  // 幂等
  switch (event.eventType) {
    case 'transaction.completed':     /* 发放/续费权益 */ break;
    case 'subscription.updated':      /* 同步状态/升降级 */ break;
    case 'subscription.canceled':     /* 标记期末取消 */ break;
    case 'adjustment.created':        /* 退款 */ break;
  }
  await events.mark(event.eventId);
  res.status(200).end();
});
```

5. **客户门户**：Dashboard 开 Customer Portal，站内「管理订阅」按钮带 `subscriptionId` 跳转

## 踩坑清单

- webhook 校验必须用**原始请求体**（`express.raw` 中间件放在 json 解析之前）
- 价格含税模式：`taxInclusive` 决定展示价是否含 VAT，定价页与结账页要一致（欧洲用户看价含税）
- webhook URL 生产/sandbox 分开配置，环境切换时容易漏改
- 首笔生产订单验证：真实卡小额购买 → 确认 webhook → 退款（见 `/pre-release-qa`）

## 测试要点

- 沙箱测试卡：`4242 4242 4242 4242` 成功 / `4000 0000 0000 0002` 拒付
- `paddle` CLI：`paddle listen`（本地转发）、`paddle trigger <event>`（手动触发）
- 升降级 proration 行为在 sandbox 直接可测（立即/下次周期两种模式）
