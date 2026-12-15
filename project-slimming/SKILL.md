---
name: project-slimming
description: Find and measure waste in an existing project's workspace, release package, code, dependencies, docs, or AI context. Use for size investigations, cleanup plans, and approved reductions. Route prevention alone to project governance. Exclude machine-wide cleanup and general refactoring.
license: MIT
---

# Project Slimming

## What should get smaller?

Choose the cost the user cares about and name what must survive, including behavior, quality, data and evidence. A smaller checkout can still ship the same bloated package. For a broad request, survey the main costs briefly and investigate the most promising one first. Ask only when the answer changes the goal, risk or authority. Continue independent analysis meanwhile.

- **Inspect** by default, including a bare invocation or “Why is this so big?” Start at the relevant entry points and outputs. Report the main costs, supporting evidence and unknowns in chat.
- **Plan** within the requested area. Show what could change, what to keep and how to verify it. Write only a specifically requested report. Wait for approval to implement.
- **Slim** when the user authorizes specific changes. A general request to slim down a project allows investigation but grants no deletion rights.

Keep Inspect and Plan read-only apart from the requested report. Avoid installs, builds and commands that write caches, refresh the Git index or update refs. Use existing tools. If evidence is missing, say what would establish it.

For prevention alone, suggest project governance and skip the inventory. No other skill is required. Leave system files, shared caches, production data, Git history, dependency upgrades and unrelated redesigns out of scope. Never create local backups, recovery copies or copies of Git metadata.

## What proves something is redundant?

Read applicable rules. Identify active work, package boundaries, nested repos and worktrees. In each affected repo record the branch, HEAD, staged, unstaged and untracked changes, using Git with optional locks disabled. Capture a repeatable baseline and separate existing failures from new ones.

Look for a reason to keep each item. Trace its producer, consumers, current use and independent value. Age, size, ignore rules, equal hashes and scanner warnings alone prove little. For a rebuild claim, verify the inputs, tool and matching result. In read-only work use existing evidence. Protect originals, outstanding work and unique acceptance records.

Choose evidence that matches the cost. Repeat the same comparison after each change.

- **Workspace.** Measure allocated space over the same paths with the same tool. Count hard links once and check for links outside the set. Removing one name may free nothing. Separate Git metadata and external assets. File lengths alone cannot establish freed space.
- **Release.** Inspect actual package members, including ignored files. Compare bytes, required resources and startup with the same target, settings and inputs. For games also preserve visual quality, gameplay, difficulty and save compatibility.
- **Code.** Check routes, plugins, reflection, scheduled jobs and external callers. Combine configuration and available runtime evidence with tests of behavior, interfaces and callers. Line counts are secondary.
- **Dependencies.** Reconcile manifests, locks and dependency graphs with build, test and runtime loading. Verify affected installs, builds, startup and tests when authorized. Report direct dependency count and installed size separately.
- **Docs.** Trace references to the authoritative version. Keep decisions, exceptions, review evidence and validation inputs. Check links and have a reader complete the original task.
- **AI context.** Compare fresh sessions on the same model and task. Count the files actually read, including required attachments. Check outcomes and permissions. Report token savings only with measured usage.

Separate proven candidates from protected items and open questions. Give the reason or missing evidence for each. Rank candidates by lasting benefit, risk and cost of verification. Flag short-lived cache savings. If nothing qualifies, stop with zero changes.

## What did the user approve?

Make each batch one independently testable change. Specify exact paths or code ranges, revision or digest, evidence, expected gain, possible loss and checks. Deleting files or data requires explicit approval for each item at that version. Honor unchanged approvals without asking again.

Immediately before acting, recheck identity, type, links, references, current use, disk usage and concurrent edits. If anything material changed, pause the affected batch and show the difference for renewed approval. Never follow a substituted link, substitute another path with a matching hash, widen the list or sweep a directory. Preserve others' work and the staging area.

## What actually changed?

Run required project checks and repeat the baseline after each batch. Compare individual failures even when the exit code stays the same. If a new failure appears, a required behavior changes or evidence breaks down, stop dependent work. Preserve the failed state and report the impact. Rollback, commits, pushes and publication each require separate authorization.

Lead with one sentence on what actually decreased. Distinguish estimates, immediate measurements and savings after a representative rerun. Include what stayed and why, gaps, the source of recurring growth and the smallest preventive step. If prevention is also authorized, adjust existing settings where possible and verify that change separately, including success and failure paths.

**Created by [逆熵](https://github.com/ggx071629-sys)**
