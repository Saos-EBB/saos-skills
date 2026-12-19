# sec fix (→ PR)

Quelle: `_alt/sec`. Push-Regeln: nur `sec/`-Branch (Hook `git-guard`).

Läuft nach scan/news/daily, außer `nofix`.
Fixen nur:
- 🟠 Fix da: Paket auf die kleinste Fix-Version heben (Patch/Minor). Braucht der Fix einen Major → nicht fixen, im Report „planen“.
- Code-Funde mit Status **bestätigt** und eindeutigem, lokalem Fix (wenige Zeilen, kein Umbau).

Nicht fixen: 🔴, 🟡, „verdacht“, Secrets (nur Rotation empfehlen), IDs aus `accepted.md`, IDs mit schon offenem PR (`gh pr list --state open --search "<id>"`).

Ablauf pro Repo:
1. Arbeitsbaum sauber? Sonst kein Fix, Report: „fix übersprungen: Arbeitsbaum nicht sauber“.
2. Default-Branch pullen, Branch `sec/YYYY-MM-DD` anlegen (existiert → auschecken, weiter).
3. Pro Fix: ändern → install (Lockfile mit) → vorhandene build/lint/test-Skripte. Grün → gezielt `git add <geänderte dateien>` → Commit `fix(sec): <id> <kurz>`. Rot → nur die eigenen Dateien zurücksetzen (`git restore <dateien>`, kein `reset --hard`), Report „blockiert: <fehler>“, nächster Fix.
4. Mind. ein Commit → Branch pushen, `gh pr create --base <default> --title "sec: fixes YYYY-MM-DD" --body "<tabelle: id | fix | test | report-link>"`. PR existiert schon → nur pushen.
5. Keine Tests vorhanden → „ungetestet“ in den PR-Body. `gh` fehlt/nicht eingeloggt → nur Branch pushen, Report: „PR manuell anlegen: <branch>“.
6. PR-Link in den Report.

