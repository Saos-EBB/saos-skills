---
name: notesort
description: "Sortiert rohe Notizen nach Kategorien, die aus dem Inhalt abgeleitet werden, und schätzt den Aufwand S/M/L/XL. Greift bei /notesort oder wenn Saos einen Notizblock teilt und „sortier das“, „kategorisier das“ oder „mach was draus“ sagt."
---
# notesort

Macht aus Chaos-Notizen eine Liste zum Besprechen. Keine Wertung, ob eine Idee gut ist.

## Input lesen
- Eine Zeile = eine Notiz. Tippfehler, Emojis, Großschreibung sind normal → im Output still korrigieren.
- `×` am Ende = erledigt → **komplett ignorieren**.
- `#` = unsicher/Frage → mit ❓ markieren, ans Ende der Kategorie.
- `!!` / `!!!` = wichtig → mit ⚡ markieren.
- Gedanke, Witz, Referenz ohne Handlungsbedarf → Kategorie `💡 Idee / Spaß` oder weglassen.

## Kategorien
**Aus dem Inhalt ableiten**, keine feste Liste. 3–8 Kategorien, je mit passendem Emoji und
2–4 Wörtern. Projekt erkennbar (Repo, Namen in den Notizen)? Dann dessen Begriffe nehmen.
Nicht eindeutig zuzuordnen → kurz nachfragen, nicht falsch gruppieren.

## Aufwand
| S | M | L | XL |
|---|---|---|---|
| 1 Datei, < 1 h | mehrere Dateien, klarer Scope, ½ Tag | mehrere Teile, > 1 Tag | neues Feature/Architektur, mehrere Tage |

## Output
```
### <Emoji> <Kategorie>
- ⚡ <Notiz, sauber formuliert> — L
- <Notiz> — S
- ❓ <unsichere Notiz> — M
```
Danach:
```
---
Gesamt: X · S: X · M: X · L: X · XL: X
Hohe Priorität: X
Rückfrage nötig: <Liste>
```

Quellen: `_alt/notesort` (Projekt-Kategorien entfernt, Kategorien jetzt aus dem Inhalt)
