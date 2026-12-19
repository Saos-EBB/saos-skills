---
name: commit
description: "Erstellt aus den uncommitteten Änderungen einen Commit: Diff zeigen, gezielt stagen, Conventional-Commit-Message schreiben. Greift bei /commit oder wenn Saos ausdrücklich „commite“ sagt, nicht bei Fragen wie „was haben wir gemacht“."
---
# commit

Nur bei `/commit` oder ausdrücklichem „commite …“. Eine Frage nach dem Stand ist kein Auftrag.
Läuft workmode, committet der sich selbst. Dann braucht es diesen Skill nicht.

1. **Lesen:** `git status` und `git diff` (plus `git diff --staged`). Nichts geändert → sagen, Ende.
2. **Auswählen:** Nur Dateien, die zur Arbeit dieser Session gehören. Fremde oder unklare
   Änderungen nicht mitnehmen, sondern auflisten und fragen.
3. **Zeigen:** Dateiliste + kurzer Diff-Auszug (`git diff --stat`, bei Bedarf Hunks) und die
   geplante Message. Bei mehr als einer logischen Änderung: mehrere Commits vorschlagen.
4. **Stagen, gezielt:** `git add <datei> …`. Nie `git add -A`, `git add .` oder `git commit -a`.
5. **Commit:** `<type>(<scope>): <was>`, Types `feat | fix | refactor | docs | test | chore | style`.
   Kurz, im Imperativ, Body nur wenn das Warum nicht offensichtlich ist.
6. **Melden:** Hash + Message (`git log --oneline -1`).

Regeln:
- **Kein Changelog in der README.** Verlauf steht in git, die README bleibt ein Bildschirm.
- **Kein `git push`.** Der Hook `git-guard` blockt main und force.
- Pre-commit-Hook schlägt fehl → Fehler zeigen, Ursache fixen, neu committen. Kein `--no-verify`.

Quellen: `_alt/commit` · Changelog-Widerspruch zu `_alt/readmes` und `git add -A`-Risiko:
`docs/audit-2026-12.md` Abschnitt 5 · [Conventional Commits](https://www.conventionalcommits.org/de/v1.0.0/)
