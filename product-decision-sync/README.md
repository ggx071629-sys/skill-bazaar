# 产品决策同步 · Product decision sync

**Created by [逆熵](https://github.com/ggx071629-sys)**

[Skill Bazaar · 全部技能](https://github.com/ggx071629-sys/skill-bazaar) · [All skills](https://github.com/ggx071629-sys/skill-bazaar/blob/main/README.en.md) · [SKILL.md](./SKILL.md) · [MIT](./LICENSE)

一条已确认的产品决定，可能同时影响页面入口、状态表和验收用例。指定哪些文档可以改，以及哪些历史版本应保留。

## 安装 · Install

```bash
npx skills add ggx071629-sys/skill-bazaar --skill product-decision-sync
```

## 在 Codex 中试用

> 用 $product-decision-sync 更新当前需求文档。已确认将“收藏”改为“稍后读”。检查空状态、列表标题和帮助页。保留历史版本说明，不改代码。

示例：同步现行文案，列出受影响的文件。埋点名称是否跟着改需单独确认，不能仅凭界面改名决定。

## Try it in Codex

A single product decision can affect entry points, state tables and acceptance criteria. Specify which documents may change and which history to preserve.

> Use $product-decision-sync to update the current spec after the approved rename from Favorites to Read Later. Check the empty state, list title and help page. Preserve release notes and code.

Example: update affected copy and list the files. Leave analytics event names open unless the team separately approved a tracking change.
