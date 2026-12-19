---
name: budgetmode
description: "Begrenzt für die restliche Session Subagent-Modelle und -Anzahl: Haiku für reine Lese-Aufgaben, höchstens Sonnet sonst, kein Spawnen ohne klaren Scope. Wird mit /budgetmode an- und mit /budgetmode off ausgeschaltet."
disable-model-invocation: true
argument-hint: "[off|status]"
---
# budgetmode 🟡

Schalter, Dauer, Stapeln: `${CLAUDE_PLUGIN_ROOT}/skills/modes/references/modes-common.md`.
Ansage: `🟡 budgetmode an: Haiku zum Lesen, max. Sonnet, kein blindes Spawnen`.

## Modell pro Subagent
Immer `model` beim Agent-Aufruf setzen:

| Aufgabe | `model` | ID |
|---|---|---|
| nur lesen (grep, ls, Datei lesen, zählen) | `haiku` | `claude-haiku-5-5` |
| schreiben, planen, debuggen | `sonnet` | `claude-sonnet-5-5` |
| alles andere | nie `opus`, nie `fable` | — |

Liest der Subagent nur und entscheidet nichts → Haiku. Sobald er denkt oder schreibt → Sonnet.

## Spawnen
Rufe das Skill-Tool mit `lean-context` auf. Zusätzlich:
- Erst fragen: Geht es im Hauptkontext? Dann kein Subagent.
- 1 Aufgabe = 1 Subagent. Mehrere nur bei echt parallelen, unabhängigen Aufgaben.
- Kein Nesting.

## Grenze
Das ist eine Prompt-Regel, keine Sperre. Hart erzwingen geht nur per Env-Variable
`CLAUDE_CODE_SUBAGENT_MODEL` + `CLAUDE_CODE_SUBAGENT_MODEL_FORCE=1`. Dieser Skill setzt sie **nicht**.
Das ist ein manueller Schritt (README des Plugins).

Quellen: `_alt/subwatcher` · Modelle: [Models Overview](https://platform.claude.com/docs/en/models/overview.md) ·
Env-Variablen: [Subagents-Docs](https://code.claude.com/docs/en/sub-agents.md)
