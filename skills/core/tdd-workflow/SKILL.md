---
name: tdd-workflow
description: Enforces test-driven development with the Red-Green-Refactor cycle and explicit checkpoints, countering the default tendency to write implementation before tests. Use when implementing any feature or bugfix, when writing code for a project with tests, or mentions "TDD", "test first", "写测试", "单测", "红绿重构", "实现这个功能". (测试驱动开发/TDD循环)
---

# 测试驱动开发工作流（tdd-workflow）

## 触发场景

- 实现任何新功能或修 bug（项目已有/应有测试体系）
- 用户说「实现 X」「先写测试」「用 TDD」

## 核心原则

1. **独立开发者没有 QA 兜底，测试是唯一防线。**
2. **必须扭转默认倾向**：Claude 天然倾向先写实现再补测试。本 skill 强制顺序颠倒——**没有失败的测试，就不写实现代码**。
3. 测试是设计工具，不只是验证工具：写不出测试 = 接口设计有问题。
4. 小步走：每轮循环 5-15 分钟粒度，不是写完一大块再测。

## 工作流：Red-Green-Refactor

### 第 0 步：声明纪律（每次会话开始实现工作前）

明确声明本次遵循的循环，并确认测试命令（如 `npm test` / `pnpm vitest` / `go test ./...`）。
若项目无测试框架，先建议配置最小框架（Vitest / pytest 等），不要跳过直接裸写。

### 第 1 步：Red —— 先写一个失败的测试

- 从 `/scope-cutter` 的验收标准推导这一个测试用例
- 测试名用业务语言：`it('拒绝过期许可证的激活请求')` 而非 `test_validate_3`
- 只写**一个**测试，针对一个行为

**检查点 1**：运行测试命令，**确认它失败**，且失败原因正是「功能未实现」。
> 未运行就进入下一步 = 违规。测试没失败说明：功能已存在 / 测试写错 / 测错了东西。

### 第 2 步：Green —— 写最小实现

- 只写让这个测试通过的**最少代码**，哪怕很丑
- 禁止顺手实现「下一个功能」
- 禁止引入当前测试不需要的抽象

**检查点 2**：运行测试，确认通过，且**全量测试套件**无回归。

### 第 3 步：Refactor —— 在绿灯保护下重构

- 消除重复、改善命名、提取函数
- 每次重构后立即跑测试，保持绿灯
- 没有明显坏味道时可跳过本步

### 第 4 步：循环与提交

- 回到第 1 步写下一个测试，直到覆盖验收标准的全部用例（含 1-2 个边界用例）
- 每完成一个完整功能单元：git commit（小步提交）

### 补充：bug 修复流程

1. **先写一个复现 bug 的失败测试**（这是 bug 的定义）
2. 修复使其变绿
3. 该测试永久留在套件中，防止回归

## 与内置工具的衔接

- 功能完成、全部绿灯后 → 建议运行内置 `/code-review` 审查代码质量
- 涉及鉴权/支付/用户数据的改动 → 加跑内置 `/security-review`
- 觉得代码变啰嗦 → 内置 `/simplify`

## 输入/输出示例

**输入**：「实现许可证验证：有效期内、未过期、签名合法才放行」

**执行轨迹**：
1. Red：`it('有效许可证返回 true')` → 运行失败（函数不存在）✓
2. Green：最简实现（硬编码 true 会被下一个测试打掉，属正常）
3. Red：`it('过期许可证返回 false')` → 失败 ✓ → Green：加入过期判断
4. Red：`it('签名非法返回 false')` → 失败 ✓ → Green：加入验签
5. Refactor：提取 `isExpired()` / `verifySignature()`
6. 全绿 → commit → 建议 `/code-review`

## 纪律红线

- ❌ 先写实现再补测试（除非在还债遗留代码，且明确声明）
- ❌ 测试里包含条件分支/try-catch 吞错（测试应简单直白）
- ❌ 为了让测试通过而修改测试期望值（除非需求真的变了）
- ❌ 跳过检查点直接前进
