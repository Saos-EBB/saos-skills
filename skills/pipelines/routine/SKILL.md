---
name: routine
description: "Führt die tägliche Wartungsroutine über Saos' Repos aus: jeden Tag sec daily, sonntags zusätzlich update-tec und update-sync check, Ablage in update.logs. Läuft unbeaufsichtigt ohne Rückfragen. Wird mit /routine, aus /loop oder per Scheduled Task aufgerufen, nicht aus einer Unterhaltung heraus."
argument-hint: "[repo-pfade…] [--sonntag]"
---
# routine

Ein Playbook für alles: `playbooks/routine.md`. Hier nur die Regeln, die für jeden Teil gelten.

## Unbeaufsichtigt
- **Keine Rückfragen.** Beste Annahme treffen und oben im jeweiligen Report unter „Annahmen“ nennen.
- Was nicht geht (Tool fehlt, Host blockiert, Arbeitsbaum dreckig) → im Report notieren, weitermachen.
- Fehler in einem Repo stoppt nicht die anderen.

## Welche Repos
Pfade aus dem Argument. Ohne Argument: alle Git-Repos direkt unter `~/dev`, die nicht archiviert
sind und in den letzten 180 Tagen gepusht wurden (`gh repo list --limit 200 --json name,isArchived,pushedAt`),
ohne `update.logs` selbst und ohne Ordner mit `_` am Anfang.

## Welcher Tag
`date +%u` = 7 oder `--sonntag` → Sonntagslauf. Sonst Werktagslauf.

## Rechte (wie in den Teilen)
- Projekt-Repos: nur lesen, außer fix/apply auf `sec/…`- bzw. `update-tec/…`-Branch → PR. Nie mergen.
- `update.logs`: nur Report-Dateien + `docs/overview.md`, ein Commit pro Lauf, Push auf `main`
  (einzige main-Ausnahme im Hook `git-guard`).
- update-sync läuft in der Routine **nur als `check`**: ändert nichts, auch nicht `facts.md`.

## Ende
Ein Commit in update.logs: `routine YYYY-MM-DD` mit genau den heute geschriebenen Dateien
(gezielt `git add <dateien>`). Dann eine Zusammenfassung: Repo | sec | update-tec | update-sync | PRs.

Quellen: `_alt/sec` (daily, Ablage, Unbeaufsichtigt) · `_alt/update-tec` · `_alt/update-sync`
