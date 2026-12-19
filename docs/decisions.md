# Entscheidungen

Neue oben. Nie löschen. Änderung = neue Zeile mit Verweis auf die alte.

| Datum | Entscheidung | Grund | Quelle |
|---|---|---|---|
| 2026-12-19 | Unter routine committet sec update.logs nicht selbst, routine macht einen Commit + Push pro Lauf | /doctor prompt-audit fand Widerspruch (sonst ein main-Push pro Repo plus Routine-Commit); so gibt es weniger main-Pushes, nicht mehr | Phase 6.3 |
| 2026-12-19 | repo-setup prüft zuerst public + gitignorierte Agent-Dateien; dann AGENTS.md, .claude/settings.json und verify-Skill nur lokal, README unverändert | JoBBoT ist public, Saos hat am 27.10. (JoBBoT 29c0f80) AGENTS.md/CLAUDE.md/.claude/ bewusst rausgenommen; Rückfrage in dieser Session: „nur öffentlich-taugliche Teile“ | repo-setup (Phase 6.1) |
| 2026-12-19 | Phase 6.1 auf Saos-EBB/JoBBoT, nicht instantJobbot | Rückfrage „jobbot“ war mehrdeutig, Saos wählte JoBBoT | Handoff |
