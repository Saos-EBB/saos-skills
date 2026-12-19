---
name: repo-setup
description: "Richtet ganze Repos für die Arbeit mit Claude ein, jedes auf eigenem Branch mit PR: README/AGENTS.md, Issue-Tracker-Doku mit Labels, Plugin in .claude/settings.json, repo-eigener verify-Skill mit Feature-Map, GitHub-Action für @claude und PR-Review. Wird mit /repo-setup aufgerufen."
disable-model-invocation: true
argument-hint: "[repo-namen…]"
---
# repo-setup

## 1. Repos wählen (wie readmes)
- Argument → genau diese Repos. Sonst: `gh repo list --limit 200 --json name,visibility,isArchived,pushedAt`,
  in Benutzung = nicht archiviert und Push ≤ 180 Tage.
- Liste zeigen: `einrichten` / `übersprungen (alt/archiviert)` / `nicht lokal geklont`.
  **Bestätigen lassen**, erst dann los. Nicht geklont → in `~/dev/<name>` klonen, nachdem Saos bestätigt hat.

## 2. Pro Repo
Arbeitsbaum dreckig → Repo überspringen, melden.
**Public-Check zuerst:** `gh repo view --json visibility` + `git check-ignore AGENTS.md CLAUDE.md .claude/`.
Public oder Agent-Dateien ignoriert → Punkte 1 (nur AGENTS.md), 3 und 4 (nur Skill) **lokal** anlegen,
nicht committen, und vorher fragen. Grund: README bleibt dann unverändert (kuratiert).
Sonst vom aktuellen Default-Branch:
`git switch -c chore/repo-setup`. Pro Punkt ein Commit, gezielt gestaged:

1. **README + AGENTS.md:** Rufe das Skill-Tool mit `readmes` auf, Modus `init`, nur dieses Repo.
2. **Issue-Tracker:** `docs/agents/issue-tracker.md` nach `playbooks/issue-tracker.md`. Labels anlegen,
   vorhandene nicht überschreiben:
   `gh label create <name> --color <hex> --description "…"` für `needs-triage`, `needs-info`,
   `ready-for-agent`, `ready-for-human`, `wontfix` (Fehler „already exists“ ist ok).
   In AGENTS.md einen Verweis auf die Datei ergänzen.
3. **Plugin:** `.claude/settings.json` nach `playbooks/settings.md` (bestehende Keys erhalten, nur ergänzen).
   `.claude/*.state` in `.gitignore`.
4. **verify-Skill + Feature-Map:** `.claude/skills/verify-<repo>/SKILL.md` und `docs/feature-map.md`
   nach `playbooks/verify.md`. Befehle nur aus dem Repo (scripts, Makefile), App einmal echt starten
   und die Befehle so prüfen.
5. **GitHub-Action:** `.github/workflows/claude.yml` nach `playbooks/claude-yml.md`.
   Secret **nicht** setzen.

Dann `git push -u origin chore/repo-setup` und Rufe das Skill-Tool mit `pr` auf. In den PR-Body
gehört zusätzlich:
```
## Manuell
- [ ] Secret `CLAUDE_CODE_OAUTH_TOKEN` manuell anlegen (`claude setup-token`, dann Repo → Settings → Secrets → Actions)
```
Nie mergen.

## 3. Abschluss
Tabelle: Repo | Branch | PR | übersprungene Punkte + Grund.

Quellen: `_alt/readmes` (Repo-Auswahl) ·
[Pocock setup / issue-tracker-github.md](https://github.com/mattpocock/skills/blob/main/skills/engineering/setup-matt-pocock-skills/issue-tracker-github.md) ·
[poteto/verification-skill-example](https://github.com/poteto/verification-skill-example) ·
[Actions-Docs](https://code.claude.com/docs/en/github-actions.md) ·
[Settings-Referenz](https://code.claude.com/docs/en/settings-reference.md)
