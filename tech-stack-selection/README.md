# 技术选型与决策记录 · Technology decisions

**Created by [逆熵](https://github.com/ggx071629-sys)**

[Skill Bazaar · 全部技能](https://github.com/ggx071629-sys/skill-bazaar) · [All skills](https://github.com/ggx071629-sys/skill-bazaar/blob/main/README.en.md) · [SKILL.md](./SKILL.md) · [MIT](./LICENSE)

在选型讨论里分清硬约束、建议和已拍板的决定。给出当前团队、首版用户和部署条件，能更快缩小选项。

## 安装 · Install

```bash
npx skills add ggx071629-sys/skill-bazaar --skill tech-stack-selection
```

## 在 Codex 中试用

> 用 $tech-stack-selection 帮我选存储方案。首版是单人离线桌面记账工具，要支持本地导出，云同步还没决定。比较 SQLite 和 JSON 文件，先讨论，不改文档。

示例：按多笔交易更新、查询、备份和迁移成本比较。把离线使用记为已确认约束，数据库选择记为建议，云同步保持待定。

## Try it in Codex

Give the agent constraints such as team size, deployment and the first user journey. Keep recommendations separate from approved decisions.

> Use $tech-stack-selection to compare SQLite and JSON files for an offline, single-user expense tracker with local export. Cloud sync is undecided. Discuss only.

Example: compare multi-record updates, queries, backups and migrations. Record offline access as a requirement, the preferred store as a recommendation and cloud sync as open.
