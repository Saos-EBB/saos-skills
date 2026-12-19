---
name: code-review
description: "Reviewt einen Diff oder uncommittete Änderungen mit zwei parallelen Subagents in frischem Kontext: Standards/Bugs/Security und Erfüllung von Spec oder Ticket, dazu was weg kann. Greift bei „review das“, „code review“, vor einem PR-Merge oder im ship-Ablauf."
argument-hint: "[fixpunkt: commit|branch|main]"
---
# code-review

Wer den Code geschrieben hat, reviewt ihn nicht. Deshalb laufen beide Achsen als **frische
Subagents**, die nur Diff + Brief bekommen, nicht diese Session.

## 1. Was wird reviewt
- Fixpunkt angegeben → `git diff --merge-base <fixpunkt>` + untracked
  (`git ls-files --others --exclude-standard`), Commits `git log <fixpunkt>..HEAD --oneline`.
- Nichts angegeben → uncommittete Änderungen (`git diff HEAD` + untracked). Keine da → `main` als Fixpunkt.
- Vorher prüfen: Ref löst auf (`git rev-parse`), Diff nicht leer. Sonst hier abbrechen.

## 2. Quellen sammeln
- **Spec:** Issue-Nummer in Commits/Branch (`gh issue view N`), übergebener Pfad, `docs/`/`specs/`.
  Nichts da → fragen. Gibt es keine → Achse 2 entfällt, im Bericht vermerken.
- **Standards:** `AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, `CODING_STANDARDS.md`, Linter-Config.

## 3. Zwei Subagents parallel (in einer Nachricht starten)
Jeder bekommt: Diff-Befehle, Commit-Liste, seinen Brief aus `references/briefs.md`.
1. **Standards · Bugs · Security**: Standards-Dateien + Smell-Liste + Bug/Security-Checkliste.
2. **Spec**: Spec-Text. Fehlt was? Ist was drin, das keiner wollte? Ist was falsch umgesetzt?

Lean: Rufe das Skill-Tool mit `lean-context` auf. Keine weiteren Subagents.

## 4. Bericht
```
## Standards · Bugs · Security
<Befunde: datei:zeile · Schwere (Bug | Risiko | Urteil) · warum · Fix>
## Spec
<Befunde mit zitierter Spec-Zeile>
## Was kann weg
<toter Code, ungenutzte Optionen, Spekulatives, vorhandener Helper statt Neubau (Pfad nennen)>
```
Achsen **nicht** mischen oder neu ranken. Am Ende eine Zeile: Anzahl je Achse + schlimmster Fund je Achse.
„Was kann weg“ nimmt Subagent 1 mit (Brief).

Nur berichten, nicht fixen, außer Saos sagt es. Im ship-Ablauf fixt der Hauptagent danach.

Quellen: [Pocock code-review](https://github.com/mattpocock/skills/blob/main/skills/engineering/code-review/SKILL.md) (zwei Achsen, parallele Subagents) ·
[ponytail-review](https://github.com/DietrichGebert/ponytail/blob/HEAD/skills/ponytail-review/SKILL.md) (Reihenfolge, „lean“) ·
[pstack verify-and-ship](https://github.com/cursor/plugins/blob/main/pstack/docs/guide/06-verify-and-ship.md) (Reviewer hat nicht geschrieben)
