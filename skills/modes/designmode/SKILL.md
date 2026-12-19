---
name: designmode
description: "Schickt jede UI- und Design-Aufgabe der Session durch Fragen, Mockup, Besprechen und erst dann Bauen, mit Checkliste für Lesbarkeit, Kontrast und Bedienung. Wird mit /designmode an- und mit /designmode off ausgeschaltet."
disable-model-invocation: true
argument-hint: "[off|status]"
---
# designmode 🟣

Schalter, Dauer, Stapeln: `${CLAUDE_PLUGIN_ROOT}/skills/modes/references/modes-common.md`.
Ansage: `🟣 designmode an: fragen → mockup → besprechen → bauen`.

**Kein Produktivcode vor Phase 4.** Vorher `docs/design.md` lesen, falls vorhanden. Was dort steht,
wird nicht nochmal gefragt.

1. **Fragen**, höchstens 4, nur was fehlt: Wer, welches Gerät? Die **eine** Hauptaktion? Vorhandenes
   Design-System? Stimmung in 2–3 Worten? Keine Antwort → warten, nicht raten.
2. **Mockup**: eine statische `mockups/<name>.html`, Inline-CSS, keine Logik, echte Inhalte.
   Richtung unklar → 2 Varianten, nicht mehr. Vor dem Zeigen gegen die Checkliste prüfen.
3. **Besprechen**: Mockup + höchstens 3 Zeilen (Idee, offene Entscheidungen). **Stoppen, auf OK warten.**
   OK gilt für genau dieses Mockup.
4. **Bauen**: umsetzen, was abgenommen ist. Technisch nötige Abweichung → sagen.
   Entscheidungen in `docs/design.md` (Tokens · Komponenten · Entscheidungen, wird editiert).

Ausnahme: Bugfix oder 1-Zeilen-Tweak → „kleiner Fix, ohne Mockup“ sagen und machen.

Mit workmode: Phase 4 läuft in Steps, Mockups werden nicht committet.

Checkliste (Lesbarkeit, Kontrast, Bedienung, Konsistenz): `references/checkliste.md`.
Will der User einen Verstoß: bauen und einmal sagen, was er kostet.

Quellen: `_alt/designmode` · Kontrastwerte nach [WCAG 2.2 AA](https://www.w3.org/TR/WCAG22/#contrast-minimum)
