# Polar 集成方案（MoR）

> 新一代开发者向 MoR（polar.sh）。费率 ~4%+30¢。
> 开发者体验最佳：API 现代化、开源项目原生支持（收费开源的「backstage」）、
> Benefits 体系（许可密钥/下载/档位权益声明式配置）。

## 何时选 Polar

- ✅ 新项目想体验最顺滑的集成（SDK/CLI/Webhook 签名一步到位）
- ✅ 开源项目的商业化层（受众与 repo 联动）
- ⚠️ 大流水/企业采购发票需求成熟度弱于 Paddle（持续演进中，以官网现况为准）

## 核心概念

| Polar | 说明 |
|---|---|
| Organization | 商家主体（可挂开源 repo） |
| Product | 档位（含 Benefits：license key / download / custom） |
| Checkout | 托管收银台（customer session API） |
| Customer Portal | 用户订阅管理 |
| Webhook | Ed25519 签名（`svix` 体系） |

## 集成步骤

1. **账号**：polar.sh 注册 → 建 Organization（可选关联 GitHub repo，开源项目场景）
2. **产品与 Benefits**：Dashboard 建 Product，挂 Benefits：
   - `License key` → 自动发许可密钥（工具/桌面软件）
   - `Download` → 付费下载物（发行包）
   - Custom/更多 → 自定义权益元数据
3. **结账**：

```ts
import { Polar } from '@polar-sh/sdk';

const polar = new Polar({ accessToken: process.env.POLAR_ACCESS_TOKEN! });

// 服务端创建 checkout session
const checkout = await polar.checkouts.custom.create({
  productId: 'prod_xxx',
  successUrl: 'https://yoursite.com/thanks',
  customerEmail: user?.email,
});
// 返回 checkout.url → 前端跳转
```

4. **webhook**（svix 签名，SDK 内置校验）：

```ts
import { validateEvent, WebhookVerificationError } from '@polar-sh/sdk/webhooks';

router.post('/api/webhooks/polar', async (req, res) => {
  const rawBody = JSON.stringify(req.body);
  try {
    const event = validateEvent(rawBody, req.headers, process.env.POLAR_WEBHOOK_SECRET!);
    switch (event.type) {
      case 'checkout.completed':     /* 首购/续费 → 按 benefits 发放 */ break;
      case 'subscription.updated':   /* 状态与升降级 */ break;
      case 'subscription.canceled':  /* 标记取消（注意期末语义） */ break;
      case 'subscription.revoked':   /* 权益终止 */ break;
    }
    res.status(200).end();
  } catch (e) {
    if (e instanceof WebhookVerificationError) return res.status(401).end();
    throw e;
  }
});
```

5. **许可激活**：License Benefit 的 key 用
   `polar.licenses.activate({ key, deviceId })` 校验+绑定设备

## 踩坑清单

- sandbox/playground 环境与生产分开注册使用（token 不互通）
- webhook 用 svix 体系：原始 body 校验 + 重试是常态，幂等按 `event.id`
- 订阅「取消」与「到期」语义同其他 MoR：收回权益挂在终态事件
- 免费档也可用 Product（价格 0）承载「开源免费版」的领取链路

## 测试

- playground 环境全流程可跑（测试卡同 Stripe 族）
- 生命周期加速不如 Stripe Test Clocks 完善：MVP 期至少手测 成功/拒付/取消到期/幂等 四场景
- 本地调试：ngrok + 后台 webhook 端点（或 `polar` CLI 的 listen 能力，以文档现况为准）
