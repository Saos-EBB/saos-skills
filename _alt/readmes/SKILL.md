---
name: "readmes"
description: "Erstellt/pflegt pro Repo README.md (Mensch) + AGENTS.md (Agent). Trigger: /readmes init (alle genutzten Repos) oder /readmes last14 (Änderungen der letzten 14 Tage nachtragen)."
---

# /readmes

Zwei Dateien pro Repo (bei Monorepo: Root + jedes Paket):
- `README.md` → für Menschen, kurz, docmode-Stil
- `AGENTS.md` → für Agents, vollständig, nur Fakten + relative Links

Optionen:
- `/readmes init` → alle genutzten Repos prüfen, beide Dateien anlegen/korrigieren
- `/readmes last14` → Änderungen der letzten 14 Tage in die Doku nachtragen
- ohne Option → kurz fragen: init oder last14?

## Grundregeln
- Nichts behaupten, was nicht im Code steht. Jede Aussage muss aus einer Datei, `git log` oder einem Befehl belegbar sein. Unklar → `<!-- TODO: prüfen -->` statt raten.
- Keine Secrets: Env-Variablen nur mit Namen, nie mit Werten.
- Bestehende, von Hand geschriebene Inhalte nicht löschen, sondern in die Vorlage einsortieren. Bei Unsicherheit Diff zeigen und fragen.
- Existiert eine `CLAUDE.md`, muss deren erste Zeile `@AGENTS.md` sein. Sonst liest Claude Code die AGENTS.md nicht (CLAUDE.md hat Vorrang).
- Ein Commit pro Repo, kein Push.
- Lean: nur `git ls-files`, Manifeste (package.json, Cargo.toml, CMakeLists.txt, Makefile, Dockerfile, .env.example …) und Einstiegsdateien lesen, nicht jede Datei.

## Welche Repos?
1. Aktuelles Verzeichnis:
   - ist ein Git-Repo → dieses Repo (Monorepo: Root + Pakete)
   - enthält mehrere Git-Repos → jedes davon
2. Abgleich mit GitHub: `gh repo list --limit 200 --json name,visibility,isArchived,pushedAt`
3. "In Benutzung" = nicht archiviert UND letzter Commit ≤ 180 Tage. Public + private.
4. Vor dem Schreiben eine Liste zeigen: `bearbeiten` / `übersprungen (alt/archiviert)` / `nicht lokal geklont`. Dann bestätigen lassen und erst danach loslegen.

## init (pro Repo)
1. Erfassen: Stack + Versionen, Befehle (nur solche, die wirklich in scripts/Makefile stehen), Einstiegspunkte, Ordnerstruktur, Env-Namen, vorhandene `docs/`.
2. `README.md` und `AGENTS.md` nach den Vorlagen unten schreiben bzw. umbauen.
3. CLAUDE.md-Regel anwenden (siehe oben).
4. Prüfen (siehe Abschnitt Check).
5. `Zuletzt geprüft:` auf den aktuellen Commit-Hash setzen (`git rev-parse --short HEAD`).
6. Commit: `docs: README + AGENTS.md (readmes init)`

## last14 (pro Repo)
1. `git log --since="14 days ago" --no-merges --name-status --format='%h %s'`
   - keine Commits → Repo überspringen
   - keine AGENTS.md → Hinweis „erst `/readmes init`“, Repo überspringen
2. Änderungen den Doku-Stellen zuordnen:
   - neue, gelöschte oder umbenannte Dateien/Ordner → Ordnerkarte + Links
   - geänderte scripts/Makefile → Befehle
   - Dependencies → Stack
   - `.env.example` → Env-Variablen
   - neue Features/Module → Zweck, Architektur, Einstiegspunkte
   - Breaking Changes, Workarounds, Hacks → Stolperfallen
3. Nur betroffene Stellen ändern, keinen Changelog anhängen. Die README nur anfassen, wenn sich Start, Status oder Stolperfallen geändert haben.
4. Check, Hash aktualisieren, Commit: `docs: README/AGENTS.md nachgezogen (letzte 14 Tage)`

## Check (Pflicht vor jedem Commit)
Ausführen im Ordner der jeweiligen Datei:
```bash
grep -oE '\]\([^)#]+' README.md AGENTS.md | sed 's/.*](//' | grep -vE '^(https?:|mailto:)' | sort -u | while read -r p; do [ -e "$p" ] || echo "FEHLT: $p"; done
```
- Jeder in AGENTS.md genannte Befehl muss in package.json-scripts, Makefile o. Ä. existieren.
- Fehler → beheben, nicht committen.

## Vorlage README.md (max. ~1 Bildschirm)
```markdown
# <Name>
<1 Satz: was ist das> · Status: aktiv | Wartung | eingefroren

## Starten
<max. 3 Befehle>

## Gut zu wissen
> ⚠️ <Besonderheiten/Stolperfallen, nur wenn es welche gibt>

## Mehr
- [Details](docs/) · [Für Agents](AGENTS.md)
```

## Vorlage AGENTS.md
```markdown
# AGENTS.md – <Name>
Zuletzt geprüft: <commit-hash>

## Zweck
<2–3 Sätze>

## Stack
- <Sprache/Framework + Version>

## Befehle
| Zweck | Befehl |
|---|---|
| install | ... |
| dev | ... |
| test | ... |
| build | ... |
| lint | ... |

## Einstiegspunkte
- [<Datei>](<relativer/pfad>) – <wofür>

## Ordnerkarte
- [<ordner>/](<ordner>/) – <1 Zeile>

## Architektur / Datenfluss
<3–5 Zeilen>

## Env-Variablen
- `NAME` – <wofür> (kein Wert)

## Konventionen
- <Code-Stil, Namensregeln, Commit-Stil>

## Nicht anfassen / Stolperfallen
- <generierte Dateien, Hacks, bekannte Bugs>

## Weitere Doku
- [docs/…](docs/…)
```

Monorepo-Root: Die `AGENTS.md` enthält nur Zweck, Befehle für das Gesamtprojekt und eine Liste der Pakete, die jeweils auf deren eigene `AGENTS.md` verlinkt. Details stehen in den Paketen.

## Abschluss-Ausgabe
Kurze Tabelle: Repo | Aktion (neu / aktualisiert / übersprungen) | Commit-Hash | offene TODOs.