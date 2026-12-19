# Repo-eigener verify-Skill + Feature-Map

Quelle: poteto/verification-skill-example: Skill für Starten/Prüfen/Aufräumen + Feature-Map mit
einer Datei bzw. einem Abschnitt pro Bereich. Hier klein: eine `docs/feature-map.md`.

## .claude/skills/verify-<repo>/SKILL.md
```markdown
---
name: verify-<repo>
description: "Prüft Änderungen in <repo> am echten Programm: Tests, Build, Lint, App starten und die betroffenen Features nach docs/feature-map.md durchklicken. Greift vor jeder Fertigmeldung in diesem Repo."
---
# verify-<repo>

1. **Tests:** `<test-befehl>`
2. **Build/Typecheck:** `<build-befehl>`
3. **Lint:** `<lint-befehl>` (oder „kein Lint konfiguriert“)
4. **Starten:** `<start-befehl>`, bereit wenn `<signal, z. B. URL antwortet>`
5. **Feature prüfen:** passenden Abschnitt in `docs/feature-map.md` suchen, jeden genannten
   Einstieg auslösen, Beleg festhalten (Output, curl-Antwort, Screenshot).
6. **Aufräumen:** gestartete Prozesse beenden.

Melden: pro Schritt Befehl · Exit-Code · Kurzfassung.
```
Platzhalter nur mit Befehlen füllen, die im Repo stehen (scripts, Makefile, README) und die
einmal echt gelaufen sind. Fehlt einer: Zeile weglassen, nicht erfinden.

## docs/feature-map.md
```markdown
# Feature-Map

Kurz, auf Verhaltensebene. Pro Bereich dieselben vier Fragen. Neue Features im selben PR ergänzen.

## <Bereich>
- **Was es gibt:** <1–2 Sätze>
- **Wie man hinkommt:** <Befehl, URL, Menüpfad>
- **Wie man es prüft:** <Befehl/Schritte + erwartetes Ergebnis>
- **Was gern lügt:** <Cache, Seed-Daten, Mock, Timing …>
```
Bereiche aus Einstiegspunkten ableiten (Routes, CLI-Befehle, Hauptscreens), 3–10 Stück.
