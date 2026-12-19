# saos-skills

**English** · [Deutsch](README.de.md)

My own Claude Code plugin: 26 skills in 7 categories and a `git-guard` hook that hard-blocks pushes to main,
force pushes, merges and `git add -A`. Status: active, I use it every day.

- **Why:** Agents are fast but sloppy by default: "done" without proof, over-building, pushing to `main`, burning tokens. I wanted rules that fire on their own instead of me repeating them.
- **What I built:** principles that trigger automatically, per-session modes (including a night mode for `/loop`), core skills for commit/PR/TDD, pipelines (`ship`, `routine`, `repo-setup`), review skills and a prompt translator with my own glossary. My 14 older single skills live in `_alt/`; everything here was rebuilt from them.
- **The hard part:** text rules get ignored. What really matters (no push to `main`, no `git add -A`, no force, no merge) is now enforced by a hook with 60 tests. On top of that, `/loop` does not run skills marked `disable-model-invocation`, so `ship` and `routine` had to be built differently (see `docs/decisions.md`).
- **Next:** more real night runs with `batmanmode`, and English versions of the skills where needed.

The skills themselves are written in German; each `description` says what it does and when it fires.

## Install
```bash
claude plugin marketplace add Saos-EBB/saos-skills     # or locally: path to your clone
claude plugin install saos-skills@saos
```
Skills are then called `/saos-skills:<name>`. Tests: `bash tests/skills-lint.sh && bash tests/git-guard.test.sh && bash tests/modes-badge.test.sh`.

## Categories
| Category | Skills | Invoked by |
|---|---|---|
| principles | beleg (proof), yagni-leiter, fix-root-causes, encode-lessons, lean-context | model only |
| modes | workmode, designmode, docmode, budgetmode, batmanmode | you only (`/…`) |
| core | commit, readmes, tdd, verify, pr | both |
| pipelines | ship, routine, repo-setup | ship/routine both (for `/loop`), repo-setup you only |
| ideas | grill, brainstorm, notesort | both |
| prompt | prompt (+ glossary) | you only |
| review | code-review, blast-radius, reviewsort, sec | both |

## Layout
| Path | Content |
|---|---|
| `.claude-plugin/` | `plugin.json` (skill list) and `marketplace.json` (marketplace `saos`) |
| `skills/<category>/<name>/SKILL.md` | the skills, details in `references/` and `playbooks/` next to them |
| `hooks/git-guard.sh` | PreToolUse hook that blocks dangerous git/gh commands |
| `statusline/modes-badge.sh` | status line with mode badges and token counters |
| `tests/` | lint for every SKILL.md, tests for hook and status line |
| `docs/` | build log, decision log, audit, batman report |
| `_alt/` | the old single skills before the rebuild, for reference only |

## Manual steps
1. **Status line:** in `~/.claude/settings.json` set `"statusLine": {"type": "command", "command": "<plugin-path>/statusline/modes-badge.sh"}` (path: `claude plugin list` → "Read from").
2. **Hard cap for subagent models** (budgetmode is only a prompt rule): `CLAUDE_CODE_SUBAGENT_MODEL` and `CLAUDE_CODE_SUBAGENT_MODEL_FORCE` under `env` ([docs](https://code.claude.com/docs/en/sub-agents.md)).
3. **GitHub Action** (after `repo-setup`): add the secret `CLAUDE_CODE_OAUTH_TOKEN` per repo (`claude setup-token`).
4. **batmanmode:** copy `skills/modes/batmanmode/scripts/batman` to `~/.local/bin/`, start it in the repo, then `/saos-skills:batmanmode`, then `/loop`.
5. **Unattended runs:** `"permissions": {"denyInsteadOfPrompting": true}` so no approval dialog blocks the night ([settings reference](https://code.claude.com/docs/en/settings-reference.md)).

## More
- [AGENTS.md](AGENTS.md) for agents · [docs/build-log.md](docs/build-log.md) · [docs/decisions.md](docs/decisions.md)
- Sources: [docs/audit-2026-12.md](docs/audit-2026-12.md) (comparison with popular skill collections), old versions in [_alt/](_alt/)

## How it was made
Built with Claude Code as a helper. I decide, review and test every rule.

## License
MIT, see [LICENSE](LICENSE).
