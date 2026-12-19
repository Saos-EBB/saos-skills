---
name: "docmode"
description: "Mode-Skill: hält eine kompakte, menschliche Übersicht docs/overview.md aktuell — kurz, verlinkt auf Details, Besonderheiten hervorgehoben. Trigger: /docmode, docmode an/aus/status, \"fass die Doku zusammen\"."
---

# docmode

READMEs und Code-Doku sind vollständig, aber niemand liest sie in einem Rutsch.
docmode baut **eine** Datei, die ein Mensch in 5 Minuten liest und dann weiß wo er nachschauen muss: `docs/overview.md`.

Die Übersicht ersetzt nichts. Sie **fasst zusammen und verlinkt**.

## Schalter

| Sagt der User | Tu das | Melde |
|---|---|---|
| `/docmode`, "docmode an" | `mkdir -p .claude && touch .claude/docmode.state`, dann Übersicht bauen/aktualisieren | `📘 docmode an: docs/overview.md bleibt aktuell` |
| `/docmode off`, "docmode aus" | `rm -f .claude/docmode.state` | `⚪ docmode aus.` |
| "läuft docmode?" | `ls .claude/docmode.state` | was die Datei sagt |
| "fass die Doku zusammen" (Mode aus) | Übersicht einmalig bauen, Mode nicht anschalten | Link zur Datei |

An = nach jeder Änderung, die etwas Übersichts-relevantes ändert (neues Modul, neuer Befehl, neue Besonderheit), `docs/overview.md` nachziehen. Bugfixes und Refactors ohne sichtbare Auswirkung: nichts tun.

## Zusammen mit anderen Modes

- **+ workmode:** Übersicht-Update geht in denselben Commit wie der Step. `build-log`, `errors`, `architecture` bleiben die Details — overview verlinkt dorthin.
- **+ designmode:** verlinkt `docs/design.md`, schreibt Design nicht ab.

---

## Quellen

Lesen, nicht erfinden: `README*`, `docs/**`, Code-Kommentare/Docstrings, `package.json`/Build-Files für Befehle.
Jede Aussage in der Übersicht muss in einer dieser Quellen stehen. Unklar → weglassen oder als `⚠ unklar:` markieren.

## Form von `docs/overview.md`

```markdown
# <Projekt> — Übersicht
> 1–2 Sätze: was ist das, für wen.

## Loslegen
3–5 Befehle, die man wirklich braucht. Mehr → [README](../README.md#setup)

## Aufbau
| Teil | Was es macht | Details |
|---|---|---|
| `src/auth/` | Login, Sessions | [auth/README](../src/auth/README.md) |

## ⚠ Besonderheiten
Dinge, über die man sonst stolpert. Je 1 Zeile + Link.
- Seed-Script löscht die DB vorher → [seed.ts](../scripts/seed.ts#L12)

## Wo steht was
- Entscheidungen → [architecture.md](architecture.md#entscheidungen)
- Bekannte Fehler → [errors.md](errors.md)
```

## Regeln

- **Länge:** passt auf ~1–2 Bildschirmseiten. Wird es länger → zusammenfassen, nicht anhängen.
- **Pro Teil max. 1 Satz** + Link. Details gehören in die verlinkte Datei.
- **Besonderheiten** sind der wichtigste Abschnitt: Fallen, ungewöhnliche Entscheidungen, Dinge die anders sind als man erwartet. Nicht: Selbstverständliches.
- **Links prüfen:** jede verlinkte Datei/Anker muss existieren (`ls`, `grep`). Kaputter Link = Fehler, nicht hinschreiben.
- **Editiert, nicht angehängt** — aktueller Stand, kein Verlauf. Verlauf steht in git/build-log.
- Veraltetes beim Vorbeikommen korrigieren — eine falsche Übersicht ist schlimmer als keine.
- Detail-Doku **nicht** umschreiben oder kürzen. docmode fasst nur die Übersicht an.