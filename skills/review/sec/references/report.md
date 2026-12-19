# sec Report und Übersicht

Quelle: `_alt/sec`.

## Report-Datei `YYYY-MM-DD/<repo>.md`
```md
# <repo> – YYYY-MM-DD – <modus>
Zeitraum: … | Annahmen: …
PR: <link oder –>
nicht geprüft: … | blockiert: … | verweigert: …

| stufe | id (CVE/GHSA) | komponente@ist | fix in | betrifft uns? (beleg) | aktion | quelle |

## Code-Funde (scan)
| schwere | status (bestätigt/verdacht) | datei:zeile | problem | angriffsweg | fix |

## Weiterhin offen (bekannt)
id – stufe – seit
```


## Übersicht (docmode)
Beim Schreiben nach `update.logs` `${CLAUDE_PLUGIN_ROOT}/skills/modes/docmode/SKILL.md` lesen und dessen Regeln für `update.logs/docs/overview.md` anwenden: kurz, menschlich lesbar, verlinkt auf die Tagesordner, Besonderheiten (neue 🔴/🟠) hervorgehoben.
Ist `docmode` nicht verfügbar: neuester Tag oben, pro Repo eine Zeile `repo – 🔴 n · 🟠 n · 🟡 n – Link`, Einträge älter als 30 Tage raus.

