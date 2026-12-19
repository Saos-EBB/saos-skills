# Build-Log

Hintergrund: [audit-2026-12.md](audit-2026-12.md) · Entscheidungen: [decisions.md](decisions.md)

## Phasen
- [x] 1 Gerüst — Tests grün (git-guard 52/52, skills-lint 0 Fehler), lokal installiert als `saos-skills@saos`, `/doctor prompt-audit` ohne Fehler
- [x] 2 Prompt-Übersetzer — skills-lint grün, 3/3 Beispiele aus `tests/prompt-examples.md` per `claude -p` bestanden
- [x] 3 Modes + Core — skills-lint 15/0, git-guard 52/52, modes-badge 5/5, `claude plugin validate` ✔, `plugin details` listet 15 Skills + Hook
- [x] 4 Ideen + Review — skills-lint 22/0, git-guard 52/52, modes-badge 5/5, `claude plugin validate` ✔
- [x] 5 Pipelines — skills-lint 25/0, git-guard 52/52, modes-badge 5/5, YAML/JSON-Vorlagen parsen, gh-Flags gegen gh 2.104 geprüft
- [x] 6 Test + Abschluss — skills-lint 25/0, git-guard 52/52, modes-badge 5/5 (skills-lint.test 5/5 liegt in PR #2), alle SKILL.md ≤ 52 Zeilen (principles ≤ 29), `/doctor prompt-audit skills/` → Funde gefixt bzw. begründet offen, repo-setup → JoBBoT PR #6, ship-Probelauf → PR #2

---

## 2026-12-19 — docs: README EN/DE und MIT-Lizenz für die Public-Fassung
**Was:** `README.md` jetzt Englisch, `README.de.md` Deutsch, beide mit Warum / Gebaut / Schwierig / Als Nächstes und KI-Satz. `LICENSE` MIT.
**Nicht gebaut:** keine Übersetzung der Skills selbst, keine Screenshots.

## 2026-12-19 — chore: Links auf das öffentliche Repo saos-skills
**Was:** `plugin.json`, die Marketplace-Vorlage in repo-setup und die Doku-Links zeigen auf `Saos-EBB/saos-skills`. Die interne Spec `docs/handoff.md` und die Original-`.skill`-Pakete sind in der Public-Fassung nicht enthalten, die Links darauf sind raus.
**Nicht gebaut:** Quellenangaben wie „Vorlage batmanmode.skill“ bleiben stehen (Herkunft, kein Link).

## 2026-12-19 — docs(readme): Aufbau-Übersicht, Original-.skill-Pakete eingecheckt
**Was:** README zeigt, welcher Ordner was enthält; die zwei .skill-Pakete kommen ins Repo (privat, Saos: „kann alles rein“).
**Nicht gebaut:** kein neuer README-Text über die Übersicht hinaus, die Pakete werden nicht entpackt.

## 2026-12-19 — docs(batman): Trockenlauf-Bericht
**Was:** batmanmode lief einmal echt gegen das Test-Repo Saos-EBB/batman-trockenlauf (Ende +10 min, max. 1 PR). Ergebnis: PR #2 offen, Bericht geschrieben, State und loop.md gelöscht, nichts gemergt, origin/main unberührt. Protokoll mit Prüfungen und Beobachtungen: `docs/batman/2026-12-19-trockenlauf.md`.
**Nicht gebaut:** kein Fix für „Bericht als lokaler main-Commit“ (offener Punkt, Saos entscheidet).

## 2026-12-19 — feat(modes): batmanmode als 5. Mode
**Was:** Aus Saos' Vorlage `batmanmode.skill`: Vorflug mit einmal bestätigten Grenzen, State `bis=… prs=n/m`, Nachtrunde als `.claude/loop.md` für ein nacktes `/loop`, Morgenbericht nach `docs/batman/`. Angepasst: Schalter über modes-common, Skills als `saos-skills:ship`/`routine`. `nacht.md` ist eigenständig (Berichtsformat + Modellregel stehen drin), weil Modes wie batmanmode/budgetmode im Loop nicht aufrufbar sind. `scripts/batman` (systemd-inhibit + auto mode) übernommen. Badge jetzt in Saos' Farben (gelb auf schwarz, Fallback `current_dir` aus `workmode.skill`). Glossar „gute Nacht / batman“, README-Schritt für das Script.
**Nicht gebaut:** kein Cloud-Task, keine Überwachung fremder Sessions, `denyInsteadOfPrompting` nicht gesetzt.

## 2026-12-19 — docs(readme): denyInsteadOfPrompting als manueller Schritt
**Was:** Für `/loop`-Läufe ohne Aufsicht. Das Setting ist in der Settings-Referenz belegt (`permissions.denyInsteadOfPrompting`, User-Scope). Es wurde bewusst nicht gesetzt.
**Nicht gebaut:** die Zeile zu `scripts/batman` → `~/.local/bin` (Skript fehlt noch).

## 2026-12-19 — feat(statusline): Batman-Badge aus .claude/batmanmode.state
**Was:** `🦇 BATMAN bis 07:00 · PRs 1/3` (weiß auf schwarz). Die State-Datei wird nur gelesen (max. 200 Bytes), nie gesourct. `bis` behält nur `0-9:`, `prs` nur `0-9/`. Ausrichtung zählt 🦇 als 2 Spalten (gemessen: 86/86). Tests 13/13, darunter Müll mit `$(…)`, der nachweislich nicht ausgeführt wird. Gebaut nach den Testfällen im Handoff, weil `workmode.skill` als Vorlage nicht auffindbar war.
**Nicht gebaut:** der batmanmode-Skill selbst (Vorlage `batmanmode.skill` fehlt), keine weiteren State-Felder.

## 2026-12-19 — feat(pipelines): ship und routine für /loop aufrufbar
**Was:** `disable-model-invocation` bei ship und routine entfernt, weil ein `/loop` solche Skills sonst nur als Text bekommt (Docs scheduled-tasks). Die Descriptions grenzen jetzt den Aufruf ein (ship nur mit genanntem Issue, routine nicht aus einer Unterhaltung). skills-lint kennt die Ausnahme, README, AGENTS.md und der prompt-Skill sind nachgezogen.
**Nicht gebaut:** repo-setup bleibt nur-User (soll nachts nicht laufen).

## 2026-12-19 — feat(statusline): Token-Zähler rechts (Kontext + Session-Summe)
**Was:** Links stehen die Mode-Badges und `[Modell] Projekt`, rechts bündig (über `$COLUMNS` − 4 laut Statusline-Docs) `ctx <in>/<fenster> <%> · Σ <session>`. ctx stammt aus `context_window.*`. Σ summiert input + cache-write + output aus dem Transcript, je `message.id` einmal (dieselbe Antwort steht bis zu 4-mal drin), ohne Cache-Lesen. Inkrementell über einen Cache in `$TMPDIR`. Gegenprobe am echten Transcript: 491.715 = Referenz. Tests 9/9. `~/.claude/settings.json` zeigt jetzt auf dieses Script (vorher das alte synced workmode-badge).
**Nicht gebaut:** keine Subagent-Tokens (eigene Transcripts), keine Kosten in $, kein jq.

## 2026-12-19 — feat(prompt): Glossar um jz, nen, ne/nö, OOP, „check ob neu“
**Was:** Fünf neue Kurzwörter von Saos. Bei „OOP“ sind Go-Lösungen ausgeschlossen. „check ob neu“ bedeutet: Infos älter als 4 Monate online prüfen und das Stand-Datum nennen. „ne/nö“ am Satzanfang verwirft den vorigen Vorschlag.
**Nicht gebaut:** keine Sonderlogik im prompt-Skill, das Glossar greift über die bestehende Regel.

## 2026-12-19 — feat(hooks): eval und git add -u blocken
**Was:** `eval …` wird pauschal geblockt, weil es den eigentlichen Befehl vor dem Guard versteckt. Auch `git add -u`/`--update` (inkl. Kurz-Cluster wie `-uv`) wird geblockt, das ist genauso ungezieltes Staging wie `-A`. 8 neue Testfälle mit Gegenproben (`echo eval …`, Commit-Text) → git-guard 60/60.
**Nicht gebaut:** keine Analyse des eval-Arguments (Blocken ist einfacher und sicherer).

## 2026-12-19 — chore(release): 1.0.0, README und AGENTS.md
**Was:** Version 1.0.0 in plugin.json und marketplace.json. README passt auf einen Bildschirm (Install, Kategorien, manuelle Schritte: Badge, Env-Grenze für Subagents, Action-Secret, alte Skills abschalten). AGENTS.md mit Befehlen, Skill-Regeln und Ordnerkarte.
**Nicht gebaut:** keine LICENSE (nur fürs öffentliche Plugin-Verzeichnis nötig), kein CI-Workflow für die Tests.

## 2026-12-19 — fix(skills): Widersprüche aus /doctor prompt-audit
**Was:** sec/routine riefen `docmode` per Skill-Tool auf, das geht bei `disable-model-invocation` nicht. Jetzt lesen sie die SKILL.md direkt. Gleiche Lücke im prompt-Skill: Modes/Pipelines kommen als „Vorher tippen: /saos-skills:<name>“ in den Prompt. workmode beschreibt den Hook jetzt korrekt (nur main/force). routine gibt den update.logs-Pfad an sec weiter und nutzt `gh repo list --limit 200`. Unter routine committet sec nicht selbst (siehe decisions.md). `style` steht auch in workmode.
**Nicht gebaut:** Modell-IDs in budgetmode und die Pflichtsektion „Schritte“ im prompt bleiben, beide verlangt die Spec.
## 2026-12-19 — fix(tests): skills-lint prüft Description-Länge (#1)
**Was:** Bei mehr als 1024 Zeichen meldet der Lint `description <n> Zeichen (max 1024)` (agentskills.io-Spec). Optional nimmt er ein Plugin-Root als Argument, damit `tests/skills-lint.test.sh` Fixtures prüfen kann. Gebaut als ship-Probelauf (Weg „eine Session“, tdd: erst rot, dann grün).
**Nicht gebaut:** keine Prüfung von `name` ≤ 64 Zeichen oder `when_to_use` (nicht im Issue).

## 2026-12-19 — fix(repo-setup): Public-Check vor Agent-Dateien (Phase 6.1 auf JoBBoT)
**Was:** repo-setup lief auf JoBBoT → [PR #6](https://github.com/Saos-EBB/JoBBoT/pull/6) mit issue-tracker.md, 4 Labels, feature-map.md und claude.yml. Dabei kam ein Konflikt hoch: JoBBoT ist public, und AGENTS.md/CLAUDE.md/.claude/ sind dort seit 29c0f80 bewusst gitignored. Saos entschied „nur öffentlich-taugliche Teile“. AGENTS.md und `verify-jobbot` liegen nur lokal. Die Lektion steht jetzt in repo-setup (encode-lessons Stufe 1) und in `docs/decisions.md`.
**Nicht gebaut:** keinen automatischen Public-Modus ohne Rückfrage, die README von JoBBoT wurde nicht umgebaut (777 Zeilen, kuratiert).

## 2026-12-19 — feat(pipelines): ship, routine, repo-setup
**Was:** `ship` schätzt in Schritt 0 die Größe und wählt den Weg (trivial / eine Session / Epic, bei Risiko oder Unklarheit eine Stufe höher, nach BMAD-Paths). Die Wahl landet in decisions.md. Ein fremdes Ziel wird als Issue abgespalten. Ende ist immer „built“, merged nie. Playbooks: wege, voller-weg (Spec-Kommentar, Sub-Issues mit `--parent`/`--blocked-by`), babysit (Konflikte → Threads → CI, ein Flaky-Retry, kein Rebase/Force). `routine` fasst sec daily + sonntags update-tec + update-sync check in einem Playbook zusammen und läuft unbeaufsichtigt ohne Rückfragen. `repo-setup` legt pro Repo Branch + PR an: readmes, issue-tracker.md + Labels, settings.json (extraKnownMarketplaces + enabledPlugins), `verify-<repo>` + feature-map, claude.yml (@claude + offizielles code-review-Plugin, OAuth-Token-Secret manuell).
**Nicht gebaut:** keine Cron-Einrichtung für routine (Aufruf per /routine oder /schedule), kein eigenes saos-Plugin im Action-Runner (Repo privat), kein update-sync `sync`/`init` in der Routine.

## 2026-12-19 — feat(review): code-review, blast-radius, reviewsort, sec
**Was:** `code-review` startet zwei frische Subagents parallel (Standards/Bugs/Security sowie Spec), dazu kommt „was kann weg“. Briefs in `references/briefs.md`, der Reviewer hat den Code nie geschrieben. `blast-radius` sucht Caller per grep, geht dorthin, wo grep aufhört, und belegt die tragende Annahme durch Ausführen (Stufen 1–5). `reviewsort` erkennt den Stack aus dem Repo, die Projekt-Regeln sind verallgemeinert. `sec` ist ohne govulncheck, die Modi liegen in `references/`. Push nur auf den `sec/`-Branch und update.logs/main, genau wie der Hook es erlaubt. Zurücksetzen per `git restore` statt `reset --hard`.
**Nicht gebaut:** kein Multi-Model-„arena“ aus pstack, keine eigene Smell-Datei (steht im Brief).

## 2026-12-19 — feat(ideas): grill mit Decision-Log, brainstorm, notesort
**Was:** `grill` bleibt so hart wie `_alt/grill` (Taktiken in `references/angriff.md`) und schreibt jetzt laufend `docs/decisions.md` (`Datum | Entscheidung | Grund | Quelle`, neu oben, nie löschen, Änderung = neue Zeile mit Verweis, nach BMAD `.decision-log`) und `docs/glossary.md` (Pocock grill-with-docs). `brainstorm` liest decisions.md zuerst, macht 3 echt verschiedene Varianten mit Aufwand, hält die Wahl fest und übergibt an grill. `notesort` leitet die Kategorien aus dem Inhalt ab statt aus der Kunde P.-Liste.
**Nicht gebaut:** keine ADR-Dateien pro Entscheidung (eine Tabelle reicht), kein GLOSSARY-MAP für Multi-Context-Repos.

## 2026-12-19 — feat(core): commit, readmes, tdd, verify, pr
**Was:** `commit` triggert nur noch auf /commit und „commite“, schreibt keinen README-Changelog mehr und staged gezielt mit Diff-Vorschau. `readmes` hat die korrigierte AGENTS.md-Regel (nativ ohne CLAUDE.md, sonst `@AGENTS.md`, laut Memory-Docs). Neu sind `tdd` (red → green → refactor, ein Verhalten pro Zyklus), `verify` (Tests/Build/Lint + echt ausführen, stützt sich auf `beleg`) und `pr` (Tan-Format, unter 40 Zeilen, merged nie).
**Nicht gebaut:** keine Seam-Bestätigung als Pflicht-Rückfrage in `tdd` (nur bei Unklarheit), kein PR-Template-File im Repo.

## 2026-12-19 — feat(modes): workmode, designmode, docmode, budgetmode + ein Badge
**Was:** Die vier Modes teilen sich `skills/modes/references/modes-common.md` (Schalter, Dauer, Stapeln, .gitignore). workmode nimmt safe-steps auf, verweist bei YAGNI auf `yagni-leiter` und staged nur gezielt. Den Push stoppt jetzt der Hook. budgetmode ersetzt subwatcher mit Haiku/Sonnet 5.5, die harte Env-Grenze ist ein manueller Schritt. `statusline/modes-badge.sh` zeigt alle vier Modes farbig, getestet mit 5 Fällen.
**Nicht gebaut:** kein SessionStart-Hook zum Auto-Laden (in `_alt/workmode` begründet verworfen), keine Env-Variable gesetzt, `docs/design.md` und `overview.md` nur als Vorlage.

## 2026-12-19 — feat(prompt): Prompt-Übersetzer mit Glossar
**Was:** `/saos-skills:prompt <kurztext>` wendet `glossary.md` an, stellt höchstens 3 Fragen oder markiert Annahmen und gibt Ziel · Kontext · Schritte · Grenzen · Fertig-wenn aus. Korrekturen fragen „ins Glossar?“. Glossar-Startwerte stammen aus `_alt/*`, dazu die Lösch-Mehrdeutigkeiten aus der globalen CLAUDE.md als Pflichtfragen. Getestet: 3/3 Beispiele per `claude -p` (Fall „das alte backup weg“ fragt nur nach und liefert keinen Prompt).
**Nicht gebaut:** keine Ausführung des erzeugten Prompts, kein Speichern von Prompt-Historie, keine automatischen Tests (Ausgabe ist LLM-Text, Prüfung per Checkliste).

## 2026-12-19 — chore(docs): Phase 1 abgeschlossen
**Was:** `claude plugin marketplace add ~/dev/skills` + `claude plugin install saos-skills@saos` (liest live aus dem Repo). `/doctor prompt-audit`: keine Fehler in den neuen Skills. Die Hinweise betreffen globale CLAUDE.md und alte synced Skills (subwatcher sonnet-4-6, reviewsort Kunde P.), die der Umbau ersetzt. Der Audit markiert die Quellen-Zeilen als Ballast, sie bleiben aber, weil die Spec Quellen verlangt (offener Punkt).
**Nicht gebaut:** keinen Lösch-Guard für `rm`/`mv` auf Backup-Pfade (Audit-Vorschlag, nicht in der Spec).

## 2026-12-19 — feat(principles): fünf Prinzipien + skills-lint
**Was:** beleg, yagni-leiter, fix-root-causes, encode-lessons, lean-context (je ≤ 30 Zeilen, `user-invocable: false`, Quellen am Ende). `tests/skills-lint.sh` prüft die Handoff-Regeln maschinell: Länge, quotierte Description, Name = Ordner, Frontmatter je Kategorie, plugin.json ↔ Ordner, Tiefe ≤ 1.
**Nicht gebaut:** keine Levels (ponytail lite/ultra), keine Beispieldateien in `references/`.

## 2026-12-19 — feat(hooks): git-guard als PreToolUse-Hook mit 52 Testfällen
**Was:** „Kein Push auf main“ und „kein `git add -A`“ standen bisher nur als Text in den Skills. Das setzt jetzt ein Hook durch ([Hooks-Docs](https://code.claude.com/docs/en/hooks.md): Exit 2 blockt, stderr ist der Grund). Er parst JSON ohne jq, zerlegt den Befehl quote-bewusst, überspringt Heredoc-Körper (Commit-Texte) und erkennt `git -C`, `cd x &&`, `sudo`, `bash -c`. Pococks git-guardrails waren genau daran gescheitert (#301, #898). `update.logs` darf auf main pushen, aber nicht forcen. Zusätzlich geblockt: `--all`/`--mirror` und `+refspec`, weil die main bzw. force durch die Hintertür sind.
**Nicht gebaut:** keine Analyse von `$(…)`-Subshells außerhalb von Quotes, keine Config-Datei für Ausnahmen (nur update.logs fest), `git merge --abort` bleibt erlaubt.

## 2026-12-19 — chore(repo): Gerüst, Manifeste, alte Skills in _alt/
**Was:** Plugin `saos-skills` 0.1.0 + Marketplace `saos` nach Pococks Vorbild. Das `skills`-Array ist leer und wächst pro Phase mit. Die 14 alten Skills liegen in `_alt/`, nur zum Lesen und nicht registriert.
**Nicht gebaut:** keine LICENSE, kein CI, kein `homepage`-Feld.
