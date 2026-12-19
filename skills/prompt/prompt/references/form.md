# Prompt-Form

```
Ziel: <ein Satz, was am Ende anders ist>

Kontext:
- Repo/Pfad: <…>
- Relevanter Stand: <Dateien, Branch, was schon da ist>
- Annahme: <nur wenn getroffen>

Schritte:
1. <konkret, prüfbar>
2. …

Grenzen (was nicht):
- <nicht anfassen / nicht bauen / kein Push …>

Fertig, wenn:
- <prüfbares Kriterium, z. B. Befehl + erwartetes Ergebnis>
```

## Beispiel 1 — Code
**Vorher:** `login bug fixen lazy mit beleg kein push`

**Nachher:**
```
Ziel: Der Login-Bug ist an der Ursache behoben.

Kontext:
- Repo: aktuelles Repo, Branch: neuer Feature-Branch fix/login
- Annahme: „login bug“ = das zuletzt offene Issue mit Label bug und „login“ im Titel (`gh issue list --label bug --search login`)

Schritte:
1. Bug reproduzieren, Ursache finden. Rufe das Skill-Tool mit `fix-root-causes` auf.
2. Kleinste vollständige Änderung. Rufe das Skill-Tool mit `yagni-leiter` auf.
3. Test, der den Bug abdeckt (erst rot, dann grün).
4. Commit mit gezieltem Staging.

Grenzen (was nicht):
- Kein Push. Kein Refactoring außerhalb des Bugs.

Fertig, wenn:
- Test-Output in der Antwort zeigt den neuen Test grün und die Suite ohne Fehler. Rufe das Skill-Tool mit `beleg` auf.
```

## Beispiel 2 — Chat
**Vorher:** `erklär mir hooks vs skills kurz, mit beleg`

**Nachher:**
```
Ziel: Ich verstehe in 5 Minuten, wann ein Hook und wann ein Skill passt.

Kontext:
- Ich nutze Claude Code mit eigenen Skills und einem PreToolUse-Hook.

Schritte:
1. Unterschied in 3 Sätzen: wer entscheidet (Modell vs. Harness), wann es läuft, ob es erzwingt.
2. Je 2 Beispiele aus der Praxis.
3. Faustregel in einem Satz.

Grenzen (was nicht):
- Kein Code, keine Setup-Anleitung.

Fertig, wenn:
- Jede Aussage hat einen Link auf code.claude.com/docs.
```
