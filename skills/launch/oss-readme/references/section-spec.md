# README 章节规范（section-spec）

> 业界四源合成：Standard Readme 规范（RichardLitt，最正式的分节 spec）/ Make a README（Visuals·Support·Roadmap·Project status 补充）/ GitHub 社区标准清单（Insights → Community）/ 中文开源圈赞赏惯例。
> 用法：按 SKILL.md 主流程搭好转化结构后，用本表做**完整性自检**——「必备」缺失 = 门面不合格，发布前必须补。
> 「写什么」看本表；「什么绝不能写/不能进仓」（战略文档等商业内容）看 `sanitization.md`。

## 目录

- [章节必备矩阵](#章节必备矩阵按项目类型判定)
- [截图与演示规范](#截图与演示规范是否需要按类型判定)
- [赞赏与赞助规范](#赞赏与赞助规范)
- [examples/ 目录规范](#examples-目录规范库sdk项目)
- [GitHub 社区标准清单](#github-社区标准清单insights--community)
- [命名与多语言硬规则](#命名与多语言硬规则standard-readme)
- [常见分歧裁决](#常见分歧裁决)

## 章节必备矩阵（按项目类型判定）

图例：**必备** = 缺了不合规范 · 推荐 = 强烈建议 · 可选 = 有则更好 · ✗ = 不要放

| # | 章节 | 库/SDK | CLI 工具 | Web/App | 依据 |
|---|---|---|---|---|---|
| 1 | 项目名 + 一句话描述（≤120 字符） | **必备** | **必备** | **必备** | standard-readme Required；须与 GitHub description 一致 |
| 2 | Badges（CI/版本/license） | 推荐 | 推荐 | 推荐 | 一行为限，两源均建议 shields.io |
| 3 | 演示（GIF/截图，见下节） | ✗ 用代码示例替代 | **必备** | **必备** | makeareadme Visuals；本体系转化主张 |
| 4 | 三段式卖点/Features | 推荐 | 推荐 | 推荐 | makeareadme Description 节 |
| 5 | Install / Quickstart（<2 分钟） | **必备** | **必备** | **必备** | standard-readme Required；本仓 oss/CLAUDE.md 红线 |
| 6 | Usage（最小示例 + 预期输出） | **必备** | **必备** | 可选（改放 Walkthrough） | standard-readme Required；makeareadme「show expected output」 |
| 7 | Why / 与替代品差异表 | 推荐 | 推荐 | 推荐 | 本体系主张；makeareadme differentiating factors |
| 8 | Documentation 链接 | 可选 | 推荐 | **必备** | 长内容外移的出口 |
| 9 | Support（去哪求助） | 推荐 | 推荐 | 推荐 | makeareadme 独有主张：issue/讨论区/邮箱 |
| 10 | Roadmap | 可选 | 可选 | 可选 | makeareadme；给贡献者留切入点 |
| 11 | Contributing | **必备** | **必备** | **必备** | standard-readme Required；指向 CONTRIBUTING.md |
| 12 | 赞赏/赞助（见专节） | 可选 | 可选 | 可选 | 中文圈惯例 + GitHub Sponsors |
| 13 | License | **必备** | **必备** | **必备** | standard-readme Required：SPDX 名称、**必须最后一节** |
| 14 | Project status（停更声明） | 停更时**必备** | 同左 | 同左 | makeareadme 独有主张：放**顶部**，给人接盘机会 |

要点：

- **License 永远是最后一节**（standard-readme 硬规则）；全名用 SPDX 标识（`MIT`、`Apache-2.0`），无 license 写 `UNLICENSED`。
- standard-readme 另有可选节：Background（动机）、Security、API、Maintainers、Thanks/Credits——库项目按需取用，独立开发者项目可全省。
- 超过 ~100 行的 README 需要**目录**（TOC，锚点跳转）；更长的内容外移到 `docs/`，README 只留索引——「宁长勿短」（makeareadme）与「首屏 10 秒」（转化视角）的调和方式：**短 README + 深 docs**。

## 截图与演示规范（是否需要？按类型判定）

**判定规则：访客能否不跑代码就「一眼看懂产出物」？能展示就必须展示。**

| 项目类型 | 结论 | 形式 |
|---|---|---|
| Web / App / 编辑器等一切有 UI 的 | **必须有** | 首屏 15-30 秒真实操作 GIF；或 ≤3 张关键界面截图 |
| CLI / TUI | **必须有** | 终端录屏 GIF（ttygif / asciinema）；跑一条命令 + 输出 |
| 库 / SDK | **不需要截图** | 最小可运行代码块 + **预期输出**（makeareadme）替代演示位 |
| 纯后端 / API | 可选 | curl 示例 + 响应；或一张架构图 |

红线（继承 SKILL.md 并细化）：

- ❌ 概念图、设计稿、Figma 效果图冒充实况——访客感觉被误导比没演示更糟
- ❌ GIF 超过 3 个、单张动图 >10MB——首屏加载每慢 1 秒流失一批人
- ✅ 图片存仓库 `docs/` 目录（相对路径，防外链失效；standard-readme Banner 同规则：must link to local image）
- ✅ 每张图写 alt 文本（无障碍 + 图片挂掉时的兜底说明）
- ✅ 库项目的「演示位」= 代码示例的**预期输出**，一个顶三张图

## examples/ 目录规范（库/SDK 项目）

- 每个核心能力一个**最小可运行**示例目录，命名 `examples/<场景>`（`basic` / `with-docker` 型）
- **可运行 > 讲解**：示例自带 README，步骤可复制执行；跑不起来的示例比没有更糟
- 示例不写防御性代码——它是演示不是模板工程

## 赞赏与赞助规范

两套体系**并行不悖**，按受众选用：

| 体系 | 渠道 | 做法 | 受众 |
|---|---|---|---|
| 国际惯例 | GitHub Sponsors / Ko-fi / Buy Me a Coffee / Polar / Open Collective | `.github/FUNDING.yml` 声明 → 仓库页自动出现 **Sponsor 按钮**（README 里可零文案） | 海外用户 |
| 中文圈惯例 | 微信赞赏码 + 支付宝收款码 | README 末尾「赞赏 / 请喝咖啡」小节，两张二维码**并排**（`<table>` 或并排 `<img>`，宽 ≤200px）+ 一句感谢语 | 国内用户 |

规则：

1. **位置铁律**：永远在正文最末区（License 之前），**绝不进首屏**——门面是给访客看价值的，不是要饭的。
2. **克制原则**：二维码 2 张为限；FUNDING.yml 选 1-2 个渠道。堆 5 个赞赏入口的项目观感极差。
3. **成本宪法视角**：赞赏是 L0 之前的**零成本被动收入**——值得放（10 分钟一次配好），不值得经营（别写「求赞助」文案、别放动画二维码）。
4. 变现要走正道：付费墙/Pro 版规划用 `/open-core-strategy`，README 里最多一行「Pro version」链接，不写推销文案。
5. 二维码图片同样存 `docs/`；赞赏码用官方生成的（微信「赞赏码」功能），别截聊天窗口付款图——个人收款码有合规与实名暴露双重风险（国内 259 号文：个人码不得用于经营性收款）。
6. **母版隔离**：二维码母版存**仓外私有目录**（工作区级 sponsor-assets，绝不进任何 git 仓）；各项目把选用的变体复制进自己 `docs/donate/` 相对路径引用——GitHub camo 会缓存外链图片，仓外热链「换码不生效」，仓内相对路径才可控。
7. 变体规则：裸展示（旁边无文字说明）用带标签版；页面已有可见说明文字用纯码版；一组（微信+支付宝）用同一变体，不混搭。
8. 双语分工：英文版放 GitHub Sponsors / Ko-fi 链接（国际用户扫不了微信码），中文版放二维码；两版小节标题锚点保持一致。

**操作流程**（触发语：「给 <项目名> 加赞赏区」）：
1. 从私有母版目录复制选定变体（按第 7 条变体规则选一组两张）进该项目 `docs/donate/`——不自造文件名、不向用户索要图片
2. README 中文版加「赞赏支持」小节（两码并排 + 一句感谢）；英文版加 Sponsors 链接（锚点与中文一致）
3. 母版目录本身永不进任何 git 仓；项目内只放选定的两张，不四张全放

## GitHub 社区标准清单（Insights → Community）

README 之外的配套文件，全勾满拿**社区标准徽章**（仓库搜索结果里的信任信号）：

| 清单项 | 文件 | 谁来做 |
|---|---|---|
| Description | 仓库 About 栏 | 本 skill 第 1 步 |
| README | `README.md` | 本 skill |
| Code of conduct | `CODE_OF_CONDUCT.md` | `/oss-community` |
| Contributing | `CONTRIBUTING.md` | `/oss-community` |
| License | `LICENSE` | 建仓即放（本仓默认 MIT） |
| Security policy | `SECURITY.md` | `/oss-community` |
| Issue templates | `.github/ISSUE_TEMPLATE/` | `/oss-community` |
| PR template | `.github/PULL_REQUEST_TEMPLATE.md` | `/oss-community` |

独立开发者取舍：8 项不必一次配齐；**前 5 项（Description/README/CoC/Contributing/License）发布前配好**，后 3 项有外部贡献者出现后再补。

## 命名与多语言硬规则（standard-readme）

- 文件名大写 `README.md`；多语言时 **`README.md` 留给英文**，中文版 `README.zh-CN.md`（BCP 47 标签），两版顶部互链
- **英文版是事实源**：内容分歧以英文版为准；zh-CN 更新后在其顶部标注追踪的英文版日期/commit（如 `> tracks en@2026-09-19`）
- 架构图/截图双语**共用同一张图**，差异只出在图注——不维护两套素材
- 短描述 ≤120 字符，且与 GitHub description、`package.json` 的 description **三处一致**（GitHub SEO 权重来源）——生成公式与建仓粘贴包见 `description-kit.md`
- **不得有断链**——发布前点一遍所有锚点与外链（可 CI 化：lychee 链接检查 action）

## 常见分歧裁决

| 分歧 | 裁决 |
|---|---|
| 「宁长勿短」vs「首屏 10 秒」 | 短 README + 深 docs；README 只承担「10 秒决策 + 2 分钟跑通」 |
| 要不要 TOC | <100 行不要（首屏寸土寸金）；>100 行必须 |
| 目录/About 栏的 website 填什么 | 有在线 demo/docs 站必填——它是仓库页唯一出站链接位 |
| standard-readme 合规徽章 | 不加（面向 spec 推广，对访客无信息量；徽章额度留给 CI/license） |
| 停更了怎么办 | 顶部加 Project status 声明（makeareadme），比删库或装死都体面 |
| 庆祝数据（star 里程碑）能放吗 | 可以（「1k star，谢谢」是社交证明）；**收入/MRR/成本数字不放**——脱敏边界见 `sanitization.md` |

---

*调研来源：RichardLitt/standard-readme `spec.md`（章节状态机）；makeareadme.com（Visuals/Support/Roadmap/Project status）；GitHub Docs「About community profiles for public repositories」；中文圈实践（SmsForwarder 等项目的微信/支付宝双码惯例）。*
