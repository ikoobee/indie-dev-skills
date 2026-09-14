---
name: landing-page
description: Generates high-conversion landing pages with pain-solution-CTA structure, and wires in a waitlist smoke test for idea validation. Use when creating a product homepage, marketing page, or waitlist page, or mentions "landing page", "着落页", "着陆页", "官网首页", "waitlist", "预约页", "产品页". (着陆页/官网/waitlist冒烟测试)
---

# 着陆页生成（landing-page）

## 触发场景

- 为产品生成官网首页 / 营销页
- 验证阶段的 waitlist 页（与 `/idea-validation` 阶段 2 联动）
- 现有落地页转化差需要重构

## 核心原则

1. 着陆页只干一件事：**把「有这个痛点的人」变成「留下联系方式/付费的人」**。
2. **用用户的语言写文案**——`/idea-validation` 阶段 1 收集的原话是最好的素材。
3. 首屏 5 秒测试：访客不滚动能否明白「这是什么、给谁、能干嘛」。
4. 转化率优先于美观，美观服务于信任。

## 页面结构（痛点→方案→证明→行动）

### 1. Hero 首屏（决定 80% 的去留）

```
标题（结果导向，不是功能罗列）
  ❌「智能照片处理引擎」
  ✅「3 秒换好证件照，不用再跑照相馆」
副标题：给谁 + 怎么做到 + 不用担心什么
CTA 主按钮：动词+收益（「免费做我的第一张」），一个主 CTA 即可
视觉：产品真实截图/GIF > 插画装饰
```

### 2. 痛点共鸣区（2-3 条，来自用户原话）

「每次办证都要专门请假去照相馆，拍完还不让重拍」——引用式排版。

### 3. 方案展示（3 步以内）

`上传 → 处理 → 下载`，配真实界面截图，每步一句话。

### 4. 社会证明

- 数据（「已处理 12,847 张」）/ 用户评价 / 媒体或社区提及 / 开源项目则放 star 数与 contributors
- **没有积累时**：诚实展示「早期用户计划」权益，不伪造证明

### 5. 常见顾虑 FAQ（3-5 条）

隐私（数据去哪）/ 价格 / 退款 / 「和 X 有什么不同」。

### 6. 尾部 CTA

重复主 CTA + 弱化入口（了解更多/文档）。

## waitlist 冒烟测试模式

验证阶段（`/idea-validation` 阶段 2）时，页面简化为：

- Hero（痛点+一句话方案）+ 邮箱输入框 + 按钮（「排队抢先用」）
- 邮箱提交 → 存储 + 感谢页
- 埋点：`page_view` / `cta_click` / `email_submit`（三事件足够）
- 判读：`email_submit / page_view` 达 **15-25%** 为强信号

## 生成规范

- 技术：静态优先（Astro / 纯 HTML+Tailwind），秒开是转化前提；托管 Vercel/Cloudflare Pages
- 视觉：应用 `/ui-ux-design` 令牌体系，CTA 用主色、全页仅此一处大色块
- SEO 基线：title/meta/OG 图/结构化数据（由 `/ship-check` 终检）
- 中英双语时默认英文主版本 + `?lang=zh` 或子路径，不要机器翻译味

## 输入/输出示例

**输入**：「给我的开源 CLI 工具 loadwise 做个官网，计算集装箱装载方案的那个」

**输出**：静态站骨架（hero：`Stop shipping air. 计算最优装载，省下每个货柜的冤枉钱`）+ 3 步演示区 + GitHub star 徽标证明区 + 安装命令一键复制 CTA + waitlist 可选区；含三事件埋点。

## 与其他 skill 的衔接

- 上游素材：`/idea-validation`（用户原话、渠道数据）
- 视觉：`/ui-ux-design`；上线检查：`/ship-check`；正式发布：`/product-launch`
