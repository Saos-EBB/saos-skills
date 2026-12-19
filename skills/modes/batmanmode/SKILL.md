---
name: batmanmode
description: "Nacht-Mode: arbeitet, während Saos schläft, die freigegebene Warteschlange per /loop ab (eigene PRs betreuen, ready-for-agent-Issues per ship, routine daily), hält Zeit- und PR-Grenzen ein und schreibt morgens einen Bericht. Merged nie, löscht nie. Wird mit /saos-skills:batmanmode an- und mit off ausgeschaltet."
disable-model-invocation: true
argument-hint: "[bis HH:MM] [repos …] | off | status"
---
# batmanmode 🦇

Schalter, Dauer, Stapeln: `${CLAUDE_PLUGIN_ROOT}/skills/modes/references/modes-common.md`.
Saos schläft. Niemand antwortet. Alles läuft nach Regeln, nichts nach Gefühl.

## 1. Vorflug (Saos ist noch wach, max. 2 Minuten)
1. Warteschlange zeigen, in dieser Reihenfolge: eigene offene PRs mit rotem CI, Konflikt oder neuem
   Review-Kommentar · Issues mit `ready-for-agent` (`gh issue list --label ready-for-agent`) ·
   routine daily (einmal pro Nacht).
2. Grenzen vorschlagen, **einmal** bestätigen lassen: Ende `07:00` · max. **3 neue PRs** · nur Größe
   trivial / eine Session (Epic → überspringen) · Repos aus dem Argument, sonst die routine-Liste.
3. Arbeitsbaum je Repo sauber? Sonst fällt dieses Repo aus der Nacht.
4. `mkdir -p .claude && echo "bis=07:00 prs=0/3" > .claude/batmanmode.state` (bestätigte Werte).
   Badge `🦇 BATMAN bis 07:00 · PRs 0/3`: Statusline-Einrichtung in der Plugin-README, „Manuelle Schritte“.
5. `references/nacht.md` nach `.claude/loop.md` kopieren, darin `<ENDE>`, `<MAX>`, `<REPOS>` und
   `<BERICHT>` (Pfad des Morgenberichts) einsetzen. Nicht committen.
6. Start nennen: Saos startet die Session mit `scripts/batman` (Laptop schläft nicht ein, auto mode),
   tippt `/saos-skills:batmanmode`, bestätigt, dann nacktes `/loop` (nimmt `.claude/loop.md`, taktet sich selbst).
   Ohne `permissions.denyInsteadOfPrompting: true` kann nachts ein Freigabe-Dialog hängen. Das ist ein
   manueller Schritt, nie selbst setzen.

## 2. Nachtregeln
Stehen vollständig in `references/nacht.md`, weil der Loop nur diesen Text bekommt. Kurz:
keine Rückfragen (unklar → `needs-info` + Kommentar `🤖 Agent: …`) · nie mergen, löschen,
Force-Push, Push auf main, neue Dependency, DB-Migration, Secrets (→ `ready-for-human`) ·
Grenze erreicht → Morgenbericht, Loop beenden · gleicher Fehler zweimal → aufgeben.

## 3. Morgenbericht
`docs/batman/YYYY-MM-DD.md` im ersten Repo der Liste (lief routine: `update.logs/YYYY-MM-DD/batman.md`).
Format in `references/nacht.md`. Nur diese Datei committen, gezielt gestagt, kein Push. Danach
`rm -f .claude/batmanmode.state .claude/loop.md` (nur die selbst angelegten Dateien).

## Schalter-Extras
- `off` → Loop beenden (`ScheduleWakeup` mit `stop: true`), Bericht schreiben, State + loop.md löschen.
- `status` → Warteschlange, Erledigtes, Restzeit, PR-Zähler aus der State-Datei.

Quellen: Vorlage `batmanmode.skill` (Saos, 19.12.) ·
[/loop, loop.md, ScheduleWakeup stop](https://code.claude.com/docs/en/scheduled-tasks.md) ·
[auto mode, unbeaufsichtigt](https://code.claude.com/docs/en/headless.md) ·
[pstack never-block-on-the-human](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-never-block-on-the-human/SKILL.md) ·
[ponytail task-to-pr](https://github.com/DietrichGebert/ponytail/blob/HEAD/skills/ponytail-task-to-pr/SKILL.md) (merged nie) ·
[BMad Loop](https://github.com/bmad-code-org/bmad-loop)
