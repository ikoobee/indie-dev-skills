# Lemon Squeezy 集成方案（MoR）

> Stripe 旗下 MoR（2024 收购）。费率 ~5% + 卡费。
> 对独立开发者最友好：上手快、UI 现代、数字产品（软件/模板/课程）原生支持。
> 适合年流水 < $250K 的早期产品。

## 何时选 LS

- ✅ 个人卖家、卖数字产品（软件许可/订阅/模板）
- ✅ 想要最快上线：几十分钟从注册到收款
- ⚠️ 重度 API 自动化/复杂计税场景 → Paddle 更企业向

## 核心概念

| LS | 说明 |
|---|---|
| Store | 一站一店 |
| Product → Variant | 产品 → 档位（每个 variant 一个价格/周期） |
| Checkout overlay / Payment Link | 托管收银台（链接或弹层） |
| License Keys | 内置软件许可密钥体系（桌面/CLI 工具友好！） |
| Webhook | `secret` 签名（HMAC） |

## 集成步骤

1. **Test mode**：Settings → 开启 test mode（全店开关，简单粗暴）
2. **建产品与 variants**：Dashboard 或 API；记录 `variantId`
3. **结账**：

```html
<!-- 方式一：Checkout overlay（官网通用） -->
<script src="https://assets.lemonsqueezy.com/lemon.js" defer></script>
<a href="https://<store>.lemonsqueezy.com/checkout/buy/<variant-id>?embed=1"
   class="lemonsqueezy-button">购买</a>

<!-- 方式二：自定义集成（需 checkout API + signature，服务端生成 URL）-->
```

4. **webhook**：

```ts
import crypto from 'crypto';

router.post('/api/webhooks/ls', async (req, res) => {
  const raw = JSON.stringify(req.body);
  const hash = crypto.createHmac('sha256', process.env.LS_WEBHOOK_SECRET!).update(raw).digest('hex');
  if (hash !== req.headers['x-signature']) return res.status(401).end();   // 验签

  const { meta, data } = req.body;
  switch (meta.event_name) {
    case 'order_created':          /* 首次购买 → 发放权益 */ break;
    case 'subscription_created':   /* 订阅建立 */ break;
    case 'subscription_updated':   /* 状态/续费/升降级（含 cancelled 标记） */ break;
    case 'subscription_expired':   /* 真正到期（取消的终态在这！不是 cancelled 时） */ break;
    case 'subscription_payment_failed': /* dunning */ break;
  }
  res.status(200).end();
});
```

5. **软件许可（卖桌面/CLI 工具的杀手锏）**：
   - variant 开「License Keys」→ 每单自动生成 `license_key`
   - 激活校验调 LS License API：`POST /v1/licenses/activate`（实例数限制=设备数控制）
   - 自建校验代理缓存结果，别每个请求都打 LS

## 踩坑清单

- **取消 ≠ 到期**：`subscription_cancelled`（用户点的取消，仍有效）与 `subscription_expired`（真到期）是两件事，权益收回挂后者（或期末检查）
- webhook 验签用原始 body（同 Paddle）
- 客户门户（订阅管理）默认在 LS 域名下，自定义域名需付费档
- 测试卡与 Stripe 同族：`4242…` 成功、`4000 0000 0000 0002` 拒付

## 测试

- 本地转发：`ngrok http 3000` → LS 后台填 webhook URL；或 `ls listen` CLI
- test mode 下的订单在 Dashboard 有角标，切生产后 webhook 端点记得改
