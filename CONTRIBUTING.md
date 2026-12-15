# 贡献指南 · Contributing

## 开始前 · Before editing

```sh
git --no-optional-locks status --short --branch
git diff --cached --stat
git diff --stat
```

这里是一个公开的 Git 仓库。每个顶层技能目录独立分发。保留已有修改，先确认归属再处理重叠改动。不要创建本地备份或恢复副本。

This is a public repository. Each top-level skill ships independently. Preserve existing edits and resolve overlapping ownership before touching them. Do not create local backups or recovery copies.

## 修改技能 · Editing a skill

- `SKILL.md` 的 `name` 与目录名一致，填写 `description` 和 `license: MIT`，随包保留与根目录相同的 [LICENSE](./LICENSE)。执行所需的材料放在技能内。
- 调整触发条件、行为或安装方式时，同步技能的双语 README、示例和已有的 `agents/openai.yaml`。增删或改名时，同步[中文首页](./README.md)和[英文首页](./README.en.md)的表格、简介和数量徽章。移动文件前用 `git grep -nF -- '旧路径'` 查找引用，修改后复查。
- 若有计划，验收后将完成项移入原文档的历史区，保留证据与未决项。明确区分计划、实测结果和已发布版本。

Match the manifest name to its folder, provide a description, declare MIT and include the root license text. Keep runtime references inside the skill. Update both languages, examples and existing agent metadata when behavior or installation changes. For additions, removals or renames, update both tables, introductions and badges. Search for old paths before and after moving files. Archive accepted plans in their original document, keeping evidence and open items separate from release claims.

## 检查 · Checks

在根目录运行。只需 Git 和带 YAML 标准库的 Ruby 2.6+，无需安装项目依赖。

Run at the root with Git and Ruby 2.6+ including YAML. No project dependencies are required.

```sh
ruby scripts/check.rb
git diff --check
git diff --cached --check
```

[检查脚本](./scripts/check.rb)读取工作区，包括未忽略的新文件。它核对清单、许可证、安装命令、两份目录表和徽章，以及 Markdown 行内相对文件链接。提交前用 `git ls-files -- <path>` 确认新增材料已纳入索引。人工核对双语含义、代码段中的路径、外部链接和锚点。

The checker reads the working tree, including non-ignored new files. It checks manifests, licenses, install commands, both tables and badges, and inline relative file links. Verify new files are in the index with `git ls-files -- <path>`. Review translations, paths in code spans, external links and anchors manually.

- **修改技能后**，用 Node.js 22.20+ 在仓库根目录运行 `npx skills add . --list` 核对发现结果。新增技能或修改打包方式时，在空的测试项目中运行 `npx skills add /absolute/path/to/skill-bazaar --skill <name>`，选择项目级安装，核对随包材料并试跑示例。将占位符换成实际路径和名称。
- **修改演示后**，按 [UI 回归示例](./ui-branch-regression/README.md) 在浏览器复测。取消后仍显示 Orbit 是故意保留的缺陷。保留原始截图和复现记录。

For skill changes, use Node.js 22.20+ and the list command above to check discovery. For new skills or packaging changes, substitute the actual local path and name in the second command. Install at project scope in an empty test project, inspect the files and try the example. For demo edits, repeat the browser exercise and preserve its evidence. Cancel deliberately leaves Orbit visible.

## 文件与凭据 · Files and credentials

可重现的试验输出放在根目录 `tmp/`。记录重跑命令，创建者确认可重建且获准后再清理。原稿、回执和唯一证据不能当临时文件处理。仅提交脱敏示例。若发现凭据，停止传播，私下通知维护者排查和轮换。

Use root `tmp/` for reproducible experiments. Record how to rerun them. Only the creator should clean up after confirming reproducibility and authorization. Protect originals, receipts and unique evidence. Keep credentials and logs out of commits. If a leak is suspected, stop sharing and privately arrange investigation and rotation.

```sh
git check-ignore -v --no-index -- .env .npmrc tmp/test.txt .env.example
git ls-files -- .env .npmrc tmp/test.txt .env.example
```

上例中，`.env.example` 应命中以 `!` 开头的例外规则，仍可提交。忽略规则不移除已跟踪的文件。远端克隆不含本机未推送的提交、工作区修改、未跟踪或仅存在于本地的忽略文件。

The `!` rule keeps `.env.example` visible. Ignore rules leave tracked files intact. A fresh clone omits unpushed commits, local edits, untracked files and local-only ignored material.

## 提交与发布 · Review and release

按路径审查和暂存，以下以单个文档为例。先检查整个暂存区，仅在获准且范围一致时提交。PR 说明改动、实测结果和未验证项。

Review and stage only intended paths. This example covers one document. Check the entire index and commit only when authorized and the scope matches. Include results and gaps in the pull request.

