# 项目治理 · Project Governance

**Created by [逆熵](https://github.com/ggx071629-sys)**

[Skill Bazaar 中文首页](https://github.com/ggx071629-sys/skill-bazaar) · [English Home](https://github.com/ggx071629-sys/skill-bazaar/blob/main/README.en.md) · [SKILL.md](./SKILL.md) · [MIT](./LICENSE)

## 安装 · Install

```bash
npx skills add ggx071629-sys/skill-bazaar --skill project-governance
```

## 中文说明

### 什么时候用它

刚接手别人的老仓库，或者准备把自己的项目移交给新同事时，最怕“我电脑上能跑，别人一拉下来就缺文件、缺脚本、搞不清怎么发版”。

新项目开工时，也可以用它确定文件放哪里、怎样验证、哪些操作需要批准。**默认只读**。只点名技能、要求检查或先出方案时，它会在对话里给出建议。只有明确要求初始化或整改时，才会在指定范围内补缺。已有做法够用时可以零改动结束。

完整治理覆盖工程基础、版本与安全、文件与文档、质量与交付、AI 协作五个领域。只问一个问题，就只查相关部分。

### 提问示例（可直接复制）

在 Codex 中可用 `$project-governance` 点名，在 Claude Code / Cursor 中可用 `/project-governance` 或直接提技能名：

**初始化**

> 用 $project-governance 帮这个新项目做好开工准备。沿用现有工具，在 README 里补上文件去向、运行命令和验证方法。不要初始化 Git。

**只读交接检查**

> 用 $project-governance 只读检查当前仓库。对照 README 的启动步骤和 Git 实际跟踪的文件，看看新同事刚 clone 下来会缺哪些启动配置或卡在哪一步。不要装依赖、不要改文件，也不要推送远端。

**专项整改**

> 用 $project-governance 只调整今后的诊断文件留存规则。沿用已有临时目录，检查实际交付包里有没有混入诊断文件。保留验收证据，旧文件不动。

### 你会拿到什么

- **按风险排序的发现**。例如 README 第 2 步要求复制 `.env.example`，本机有这个文件，`git ls-files -- .env.example` 却没有输出。交接前应核对忽略规则，准备可纳入版本控制的脱敏模板。
- **验证结果和待决定事项**。分开说明本地改动、已核实的远端版本和未验证项。提交、推送、发布、删除等操作都要分别明确授权和目标。

### 临时文件怎么管

只读检查会核对临时目录和 Git 忽略规则，无需创建目录或测试文件。默认使用仓库根目录的 `tmp/`，已有同用途目录就沿用。首次使用时按任务创建子目录（如 `tmp/<task>/`），并记录重建步骤。

按需导出，排障截图和追踪记录优先在失败或重试时保留。验收另有要求时以验收为准。Git 忽略规则不能保证交付包排除了这些文件，还要核对打包清单。

原始素材、持久状态、回执、最终报告和不可替代的验收证据应另行保存。不创建本地备份或恢复副本。清理临时文件前须逐项确认可重建，并获得你明确的删除授权。

> 用 $project-governance 只读检查临时目录。核对忽略规则，列出误放的原件或验收证据，不要创建或删除任何文件。

## English Guide

### When to use it

Use this skill before handing a repository to a teammate or right after inheriting one to catch “works on my machine” problems. Starting a new project? Establish where files belong, how to check a change, and which actions need approval.

**Reviews are read-only by default.** Invoke the skill on its own or ask for a review or plan to get advice in chat. Ask for setup or a specific fix to authorize edits within that scope. If everything you need is already in place, nothing changes.

A full review covers the development environment, version control and security, files and documentation, quality and delivery, and agent collaboration. A focused request stays on topic.

### Try these prompts

Use `$project-governance` in Codex, or `/project-governance` (or name the skill directly) in Claude Code and Cursor:

**Set up**

> Use $project-governance to get this new project ready for development. Use the existing tools and fill in any gaps in the README about where files go and how to run and verify the project. Leave Git uninitialized.

**Audit**

> Run a read-only $project-governance review of this repository. Compare the README setup instructions against the files Git actually tracks so we know what breaks on a fresh clone. Do not install dependencies, edit files, or push.

**Remediate**

> Use $project-governance to adjust how we retain future diagnostics. Reuse the existing scratch directory and check the package for stray diagnostics. Preserve acceptance evidence and leave old files alone.

### What to expect

- **Findings ranked by risk.** Suppose step 2 of the README says to copy `.env.example`. The file exists locally, but `git ls-files -- .env.example` returns nothing. Check the ignore rules and prepare a sanitized template for version control before handoff.
- **Results and open decisions.** The review separates local changes from verified remote revisions and flags what remains unverified. Commits, pushes, releases, and deletions each need explicit approval and a specific target.

### How temporary files are handled

A read-only review checks the temporary directory and Git ignore rules without creating directories or test files. Use `tmp/` at the repository root unless the project already has an equivalent directory. When a task first needs temporary storage, create a subdirectory such as `tmp/<task>/` and record how to regenerate its outputs.

Export files on demand. Prefer to keep diagnostic screenshots and traces only on failure or retry, unless acceptance requires more. Check the package contents separately. Git ignore rules alone cannot tell you what ships.

Keep original assets, persistent state, receipts, final reports, and irreplaceable acceptance evidence elsewhere. Never make local backups or recovery copies. Before cleanup, verify that each output can be regenerated and get explicit permission to delete it.

> Use $project-governance to review temporary storage in read-only mode. Check the ignore rules and flag any misplaced originals or acceptance evidence. Do not create or delete any files.
