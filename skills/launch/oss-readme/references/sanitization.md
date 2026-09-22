# 开源仓脱敏规范（sanitization）

> 铁律：**战略文档等商业内容永不进公开仓**——不只 README，`docs/`、配置、注释、git 历史全都算。互联网没有删除键：一旦被搜索引擎索引或 fork，删除只是自我安慰。
> 实战依据：superdaddy 发布前脱敏（2026-09-16）——STRATEGY/HANDOFF/SCOPE 迁私有文档仓、CLAUDE/README 脱敏改写、历史压平为单提交后才推送。

## 目录

- [三问判据](#三问判据每个文件过一遍)
- [六类禁放清单](#六类禁放清单)
- [处置三动作](#处置三动作移--脱--删)
- [git 历史红线](#git-历史红线工作区删了--历史没删)
- [发布前 5 分钟自检](#发布前-5-分钟自检)
- [README 层专属禁放](#readme-层专属禁放)
- [与其他 skill 的衔接](#与其他-skill-的衔接)

## 三问判据（每个文件过一遍）

往公开仓放任何文件前问三个问题，**任一答案不是「无所谓」就不放**：

1. **竞对看到会怎样？** —— 战略、定价逻辑、路线图日期 → 被卡位、被抄、被议价
2. **白嫖党看到会怎样？** —— 付费内容、规则资产、Pro 版实现 → 你的 L0 商品直接被搬走卖
3. **搜索引擎缓存了会怎样？** —— 凭据、隐私、收入数字 → 删除后缓存仍在，等于永久公开

## 六类禁放清单

| # | 类别 | 典型文件/内容 | 危险 |
|---|---|---|---|
| 1 | **商业战略与变现** | `STRATEGY.md`、变现计划、L0-L3 升档路线、定价内部逻辑、A/B 定价测试数据 | 竞对卡位；用户拿内部逻辑压价 |
| 2 | **内部工作文档** | `HANDOFF.md`、`SCOPE.md`、`VALIDATION.md`（含付费意向）、内部触发器（T1/T2/T3 型决策规则）、含日期的内部 TODO | 暴露节奏、弱点与未发布计划 |
| 3 | **收入与运营数据** | `metrics.md`、MRR/转化率、waitlist 名单、用户反馈原文（含联系方式） | 商业情报；用户隐私双重风险 |
| 4 | **凭据与密钥** | `.env*`、API key、token、webhook secret、部署凭据、收款账户信息 | **安全事故**不是商业风险——被盗刷是真金白银 |
| 5 | **个人隐私** | 实名+手机号/地址组合、支付宝收款码实名、用户数据 | PIPL/GDPR 法律风险 |
| 6 | **配对商业仓内容** | pro 版规则/内容资产、license 签发实现（`/open-core-strategy` L2 的 X-pro 侧） | 付费商品被白嫖 |

区级铁律（oss/CLAUDE.md）：商业/私有内容严禁出现在 oss/ 区任何仓库——本规范是其**执行细则**。

## 处置三动作（移 · 脱 · 删）

| 动作 | 适用 | 做法 |
|---|---|---|
| **移** | 必须保留的商业文档 | 迁私有文档仓（`commercial/<项目>-docs/` 模式），公开仓零残留 |
| **脱** | 公开仓确需保留的文件 | 改写剥离敏感段：README 剥收入与内部计划；**`CLAUDE.md` / `HANDOFF.md` 一律不入版本库**（gitignore 保本地，无需维护脱敏版） |
| **删** | 纯内部、无保留价值 | 直接删 + `.gitignore` 防复发 |

## git 历史红线（工作区删了 ≠ 历史没删）

`git rm` 之后文件仍活在全部历史里——**push 前发现与 push 后泄露是两个严重度**：

**push 前（历史还没出本机）**
- 首次发布且历史含敏感内容 → 直接压平：`git checkout --orphan release && git add -A && git commit` 重起单提交（superdaddy S1 实战做法）
- 已有多提交价值 → `git filter-repo`（或 BFG）定向移除文件后再推

**push 后（已泄露）**
1. **先轮换凭据**再清历史（顺序反了=白做：清历史的几分钟里密钥还在生效）
2. `git filter-repo` 清历史 → force push（按仓库纪律**单独请示**后执行）
3. 联系 GitHub Support 清理 fork/PR 中的缓存副本
4. 假定已被缓存：搜索快照、改密钥、评估告知义务（用户数据泄露必须通知）

**预防**
- `.gitignore` 模板随脚手架入仓（`.env*`、`*-docs/`、`HANDOFF.md` 等按项目增补）
- CI 挂 gitleaks/trufflehog 密钥扫描；高敏项目加 pre-push 钩子

## 发布前 5 分钟自检

```bash
# 1. 文件名扫描（当前工作区）
git ls-files | grep -iE 'strategy|handoff|scope|pricing|secret|credential|\.env|token|metrics|validat'

# 2. 全历史扫描（历史上任何时点被加进来过的文件）
git log --all --diff-filter=A --name-only --pretty=format: | sort -u | grep -iE 'strategy|handoff|scope|secret|\.env'

# 3. 内容级密钥扫描（文件名干净不等于内容干净）
gitleaks detect --no-banner   # 或 trufflehog git file://.
```

三条全空 → 脱敏通过；任何命中 → 按处置三动作处理后重跑。

## README 层专属禁放

（章节规范见 `section-spec.md`，此处只列脱敏相关）

- ❌ 收入/MRR/成本数字——成本上限类内部治理原则绝不外写（例外：主动运营 open startup 透明页且数字本就公开，README 只留一行链接）
- ❌ 未发布功能的具体日期承诺、内部触发器（T1/T2/T3 型规则）
- ❌ 定价的决策过程（为什么定 ¥9.9）；公开定价页本身可以
- ❌ 支付宝收款码原图可能带实名——用官方「赞赏码」功能生成（无金额无实名），或截掉周边信息
- ✅ Roadmap 可以放：只写大方向，无日期、无内部阈值

## 与其他 skill 的衔接

- 发布闸门：`/ship-check` 合规维引用本清单；`/oss-launch` 前置检查含脱敏项
- 保密内容的正确归宿：`/open-core-strategy`（L2 双仓——付费内容本来就该生在私有仓，而不是事后搬）
- 社区文件（CONTRIBUTING/SECURITY 等）同样过三问判据 → `/oss-community`
