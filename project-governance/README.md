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

## Try it in Codex

Review what a teammate can recover from a fresh clone. The default is read-only. Ask explicitly for setup or fixes.

> Run a read-only $project-governance review. Compare the README with tracked startup files. Do not install dependencies, edit files or push.

Example: the README references `.env.example`, but Git does not track the local copy. Cite the setup step and Git evidence, suggest a template without secrets and flag any unverified remote state.