```sh
git diff -- README.md
git add -- README.md
git diff --cached
git diff --cached --check
git commit -m "Clarify installation steps"
```

仓库直接分发源文件，无构建产物或独立版本号。用提交 SHA 标识版本。用 `git ls-remote --symref origin HEAD refs/heads/main` 核对远端。推送、创建 PR、合并、打标签或发布前须明确授权和目标。回退普通提交用 `git revert <sha>`，重新检查并走同样的评审流程，保留历史。

Skills ship as source, with no build or separate version number. Identify revisions by commit SHA and check the remote with the command above. Pushing, opening or merging a PR, tagging and publishing each require authorization for the target. To undo a regular commit, use `git revert <sha>`, rerun checks and review the revert.

## 发布后检查 · After a push

[GitHub Actions](./.github/workflows/checks.yml) 在每次分支推送时检查仓库，技能有变动时再核对发现结果。推送到本仓库的 `main` 后，按提交号查看发布检查日志。下表的退出码 2 在 Actions 中显示为警告，版本或安装错误会让检查失败。

[GitHub Actions](./.github/workflows/checks.yml) checks the repository on each branch push and runs discovery when skills change. After pushing to this repository's `main`, review the release logs for that commit. Actions reports exit code 2 below as a warning. Revision or installation errors fail the check.

获准推送前，用上面的 `git ls-remote` 记录远端 `refs/heads/main` 的完整 SHA。若自动检查未运行，可在 Actions 选择 `main` 并填入这个 `base_sha`，或在发布提交上运行[本地检查](./scripts/check_release.rb)。把 `BASE_SHA` 换成该值，覆盖整次推送。

Before an authorized push, record the full SHA of `refs/heads/main` from the live query above. If the workflow did not run, select `main` in Actions and supply that SHA as `base_sha`, or run the [local check](./scripts/check_release.rb) at the published commit. Replace `BASE_SHA` with the recorded SHA to cover the entire push.

```sh
ruby scripts/check_release.rb BASE_SHA
```

这项联网检查独立于日常检查。它核对 GitHub 默认分支和 `main` 的提交。仅改仓库管理文件时到此结束。有技能变动时，使用 Node.js 22.20+ 和 npx 在 `tmp/release-<起点前12位>-<终点前12位>/` 单次安装变动的技能，核对来源、提交、文件清单和内容。重跑会复核已有安装，不覆盖或删除文件。

The online check runs separately from local checks. It verifies the GitHub default branch and main revision. Repository-only edits stop there. For changed skills it uses Node.js 22.20+ and npx to install just those skills together in `tmp/release-<base12>-<head12>/`. It checks the source, revision, file list and contents. Reruns verify the existing installation without overwriting or deleting files.

脚本用 curl 检查 Skills.sh 详情页、安装命令、署名链接，并逐字节比对公开下载的 `SKILL.md`。折叠正文需展开 **Show more** 复核。稍后只复查市场时，运行 `ruby scripts/check_release.rb BASE_SHA --market-only`。无需重新推送或安装。

The checker uses curl to inspect each Skills.sh listing, install command and byline link. It compares the public download of `SKILL.md` byte for byte with the commit. If the byline is folded, expand **Show more** to verify it. To recheck the market later, run `ruby scripts/check_release.rb BASE_SHA --market-only`. No new push or install is needed.

Actions 每 6 小时只复查 `main` 上待同步或未能确认的技能。清单为空时跳过市场请求，不重复安装。清单有变化时保存为 `skills-sh-pending`，保留 7 天。每个技能按 `SKILL.md` 版本独立计时。同步成功即移出清单，满 72 小时仍未确认则报错并停止重试该版本，需人工核对。

Every six hours, Actions retries only pending or unverified listings on `main`. It skips installation and makes no market requests when the list is empty. Actions saves the list as `skills-sh-pending` only when it changes and keeps it for seven days. Each manifest has its own timer. A successful check clears the entry. If a listing is still unconfirmed after 72 hours, the run fails and retries stop for that version pending manual review.

手动复查时，在 Actions 选择 `main`，留空 `base_sha` 即可复查待处理项。要补查指定发布范围，填写发布前的 SHA 并勾选 `market_only`。

To retry pending listings now, run the workflow on `main` with `base_sha` blank. To check a release without reinstalling, enter the pre-release SHA and select `market_only`.

| 退出码 · Exit | 处理方式 · Action |
| --- | --- |
| 0 | 所选检查通过或无对应变更。Selected checks passed or did not apply. |
| 1 | 参数、远端版本或安装检查失败，或市场复查超时。Check the arguments, GitHub revision, installation or overdue listing. |
| 2 | GitHub 已发布，市场待同步（`PENDING`）、无法确认（`UNVERIFIED`）或需核对旧条目（`REVIEW`）。GitHub is published. Report stale snapshots, unverified pages or removed listings separately. |
