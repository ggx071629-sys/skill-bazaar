# 工作流改动归因 · Workflow change diagnosis

**Created by [逆熵](https://github.com/ggx071629-sys)**

[Skill Bazaar · 全部技能](https://github.com/ggx071629-sys/skill-bazaar) · [All skills](https://github.com/ggx071629-sys/skill-bazaar/blob/main/README.en.md) · [SKILL.md](./SKILL.md) · [MIT](./LICENSE)

流程调整后某个检查消失了，先找出两次实际执行的版本。带上前后运行记录、配置和结果，有助于区分规则变化与执行偏差。

## 安装 · Install

```bash
npx skills add ggx071629-sys/skill-bazaar --skill workflow-change-diagnosis
```

## 在 Codex 中试用

> 用 $workflow-change-diagnosis 对比最近两次发布检查。第二次报告少了移动端截图。检查运行版本、步骤日志和验收条件，只分析，不修改流程。

示例：若日志显示截图已生成，报告却未引用它，下一步核对附件收集规则。缺少执行日志时，保留“没有执行”和“结果没被收集”两种可能。

## Try it in Codex

Compare the versions that actually ran. Supply both run logs, configurations and outputs to distinguish a rule change from a skipped step.

> Use $workflow-change-diagnosis to investigate missing mobile screenshots in the second release report. Compare revisions, run logs and acceptance criteria. Do not edit the workflow.

Example: if the log records a screenshot, inspect how the report collects attachments. Without execution logs, both a skipped step and a missing attachment remain plausible.
