# Skill Bazaar

**Created by [逆熵](https://github.com/ggx071629-sys)**

[中文](./README.md) · **English**

[![GitHub stars](https://img.shields.io/github/stars/ggx071629-sys/skill-bazaar?style=flat&color=e6ad35)](https://github.com/ggx071629-sys/skill-bazaar)
[![8 skills](https://img.shields.io/badge/skills-8-0d7664)](https://github.com/ggx071629-sys/skill-bazaar)
[![MIT](https://img.shields.io/badge/license-MIT-3864a6)](./LICENSE)

Eight independent engineering skills for Codex, Claude Code, Cursor and other coding agents. Use them to take over a repository, choose a stack or investigate a regression. Each one asks the agent to show its evidence and flag what it couldn't verify.

## Try Project Governance

Run this in your project and select your agent when prompted. The [Skills CLI](https://github.com/vercel-labs/skills/blob/main/docs/commands.md#skills-add) requires Node.js 22.20 or later.

```bash
npx skills add ggx071629-sys/skill-bazaar --skill project-governance
```

Start with a read-only handoff review in Codex.

> Use $project-governance for a read-only handoff review of this repo. If a new teammate clones it tomorrow and follows the setup docs, what files or steps might fail? Rank the risks, cite exact file paths and Git evidence, and do not modify any files.

You can also ask for setup or a specific fix.

> Use $project-governance to document how to run and verify this new project with the tools already in place.

> Use $project-governance to keep scratch files out of the package. Preserve required assets and sanitized examples. Limit the fix to packaging.

To find out what's taking up space in an existing release, install [Project Slimming](./project-slimming/README.md) separately.

> Use $project-slimming for a read-only review of our release package. Which diagnostic files actually shipped? List their paths, sizes and any uses we still need to confirm.

To choose from the full collection, run `npx skills add ggx071629-sys/skill-bazaar`. Installation defaults to the current project. Add `-g` to install across projects. In other agents, use their skill picker or invocation syntax.

## Did Cancel restore the original value?

In this deliberately faulty local demo, Cancel should restore the original name. We followed [UI branch regression](./ui-branch-regression/README.md) in Chrome. The editor closed, but the name changed from `North` to `Orbit`.

![Local Chrome demo showing North edited to Orbit and still displaying Orbit after Cancel.](./docs/assets/cancel-regression.png)

**Failed.** The screen shows the wrong value. Checking whether a server stored the change would require separate evidence. This demo is offline. [Download the demo and try it locally](./docs/cancel-demo.html)

## Choose a skill

Each guide includes an install command, a prompt and an example of what to expect.

| Task and skill | What you get |
| --- | --- |
| [Project Governance `project-governance`](./project-governance/README.md) | Guidance on file locations and checks, a read-only review of missing inputs and local changes by default, or fixes you authorize |
| [Project Slimming `project-slimming`](./project-slimming/README.md) | A read-only breakdown of costs, reasons to keep or change each item, and measured savings after approved changes and reruns |
| [Audit project integrity](./project-integrity-audit/README.md) | A read-only account of coverage, blind spots and remaining risks |
| [Choose a stack for v1](./tech-stack-selection/README.md) | Trade-offs, confirmed decisions and open questions |
| [Split an approved spec into phases](./agent-phase-plans/README.md) | A master plan, phase checklists and a handoff point |
| [Sync a product decision across docs](./product-decision-sync/README.md) | Updated page descriptions, state rules and unresolved exceptions |
| [Explain a missed check after a workflow change](./workflow-change-diagnosis/README.md) | Version comparison, execution evidence and a way to test the diagnosis |
| [Exercise validation, Cancel and Back](./ui-branch-regression/README.md) | Reproduction steps, expected and actual behavior, and blocked checks |

## Contribute and reuse

Create a top-level directory named after your skill. Include `SKILL.md` and [LICENSE](./LICENSE). Add `references/`, `scripts/` or `agents/openai.yaml` as needed. Verify standalone installation, add bilingual examples, update the links and counts in both indexes, then open a pull request.

The [MIT License](./LICENSE) permits commercial use, modification and redistribution. Keep the copyright and permission notices in copies or substantial portions.

If a skill helped you catch a problem, **Star** [Skill Bazaar](https://github.com/ggx071629-sys/skill-bazaar) on GitHub to find it again.
