# 项目交接检查 · Repository handoff review

[Skill Bazaar · 全部技能](https://github.com/ggx071629-sys/skill-bazaar) · [All skills](https://github.com/ggx071629-sys/skill-bazaar/blob/main/README.en.md) · [SKILL.md](./SKILL.md) · [MIT](./LICENSE)

准备移交项目时，先确认新同事从远端能拿到什么。默认按只读模式审查，也可明确要求建立规范或修复问题。

## 安装 · Install

```bash
npx skills add ggx071629-sys/skill-bazaar --skill project-governance
```

## 在 Codex 中试用

> 用 $project-governance 只读检查当前仓库。对照 README 和 Git 跟踪情况，找出新同事拉取后缺少的启动文件。不要安装依赖、修改文件或推送。

示例：README 要求复制 `.env.example`，但文件只存在于本机。报告应列出文档位置和 Git 跟踪结果，建议补一份无密钥的模板。远端未核实时单列说明。

### 临时文件怎么管

只读检查会核对临时目录和 Git 忽略规则，无需创建目录或测试文件。默认使用仓库根目录的 `tmp/`，已有同用途目录就沿用。首次使用时按任务创建子目录（如 `tmp/<task>/`），并记录重建步骤。

原始素材、回执、最终报告和不可替代的验收证据应另行保存。临时目录也禁止存放本地备份。清理前须逐项确认可重建，并获得你明确的删除授权。

> 用 $project-governance 只读检查临时目录。核对忽略规则，列出误放的原件或验收证据，不要创建或删除任何文件。

## Try it in Codex

Review what a teammate can recover from a fresh clone. The default is read-only. Ask explicitly for setup or fixes.

> Run a read-only $project-governance review. Compare the README with tracked startup files. Do not install dependencies, edit files or push.

Example: the README references `.env.example`, but Git does not track the local copy. Cite the setup step and Git evidence, suggest a template without secrets and flag any unverified remote state.

### How temporary files are handled

A read-only review checks the temporary directory and Git ignore rules without creating directories or test files. Use `tmp/` at the repository root unless the project already has an equivalent directory. When a task first needs temporary storage, create a subdirectory such as `tmp/<task>/` and record how to regenerate its outputs.

Keep original assets, receipts, final reports and irreplaceable acceptance evidence elsewhere. The ban on local backups also applies here. Before cleanup, verify that each output can be regenerated and get explicit permission to delete it.

> Use $project-governance to review temporary storage in read-only mode. Check the ignore rules and flag any misplaced originals or acceptance evidence. Do not create or delete any files.
