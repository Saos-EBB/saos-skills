---
name: prompt
description: "Übersetzt Saos' Kurztext mit seinem Glossar in einen ausführlichen Prompt für Claude Code oder einen Chat (Ziel, Kontext, Schritte, Grenzen, Fertig-wenn). Wird mit /prompt und einem Stichwort-Text aufgerufen."
disable-model-invocation: true
argument-hint: "<kurztext>"
---
# prompt

Macht aus `$ARGUMENTS` einen Prompt, den ein Agent ohne Rückfrage abarbeiten kann.
Der Prompt wird **ausgegeben, nicht ausgeführt**.

## Ablauf
1. **Lesen.** Kurztext und das, was er im aktuellen Repo meint (grep nach genannten Namen,
   nur so viel wie nötig).
2. **Glossar anwenden.** `${CLAUDE_SKILL_DIR}/glossary.md` lesen. Jedes Wort aus der Spalte
   „mein Wort“ durch das Gemeinte ersetzen. Steht dort „nachfragen“, ist das eine Pflichtfrage.
3. **Lücken.** Was fehlt (Ziel, Pfad, Umfang, Repo)? Entweder höchstens **3 Fragen** stellen
   und warten. Oder, wenn es ohne Risiko geht, **Annahmen** treffen und als `Annahme:` markieren.
   Bei Löschen, Überschreiben oder Push immer fragen, nie annehmen.
4. **Ausgeben** in der festen Form aus `references/form.md`:
   Ziel · Kontext · Schritte · Grenzen (was nicht) · Fertig-wenn.
   Skills im Prompt so aufrufen: „Rufe das Skill-Tool mit `<name>` auf“. Ausnahme Modes und
   repo-setup (nur für Saos aufrufbar): als Kontext-Zeile „Vorher tippen: `/saos-skills:<name>`“.
5. Für Claude Code als Codeblock ausgeben (kopierbar). Für Chat als normaler Text.

## Lernen
Korrigiert Saos die Übersetzung („nein, mit X meine ich Y“):
1. Prompt neu ausgeben.
2. Fragen: „Ins Glossar? `X | Y | Beispiel`“.
3. Bei Ja die Zeile in `${CLAUDE_SKILL_DIR}/glossary.md` ergänzen (alphabetisch). Gibt es
   das Wort schon, die alte Zeile ersetzen und das im Chat sagen.

## Grenzen
- Nichts erfinden, was nicht im Kurztext, Glossar oder Repo steht. Unbekanntes → Frage oder Annahme.
- Kein Prompt-Schmuck („Du bist ein Experte…“). Konkrete Pfade, Befehle, Kriterien.

Quellen: Form nach `docs/handoff.md` (Phase 2) · Glossar-Startwerte aus `_alt/*` ·
Skill-Aufruf-Formel nach [Pocock invocation.md](https://github.com/mattpocock/skills/blob/main/.agents/invocation.md) ·
`${CLAUDE_SKILL_DIR}` laut [Skills-Docs](https://code.claude.com/docs/en/skills.md)
