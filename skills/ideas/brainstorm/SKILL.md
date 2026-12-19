---
name: brainstorm
description: "Macht aus einer rohen Idee drei Varianten mit Aufwand und Tradeoffs, lässt eine wählen und übergibt sie an grill. Greift bei /brainstorm, „lass uns brainstormen“ oder einer Idee, bei der der Weg noch offen ist."
---
# brainstorm

Kein Code, keine Dateien außer `docs/decisions.md`, bis eine Variante gewählt und gegrillt ist.

1. **Stand lesen:** `docs/decisions.md` (falls da). Was dort entschieden ist, wird nicht neu
   aufgemacht. Widerspricht die Idee einer Entscheidung → zuerst das klären. Dazu kurz Code und
   Docs, soweit die Idee sie berührt.
2. **Verstehen:** höchstens 3 Fragen, eine pro Runde, nur was für die Varianten fehlt
   (Zweck, wer nutzt es, harte Grenzen). Mehrere unabhängige Teilideen → aufteilen, mit einer anfangen.
3. **Drei Varianten**, echt verschieden (nicht klein/mittel/groß derselben Idee):
   ```
   A — <Name>: <2 Sätze, wie es funktioniert>
      Aufwand: S | M | L | XL · Vorteil: … · Nachteil: … · Risiko: …
   ```
   Eine davon ist immer die kleinste, die das Ziel erreicht (Rufe das Skill-Tool mit `yagni-leiter` auf).
   Zum Schluss eine Empfehlung mit Grund.
4. **Wählen lassen.** Saos wählt oder mischt. Mischung → als eine Variante neu aufschreiben und bestätigen.
5. **Festhalten:** Zeile in `docs/decisions.md` (`Datum | gewählt: <Variante> | Grund | brainstorm`),
   verworfene Varianten mit Grund in der Spalte Grund.
6. **Übergeben:** Rufe das Skill-Tool mit `grill` auf, mit der gewählten Variante als Plan.

Aufwand: S = < 1 h, 1 Datei · M = halber Tag · L = > 1 Tag, mehrere Teile · XL = mehrere Tage, Architektur.

Quellen: [superpowers brainstorming](https://github.com/obra/superpowers/blob/main/skills/brainstorming/SKILL.md)
(eine Frage pro Runde, 2–3 Ansätze mit Tradeoffs + Empfehlung, erst Design dann Code) ·
Aufwandsstufen aus `_alt/notesort` · decisions.md-Format: Skill `grill`
