# 界面操作分支回归 · UI branch regression

**Created by [逆熵](https://github.com/ggx071629-sys)**

[Skill Bazaar · 全部技能](https://github.com/ggx071629-sys/skill-bazaar) · [All skills](https://github.com/ggx071629-sys/skill-bazaar/blob/main/README.en.md) · [SKILL.md](./SKILL.md) · [MIT](./LICENSE)

给出可操作的测试页面、虚构数据和预期行为。需要能操作浏览器或应用的助手。无法观察的步骤应标为受阻。

## 安装 · Install

```bash
npx skills add ggx071629-sys/skill-bazaar --skill ui-branch-regression
```

## 在 Codex 中试用

下载 [cancel-demo.html](https://github.com/ggx071629-sys/skill-bazaar/blob/main/docs/cancel-demo.html)，在浏览器中打开。刷新即可重置。

> 用 $ui-branch-regression 在本地演示页把工作区名称从 North 改成 Orbit，点取消。按约定应恢复 North。检查编辑状态和当前名称，不要点保存。

本地 Chrome 演示实测：取消后编辑框关闭，页面仍显示 `Orbit`。这一分支失败。演示页故意保留这个缺陷，仅用虚构数据，未接入后端。

![取消后仍显示草稿 · Cancel kept the draft](https://raw.githubusercontent.com/ggx071629-sys/skill-bazaar/main/docs/assets/cancel-regression.png)

## Try it in Codex

Download [cancel-demo.html](https://github.com/ggx071629-sys/skill-bazaar/blob/main/docs/cancel-demo.html) and open it in a browser. Reload to reset. The agent needs browser or app access. Mark inaccessible steps as blocked.

> Use $ui-branch-regression on the local demo. Change the workspace name from North to Orbit, then cancel. Expect North. Check both the editor state and displayed value. Do not save.

Observed in a local Chrome demo: the editor closed, but `Orbit` remained visible. This branch failed. The demo used a deliberate defect, fictional data and no backend.
