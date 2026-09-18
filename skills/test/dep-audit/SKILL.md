---
name: dep-audit
description: Audits project dependencies for security vulnerabilities, license compliance, and necessity — blocking risky or legally problematic packages before release. Use when adding new dependencies, before releases, during periodic maintenance, or mentions "依赖审计", "安全漏洞", "许可证", "license", "npm audit", "依赖检查". (依赖审计/安全扫描/License合规)
---

# 依赖审计（dep-audit）

## 触发场景

- 引入任何新依赖之前 / 发布之前（`/pre-release-qa` 同期）
- 周期性维护（每月一次）
- 用户报告依赖告警

## 核心原则

1. 每个依赖都是**供应链风险 + 维护负担**。独立开发者没人力盯 CVE 邮件，靠流程。
2. **License 是法律问题不是技术问题**：GPL 传染能毁掉一个商业产品的闭源权利。
3. 审计顺序：安全 → 合法 → 必要。三关全过才准进。

## 工作流

### 第 1 步：安全扫描

```bash
npm audit --production          # Node 系
pnpm audit --prod
```

多生态命令表（按项目语言取用）：

| 生态 | 命令 |
|---|---|
| Node | `npm audit --production` / `pnpm audit --prod` |
| Python | `pip-audit` |
| Go | `govulncheck ./...` |
| Rust | `cargo audit` |
| Java | `mvn org.owasp:dependency-check-maven:check`（慢，按需） |
| 跨语言 | 统一走 OSV：https://osv.dev/ 提交锁文件批量扫描 |

- 逐条处理：**有 fix 的立刻修**（`npm audit fix`，破坏性升级先跑测试）
- 无 fix 的：评估可达性（漏洞代码路径是否被触发）→ 记录豁免理由 + 复查日期
- 高危且可达且无修复 → 考虑替换依赖

### 第 2 步：License 合规

读 `references/license-matrix.md`（完整矩阵与组合规则），速查：

| License | 商业闭源产品可用 | 说明 |
|---|---|---|
| MIT / Apache-2.0 / BSD | ✅ | 保留版权声明即可 |
| LGPL | ⚠️ | 动态链接可，静态合并受限 |
| EPL / EUPL | ⚠️ | 弱传染：文件级隔离/显式兼容清单，**逐案评估**（勿一刀切禁入，也勿默认放行） |
| GPL / AGPL | ❌（闭源场景） | 传染：衍生作品须开源 |
| CC-BY-NC / SSPL 等 | ❌ | 商用禁止或极受限 |
| 无 LICENSE 文件 | ❌ | 默认保留所有权利，不可用 |

```bash
npx license-checker --summary   # 汇总全部依赖 license
```

- 商业项目：任何 GPL/AGPL/无证依赖入代码 → 阻断，找 MIT 等价替代
- License 查不到（UNKNOWN）→ 按**不可用**处理，绝不默认放行；商业项目查清前不进构建
- 替代升级序：先找 MIT/Apache 等价 → 再评估购买商业授权（Qt 型双许可）→ 隔离方案（进程/网络边界）最后
- 开源项目：注意自己未来商业化意图（见 `/open-core-strategy`，AGPL+双授权是策略选项）

### 第 3 步：必要性审计（减法）

对每个直接依赖问：

1. 标准库/5 行代码能不能替代？（`left-pad` 教训）
2. 它的下载量/最后更新/issue 响应健康吗？（个人维护者失联的包是隐患）
3. 有没有功能重叠的包已经在了？（`moment`+`dayjs` 同时存在 = 删一个）

```bash
npx depcheck          # 找未使用依赖
npm ls <package>      # 查引入路径
```

### 第 4 步：锁文件与登记

- [ ] 锁文件已提交（`pnpm-lock.yaml` / `package-lock.json`）
- [ ] 新依赖记入项目 `CODE_SOURCES.md`（若有此惯例：来源、用途、license）
- [ ] `.env` 类密钥与依赖配置无关混放（密钥问题交给 `/ship-check` 安全维）

## 输出：审计报告

```markdown
# 依赖审计：<项目> <日期>
## 安全：N 高危 / N 中危 → 处置（修复/豁免+理由+复查日）
## License：违规项 → 替代方案
## 精简：移除 X 个未使用 / 重叠依赖
## 结论：通过 / 阻断（原因）
```

## 与其他 skill 的衔接

- 发布流水线：`/pre-release-qa`（行为正确）+ 本 skill（供应链干净）→ `/ship-check`
- 新依赖「入关」时单次快跑 1-2 步即可，全流程留给发布前
