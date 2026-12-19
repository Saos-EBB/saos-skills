---
name: blast-radius
description: "Findet, was eine Änderung außerhalb des Diffs brechen kann, und belegt die eine tragende Sicherheitsannahme durch Ausführen statt Beschreiben. Greift bei „was kann das kaputt machen“, „blast radius“, vor PRs auf geteiltem Code oder bei einem kleinen Diff, dem man nicht traut."
---
# blast-radius

Caller auflisten ist nicht die Arbeit, das macht grep in einer Sekunde. Die Arbeit ist der Bruch,
den grep nicht zeigt. Und ein Bericht, der plausibel klingt, ist wertlos, bis er belegt ist.

## Schritte
1. **Änderung lesen:** Diff, hinzugefügte/geänderte/gelöschte Symbole, und was sich am Verhalten
   ändert, auch was der Diff nicht ausspricht.
2. **Caller per grep:** jedes geänderte Symbol (`grep -rn`), inklusive Strings, Config, Tests.
   Treffer = Liste, null Treffer = auch ein Ergebnis.
3. **Wo grep aufhört:** JSON-Felder einer API, DB-Spalten, Dateiformate, andere Sprachen, die
   dieselben Bytes lesen, Feature-Flags, Reihenfolge/Timing (async, Teardown), Bibliotheksquelle in
   der gepinnten Version.
4. **Die eine Tatsache finden**, auf der die Sicherheit der Änderung ruht
   (z. B. „die Funktion wird nur aus X aufgerufen“). Hier die Zeit investieren.
5. **Beweisen durch Ausführen:** kleines Script oder Test, der den echten Code aufruft und laut
   scheitert, wenn die Annahme falsch ist. Laufen lassen, Output zeigen.

## Belegstufe angeben (pro Tatsache, so weit wie billig)
1 behauptet · 2 auf `datei:zeile` gezeigt · 3 Fehlerpfad Schritt für Schritt widerlegt ·
4 ausgeführt (Script/Test) · 5 in der laufenden App reproduziert

## Bericht
- **Was es tut** (inkl. Nicht-Offensichtlichem)
- **Die tragende Tatsache** + Belegstufe + Beweis-Output, sonst „unbewiesen“
- **Risiken**: wie es bricht · `datei:zeile` · Wahrscheinlichkeit · Schaden · wie prüfen
- **Geprüft, unkritisch**: was und warum
- **Vor dem Merge**: billigster Test, der den echten Bug fängt (Script beilegen)

Nie einen Caller oder eine API erfinden. Rufe das Skill-Tool mit `beleg` auf.

Quellen: [pstack blast-radius](https://github.com/cursor/plugins/blob/main/pstack/skills/blast-radius/SKILL.md)
