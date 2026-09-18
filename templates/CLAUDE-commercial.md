# CLAUDE.md —— 商业项目模板

> 复制到商业项目根目录，替换 `<>` 占位内容，删除不适用的行。
> 商业项目的规则比开源多三件事：不泄露、能收钱、合规。

## 项目

<项目名>：<一句话价值主张>
mode: commercial（若为混合项目的 pro 仓，写 hybrid 并注明配对的 oss core 仓路径）
cost-cap: $10/mo（宪法：默认全免费层，收入覆盖前不加基建）

**⚠️ 私有仓库，内容不得出现在任何公开渠道。**

## 结构

```
src/app/        路由与页面
src/components/ UI 组件
src/lib/        业务逻辑（纯函数优先，可测）
tests/          测试
```

## 常用命令

```bash
<安装依赖命令>
<测试命令>          # 提交前必须全绿
<本地运行命令>
<支付 webhook 本地调试命令>
```

## 语言规范

- README/文档：中文可
- 代码标识符/commit：英文
- 与 AI 沟通：中文

## 约定

- 提交信息：Conventional Commits
- 功能开发：`/tdd-workflow` 循环；完成后 `/code-review`
- 发布：`/pre-release-qa` → `/ship-check` → `/product-launch`

## 商业红线（写进 CI 的同时在此声明）

- 所有 API 路由**必须**包含速率限制（登录/注册/支付回调尤甚）
- 用户敏感数据加密存储；密钥只走环境变量，**永不入库**
- 支付相关代码改动**必须**跑 `/security-review` + 支付沙箱全流程
- 定价页 = 结账页 = 实际扣款，三处一致才可发布
- 授权/付费判定集中在单一模块（如 `src/entitlement`），**禁止散落 if**
- 试用/授权到期只降级功能（只读/停新增），**永不删除或损坏用户数据**
- 退款请求 48h 内处理

## 合规

- 隐私政策/服务条款：<URL，上线前 `/ship-check` 合规维>
- ICP：<备案号或「不适用（非大陆机房）」>
- 用户数据：PIPL/GDPR 基线（明示、最小化、可删除）

## 支付

- 渠道：<Paddle / LemonSqueezy / Polar / Stripe / 微信支付宝>
- webhook：`<路由>`，幂等+验签已实现（`/payments-setup`）
- 客户门户：<链接方式>

## 运营

- 指标周看板：`/growth-analytics`（净 MRR/churn/激活/漏斗）
- 反馈闭环：`/feedback-loop`
- 告警渠道：<邮箱/webhook>

## 当前状态

- 阶段：<idea / beta / launched / 运营中>
- 交接笔记：见 `HANDOFF.md`（`/session-handoff` 维护）
