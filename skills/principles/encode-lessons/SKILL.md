---
name: encode-lessons
description: "Hebt einen wiederholten Fehler oder eine wiederholte Korrektur auf eine feste Stufe: AGENTS.md-Regel, dann Lint/Hook/CI, dann Architektur. Greift, sobald derselbe Hinweis zum zweiten Mal nötig wird."
user-invocable: false
---
# encode-lessons

Wird dieselbe Korrektur ein zweites Mal nötig, reicht der Chat nicht. Die Lektion wandert hoch:

1. **AGENTS.md des Repos** — immer die erste Stufe. Ein konkreter Eintrag (Regel + Beispiel des
   Fehlers), nicht nur ein Satz im Chat. Kein AGENTS.md da → anlegen.
2. **Lint / Hook / CI** — ist der Fehler mechanisch (festes Muster, verbotene API, Dateiort)?
   Dann eine deterministische Prüfung bauen. Die AGENTS.md-Zeile kann danach weg.
3. **Architektur** — passiert er trotzdem, ist die Struktur das Problem. Umbau vorschlagen.

Regeln:
- Ist der Fix strukturell, nur den strukturellen Fix behalten. Der Text war das Symptom.
- Braucht die Lektion Urteil und lässt sich nicht prüfen: Eintrag deutlicher machen, Beispiel dazu.
- Vorher nachsehen, ob die Prüfung schon existiert und nur nicht verdrahtet ist.

Quellen: [pstack encode-lessons-in-structure](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-encode-lessons-in-structure/SKILL.md) ·
[Tan „trust before parallel“](https://redreamality.com/blog/lauren-tan-poteto-trust-before-parallel/) ·
[Pocock retro](https://github.com/mattpocock/skills/blob/main/skills/engineering/retro/SKILL.md) ·
[BMAD „Learn and adjust“ → AGENTS.md rules](https://docs.bmad-method.org/start/how-bmad-works/)
