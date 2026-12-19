# Vorlage docs/agents/issue-tracker.md

Quelle: Pocock `issue-tracker-github.md` (eigene Kurzfassung). gh ≥ 2.94 für `--parent`/`--blocked-by`.

```markdown
# Issue-Tracker: GitHub

Issues und Specs leben als GitHub-Issues in diesem Repo. Alles über `gh`, Repo aus `git remote -v`.
Nur in dieses Repo schreiben. Vor dem ersten `gh issue create` einer Session:
`gh repo view --json nameWithOwner` prüfen.

## Befehle
| Zweck | Befehl |
|---|---|
| anlegen | `gh issue create --title "…" --body-file body.md --label needs-triage` |
| lesen | `gh issue view <n> --json number,title,body,labels,comments` |
| offene listen | `gh issue list --state open --label <label>` |
| Sub-Issue | `gh issue create --parent <n> …` oder `gh issue edit <n> --add-sub-issue <kind>` |
| blockiert von | `gh issue create --blocked-by <a>,<b> …` oder `gh issue edit <n> --add-blocked-by <a>` |
| offene Blocker zählen | `gh api repos/{owner}/{repo}/issues/<n> --jq .issue_dependencies_summary.blocked_by` |
| kommentieren | `gh issue comment <n> --body-file c.md` |
| Label setzen/entfernen | `gh issue edit <n> --add-label <l>` / `--remove-label <l>` |
| schließen | erst `gh issue comment <n> --body "…"`, dann `gh issue close <n>` |

Ältere gh-Version ohne Dependencies: Zeile `Blocked by: #a, #b` bzw. `Part of #n` oben in den Body.

## Labels
| Label | Bedeutung |
|---|---|
| `needs-triage` | neu, noch nicht bewertet |
| `needs-info` | Rückfrage an den Ersteller offen |
| `ready-for-agent` | klar genug, dass ein Agent es ohne Rückfrage umsetzen kann |
| `ready-for-human` | braucht Entscheidung oder Arbeit von Saos |
| `wontfix` | wird bewusst nicht gemacht (Grund im letzten Kommentar) |

Kommentare von Agents beginnen mit `🤖`, damit sie von Saos' eigenen unterscheidbar sind.
```

Farben für `gh label create`: needs-triage `fbca04`, needs-info `d4c5f9`, ready-for-agent `0e8a16`,
ready-for-human `1d76db`, wontfix `ffffff`.
