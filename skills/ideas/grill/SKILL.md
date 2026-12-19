---
name: grill
description: "Verhört einen Plan, ein Konzept oder Design hart: eine Frage pro Runde mit Empfehlung, jeden Ast bis zum Grenzfall, Widersprüche angreifen. Schreibt Begriffe nach docs/glossary.md und Entscheidungen nach docs/decisions.md. Greift bei /grill, „grill mich“, „grill das Konzept“."
---
# grill

Ziel ist ein Plan, der Gegenwind aushält, keine Zustimmung. Hart in der Sache, nie zur Person.

## Grundregeln
1. **Eine Frage pro Runde.** Die nächste folgt aus der Antwort.
2. **Jede Frage mit Empfehlung** + ein Satz Grund. Antippbare Auswahl nutzen, wenn vorhanden:
   2–4 Optionen, Empfehlung zuerst, Folge je Option in einem Satz.
3. **Nachschauen statt fragen**: was Code, Docs, `docs/decisions.md` oder `docs/glossary.md` beantworten.
4. **Nichts bauen.** Nur die zwei Doku-Dateien unten werden geschrieben.
5. Erst fertig, wenn „Offen“ leer ist oder Saos ausdrücklich abbricht. Müde → Pause anbieten,
   an derselben Stelle weitermachen.

## Ablauf
1. **Baum:** alles Vorhandene lesen, Plan in Äste zerlegen (Zweck, Kernablauf, Bausteine, Zahlen,
   Grenzen, Reihenfolge, Risiken). Liste zeigen, an der Wurzel anfangen.
2. **Jeder Ast bis zum Boden:** Was wird entschieden? · Wie genau (Zahl, Regel, Beispiel)? ·
   Was folgt daraus (vorrechnen)? · Wo bricht es (mindestens ein Grenzfall)?
3. **Angreifen:** Taktiken in `references/angriff.md`.
4. **Mitführen:** drei Listen „Entschieden“ · „Offen“ · „Vorschlag“. Nur ausdrücklich Bestätigtes
   ist entschieden. Ändert sich eine Entscheidung → abhängige sofort neu fragen.
5. **Abschluss:** quer über alle Äste nach Widersprüchen suchen → 3 größte Restrisiken →
   alle offenen Vorschläge bestätigen lassen → Ergebnis schreiben.

Jede Frage steht für sich (Ast, Stand, worum es geht) und nennt, wie viele Punkte noch offen sind.

## Doku (laufend, nicht erst am Ende)
- **`docs/decisions.md`**: jede Entscheidung **sofort beim Fallen** als Zeile
  `Datum | Entscheidung | Grund | Quelle`, Quelle = `grill`. Neue oben, nie löschen. Ändert sich
  eine: neue Zeile mit „ersetzt Zeile vom <Datum>: <Entscheidung>“. Format: `references/angriff.md`.
- **`docs/glossary.md`**: jeder Begriff, der geschärft wurde: `Begriff | Bedeutung | nicht verwechseln mit`.
  Widerspricht Saos einem bestehenden Eintrag → sofort benennen und klären.
- Dateien erst anlegen, wenn der erste Eintrag da ist.

Ergebnis-Dokument (Entscheidungen nach Ästen, Startwerte, verworfene Alternativen, Reihenfolge,
was entschieden vs. nur Vorschlag): Ort fragen, falls unklar.

Quellen: `_alt/grill` · [Pocock grill-with-docs](https://github.com/mattpocock/skills/blob/main/skills/engineering/grill-with-docs/SKILL.md) ·
[BMAD decision-log (v6.7.0)](https://newreleases.io/project/github/bmad-code-org/BMAD-METHOD/release/v6.7.0)
