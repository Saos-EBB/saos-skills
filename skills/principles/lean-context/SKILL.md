---
name: lean-context
description: "Hält den Kontext klein: grep vor read, gezielte Ausschnitte, nichts doppelt lesen, Subagents nur mit klarem Scope. Greift beim Lesen von Dateien, bei großen Outputs und vor jedem Subagent-Start."
user-invocable: false
---
# lean-context

Kontext ist Budget. Was drin ist, kostet bei jedem weiteren Schritt.

**Lesen**
- Ort unbekannt → erst `grep -n`, dann nur dort lesen (offset/limit).
- Nie die ganze Datei, wenn ein Abschnitt reicht.
- Was schon im Kontext steht, nicht nochmal lesen. Nur den neuen Teil holen.
- Große Outputs kürzen (`head`, `tail`, `--stat`), bevor sie im Kontext landen.

**Subagents**
- Nur wenn die Arbeit echt parallel ist oder viele Dateien gelesen werden müssten.
- Kein Subagent für einen einzelnen Read.
- Jeder bekommt genau ein Ziel und genau die Pfade, die er braucht. Kein „schau dich um“.
- Kein Nesting: Subagents starten keine Subagents.
- Zurück kommt eine Zusammenfassung, nicht der Rohinhalt.

Quellen: `_alt/lean-read` · `_alt/subwatcher` ·
[pstack guard-the-context-window](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-guard-the-context-window/SKILL.md)
