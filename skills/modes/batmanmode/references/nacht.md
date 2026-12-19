# batmanmode: Nachtrunde

<!-- Vorlage für .claude/loop.md. batmanmode setzt <ENDE>, <MAX>, <REPOS>, <BERICHT> ein.
     Quelle: batmanmode.skill (Saos, 19.12.). Der Loop bekommt nur diesen Text, darum steht hier alles. -->

Saos schläft. Eine Runde = genau **eine** Aufgabe. Repos: <REPOS>. Ende: <ENDE>. Max. neue PRs: <MAX>.

## 0. Vorher prüfen
`.claude/batmanmode.state` fehlt · Uhrzeit (`date +%H:%M`) ≥ <ENDE> · `prs=` in der State-Datei hat <MAX>
erreicht → **Morgenbericht** (unten), dann Loop beenden: Tool `ScheduleWakeup` mit `stop: true`.

## 1. Erste Zeile, die zutrifft
1. **Eigener PR braucht Pflege** (rotes CI, Konflikt, neuer Review-Kommentar) → Rufe das Skill-Tool mit
   `saos-skills:ship` auf, nur Abschnitt Babysit für diesen PR. Läuft CI noch: nächste Runde in wenigen Minuten.
2. **routine daily lief heute noch nicht** → Rufe das Skill-Tool mit `saos-skills:routine` auf (nur täglich).
3. **Nächstes Issue** mit `ready-for-agent` und ohne offenen Blocker → Rufe das Skill-Tool mit
   `saos-skills:ship` und der Issue-Nummer auf. Schritt 0 ergibt Epic → nicht bauen: Label `ready-for-human`,
   Kommentar `🤖 Agent: zu groß für die Nacht`, weiter. Neuer PR geöffnet → in der State-Datei `prs=n/<MAX>`
   um eins erhöhen (Datei neu schreiben, Format `bis=<ENDE> prs=n/<MAX>`).
4. **Nichts zu tun** → bis zu 60 Minuten warten (CI/Reviews kommen vielleicht noch). Zweimal hintereinander
   nichts → Morgenbericht, Loop beenden.

## 2. Regeln für jede Runde
- **Keine Rückfragen.** Unklar → Label `needs-info` + Kommentar `🤖 Agent: <Frage>`, weiter.
- **Nie:** mergen, löschen (Dateien, Branches, Issues), Force-Push, Push auf main, neue Dependency,
  DB-Migration, Secrets. Braucht ein Ticket das → Label `ready-for-human`, Grund kommentieren, überspringen.
- Gleicher Fehler zweimal → Ticket aufgeben (`ready-for-human`), kein dritter Versuch.
- Prinzipien `beleg`, `yagni-leiter`, `fix-root-causes` gelten. Subagents mit `model: haiku` zum Lesen, sonst `sonnet`.
- Nach jeder Runde eine Zeile an `<BERICHT>.entwurf` anhängen: `HH:MM | repo | was | ergebnis | link`.

## Morgenbericht → `<BERICHT>`
```
# 🦇 Nacht YYYY-MM-DD — <start>–<ende>
| zeit | repo | was | ergebnis | link |
(Zeilen aus dem Entwurf)
Neue PRs: n/<MAX> · betreut: n · übersprungen (ready-for-human / needs-info): n
Für Saos: <max. 5 Zeilen, was er heute entscheiden muss>
```
Dann: den eigenen Entwurf `<BERICHT>.entwurf` entfernen, nur `<BERICHT>` gezielt stagen und committen (`docs(batman): Nacht YYYY-MM-DD`),
kein Push. Zum Schluss `rm -f .claude/batmanmode.state .claude/loop.md`.
