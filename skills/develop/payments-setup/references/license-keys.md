# License Key 实施速查（license-keys）

> 默认路线：MoR 原生数字交付 + 在线 validate API（够用、近零成本）。
> 进阶附录：ed25519 离线租约（桌面/高客单才需要）。

## 目录
- [决策速查](#决策速查)
- [默认：MoR 原生能力](#默认morr-原生能力)
- [在线验证代码骨架](#在线验证代码骨架)
- [设备/额度语义对比](#设备额度语义对比)
- [丢 key 与退款流程](#丢-key-与退款流程)
- [进阶附录：ed25519 离线租约](#进阶附录ed25519-离线租约)

## 决策速查

```
卖的是什么？
├─ 一次下载的内容（手册/模板/zip）→ 不需要 key：MoR digital product 原生交付，零代码
├─ 站内功能解锁（浏览器产品）      → L1：MoR License API 在线验证（本文主体）
└─ 桌面软件 / 强离线 / 客单 >¥100  → 进阶附录：ed25519 离线租约
```

## 默认：MoR 原生能力

| 能力 | LemonSqueezy | Polar |
|---|---|---|
| 数字产品交付（买了自动发） | ✅ 订单邮件带下载链接 | ✅ Download Benefit |
| License Key 发放 | ✅ variant 级自动生成 | ✅ License Key Benefit |
| 激活/验证 API | ✅ `/v1/licenses/activate`·`/validate`·`/deactivate` | ✅ `/v1/license-keys/activate`·`/validate`·`/deactivate` |
| 端点鉴权 | **无鉴权，浏览器可直调** | 同左 |
| 额度语义 | 激活实例上限（可 deactivate 释放） | **终身额度**，deactivate 不释放 |
| 自定义 key 格式 | ✅ 前缀/变量模板 | 有限 |

## 在线验证代码骨架

```js
// 浏览器直调 LS（无密钥，安全：key 本身即凭证）
async function activateLicense(key) {
  const res = await fetch('https://api.lemonsqueezy.com/v1/licenses/activate', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Accept: 'application/json' },
    body: JSON.stringify({ license_key: key, instance_name: navigator.userAgent.slice(0, 60) }),
  });
  const data = await res.json();
  if (!data.activated) return { ok: false, error: data.error };
  localStorage.setItem('license', JSON.stringify({
    key, instanceId: data.instance.id, cachedAt: Date.now(),
  }));
  return { ok: true };
}
// 定期 validate（如 7 天一次）；离线时用缓存宽限（自定策略，如 30 天）
```

要点：
- `instance_name` 用稳定设备标识（UA 片段/自生成 UUID 存 localStorage）
- 缓存 + 定期 validate 兼顾离线体验与吊销能力
- 付费区渲染入口收敛到单一 `hasLicense()` 函数，别散落多处判断

## 设备/额度语义对比

- **LS**：activation limit = 并发实例数；用户换机器先 deactivate 释放名额（体验好）
- **Polar**：activation limit = **终身激活次数**；换机消耗新名额，不回收
  → 用 Polar 按「3 设备」卖就配 3；或产品页明示「绑定设备不迁移」

## 丢 key 与退款流程

- 丢 key：MoR 订单邮件可重发（用户自助 / 你后台查单补发）——**无需自建找回系统**
- 退款：MoR 后台退款 → LS 自动 deactivate 该 key 的全部实例（Polar 记得手动
  revoke benefit）；你的 webhook 若已发放 localStorage 之外权益，监听退款事件收回
- 防滥用：validate 频率别高于天级；key 输入框加基础限频（前端节流即可）

## 授权校验工程纪律

- **判定集中单一模块**：entitlement 检查收拢到一处（如 `src/entitlement.ts`），业务代码只问不判——散落各处的 `if (isPro)` 是升级事故之源
- **到期降级不毁数据**：试用/授权过期 → 降为只读或停新功能，**永不删除、加密或损坏用户已有数据**——毁数据的试用没有第二次转化
- **防盗版现实预期**：客户端校验必然可被绕过——目标是提门槛 + 可追溯（每客户构建水印，泄露可溯源），真护城河在服务端；重度混淆只会伤害调试体验

## 进阶附录：ed25519 离线租约

> 何时才需要：桌面软件（网络不稳）、客单价高（>¥100，值得防共享）、
> 不依赖外部 API 的合规要求。浏览器 B2C（¥9.9 档）**不需要**。

模式（Keygen 确立的模式）：

```
许可证 = payload（用户/权益/到期） + ed25519 私钥签名
客户端只内嵌公钥 → 本地验签 + 检查 expiry → 完全离线可用
租约版：expiry 短（30 天）+ 联网时静默续签（拉新签名）
```

工程要点：
- 签发端：`@noble/ed25519`（Node）或 MoR webhook 触发的 serverless 函数
- 验签端：浏览器用 WebCrypto Ed25519 或 `@noble/ed25519`（桌面端复用）
- payload 建议再 AES 加密一层（验签防篡改，加密防读取）
- 设备绑定：payload 含设备指纹哈希；换机走重签流程
- 相关成熟参考：Keygen 离线许可模式文档；自建成本 ≈2-3 天 + 持续密钥管理
  ——升到这档前，先确认 L1 的在线验证真的不够用
