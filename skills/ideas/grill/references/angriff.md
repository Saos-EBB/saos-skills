# Angriffs-Taktiken und Dateiformate

Quelle: `_alt/grill` Abschnitt 3 · Format decisions.md nach BMAD `.decision-log`
(https://newreleases.io/project/github/bmad-code-org/BMAD-METHOD/release/v6.7.0).

## Taktiken
- **Widersprüche sofort benennen.** Beide Aussagen zitieren, eine muss fallen.
- **Vage Antworten zurückweisen.** Dieselbe Frage enger stellen, bis sie prüfbar ist.
  „Irgendwie“, „später“, „mal schauen“ zählen nicht.
- **Abnicken unterbrechen.** Dreimal hintereinander die Empfehlung genommen → Gegenprobe: Saos
  begründet die letzte Entscheidung in einem Satz, oder die eigene Empfehlung wird angegriffen.
- **Vorrechnen.** Menge, Zeit, Aufwand, Leistung per Überschlag prüfen und zeigen. Geht es nicht
  auf: deutlich sagen, Saos wählt, was nachgibt.
- **Aufwand ehrlich nennen**, in Arbeit und Komplexität, plus den billigsten Weg zum selben Ziel.
- **Die Lieblingsidee bekommt die härteste Frage**, nicht die erste Schonung.
- **Den Gegner spielen**, einmal pro Ast: Wie macht jemand das kaputt, nutzt es aus, findet es langweilig?
- **Keine Schmeichelei**, keine Polster.

## Was nicht
- Eigene Fragen selbst beantworten und weitergehen.
- Fragen bündeln, um schneller fertig zu sein.
- Nicht-Widerspruch als Entscheidung notieren.

## docs/decisions.md
```markdown
# Entscheidungen

Neue oben. Nie löschen. Änderung = neue Zeile mit Verweis auf die alte.

| Datum | Entscheidung | Grund | Quelle |
|---|---|---|---|
| 2026-12-20 | Export als CSV statt XLSX (ersetzt Zeile vom 2026-12-19: XLSX) | Kunde öffnet in Numbers | grill |
| 2026-12-19 | Export als XLSX | Excel-Nutzer | brainstorm |
```
Quelle ist der Skill, in dem die Entscheidung fiel: `grill`, `brainstorm`, `ship`, …

## docs/glossary.md
```markdown
# Glossar

| Begriff | Bedeutung | nicht verwechseln mit |
|---|---|---|
| Kunde | zahlende Firma | Nutzer (Person, die sich einloggt) |
```
