# CLAUDE.md —— 开源项目模板

> 复制到开源项目根目录，替换 `<>` 占位内容，删除不适用的行。
> 保持精简：60-200 行内。强制规则（lint/CI）写进配置文件，不堆在这里。

## 项目

<项目名>：<一句话价值主张（帮谁解决什么）>
mode: oss（若日后加收费功能，经 `/open-core-strategy` 阶梯演化并改此处为 hybrid）
cost-cap: $10/mo（宪法：默认全免费层，收入覆盖前不加基建）

## 结构

```
src/        源码（<一句话说明布局>）
docs/       文档与教程
tests/      测试
```

## 常用命令

```bash
<安装依赖命令>
<测试命令>          # 提交前必须全绿
<lint 命令>         # CI 强制，本地可跳
<本地运行命令>
```

## 语言规范

- 代码/commit/README：英文
- 中文 README：`README.zh-CN.md`，与英文版同步更新
- 与 AI 沟通：中文

## 约定

- 提交信息：Conventional Commits（feat/fix/docs/chore）
- 新依赖引入前：`/dep-audit` 过一遍（安全+license 双查）
- 发布流程：`/ship-check` → `/oss-launch`
- 功能开发：`/tdd-workflow` 循环

## 社区

- issue 分诊：`/oss-community` 流程，48h 内首响应
- good first issue 常备 3-5 个
- 贡献：CONTRIBUTING.md 为准

## 商业衔接（如有）

- License：<MIT / Apache-2.0 / AGPL+双许可>
- 云版/Pro：<链接或 planned>
- 红线：核心价值永不收费

## 当前状态

- 阶段：<idea / building / launched / 运营中>
- 交接笔记：见 `HANDOFF.md`（`/session-handoff` 维护）
