# Gemeinsame Mode-Regeln

Gilt für workmode, designmode, docmode, budgetmode, batmanmode. Quelle: `_alt/workmode`, `_alt/designmode`, `_alt/docmode`.

## Schalter
| Sagt der User | Tu das | Melde |
|---|---|---|
| `/<mode>`, „<mode> an“ | `mkdir -p .claude && touch .claude/<mode>.state` | Regeln des Modes, einzeilig, mit Emoji |
| `/<mode> off`, „<mode> aus“ | `rm -f .claude/<mode>.state` | `⚪ <mode> aus.` |
| „läuft <mode>?“ | `ls .claude/<mode>.state` | was die Datei sagt, nicht das Gedächtnis |

- Pfad immer relativ zum **Repo-Root** (`git rev-parse --show-toplevel`).
- `.claude/*.state` gehört in `.gitignore`. Fehlt die Zeile: ergänzen und mit dem nächsten Commit mitnehmen.
- Ist die Datei schon da, aber der Mode in dieser Session noch nicht angesagt: Regeln ansagen und
  ab da befolgen. Der Badge zeigt nur die Datei, nicht ob der Skill geladen ist.

## Dauer
Ein Mode gilt für **jeden** weiteren Prompt der Session, bis er ausgeschaltet wird. Nicht nach dem
ersten Task still zurück in den Normalmodus.

## Stapeln
Modes stapeln sich, jeder hat seine eigene State-Datei. Wer welche Datei schreibt:
- workmode → `docs/build-log.md`, `docs/errors.md`, `docs/architecture.md`
- designmode → `docs/design.md`
- docmode → `docs/overview.md` (verlinkt die anderen, schreibt sie nicht ab)
- budgetmode → schreibt keine Doku
- batmanmode → `docs/batman/YYYY-MM-DD.md` (Morgenbericht); State-Datei mit Inhalt `bis=HH:MM prs=n/m`

## Badge
`statusline/modes-badge.sh` im Plugin zeigt aktive Modes farbig vor dem Modellnamen: workmode grün,
designmode lila, docmode blau, budgetmode gelb, batmanmode `🦇 BATMAN bis 07:00 · PRs 1/3` gelb auf schwarz. Rechts: Kontext-Tokens und Session-Summe Σ. Einrichtung: README des Plugins, Abschnitt „Manuelle Schritte“.
