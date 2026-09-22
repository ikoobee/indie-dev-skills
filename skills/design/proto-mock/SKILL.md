---
name: proto-mock
description: Generates single-file interactive HTML prototypes (clickable mockups with simulated states, hash navigation and mock data) to validate ideas and flows before writing real code. Use when the user wants a quick prototype/mockup/clickable demo before MVP development, needs to show users or clients what a product will look like, or mentions "原型", "交互原型", "仿真原型", "mockup", "原型图", "做个演示", "demo 页". (交互原型/仿真演示/设计验证/fake-door)
---

# 交互原型（proto-mock）

## 触发场景

- 想法验证：比 waitlist 更硬的 fake-door——让目标用户**操作**「产品会有的样子」
- 开发前：交互/布局/流程试错（改原型比改代码便宜一个数量级）
- 对外确认：给客户/合作方演示确认需求，防返工；给社区收集早期反馈

## 核心原则

1. **原型只为回答一个问题**。动手前先声明：验证什么？（流程通不通 / 布局爽不爽 / 用户会不会点这里）与该问题无关的屏和交互一律不做。
2. **单文件 HTML + 零依赖**。全部内联（CSS/JS），浏览器直接打开，可发文件可发链接——无构建、无安装、无框架。
3. **假数据真交互**。数据全部 mock（写死在 JS 对象里），交互必须真实可操作（点击、切换、跳转、成功态）。用户点不动的原型不如截图。
4. **30 分钟原则**。生成 + 调整 ≤ 30 分钟；超时 = 原型范围太大，回 `/scope-cutter` 裁剪后再来。
5. **一次性产物**。原型代码**不进生产**——验证完即扔或留在固定原型目录归档。防止「原型慢慢改成产品」的屎山；真开发走 `/mvp-scaffold` 从头起工程。
6. **固定输出位，禁止散落**。原型文件只允许出现在下表两处之一，绝不在项目根/桌面/随手目录创建：

| 场景 | 固定位置 | 说明 |
|---|---|---|
| 已有项目 | `<项目根>/docs/prototypes/` | 随项目 git 管理，可被审查与复看 |
| 想法阶段（尚无项目） | `<工作区根>/prototypes/` | 工作区级暂存；想法立项后随迁入项目目录或删除 |

命名一律 `YYYY-MM-DD-<主题>.html`（日期前缀天然按时间排序，强化丢弃心态）。

## 工作流

### 第 1 步：声明验证问题（一句话）+ 关键流程（≤3 屏）

```
验证问题：用户会不会用「粘贴文本→看分数」这个核心流程？
流程：输入屏 → 结果屏（分数+问题清单） → 修复建议屏
```

超过 3 屏的部分标记「不在本次原型范围」。

### 第 2 步：搭骨架（写入固定原型目录）

先确定落位（见原则 6 的位置表），目录不存在则创建，然后生成单文件：

```html
<!doctype html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><产品名> · 原型</title>
  <style> /* 令牌 + 样式，全部内联 */ </style>
</head>
<body>
  <nav>原型 · 屏 1/3 · ← → 切换</nav>
  <section id="screen-1" class="screen active">…</section>
  <section id="screen-2" class="screen">…</section>
  <section id="screen-3" class="screen">…</section>
  <script> /* mock 数据 + 屏切换 + 交互逻辑 */ </script>
</body>
</html>
```

### 第 3 步：假数据与交互接线

- **屏切换**：hash 路由（`location.hash = '#screen-2'` + hashchange 监听），支持浏览器前进后退
- **状态模拟**：JS 对象 + `data-state` 属性驱动显隐（如 `body[data-state="loading"] .spinner{display:block}`）
- **表单**：不真提交——点击后切「成功态」展示预期结果
- **异步模拟**：`setTimeout(→加载态 800ms →结果态)`，让节奏接近真实
- **键盘**：← → 切屏（演示时顺手）

### 第 4 步：视觉（最小可用）

- 产品已有令牌（`/ui-ux-design` 产出的 tokens.css）→ 复制进来
- 没有 → 灰阶 + 一主色 + 系统字体即可；原型阶段**不要**花时间调视觉——那是 ui-ux-design 阶段的事
- 顶部放一行原型标记（日期 + 验证问题），防止别人当成成品

### 第 5 步：验证动作（原型的唯一目的）

- 给 3-5 个目标用户打开/操作，观察：卡在哪屏？点了哪里（预期外）？什么没看懂？
- 记录进 `/idea-validation` 的证据或 `/feedback-loop` 的反馈登记表
- 得到答案 → 原型使命完成，归档或删除

## 输入/输出示例

**输入**：「验证一个想法：把待办按『今天必须/今天应该/今天可以』分三档，做个原型看看这个交互顺不顺」

**输出**：`<工作区根>/prototypes/2026-09-15-three-tier-todo.html` 单文件——三列布局 + mock 的 8 条待办 + 拖拽换档（或点击移动）+ 顶部「原型 2026-09-15 · 验证：三档拖拽是否顺手」+ ← → 切换「空状态/正常/满载」三情景。浏览器双击即用。

## 反模式（别做）

- ❌ 引入 React/Vue/构建工具——原型用不上，还毁了「发个文件就能看」
- ❌ 做 5 屏以上、含设置页/个人中心——那是产品范围蔓延，不是原型
- ❌ 接真数据/真 API——mock 到位即可，接了就成开发了
- ❌ 在原型上调字体圆角——视觉问题留给 `/ui-ux-design`
- ❌ 原型直接改成生产代码——推倒重来更快更干净
- ❌ 在固定目录之外创建原型文件（项目根/桌面/下载目录）——散落的原型没人能找到，也无人敢删

## 与其他 skill 的衔接

- 上游：`/idea-validation`（fake-door/演示需求）、`/scope-cutter`（流程裁剪到 ≤3 屏）
- 下游：`/mvp-scaffold`（验证通过后真开发）、`/ui-ux-design`（正式视觉）
- 平行：给客户/社区的原型反馈 → `/feedback-loop` 登记
