---
name: readmes
description: "Erstellt und pflegt pro Repo README.md für Menschen und AGENTS.md für Agents, belegt aus Code und git. Greift bei /readmes init (alle genutzten Repos) und /readmes last14 (letzte 14 Tage nachtragen)."
argument-hint: "[init|last14]"
---
# readmes

Zwei Dateien pro Repo (Monorepo: Root + jedes Paket). Ohne Argument kurz fragen: init oder last14?
- `README.md` für Menschen, höchstens ~1 Bildschirm
- `AGENTS.md` für Agents, vollständig, nur Fakten + relative Links

## Grundregeln
- Jede Aussage belegbar aus Datei, `git log` oder Befehl. Unklar → `<!-- TODO: prüfen -->`.
- Env-Variablen nur mit Namen, nie mit Werten.
- Handgeschriebenes nicht löschen, sondern einsortieren. Unsicher → Diff zeigen, fragen.
- Lean: `git ls-files`, Manifeste, Einstiegsdateien. Nicht jede Datei lesen.
- Ein Commit pro Repo (gezielt `git add README.md AGENTS.md`), kein Push.
- **Kein Changelog** anhängen.

## AGENTS.md und CLAUDE.md
Claude Code liest `AGENTS.md` von selbst, **solange es keine `CLAUDE.md` oder `CLAUDE.local.md`**
im Verzeichnis oder darüber gibt. Gibt es eine, liest es nur die CLAUDE.md. Dann muss sie
`@AGENTS.md` importieren. Also:
- keine CLAUDE.md → nichts anlegen
- CLAUDE.md da, ohne `@AGENTS.md` → Zeile `@AGENTS.md` oben ergänzen

## Welche Repos (init)
1. Aktuelles Verzeichnis: Repo → dieses. Ordner mit mehreren Repos → jedes.
2. `gh repo list --limit 200 --json name,visibility,isArchived,pushedAt`
3. In Benutzung = nicht archiviert und Push ≤ 180 Tage.
4. Liste zeigen (`bearbeiten` / `übersprungen` / `nicht lokal`), **bestätigen lassen**, dann los.

## init (pro Repo)
Stack, echte Befehle (aus scripts/Makefile), Einstiegspunkte, Ordner, Env-Namen erfassen →
beide Dateien nach `references/vorlagen.md` → CLAUDE.md-Regel → Check → `Zuletzt geprüft:`
auf `git rev-parse --short HEAD` → Commit `docs: README + AGENTS.md (readmes init)`.

## last14 (pro Repo)
`git log --since="14 days ago" --no-merges --name-status --format='%h %s'`. Keine Commits
oder keine AGENTS.md → überspringen (Hinweis „erst init“). Änderungen den Stellen zuordnen
(Zuordnung in `references/vorlagen.md`), nur diese ändern. README nur bei geändertem Start,
Status oder Stolperfallen. Check, Hash, Commit `docs: README/AGENTS.md nachgezogen (14 Tage)`.

## Check (vor jedem Commit)
Alle relativen Links existieren, jeder Befehl in AGENTS.md steht in scripts/Makefile.
Befehl dafür: `references/vorlagen.md`. Fehler → beheben, nicht committen.

Quellen: `_alt/readmes` · AGENTS.md-Regel: [Memory-Docs, Abschnitt AGENTS.md](https://code.claude.com/docs/en/memory.md#agents-md)
