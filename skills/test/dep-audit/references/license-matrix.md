# License 合规矩阵（license-matrix）

> 「我能不能在 X 场景用 Y 许可的依赖？」速查表。

## 目录
- [主流 License 矩阵](#主流-license-矩阵)
- [组合规则](#组合规则)
- [高危信号](#高危信号)
- [自家项目 License 选择](#自家项目-license-选择)

## 主流 License 矩阵

| License | 商业闭源产品引用 | 修改后分发 | 作为依赖（不修改源码） | 备注 |
|---|---|---|---|---|
| MIT | ✅ | ✅（保留声明） | ✅ | 最宽松，事实标准 |
| Apache-2. | ✅ | ✅（保留声明+NOTICE） | ✅ | 附专利授权，企业偏好 |
| BSD-2/3 | ✅ | ✅（保留声明） | ✅ | 类 MIT |
| ISC / 0BSD / Unlicense | ✅ | ✅ | ✅ | 宽松 |
| MPL-2.0 | ⚠️ | 文件级 copyleft：改动的文件须开源，其余可闭源 | ✅ | Firefox 系 |
| LGPL-2/3 | ⚠️ | 动态链接 OK；静态合并受限 | ⚠️ | 桌面/移动端静态链接是常见事故点 |
| EPL-1/2 · EUPL | ⚠️ | **弱**传染（非 GPL 级）：文件级隔离可保其余闭源；EUPL 带显式兼容清单（可单向转 GPL 等） | ⚠️ | **逐案评估**——易被误当强传染一刀切禁入，也易被误当宽松放行 |
| GPL-2/3 | ❌ | 衍生作品整体须 GPL 开源 | ⚠️（工具链依赖如 gcc 例外多） | 传染性 |
| AGPL-3.0 | ❌ | **SaaS 网络使用也触发开源义务** | ⚠️ | 服务端引入即风险；也是双授权策略武器 |
| SSPL | ❌ | 服务化须开源整套设施 | ❌ | MongoDB 型，极受限 |
| CC-BY | ✅（署名） | ✅ | ✅ | 内容/素材向 |
| CC-BY-NC / ND | ❌ | ❌ 商用禁止 / 禁演绎 | ❌ | 图标/插画常见坑 |
| Elastic License / BSL | ❌（多数场景） | 竞争限制 | 看条款 | 源可见≠开源 |
| 无 LICENSE 文件 | ❌ | ❌ | ❌ | 默认「保留所有权利」 |

## 组合规则

- **你的闭源产品** 依赖 GPL/AGPL/无证包 → ❌ 阻断，找 MIT/Apache 替代
- **你的 MIT 开源项目** 依赖 GPL 库 → 技术上可行（用户自行承担），但阻碍商业双授权 → 尽量避免
- 传递依赖（依赖的依赖）也要查：`npx license-checker --direct` 先查直接，去掉 `--direct` 查全树
- 修改第三方源码 vendor 进来 → 按「分发」口径从严处理

## 高危信号

1. GitHub 仓库**没有 LICENSE 文件**却有代码 → 默认全保留，不可用
2. `package.json` 的 `license` 字段写 `"UNLICENSED"` → 私有包，内部可用、分发受限
3. 依赖指向个人 fork / git URL 而非 registry 版本 → license 继承原项目，仍需查
4. 图标/字体：**字体 license 独立体系**（OFL/商用授权），图标 CC-BY-NC 是重灾区
5. AI 生成代码里抄来的整段实现 → 溯源原 license（CODE_SOURCES.md 登记）
6. License 查不到 / 标 UNKNOWN → 按**不可用**处理，绝不默认放行（查清前不进商业项目构建）
7. 替代升级序：MIT/Apache 等价 → 购买商业授权（Qt 型）→ 进程/网络边界隔离，**隔离永远最后**

## 自家项目 License 选择

| 你的目标 | 建议 |
|---|---|
| 最大化传播与被采用 | MIT |
| 最大化 + 专利保护 | Apache-2.0 |
| 防云厂商拿去卖托管版 | AGPL-3.0（+ 可选商业双授权） |
| open-core 商业设计 | 核心 AGPL + 商业许可，详见 `/open-core-strategy` |

> 检查工具：`npx license-checker --summary`（Node）；OSV-Scanner / `cargo deny`（多语言）。
