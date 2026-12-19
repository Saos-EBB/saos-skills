# Glossar

Saos' Kurzwörter → was gemeint ist. Neue Zeilen alphabetisch. Quelle steht in Klammern.

| mein Wort | gemeint | Beispiel |
|---|---|---|
| an / aus / status (bei Modes) | Mode-Schalter über `.claude/<mode>.state` (`_alt/workmode`) | „docmode an“ → Datei anlegen, Badge blau |
| check ob neu | Infos älter als 4 Monate online prüfen (Primärquelle), Stand-Datum jeder Angabe nennen (Saos, 19.12.) | „Node-Version, check ob neu“ → „<Version>, Stand <Datum>, Quelle <Link>“ |
| das weg / gg / das backup | **mehrdeutig → nachfragen**, konkretes Ziel mit Pfad nennen, auf klares Ja warten (`~/.claude/CLAUDE.md`) | „das weg“ → „Meinst du `~/Backups/projekt-a`? Ja/Nein“ |
| Doku mit | `docs/` im selben Commit nachziehen (`_alt/workmode` Regel 3) | „bau X, Doku mit“ |
| fass die Doku zusammen | `docs/overview.md` aktualisieren, Skill `docmode` (`_alt/docmode`) | — |
| grill / grill mich | Skill `grill`: eine Frage nach der anderen, mit Empfehlung (`_alt/grill`) | „grill das Konzept“ |
| gute Nacht / batman | Mode `batmanmode` starten: Kontext-Zeile „Vorher tippen: `/saos-skills:batmanmode`“, Grenzen (Ende, max. PRs, Repos) als Annahmen vorschlagen (Saos, 19.12.) | „gute Nacht, übernimm skills“ |
| jz | jetzt (Saos, 19.12.) | „jz testen“ |
| kein Push | nicht pushen; nur Feature-Branch, wenn ausdrücklich erlaubt, nie main (Hook `git-guard`) | „fix das, kein Push“ |
| lazy / simpel / yagni | Prinzip `yagni-leiter`: kleinste vollständige Änderung (`_alt/workmode`) | „mach's lazy“ |
| mach was draus / sortier das (Notizen) | Skill `notesort`: Kategorie + Aufwand S/M/L/XL (`_alt/notesort`) | Notizblock + „sortier das“ |
| mit Beleg | Prinzip `beleg`: Datei:Zeile, Tool-Output oder Link zu jeder Aussage (`_alt/sec`) | „check die Deps mit Beleg“ |
| ne / nö (am Satzanfang) | nein, anders: den vorigen Vorschlag verwerfen und den genannten Weg nehmen, nicht nachverhandeln (Saos, 19.12.) | „nö, mach das mit sed“ |
| nen | einen (Saos, 19.12.) | „mach nen PR“ |
| OOP | nur objektorientierte Sprachen (z. B. Java, C#, TypeScript), **keine Go-Lösungen** (Saos, 19.12.) | „bau das OOP“ |
| PR | Feature-Branch pushen + PR öffnen, **nie mergen** (`_alt/sec`, `_alt/update-tec`) | „mach'n PR draus“ |
| sauber / nachvollziehbar | Skill `workmode` an (`_alt/workmode`) | „bau das sauber“ |
| scan / news / daily | Modi von `sec` (`_alt/sec`) | „sec daily“ |
| Step | ein logischer, testbarer Schritt = ein Commit, Doku im selben Commit (`_alt/safe-steps`, `_alt/workmode`) | „in Steps“ |
| welche Reihenfolge (Review) | Skill `reviewsort`: nach Aufwand und Abhängigkeit sortieren (`_alt/reviewsort`) | Review-Doku + „was zuerst?“ |
