# saos-skills

[English](README.md) · **Deutsch**

Mein eigenes Claude-Code-Plugin: 26 Skills in 7 Kategorien und ein `git-guard`-Hook, der Push auf main,
Force, Merge und `git add -A` hart blockt. Status: aktiv, ich nutze es täglich.

- **Warum:** Agenten sind schnell, aber von Haus aus schlampig: „fertig“ ohne Beweis, zu viel gebaut, Push auf `main`, Tokens verbrannt. Ich wollte Regeln, die von selbst greifen, statt sie jedes Mal zu wiederholen.
- **Was ich gebaut habe:** Prinzipien, die automatisch greifen, Modes pro Session (auch ein Nacht-Mode für `/loop`), Core-Skills für Commit/PR/TDD, Pipelines (`ship`, `routine`, `repo-setup`), Review-Skills und einen Prompt-Übersetzer mit meinem eigenen Glossar. Dazu kommen 14 alte Einzel-Skills in `_alt/`, aus denen alles umgebaut wurde.
- **Das Schwierige:** Textregeln werden ignoriert. Was wirklich zählt (kein Push auf `main`, kein `git add -A`, kein Force, kein Merge), setzt jetzt ein Hook mit 60 Tests durch. Dazu kam: `/loop` führt Skills mit `disable-model-invocation` nicht aus, also mussten `ship` und `routine` anders gebaut werden (siehe `docs/decisions.md`).
- **Als Nächstes:** mehr echte Nachtläufe mit `batmanmode` und die Skills nach Bedarf auf Englisch.

## Installieren
```bash
claude plugin marketplace add Saos-EBB/saos-skills     # oder lokal: Pfad zum Klon
claude plugin install saos-skills@saos
```
Skills heißen dann `/saos-skills:<name>`. Tests: `bash tests/skills-lint.sh && bash tests/git-guard.test.sh && bash tests/modes-badge.test.sh`.

## Kategorien
| Kategorie | Skills | Aufruf |
|---|---|---|
| principles | beleg, yagni-leiter, fix-root-causes, encode-lessons, lean-context | nur vom Modell |
| modes | workmode, designmode, docmode, budgetmode, batmanmode | nur von dir (`/…`) |
| core | commit, readmes, tdd, verify, pr | beide |
| pipelines | ship, routine, repo-setup | ship/routine beide (für `/loop`), repo-setup nur von dir |
| ideas | grill, brainstorm, notesort | beide |
| prompt | prompt (+ Glossar) | nur von dir |
| review | code-review, blast-radius, reviewsort, sec | beide |

## Aufbau
| Pfad | Inhalt |
|---|---|
| `.claude-plugin/` | `plugin.json` (Skill-Liste) und `marketplace.json` (Marketplace `saos`) |
| `skills/<kategorie>/<name>/SKILL.md` | die Skills, Details in `references/` und `playbooks/` daneben |
| `hooks/git-guard.sh` | PreToolUse-Hook, blockt gefährliche git/gh-Befehle |
| `statusline/modes-badge.sh` | Statusline mit Mode-Badges und Token-Zählern |
| `tests/` | Lint für alle SKILL.md, Tests für Hook und Statusline |
| `docs/` | Build-Log, Entscheidungen, Audit, batman-Bericht |
| `_alt/` | alte Einzel-Skills vor dem Umbau, nur zum Nachlesen |

## Manuelle Schritte
1. **Statusline** (links Mode-Badges + `[Modell]`, rechts `ctx 84k/200k 42% · Σ 1.2M`) in `~/.claude/settings.json`: `"statusLine": {"type": "command", "command": "<plugin-pfad>/statusline/modes-badge.sh"}`.
   Pfad: `claude plugin list` → „Read from“. Bestehende Statusline nicht ersetzen, sondern den `add`-Teil übernehmen.
2. **Subagent-Modell hart begrenzen** (budgetmode ist nur eine Prompt-Regel): in `~/.claude/settings.json` unter `env`
   `"CLAUDE_CODE_SUBAGENT_MODEL": "sonnet"` und `"CLAUDE_CODE_SUBAGENT_MODEL_FORCE": "1"`. Achtung: FORCE setzt **jeden**
   Subagent auf dieses eine Modell, also auch Lese-Agents ([Docs](https://code.claude.com/docs/en/sub-agents.md)).
3. **GitHub-Action** (nach `repo-setup`): pro Repo Secret `CLAUDE_CODE_OAUTH_TOKEN` anlegen (`claude setup-token`).
4. **batmanmode** (Nacht): `cp <plugin-pfad>/skills/modes/batmanmode/scripts/batman ~/.local/bin/ && chmod +x ~/.local/bin/batman`.
   Start im Repo mit `batman`, dann `/saos-skills:batmanmode`, dann `/loop`.
5. **Unbeaufsichtigte Läufe** (`/loop` mit ship/routine, nachts): in `~/.claude/settings.json`
   `"permissions": {"denyInsteadOfPrompting": true}`. Sonst kann ein Freigabe-Dialog die Nacht blockieren.
   Bestehende `permissions`-Keys behalten ([Settings-Referenz](https://code.claude.com/docs/en/settings-reference.md)).
6. **Alte Einzel-Skills** (synced: workmode, commit, subwatcher …) abschalten, sonst gibt es beide Fassungen.

## Mehr
- [AGENTS.md](AGENTS.md) für Agents · [docs/build-log.md](docs/build-log.md) · [docs/decisions.md](docs/decisions.md)
- Herkunft und Quellen: [docs/audit-2026-12.md](docs/audit-2026-12.md) (Vergleich mit bekannten Skill-Sammlungen), alte Fassungen in [_alt/](_alt/)

## Wie es entstanden ist
Gebaut mit Claude Code als Helfer. Ich entscheide, prüfe und teste jede Regel.

## Lizenz
MIT, siehe [LICENSE](LICENSE).
