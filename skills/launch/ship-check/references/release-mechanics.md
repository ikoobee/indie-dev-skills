# 发版机制（release-mechanics）

> ship-check 的 GO/NO-GO 只回答「能不能发」；本篇是 GO 之后**怎么切版本**——版本三处一致、CHANGELOG 轮转、tag/Release、registry 不可撤销性、回滚阶梯。
> 来源：Workspace release skill 实战规则泛化。

## 目录

- [版本三处一致](#版本三处一致)
- [开源发版步骤](#开源发版步骤)
- [registry 不可撤销性表](#registry-不可撤销性表)
- [回滚阶梯](#回滚阶梯)
- [商业仓发版加严](#商业仓发版加严)

## 版本三处一致

发版前置硬规则——**包元数据版本 = CHANGELOG 版本 = 即将打的 tag**，三者不一致不许发：

| 检查点 | 位置 |
|---|---|
| 包元数据 | `package.json` / `pyproject.toml` / `Cargo.toml`（Go 无字段，tag 即版本） |
| CHANGELOG | 最新版本节标题 = 目标版本，带日期 |
| tag | `vX.Y.Z`，与上两者一字不差 |

- lockfile 与版本号变更放**同一个 commit**（分开会出「改了版本没锁依赖」的中间态）。
- semver 决策：破坏性 → MAJOR；兼容新功能 → MINOR；修复 → PATCH；0.x 阶段允许小幅破坏，但 CHANGELOG 必须写明。

## 开源源发版步骤

1. CHANGELOG 轮转：`Unreleased` → `X.Y.Z（日期）`，再开新的空 `Unreleased`
2. `git tag -a vX.Y.Z -m "release vX.Y.Z"` + `git push origin vX.Y.Z`（或 `--follow-tags`）
3. `gh release create vX.Y.Z --notes "<该版 CHANGELOG 内容>"`
4. registry 发布（npm publish / twine / cargo publish），发布后验证可见（`npm view <pkg>`）
5. 收尾：README 版本徽章自动更新确认；工作区 PROJECTS.md 状态列同步

## registry 不可撤销性表

**发布前先看这张表——不可撤回的发布要多问一句再发**：

| registry | 可撤回性 |
|---|---|
| npm | 72h 内可 unpublish（有条件：无人依赖）；超时永久 |
| PyPI | **不可撤回**，只能 yank（仅挡新安装，已装的照用） |
| Docker Hub | tag 可覆盖，但已拉取的镜像不受影响 |
| GitHub Release | 可删，但 fork 与缓存中的残留删不掉 |
| 其他 | **默认按不可撤回处理** |

## 回滚阶梯

| 阶段 | 动作 |
|---|---|
| tag 未传播（没人拉到） | `git tag -d vX.Y.Z` + `git push --delete`，修完重打 |
| tag 已传播 | **补 patch 版本前移**（v1.2.3 有 bug → 发 v1.2.4），永不破坏性回退 |
| registry 误发 | 按不可撤销性表处理能撤的，撤不掉的立即发修复版 + 在 Release notes 说明 |

## 商业仓发版加严

1. **发布前验证可见性**：`gh repo view --json visibility` 必须返回 `private`——任何公开发现（误建公开仓/产物传错处）→ **立即停止并报告**，按 `/oss-readme` sanitization 的「push 后泄露」流程处理
2. 内部 tag ↔ 客户商务版本号做映射表（`v2.1` ↔ `2026.3` 型）
3. 构建产物先冒烟（本地跑一遍再交付）
4. 客户 changelog 只写用户视角；**安全修复只写「修复安全问题」，绝不写漏洞细节**（防止被用于定位攻击面）
5. `RELEASE.md` 必含**升级 + 回滚**两段步骤（客户自助升级出错是最大支持成本）
6. 产物分发：private release assets 或私有桶限时签名 URL，**每客户独立可吊销链接**；自动更新的项目配签名更新 feed + 强制最低版本（安全修复可强推）——实现细节 → `/payments-setup` license-keys
