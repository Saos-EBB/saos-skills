---
name: yagni-leiter
description: "Wählt die kleinste vollständige Änderung über eine feste Leiter von „muss es existieren?“ bis „minimaler Code“. Greift vor jedem Schreiben, Fixen oder Refactoren von Code und bei Abhängigkeitsfragen."
user-invocable: false
---
# yagni-leiter

Erst den Umfang klären: Wen muss die Änderung erreichen (Caller, Tests, Config)? Das ist
Pflicht. Was darüber hinausgeht, ist Extra. Dann die erste Stufe nehmen, die reicht:

1. **Muss es existieren?** Nicht verlangt → weglassen, in einer Zeile nennen.
2. **Gibt's das schon** im Code? Benutzen, so wie der Code drumherum.
3. **Stdlib / Plattform?** Benutzen.
4. **Vorhandene Dependency?** Benutzen. Keine neue für ein paar Zeilen.
5. **Einzeiler**, der auf einen Blick lesbar ist? Einzeiler.
6. Sonst: **minimaler Code**, der funktioniert.

Faul bei der Lösung, nie bei der Vollständigkeit: Was die Änderung kaputt macht, wird mitgezogen.

**Nie kürzen:** Validierung an Vertrauensgrenzen · Fehlerbehandlung gegen Datenverlust ·
Security · Barrierefreiheit · alles, was der User ausdrücklich will.

**Bewusste Abkürzung** als Kommentar markieren: `shortcut: <Grenze>, <wann ausbauen>`.

**Ende jeder Antwort** eine Zeile: `Übersprungen: … · Risiko: …` (oder `—`).

Quellen: [ponytail SKILL.md](https://github.com/DietrichGebert/ponytail/blob/HEAD/skills/ponytail/SKILL.md) ·
`_alt/workmode` (Regel 1 YAGNI, Gate „Nicht gebaut“)
