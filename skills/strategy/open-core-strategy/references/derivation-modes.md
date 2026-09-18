# 派生模式（derivation-modes）

> 阶梯（monetization-ladder.md）回答「**何时**建 pro 仓」；本表回答建仓时「**怎么派生**」——A 依赖引用 / B 复制分叉 / C 单仓双构建，以及 GPL 阻断、上游同步纪律、外部贡献者授权边界。
> 来源：Workspace open-core skill 实战规则泛化（classroom-seating ↔ seating-pro 即现成 B 型配对）。

## 目录

- [三策略总表](#三策略总表)
- [前提检查](#前提检查含-gpl-阻断)
- [执行步骤](#执行步骤)
- [外部贡献者再许可陷阱](#外部贡献者再许可陷阱)
- [上游同步纪律（B 型）](#上游同步纪律b-型)
- [边界与命名](#边界与命名)

## 三策略总表

| 策略 | 做法 | 适用 | 代价 |
|---|---|---|---|
| **A 依赖引用**（优先） | pro 仓按版本号依赖公开核心包 | 核心**已可被消费**（已发 npm/私有 registry） | 版本发布节奏耦合 |
| **B 复制分叉** | 克隆核心仓 → `remote set-url origin <私有仓>` + 加只读 `upstream` | 核心未发布 / 需深度改内核 | 永久背上游同步税 |
| **C 单仓双构建** | 同仓 public 分支 + private 分支（或构建开关） | **一般否决** | 双分支可见性两难：public 泄付费代码，private 让开源侧停更 |

口诀：**能 A 不 B，能 B 不 C**。

## 前提检查（含 GPL 阻断）

1. A 的前提：核心「可被消费」——已发公开 registry，或 GitHub Packages + auth。从未发布 → 先发布核心，或转 B。
2. 核心许可证检查：
   - MIT/Apache/BSD 等宽松 → A/B 均可
   - **GPL/AGPL 系 → B 不可行**（衍生整体传染），**A 亦有传染风险**（链接即触发）——只能独立进程/网络边界隔离，或购买上游商业授权
   - ⚠️ GPL 系核心**必须先报告用户做专项合规，不得直接动工**
3. B 的前提：接受同步纪律（见下），并预估改动面——改动越深，后续 merge 越痛。

## 执行步骤

**A 型**：pro 仓 `package.json` 按版本号引入核心（锁定版本记入 feature-matrix 头部）；升级 = 改版本号 + 跑回归。

**B 型**：
```bash
git clone git@github.com:ikoobee/<core>.git <core>-pro
cd <core>-pro
git remote set-url origin git@github.com:ikoobee/<core>-pro.git   # 推送目标换私有仓
git remote add upstream git@github.com:ikoobee/<core>.git        # 只读上游
```
随后在 pro 仓根目录建 `CODE_SOURCES.md`：来源项目 / 许可证 / 复制日期 / 上游 commit / 改动范围。首次推送前过一遍 `/oss-readme` 的 sanitization 清单。

## 外部贡献者再许可陷阱

- 你拥有全部版权 → 衍生可随时闭源，无约束。
- 核心仓已声明 **inbound = outbound**（DCO/贡献者条款）→ 你可按原许可**使用**贡献，**但不能单方面 relicense**。
- 因此：**含外部贡献的文件不得直接搬进闭源仓**——绕开重写（洁净室），或取得贡献者书面授权；两种路径都记入 `CODE_SOURCES.md`。
- 这也是 CONTRIBUTING 必须写 inbound = outbound 条款的原因（见 `/oss-community`）：它保住了「使用」，只有「再许可」需要逐个谈。

## 上游同步纪律（B 型）

- 固定节奏（如每两周）：`git fetch upstream && git merge upstream/main`，冲突当场解。
- **频繁冲突 = 隔离失效**——不要硬扛 merge，回头修架构（把改动点收拢到少数适配层文件）。
- 上游有安全修复时立即同步，不等节奏。

## 边界与命名

- **先写表再写码**：`docs/feature-matrix.md`（功能 | 免费版 | Pro 版）先于任何 pro 代码存在。
- 命名分离：`<core>-pro`（自托管付费版）/ `<core>-cloud`（托管服务版），与 L2 双仓同名约定一致。
- 开源 README 明示商业版边界（feature-matrix 摘要一行 + 链接），**不偷偷把已有开源功能搬进付费版**——这是社区信任红线。
- 配对登记：两区 PROJECTS.md「配对」列互指（与 monetization-ladder.md L2 节一致）。
