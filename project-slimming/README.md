# 项目瘦身 · Project Slimming

**Created by [逆熵](https://github.com/ggx071629-sys)**

[Skill Bazaar 中文首页](https://github.com/ggx071629-sys/skill-bazaar) · [English Home](https://github.com/ggx071629-sys/skill-bazaar/blob/main/README.en.md) · [SKILL.md](./SKILL.md) · [MIT](./LICENSE)

## 安装 · Install

```bash
npx skills add ggx071629-sys/skill-bazaar --skill project-slimming
```

## 中文说明

### 什么时候用它

项目越来越大，先说清最想省什么。清掉本机的回放录像能腾出磁盘空间，但如果录像从未打进发布包，用户的下载量就不会变。这个技能也能检查代码、依赖、文档和 AI 每次开工要读的材料。只想预防以后膨胀时，可以直接从项目治理入手。

### 提问示例

**检查**　只点名技能时默认只读。

> 用 $project-slimming 看看这个工作区为什么这么大。分别列出回放录像、原始素材和 Git 元数据的实际占用。

**规划**　限定范围，先看取舍。

> 用 $project-slimming 只给文档和 AI 上下文瘦身方案。新会话仍要能找到现行规则、识别例外，并知道哪些操作需要我批准。只在对话里回答。

**执行**　先核对清单中的路径和版本，再授权。下面的路径只用于演示。

> 用 $project-slimming 执行刚才清单的第一批。我只批准删除清单中 SHA-256 对应的普通文件 `scratch/a.bin`。保留同目录的验收记录。允许按清单重跑一次生成命令，分别测量删除后和重跑后的占用。

### 怎样看结果

如果文件删除后省了 256 KiB，下次运行又完整生成，持续节省就是零。若文件换成了符号链接，该批会暂停，链接目标保持原样。有些项目检查完没有可靠的精简项，结果会说明保留原因和缺少的证据。

## English Guide

### When to use it

Start with the cost you want to cut. Clearing local replays can free disk space without saving users a single byte on download. You can also look for unnecessary code, dependencies, documentation or required reading for an AI agent. If you only want to prevent future growth, start with project governance.

### Try these prompts

**Inspect** is the default when you invoke the skill by name.

> Use $project-slimming to find out why this workspace is so large. Break down disk usage for replays, original assets and Git metadata.

**Plan** lets you weigh the tradeoffs before making changes.

> Use $project-slimming to suggest ways to reduce the docs and AI context we have to read. A fresh session must still find the current rules, recognize exceptions and know when to ask for approval. Reply in chat only.

**Slim** applies the changes you approve. Review the paths and versions first. The path below is an example.

> Use $project-slimming to carry out the first batch we just reviewed. I approve deleting only the regular file `scratch/a.bin` with the SHA-256 listed in that batch. Keep the acceptance records beside it. You may rerun the listed generator once. Measure disk usage after deletion and again after the rerun.

### Reading the result

If deleting the file frees 256 KiB and the next run recreates it in full, the lasting savings are zero. If a symlink has replaced the file, the batch stops and the link target stays untouched. When nothing qualifies for cleanup, expect a short account of what needs to stay and what evidence is missing.
