---
name: project-governance
description: Set up, audit, or improve the practices a team uses to maintain a project. Use when taking over a repository, establishing shared standards across projects, or reviewing how a project handles version control, documentation, temporary files, testing, and releases. Skip routine feature work, individual commits, and standalone documentation edits.
license: MIT
---

# Project governance

Make day-to-day maintenance easy to follow from the repository itself. A contributor should be able to find the rules, run the checks, and understand the results without loading this skill.

## Choose a mode

- **Audit** when the user asks for a review, assessment, or plan, or invokes the skill without specifying an action. This is the default. Keep the audit read-only. Report in chat unless the user requests a file, in which case write only that report. Use `git --no-optional-locks status --short --branch`. Leave the index and refs untouched. Skip dependency installation and any checks that would write caches or build artifacts.
- **Set up** when the user wants to establish maintenance practices for a new project. Take stock of what exists and add only what the project needs. Initialize Git only if the user requested local version control, the project boundary is clear, and no other repository already manages the directory. Preserve existing configuration, files, and history.
- **Remediate** when the user asks for fixes, including a combined audit and cleanup. Confirm each gap, make the smallest authorized change, and verify the result. If the user wants to approve a plan first, stop after presenting it. On repeat runs, leave working practices alone.

Stay within the requested directories and topics. Cover all ten areas for a full review. Keep the project's naming conventions, hosting provider, and build tools unless the user asks to change them.

## Establish scope and protect existing work

1. Read the applicable `AGENTS.md` files, project overview, and contribution guidelines. Identify repository roots, parent and nested repositories, worktrees, submodules, and package boundaries. Distinguish a monorepo from a workspace with independent repositories.
2. For each repository, record the branch, HEAD, staged and unstaged changes, and untracked files. Distinguish a repository with no commits from a directory outside version control. Start with filenames and configuration. Consult source files, manifests, scripts, CI, and existing artifacts as needed.
3. Preserve other contributors' work. Never stage, discard, or revert their changes automatically. If ownership is unclear or edits conflict, pause only the affected operation and explain what needs a decision.
4. Do not create local backups, backup archives, or recovery copies. Identify which revisions you can confirm are on the remote. Explain what a fresh clone would miss, including unpushed commits, working tree changes, ignored or untracked files, and assets stored elsewhere. Local remote-tracking refs can be stale.
5. Check for explicit authorization and a specific target before creating a remote repository, changing remote settings or visibility, pushing, uploading, submitting for review, publishing, deleting existing data, or rewriting history. A general request to improve governance grants none of these permissions. List unauthorized actions as pending. Never force-push or use destructive cleanup commands to resolve uncertainty.

## Review the ten maintenance areas

| Area | What to check and document |
| --- | --- |
| Git | Confirm repository boundaries, the default branch, working tree state, and commit conventions. Explain how to check the starting state, review a focused diff, verify changes, commit selected files, and undo a change without rewriting history. |
| GitHub | Distinguish the configured remote from the repository it points to. Check visibility and compare branch tips through a trusted read-only interface when in scope. Recommend private visibility for new repositories. Report missing remotes or access limits explicitly. |
| Documentation | Use the existing entry point. A README may be enough for a small project. Specify which changes require documentation updates, when to archive completed plans, and how to verify incoming links. Preserve historical evidence and distinguish plans, verified results, and releases. |
| Temporary files | Check where reproducible scratch files belong, how to regenerate them, and who may remove them and when. Flag any originals, receipts, final reports, or unique evidence stored there. |
| Ignore rules | Check build outputs, dependencies, caches, private settings, and examples intended for version control. Run `git check-ignore -v --no-index -- PATH` to identify the matching rule and `git ls-files -- PATH` to check whether Git tracks the file. Adding an ignore rule leaves the index and history intact. |
| Sensitive information | Check how the project separates private settings, examples, credentials, and logs. Report affected locations and risks without exposing secrets, tokens, or credentials embedded in URLs. If you suspect a leak, stop further distribution and recommend investigation and credential rotation. |
| Dependencies and environment | Compare manifests, lockfiles, runtime declarations, and CI against the documented setup and startup steps. Reuse the package manager and respect the project's lockfile policy for libraries or applications. Avoid unrelated upgrades and unnecessary dependencies. |
| Testing and acceptance | Identify the actual commands for focused tests, full suites, and release checks. Match coverage to risk. For documentation alone, review content, links, and diffs. For broad changes, run focused checks before the full suite. Preserve required checks and report automation, human review, device tests, and external platform results separately. |
| Builds and releases | Locate the version source, build commands, artifact destinations, release permissions, and rollback procedure. Distinguish a local build from a push or a published release. Inspect scripts for deployment side effects before running them. |
| Agent instructions | In the applicable `AGENTS.md`, describe how to start work, update related docs, run checks, handle commits and permissions, and report results. Include the rules against local backups, the duty to preserve existing edits, and the need for authorization before remote changes. Link to existing rules where possible and retain project-specific requirements. |

## Manage temporary files

Use `tmp/` at the root of each repository by default. Reuse an equivalent project directory if one already serves this purpose. Keep original assets, receipts, final reports, and irreplaceable acceptance evidence out of temporary storage. The ban on local backups applies here too.

- **Audit** the documented location and ignore rules without creating files or directories. An unused directory need not exist.
- **During setup or remediation**, document the chosen path and cleanup rules in the applicable `AGENTS.md`. In Git repositories, add `/tmp/` to the root `.gitignore` or use the corresponding rule for the existing directory. Check for unrelated files before ignoring a path and keep working rules in place. Verify the rule with a sample path without writing a file.
- **On first use**, create a separate subdirectory for each task, such as `tmp/<task>/`. Record how to reproduce its outputs.
- **Before cleanup**, confirm that each output can be regenerated and that the user has explicitly authorized its deletion. A file's location, size, or age alone never justifies removing it.

## Make changes and verify them

Address risks of data loss, credential exposure, lost work, failed recovery, and unintended releases first. Then tackle reproducibility and maintenance costs. Support each finding with a path, an observed result, or a clear description of missing evidence. Distinguish unverified items from those that do not apply, and explain why.

In setup and remediation modes, edit existing guidance where contributors already look for it. Add a script only for a recurring check with a clear outcome that existing tools cannot provide. Make it safe to run by default and test its behavior. Avoid empty directories, boilerplate, scheduled jobs, and commands the project does not support.

Review the final diff and new files, verify affected links, and test both files that should be ignored and files that should remain visible. Run the relevant checks and confirm that pre-existing edits are intact. Follow project rules and user authorization for local commits. Include only reviewed changes from this task, then recheck the working tree.

## Report the outcome

Lead with the most important risks and what you accomplished. For a full review, cover the status, evidence, and next steps for all ten areas. Group related findings when that helps. State which checks ran, which you skipped, and why. For each repository, separate local commits, confirmed remote state, and decisions that still need the user. End a read-only audit with the report.
