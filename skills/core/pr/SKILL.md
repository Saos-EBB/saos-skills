---
name: pr
description: "Öffnet einen Pull Request mit Titel type(scope): … und einem Body unter 40 Zeilen (Why, What changed, Scope, Tradeoffs, Blast Radius, Verification). Greift, wenn ein Feature-Branch fertig ist und ein PR erstellt oder beschrieben werden soll."
---
# pr

## Vorher
- Eigener Branch, nicht main. Nur zusammengehörige Änderungen drin (`git log main..HEAD`, `git diff main...HEAD --stat`).
- Rufe das Skill-Tool mit `verify` auf. Ohne grüne Verifikation kein PR.
- Push des **Feature-Branches**: `git push -u origin <branch>`. main/force blockt der Hook.

## Titel
`type(scope): subject`, max. ~70 Zeichen, nennt ein echtes Symbol, wenn eins die Änderung trägt.
Beispiel: `fix(auth): refresh token before SessionStore.load expires`

## Body: unter 40 Zeilen, Überschriften in dieser Reihenfolge, leere weglassen
```markdown
## Why
<Problem oder Ziel, 1–3 Sätze, Issue verlinken: Closes #N>
## What changed
<Stichpunkte, auf Verhaltensebene, nicht Datei für Datei>
## Scope
<was bewusst nicht drin ist>
## Tradeoffs
<nur verworfene Alternativen, nach denen ein Reviewer sonst fragen würde>
## Blast Radius
<was außerhalb des Diffs betroffen sein kann: Caller, Daten, Config, Nutzer>
## Verification
<Befehle + Ergebnis, Vorher/Nachher wenn sinnvoll>
```
Für Blast Radius: Rufe das Skill-Tool mit `blast-radius` auf, wenn die Änderung geteilten Code anfasst.

## Öffnen
`gh pr create --title "…" --body-file <datei>` (kein `--draft`, außer Saos will es).
Link melden. **Nie mergen**, auch nicht auf Nachfrage im selben Zug. Mergen macht Saos.

Quellen: [pstack opening-a-pr](https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/opening-a-pr.md) ·
[Pocock pr](https://github.com/mattpocock/skills/blob/main/skills/engineering/pr/SKILL.md) (Vorher/Nachher-Belege)
