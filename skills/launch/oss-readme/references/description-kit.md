# 项目描述三件套自动生成（description-kit）

> 铁律：**新项目立项即生成描述粘贴包**——AI 主动产出，不等用户来要。一处生成，处处同步：GitHub About / README / package.json / PROJECTS.md 的描述永远一字不差。
> 依据：standard-readme 硬规则「短描述三处一致」；GitHub SEO——description 是仓库页与搜索结果里唯一被索引的文本位。

## 目录

- [生成公式](#生成公式)
- [建仓粘贴包](#建仓粘贴包ai-主动产出的时机与格式)
- [同步点位清单](#同步点位清单一处生成处处一致)
- [质量自检](#质量自检生成后-10-秒过一遍)
- [何时重新生成](#何时重新生成)

## 生成公式

**一句话 = 是什么（可搜索名词）+ 给谁/干什么 + 最大卖点（数字优先）**

- ≤120 字符——GitHub About 上限 350，但搜索结果截断约 120，**为截断线写作**（卖点必须落在截断前）
- 含 1-2 个目标搜索词：用**用户会搜的词**，不是你自封的词（搜「resume checker」的人多，搜「resume linter」的人少——除非你就是要做这个细分）
- 禁空话：「A cool tool」「一个强大的」「简单易用」——删掉形容词后信息量不掉才算合格
- 英文为 canonical 主版本；中文副版本可放宽到自然表达（发中文渠道直接用）

按项目形态套模板：

| 形态 | 模板 | 例 |
|---|---|---|
| 工具 | `<干什么(动词)> — <卖点/数字> (<形态>)` | `Calculate optimal container loading plans — cut shipping costs 15% (CLI + Web)` |
| 库/SDK | `<语言> <类型> for <场景> — <与主流差异>` | `Zero-dep TS parser for messy CSV exports — handles broken encodings` |
| Web 产品 | `<帮谁> <干什么> without <痛点>` | `Check your resume against 8 recruiter-side rules — 100% in-browser, no upload` |

反面示例：✗ `A cool tool` ✗ `一个强大的简历工具` ✗ `Next.js boilerplate`（没说 prewire 了什么）。

## 建仓粘贴包（AI 主动产出的时机与格式）

用户流程是「**网页建空仓 → AI 推送**」（见工作区 Git 纪律）。AI 在下列任一时机**主动**产出粘贴包，供用户建仓时逐项复制：

1. scope 定稿/立项时（`/mvp-scaffold` 开工检查触发）
2. 用户说「我要去建仓了」「帮我起个仓库名」
3. 首次 push 前发现 description 仍为空（兜底）

```markdown
## 建仓粘贴包：<项目名>

**仓库名**（选一，动宾/名词组合、可搜索）:
1. resume-reviewer
2. resume-checker

**GitHub Description（About 栏，英文 canonical）**:
Check your resume against 8 recruiter-side rules — runs 100% in your browser.

**中文副描述（README.zh-CN / 中文渠道）**:
简历体检器：按招聘方视角的 8 条规则检查简历，数据不出浏览器。

**Topics（8 个内，大类+精确词混搭）**:
resume, resume-checker, career, job-search, browser, privacy, tool, lint

**website**: 部署后补 https://<项目>.<域名>
```

产出后 AI 记住 canonical 英文版——**后续所有点位以此为准**，改描述先改 canonical 再同步。

## 同步点位清单（一处生成，处处一致）

| 点位 | 写哪个版本 | 谁来写 |
|---|---|---|
| GitHub About description | canonical 英文 | 用户网页粘贴，或 AI 代填 `gh repo edit --description "..."` |
| GitHub topics + website | 粘贴包 topics/website | `gh repo edit --add-topic x --homepage y` 或网页 |
| README 首行 blockquote | canonical（中文版 README 用中文副版） | AI（README 生成时） |
| `package.json` 的 `description` | canonical，逐字相同 | AI（骨架生成时） |
| 工作区 PROJECTS.md「一句话」 | 中文副版（内部表中文） | AI（登记时） |
| 发布渠道文案首句 | canonical 改写成渠道语气 | `/oss-launch` |

三处一致（GitHub = package.json = README）是 standard-readme 硬规则；PROJECTS.md 与渠道文案允许语种/语气变化，但**卖点与数字不得走样**。

## 质量自检（生成后 10 秒过一遍）

- [ ] ≤120 字符，且卖点落在前 120 字符内
- [ ] 含 1-2 个用户真会搜的词
- [ ] 删掉全部形容词，信息量不掉
- [ ] 外行 5 秒能复述「这项目是干嘛的」
- [ ] 仓库名不在商标/知名项目撞名区（建仓前 GitHub 搜一遍）

## 何时重新生成

- scope 大改、卖点变了 → 重生成 + 全点位同步
- `/growth-analytics` 显示搜索词没带来流量 → 换搜索词重生成
- 重生成后检查已发布渠道的旧文案是否要跟（发布帖不改，新内容用新描述）

## 与其他 skill 的衔接

- `/mvp-scaffold` 开工检查触发本粘贴包（立项即生成）
- `/oss-launch` 渠道文案以 canonical 为母本
- `/growth-analytics` 搜索流量数据反哺重生成
