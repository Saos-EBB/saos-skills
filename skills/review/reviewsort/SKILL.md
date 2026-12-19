---
name: reviewsort
description: "Sortiert Kandidaten aus einem Architecture- oder Code-Review nach Aufwand (LOC) und Abhängigkeiten zu einem direkt nutzbaren Arbeitsplan, Stack aus dem Repo erkannt. Greift bei /reviewsort oder wenn Saos ein Review-Dokument teilt und „welche Reihenfolge“ oder „was zuerst“ fragt."
---
# reviewsort

## 1. Stack erkennen
Aus dem Repo, nicht annehmen: Manifeste (`package.json`, `*.csproj`, `pyproject.toml`, `Cargo.toml`,
`go.mod`, `pom.xml`), Lockfiles, Ordnerstruktur. Eine Zeile Stack-Zusammenfassung oben im Output.

## 2. Kandidaten extrahieren
Pro Kandidat: Name · betroffene Dateien · LOC (angegeben oder geschätzt: Dateien × typische
Änderungsgröße, konservativ) · Signal `Strong | Worth exploring | Speculative` · Abhängigkeiten.

## 3. Sortieren
1. **Aufwand aufsteigend:** klein < 30 LOC · mittel 30–80 · groß > 80
2. **Abhängigkeit schlägt Aufwand:** Was die Basis für andere legt, kommt zuerst, auch wenn größer.
   Allgemein: reine Funktionen/Utilities vor Callern · Typen/Schemas vor Nutzern ·
   zentraler State/Store vor Komponenten · Fassade vor den Services, die sie nutzen ·
   State-Machine vor Code, der Status schreibt.
3. **Signal:** bei gleichem Aufwand Strong vor Worth exploring vor Speculative.
   Speculative mit < 2 direkten Vorteilen → ans Ende, egal wie klein.
Backend- und Frontend-Review gleichzeitig → getrennte Listen, nicht mischen.

## 4. Output
```
Stack: <eine Zeile>

1. <Kandidat> — ~XX LOC · Strong
   Warum jetzt: <1 Satz>
   Dateien: <kommasepariert>
```
Danach 2–3 Sätze Gesamtbegründung. Keine langen Erklärungen, die Liste ist der Arbeitsplan.

Quellen: `_alt/reviewsort` (Projekt-Stack und -Regeln entfernt, in allgemeine Regeln übersetzt)
