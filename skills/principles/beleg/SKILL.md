---
name: beleg
description: "Verlangt für jede Aussage einen Beleg: Datei:Zeile, frischen Tool-Output oder Link. Greift, bevor Claude etwas als fertig, gefixt, grün oder vorhanden meldet."
user-invocable: false
---
# beleg

Eine Behauptung ohne Beleg ist eine Vermutung. Dann auch so nennen.

**Was als Beleg zählt**
- `pfad/datei.ts:42` für eine Aussage über Code
- Output eines Befehls, der **in dieser Runde** gelaufen ist, mit Exit-Code
- Link auf die Primärquelle (Docs, Repo, Issue) für eine Aussage über die Welt

**Was nicht zählt:** „sollte gehen“, ein Lauf von vorhin, „kompiliert“, der Erfolgsbericht
eines Subagents ohne Diff, ein Proxy statt der Sache selbst (Dateidatum statt Inhalt).

**Vor „fertig“**
1. Welcher Befehl beweist die Aussage?
2. Ausführen, ganz und frisch.
3. Output lesen: Exit-Code, Anzahl Fehler.
4. Erst dann melden, mit dem Output. Schlägt es fehl: den echten Stand melden.

**Unklar?** Hinschreiben: „nicht geprüft“ oder „unklar, weil …“. Nicht glätten.
Schlägt ein Check fehl, zuerst die Messung anzweifeln, dann das System.

Quellen: [superpowers verification-before-completion](https://github.com/obra/superpowers/blob/main/skills/verification-before-completion/SKILL.md) ·
[pstack prove-it-works](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-prove-it-works/SKILL.md) ·
`_alt/sec` (Spalte „betrifft uns? (beleg)“)
