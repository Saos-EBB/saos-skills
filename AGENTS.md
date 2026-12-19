# AGENTS.md – saos-skills

## Zweck
Claude-Code-Plugin `saos-skills` (Marketplace `saos`): Skills in `skills/<kategorie>/<name>/`, Hook in `hooks/`,
Statusline-Badge in `statusline/`. Entscheidungen stehen in [docs/decisions.md](docs/decisions.md).

## Befehle
| Zweck | Befehl |
|---|---|
| Skill-Regeln prüfen | `bash tests/skills-lint.sh` |
| Hook testen | `bash tests/git-guard.test.sh` |
| Badge testen | `bash tests/modes-badge.test.sh` |
| Plugin validieren | `claude plugin validate .` |
| Inventar + Token-Kosten | `claude plugin details saos-skills@saos` |
| Prompt-Skill testen | Checkliste in [tests/prompt-examples.md](tests/prompt-examples.md) |

## Regeln für neue oder geänderte Skills
- `SKILL.md` ≤ 60 Zeilen (principles ≤ 30), Details in `references/` oder `playbooks/`, eine Ebene tief.
- `description` in Anführungszeichen, Deutsch, 3. Person, was + wann, ≤ 1024 Zeichen.
- Frontmatter: modes, prompt, repo-setup → `disable-model-invocation: true`; principles → `user-invocable: false`;
  ship und routine ohne, sonst führt `/loop` sie nicht aus.
- Neuer Skill → Pfad ins `skills`-Array von [.claude-plugin/plugin.json](.claude-plugin/plugin.json).
- Andere Skills aufrufen mit „Rufe das Skill-Tool mit `<name>` auf“.
- Jede Aussage mit Quelle (Link oder `_alt/<skill>`).
- Gemeinsame Mode-Regeln stehen in [skills/modes/references/modes-common.md](skills/modes/references/modes-common.md).

## Ordnerkarte
- [skills/](skills/) – 7 Kategorien, 26 Skills
- [hooks/](hooks/) – `git-guard.sh` (PreToolUse/Bash, Exit 2 blockt), `hooks.json`
- [statusline/](statusline/) – `modes-badge.sh`
- [tests/](tests/) – Shell-Tests ohne Abhängigkeiten
- [docs/](docs/) – Build-Log, Decision-Log, Audit, batman-Bericht
- [_alt/](_alt/) – die 14 alten Skills, nur Quelle, nicht registriert

## Git
Gezielt stagen, Feature-Branch, kein Push auf main, nie mergen. Der Hook setzt das durch.
