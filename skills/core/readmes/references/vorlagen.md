# Vorlagen und Zuordnungen für readmes

Quelle: `_alt/readmes`.

## last14: Änderung → Doku-Stelle
- neue, gelöschte oder umbenannte Dateien/Ordner → Ordnerkarte + Links
- geänderte scripts/Makefile → Befehle
- Dependencies → Stack
- `.env.example` → Env-Variablen
- neue Features/Module → Zweck, Architektur, Einstiegspunkte
- Breaking Changes, Workarounds, Hacks → Stolperfallen

## Link-Check
Im Ordner der jeweiligen Datei:
```bash
grep -oE '\]\([^)#]+' README.md AGENTS.md | sed 's/.*](//' | grep -vE '^(https?:|mailto:)' | sort -u | while read -r p; do [ -e "$p" ] || echo "FEHLT: $p"; done
```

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