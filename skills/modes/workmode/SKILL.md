---
name: workmode
description: "Schaltet für die restliche Session drei Regeln scharf: YAGNI über die yagni-leiter, ein Commit pro logischem Step mit gezieltem Staging und docs/ im selben Commit. Wird mit /workmode an- und mit /workmode off ausgeschaltet."
disable-model-invocation: true
argument-hint: "[off|status]"
---
# workmode 🟢

Schalter, Dauer, Stapeln: `${CLAUDE_PLUGIN_ROOT}/skills/modes/references/modes-common.md`.
Ansage beim Einschalten: `🟢 workmode an: YAGNI · ein Commit pro Step · docs/ im selben Commit`.

## Regel 1: YAGNI
Rufe das Skill-Tool mit `yagni-leiter` auf und halte dich daran. Dazu das **Gate**: vor jedem Step
eine Zeile `Nicht gebaut: …` (oder `—`). Sie landet im Build-Log.
Was andere Dateien mitzieht (neue Dependency, geänderter Vertrag) → vorher fragen.
DB-Migration → immer fragen.

## Regel 2: Steps
Ein Step = eine abgeschlossene, testbare Einheit. Vorher die Steps als Liste ansagen. Pro Step:
1. Gate ansagen
2. Code
3. `docs/` nachziehen (Regel 3)
4. `git status` → **gezielt** `git add <dateien>` → `git commit`
5. `✅ Step N/X committed: "<message>"` → was als nächstes kommt

- Commit-Format: `<type>(<scope>): <was>`, Types `feat | fix | refactor | docs | test | chore | style`.
  Löschen ist `refactor` oder `chore`.
- Nie `git add -A`, `git add .`, `git commit -a`: fremde WIP-Änderungen landen sonst im Commit.
- **Kein `git push`**, auch am Ende nicht. Der Hook `git-guard` blockt nur main/master und force,
  einen Feature-Branch-Push verhindert nur diese Regel.
- Step N+1 erst nach Commit von N. Kein leerer Commit.
- Working Tree beim Start dreckig → melden und fragen, nicht mitcommiten.
- Fehler → stoppen, zeigen. Rufe das Skill-Tool mit `fix-root-causes` auf, bevor gefixt wird.

## Regel 3: Doku
`docs/` im Repo-Root, Doku und Code im **selben** Commit. Drei Dateien, angelegt erst bei Bedarf.
Format und Beispiele: `references/docs-format.md`.
- `build-log.md`: jeder Step, 2 Zeilen (Was + Nicht gebaut), neu oben
- `errors.md`: Fehler, die mehr als einen Versuch gekostet haben (Symptom · Ursache · Fix)
- `architecture.md`: nur bei Strukturänderung, wird editiert statt angehängt

Solange workmode läuft, braucht es `/commit` nicht.

Quellen: `_alt/workmode` · `_alt/safe-steps` · `git add -A`-Risiko: [Pocock 1320975](https://github.com/mattpocock/skills/commit/1320975)
