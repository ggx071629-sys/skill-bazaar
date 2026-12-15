# 项目完整性审计 · Project integrity audit

**Created by [逆熵](https://github.com/ggx071629-sys)**

[Skill Bazaar · 全部技能](https://github.com/ggx071629-sys/skill-bazaar) · [All skills](https://github.com/ggx071629-sys/skill-bazaar/blob/main/README.en.md) · [SKILL.md](./SKILL.md) · [MIT](./LICENSE)

想知道哪些行为有测试证据，哪些仍是盲区？可以审整个项目、只审一个领域，或仅汇总已有发现。全程只读。

## 安装 · Install

```bash
npx skills add ggx071629-sys/skill-bazaar --skill project-integrity-audit
```

## 在 Codex 中试用

> 用 $project-integrity-audit 只审测试假绿。检查取消订单的测试有没有断言最终状态，列出已查、未查和仍然存在的风险。

示例：测试只断言接口返回成功，没检查订单状态。列出对应测试和缺失的断言，标出是否运行过。缺少断言本身不足以认定订单取消失败。

## Try it in Codex

Review the whole project, focus on one area or summarize existing findings. All three modes are read-only.

> Use $project-integrity-audit to check for false positives in order cancellation tests only. Which tests assert the final order state? List gaps and remaining risks.

Example: a test checks the response code but omits the final order state. Identify the test, the missing assertion and whether it ran. A missing assertion alone cannot establish a product defect.
