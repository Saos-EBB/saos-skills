# Wege nach Größe

Quelle: BMAD „Four development paths use the same delivery pattern“
(https://docs.bmad-method.org/start/how-bmad-works/). Trivial → Edit → Verifikation, eine Session →
Build → Ergebnis, Epic → Spec + Stories, Build pro Story. Hohes Risiko, unklare Anforderung oder
geteilte Verträge ziehen Arbeit in die Planung, auch wenn die Änderung klein aussieht.

## Schätzen
Kurz in den Code schauen (grep nach den Begriffen des Issues), dann:
- **Dateien**, die sich ändern müssen (Caller mitzählen)
- **Zeilen** grob, ohne Tests
- **Einheiten**: Lässt es sich in Teile schneiden, die einzeln lieferbar sind? Mehr als eine → Epic.
- **Risiko**: Auth, Daten/Migration, Geld, Security, öffentliche API, geteilter Vertrag → +1 Stufe
- **Klarheit**: Fehlen Akzeptanzkriterien oder widersprechen sich Kommentare → +1 Stufe

## trivial
Tippfehler, Config-Wert, eindeutiger Einzeiler. Edit → Rufe das Skill-Tool mit `verify` auf →
Rufe das Skill-Tool mit `pr` auf. Kein code-review nötig, außer verify findet etwas.

## eine Session
Plan in 3–7 Punkten als Kommentar im Chat (nicht im Issue). Dann `tdd` → `verify` → `commit` →
`pr` → `code-review` (max. 3 Runden) → babysit.

## Epic
`playbooks/voller-weg.md`.

## Beispiel-Zeile
`Weg: eine Session — 3 Dateien, ~120 Zeilen, kein Risiko-Bereich, Kriterien im Issue klar.`
