# Build-Log

Spec: [handoff.md](handoff.md) · Hintergrund: [audit-2026-12.md](audit-2026-12.md)

## Phasen
- [ ] 1 Gerüst
- [ ] 2 Prompt-Übersetzer
- [ ] 3 Modes + Core
- [ ] 4 Ideen + Review
- [ ] 5 Pipelines
- [ ] 6 Test + Abschluss

---

## 2026-12-19 — feat(hooks): git-guard als PreToolUse-Hook mit 52 Testfällen
**Was:** „Kein Push auf main“ und „kein `git add -A`“ standen bisher nur als Text in den Skills. Das setzt jetzt ein Hook durch ([Hooks-Docs](https://code.claude.com/docs/en/hooks.md): Exit 2 blockt, stderr ist der Grund). Er parst JSON ohne jq, zerlegt den Befehl quote-bewusst, überspringt Heredoc-Körper (Commit-Texte) und erkennt `git -C`, `cd x &&`, `sudo`, `bash -c`. Pococks git-guardrails waren genau daran gescheitert (#301, #898). `update.logs` darf auf main pushen, aber nicht forcen. Zusätzlich geblockt: `--all`/`--mirror` und `+refspec`, weil die main bzw. force durch die Hintertür sind.
**Nicht gebaut:** keine Analyse von `$(…)`-Subshells außerhalb von Quotes, keine Config-Datei für Ausnahmen (nur update.logs fest), `git merge --abort` bleibt erlaubt.

## 2026-12-19 — chore(repo): Gerüst, Manifeste, alte Skills in _alt/
**Was:** Plugin `saos-skills` 0.1.0 + Marketplace `saos` nach Pococks Vorbild. Das `skills`-Array ist leer und wächst pro Phase mit. Die 14 alten Skills liegen in `_alt/`, nur zum Lesen und nicht registriert.
**Nicht gebaut:** keine LICENSE, kein CI, kein `homepage`-Feld.
