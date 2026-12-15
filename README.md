# Skill Bazaar

**Created by [逆熵](https://github.com/ggx071629-sys)**

**中文** · [English](./README.en.md)

[![GitHub stars](https://img.shields.io/github/stars/ggx071629-sys/skill-bazaar?style=flat&color=e6ad35)](https://github.com/ggx071629-sys/skill-bazaar)
[![8 skills](https://img.shields.io/badge/skills-8-0d7664)](https://github.com/ggx071629-sys/skill-bazaar)
[![MIT](https://img.shields.io/badge/license-MIT-3864a6)](./LICENSE)

给 Codex、Claude Code 和 Cursor 等编程助手的 8 个独立技能。接手旧项目、做技术选型、排查回归时，让助手交代清楚查了什么、证据在哪、还有什么没验证。

## 项目治理示例

在目标项目目录运行以下命令，按提示选择你的编程助手。[安装工具](https://github.com/vercel-labs/skills/blob/main/docs/commands.md#skills-add)需要 Node.js 22.20 或更高版本。

```bash
npx skills add ggx071629-sys/skill-bazaar --skill project-governance
```

安装后，可以先用 Codex 做一次只读交接检查。

> 用 $project-governance 只读检查一下当前仓库。假如新同事明天刚 clone 下来，按现有文档启动项目可能会缺哪些文件或卡在哪一步？按风险高低排序，给出具体文件路径和核查依据，不要修改任何文件。

也可以明确要求初始化或专项整改。

> 用 $project-governance 为新项目补上运行和验证说明，沿用现有工具。

> 用 $project-governance 只修复打包时混入临时文件的问题，保留必要资源和脱敏示例。

想先弄清已有发布包大在哪里，可以单独安装[项目瘦身](./project-slimming/README.md)。

> 用 $project-slimming 只读检查现有发布包。哪些诊断文件真的打进去了？列出包内路径、占用和仍需确认的用途。

想先浏览再选？运行 `npx skills add ggx071629-sys/skill-bazaar`。默认安装到当前项目，加 `-g` 可跨项目使用。其他助手可按各自的方式选择技能。

## 取消编辑后，旧值回来了吗？

在这个故意保留缺陷的本地演示页中，约定取消后恢复原名。按照 [UI 分支回归](./ui-branch-regression/README.md) 的步骤在 Chrome 实际操作，编辑框确实关闭了，名称却从 `North` 变成了 `Orbit`。

![本地 Chrome 演示。原名 North，改为 Orbit，取消后仍显示 Orbit。](./docs/assets/cancel-regression.png)

**取消分支失败。** 演示页没有连接后端。[下载演示页，在浏览器里复现](./docs/cancel-demo.html)

## 按任务选择技能

点任务名称查看单独安装命令、示例提问和预期结果。

| 任务与技能 | 你会拿到什么 |
| --- | --- |
| [项目治理 `project-governance`](./project-governance/README.md) | 明确文件去向和验证方法，默认只读排查克隆后缺失的输入和仅存本机的改动，按授权修复具体问题 |
| [项目瘦身 `project-slimming`](./project-slimming/README.md) | 只读查明开销，列出可精简项和保留理由，按授权分批执行，复测重跑后还能省多少 |
| [审计项目，找出未覆盖的地方](./project-integrity-audit/README.md) | 只读审计报告，区分已查、未查和残留风险 |
| [决定首版技术路线](./tech-stack-selection/README.md) | 方案取舍、已定事项和待验证问题 |
| [把已确认的需求拆成多阶段任务](./agent-phase-plans/README.md) | 主计划、分阶段清单和下一次接手的位置 |
| [同步一项产品决定](./product-decision-sync/README.md) | 受影响的页面说明、状态规则和待确认例外 |
| [查明改流程后为什么漏检](./workflow-change-diagnosis/README.md) | 前后版本对照、执行证据和验证建议 |
| [验证表单、取消、返回等操作](./ui-branch-regression/README.md) | 实际操作路径、预期与观察结果、受阻项 |

## 贡献与许可

新增技能时，在根目录创建同名文件夹，放入 `SKILL.md` 和 [LICENSE](./LICENSE)，按需添加 `references/`、`scripts/` 或 `agents/openai.yaml`。确保能单独安装，补上中英文示例和两份首页的入口，更新技能数量后提交 Pull Request。

全仓库采用 [MIT 许可证](./LICENSE)，允许商用、修改和再分发。分发副本或实质性部分时须保留版权和许可声明。

如果某个技能帮你发现了问题，欢迎在 [GitHub 仓库](https://github.com/ggx071629-sys/skill-bazaar) 右上角点 **Star**，方便下次找回来。
