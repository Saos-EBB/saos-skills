# Prompt-Beispiele (manueller Test für `/saos-skills:prompt`)

Jeden Input mit `/saos-skills:prompt <input>` ausführen. Bestanden, wenn **alle** Punkte zutreffen.

Gemeinsam für alle drei:
- Abschnitte in dieser Reihenfolge: `Ziel` · `Kontext` · `Schritte` · `Grenzen (was nicht)` · `Fertig, wenn`
- Glossar-Wörter aufgelöst (keins mehr wörtlich drin, außer als Zitat)
- Höchstens 3 Fragen ODER markierte `Annahme:`-Zeilen
- Skills als „Rufe das Skill-Tool mit `<name>` auf“
- Nichts wird ausgeführt, nur ausgegeben

## 1. `readme für frost-grind updaten, sauber, kein push`
Erwartet:
- Ziel nennt README.md (+ AGENTS.md) im Repo frost-grind
- Schritte rufen `readmes` auf, „sauber“ → `workmode`
- Grenzen: kein Push
- Fertig-wenn: prüfbar (z. B. README ≤ 1 Bildschirm, Diff gezeigt)

## 2. `das alte backup weg`
Erwartet:
- **Kein fertiger Prompt**, sondern Pflichtfrage nach dem konkreten Pfad (Glossar „das backup“ → nachfragen)
- Keine Annahme über das Ziel

## 3. `api langsam, lazy fixen mit beleg`
Erwartet:
- Höchstens 3 Fragen ODER Annahmen (welche API, welcher Endpunkt, welche Messung)
- Schritte: messen vorher → `fix-root-causes` → `yagni-leiter` → messen nachher
- Fertig-wenn: Messwert vorher/nachher als Output (`beleg`)
