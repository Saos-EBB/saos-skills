# Voller Weg (Epic)

Quellen: Pocock to-tickets + setup (issue-tracker-github.md), ponytail task-to-pr, pstack babysit.

1. **Issue lesen** (schon in SKILL.md passiert).
2. **Kurz grillen:** Rufe das Skill-Tool mit `grill` auf, begrenzt auf die offenen Punkte, die den
   Schnitt in Tickets beeinflussen (max. ~5 Fragen). Entscheidungen landen in `docs/decisions.md`.
3. **Spec als Issue-Kommentar:** `gh issue comment <n> --body-file spec.md`. Inhalt: Ziel ·
   Akzeptanzkriterien (prüfbar) · Nicht-Ziele · offene Risiken · Link auf decisions.md.
4. **Tickets schneiden:** vertikale Scheiben (jede ein schmaler, vollständiger Weg durch alle
   Schichten, einzeln prüfbar, passt in ein frisches Kontextfenster). Vorbereitendes Refactoring
   zuerst. Breiter mechanischer Umbau → expand → migrate in Batches → contract.
   Liste zeigen (Titel · blockiert von · was es liefert) und **von Saos bestätigen lassen**.
5. **Tickets anlegen**, Blocker zuerst (gh ≥ 2.94):
   `gh issue create --title "…" --body-file t.md --parent <n> --blocked-by <a>,<b> --label ready-for-agent`
   Ältere gh-Version: Zeile `Blocked by: #a, #b` oben im Body. Das Parent-Issue nicht ändern oder schließen.
6. **Pro Ticket** (Reihenfolge: alle Blocker geschlossen →
   `gh api repos/<o>/<r>/issues/<t> --jq .issue_dependencies_summary.blocked_by` = 0):
   1. Worktree + Branch `feat/<t>-<slug>` vom aktuellen Default-Branch
   2. `tdd` → `verify` → `commit` → `pr` (Body: `Closes #<t>`, `Part of #<n>`)
   3. `code-review` mit frischen Subagents, max. 3 Runden
   4. babysit (`playbooks/babysit.md`)
   Tickets, die voneinander abhängen, warten auf Saos' Merge des Blockers. Nicht stapeln
   ohne Ansage.
7. **Abschluss-Kommentar** am Parent-Issue: Liste der PRs + Status. Parent bleibt offen.
