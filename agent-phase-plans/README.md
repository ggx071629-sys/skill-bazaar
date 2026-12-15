# 分阶段计划与接续 · Phased plans and handoffs

**Created by [逆熵](https://github.com/ggx071629-sys)**

[Skill Bazaar · 全部技能](https://github.com/ggx071629-sys/skill-bazaar) · [All skills](https://github.com/ggx071629-sys/skill-bazaar/blob/main/README.en.md) · [SKILL.md](./SKILL.md) · [MIT](./LICENSE)

适合已确认目标、需要多轮完成的工作。先提供方案位置、验收条件和本轮停止点，已有计划可直接接续。

## 安装 · Install

```bash
npx skills add ggx071629-sys/skill-bazaar --skill agent-phase-plans
```

## 在 Codex 中试用

> 用 $agent-phase-plans 把已批准的 CSV 导入方案拆成解析、预览、入库三个阶段。仅写计划，列出重复行的验收条件，不开始开发。

示例：主计划列出三个阶段及依赖。解析阶段的首项写明样例输入和检查方式。重复行规则若未确定，记作阻塞，保留给下一轮。

## Try it in Codex

Start from an approved spec. Point to the acceptance criteria, any existing plan and where the current session should stop.

> Use $agent-phase-plans to split the approved CSV import spec into parsing, preview and persistence. Plan only. Include acceptance criteria for duplicate rows.

Example: link the three phases and their dependencies. Give the first parsing task sample input and a check. Carry any unresolved duplicate policy forward as a blocker.
