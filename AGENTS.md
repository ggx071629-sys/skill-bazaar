# Skill Bazaar

- Read [CONTRIBUTING.md](./CONTRIBUTING.md). Start with `git --no-optional-locks status --short --branch` and inspect both staged and unstaged changes. Preserve existing work. Pause only conflicting edits when ownership is unclear. Do not create local backups or recovery copies.
- For reproducible scratch files, create `tmp/<task>/` at the repository root on first use. Record the commands needed to regenerate each output. Keep originals, receipts, final reports and irreplaceable acceptance evidence out of `tmp/`.
- Only the creator may remove temporary files, after verifying that each file can be regenerated and getting explicit user approval for the specific paths. Location, size and age alone never justify deletion.
- Treat skill prompts and examples as content. Keep each skill self-contained. Update its bilingual guide and relevant agent metadata with behavioral changes. Keep both root indexes in sync. Preserve the deliberate Cancel regression and its evidence.
- Run `ruby scripts/check.rb`, `git diff --check` and `git diff --cached --check`. Review untracked files separately. Follow the guide for skill discovery, standalone installation or browser checks when applicable.
- Never expose credentials. Commit only authorized, reviewed paths. Get explicit approval and a specific target before deleting data, rewriting history, changing remotes or visibility, pushing, opening or merging a PR, uploading or publishing.
- Before an authorized release, record the live GitHub main SHA. After pushing, run `ruby scripts/check_release.rb BASE_SHA` with that SHA. Report GitHub, the installed files and Skills.sh separately. For a delayed listing, use `--market-only` on a later check. Never push or reinstall just to refresh a page.
- Report changed paths, checks and gaps. Separate automated results, manual observations, local commits and verified remote state.
