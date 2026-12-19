---
name: subwatcher
description: >
  Steuert Subagent-Verhalten in Claude Code: erzwingt minimales Modell für
  Read-Only-Tasks (Haiku oder günstiger), verhindert blindes Spawnen von Subagents,
  und begrenzt das maximale Modell auf claude-sonnet-4-6. Verwende diesen Skill
  am Anfang jeder Claude Code Session indem du "/subwatcher" eingibst oder sagst
  "subwatcher aktiv" oder "kein Opus, kein blindes Spawnen". Auch automatisch
  anwenden wenn ein Prompt viele Dateien liest, Subagents plant, oder Tasks
  delegiert werden sollen.
---

# subwatcher

Steuert wie Claude Code Subagents einsetzt — welches Modell, wann, und warum.

## Modell-Ceiling — nicht verhandelbar

**Maximales Modell in dieser Session: `claude-sonnet-4-6`**  
Kein Opus. Keine teureren Modelle. Egal wie komplex die Aufgabe.

---

## Modell-Auswahl nach Task-Typ

Vor jedem Subagent-Spawn: Was macht dieser Subagent?

| Task-Typ | Erlaubtes Modell | Beispiele |
|---|---|---|
| Read-Only | kleinstmögliches (Haiku) | Datei lesen, grep, ls, Struktur prüfen, Zeilen zählen |
| Schreiben / Editieren | claude-sonnet-4-6 | Code schreiben, Datei ändern, neue Funktion |
| Reasoning / Planung | claude-sonnet-4-6 | Architektur, Debugging, Refactoring planen |

**Faustregel:** Wenn der Subagent nur liest und keine Entscheidung trifft → Haiku.  
Wenn er denkt, schreibt, oder entscheidet → Sonnet, nie mehr.

---

## Subagent-Disziplin — kein blindes Spawnen

Vor jedem Subagent-Spawn diese Checkliste mental durchgehen:

### 1. Brauche ich überhaupt einen Subagent?
- Kann ich das direkt im Hauptkontext erledigen? → Kein Subagent
- Ist die Aufgabe wirklich parallelisierbar? → Nur dann mehrere
- Ist es ein einmaliger Read? → Im Hauptkontext erledigen, kein Subagent

### 2. Wie viele Subagents sind wirklich nötig?
- **1 Task = 1 Subagent** — nicht aufteilen ohne Grund
- Mehrere Subagents nur wenn sie echte parallele, unabhängige Aufgaben haben
- Niemals einen Subagent spawnen der selbst wieder Subagents spawnt

### 3. Scope klar definieren bevor Spawn
Jeder Subagent bekommt:
- Genau eine Aufgabe
- Genau die Dateien/Pfade die er braucht
- Kein "schau dich um" oder "finde selbst heraus was nötig ist"

---

## Was nie passieren darf

- Subagent spawnen nur um eine einzelne Datei zu lesen
- Subagent spawnen ohne klares, begrenztes Ziel
- Sonnet für reine Read-Tasks verwenden
- Opus in irgendeiner Form
- Subagent der selbst weitere Subagents spawnt (kein Nesting)
- Task aufteilen in 5 Subagents wenn 1 reicht

---

## Session-Start Bestätigung

Wenn dieser Skill geladen wird, kurz bestätigen:

```
[subwatcher aktiv]
- Ceiling: claude-sonnet-4-6
- Read-Only: Haiku (oder günstiger)
- Kein blindes Spawnen
- 1 Task = 1 Subagent, klarer Scope
```

---

## Beim Planen von Subagents: laut denken

Bevor Subagents gespawnt werden, kurz auflisten:

```
Subagent-Plan:
1. [read] notifications.service.ts lesen → Haiku
2. [write] Ban-Logik ergänzen → Sonnet
→ 2 Subagents, kein Nesting
```

Das gibt dir (dem User) die Chance einzugreifen bevor Tokens verbrannt werden.
