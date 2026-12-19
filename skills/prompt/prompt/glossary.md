# Glossar

Saos' Kurzwörter → was gemeint ist. Neue Zeilen alphabetisch. Quelle steht in Klammern.

| mein Wort | gemeint | Beispiel |
|---|---|---|
| an / aus / status (bei Modes) | Mode-Schalter über `.claude/<mode>.state` (`_alt/workmode`) | „docmode an“ → Datei anlegen, Badge blau |
| das weg / gg / das backup | **mehrdeutig → nachfragen**, konkretes Ziel mit Pfad nennen, auf klares Ja warten (`~/.claude/CLAUDE.md`) | „das weg“ → „Meinst du `~/Backups/projekt-a`? Ja/Nein“ |
| Doku mit | `docs/` im selben Commit nachziehen (`_alt/workmode` Regel 3) | „bau X, Doku mit“ |
| fass die Doku zusammen | `docs/overview.md` aktualisieren, Skill `docmode` (`_alt/docmode`) | — |
| grill / grill mich | Skill `grill`: eine Frage nach der anderen, mit Empfehlung (`_alt/grill`) | „grill das Konzept“ |
| kein Push | nicht pushen; nur Feature-Branch, wenn ausdrücklich erlaubt, nie main (Hook `git-guard`) | „fix das, kein Push“ |
| lazy / simpel / yagni | Prinzip `yagni-leiter`: kleinste vollständige Änderung (`_alt/workmode`) | „mach's lazy“ |
| mach was draus / sortier das (Notizen) | Skill `notesort`: Kategorie + Aufwand S/M/L/XL (`_alt/notesort`) | Notizblock + „sortier das“ |
| mit Beleg | Prinzip `beleg`: Datei:Zeile, Tool-Output oder Link zu jeder Aussage (`_alt/sec`) | „check die Deps mit Beleg“ |
| PR | Feature-Branch pushen + PR öffnen, **nie mergen** (`_alt/sec`, `_alt/update-tec`) | „mach'n PR draus“ |
| sauber / nachvollziehbar | Skill `workmode` an (`_alt/workmode`) | „bau das sauber“ |
| scan / news / daily | Modi von `sec` (`_alt/sec`) | „sec daily“ |
| Step | ein logischer, testbarer Schritt = ein Commit, Doku im selben Commit (`_alt/safe-steps`, `_alt/workmode`) | „in Steps“ |
| welche Reihenfolge (Review) | Skill `reviewsort`: nach Aufwand und Abhängigkeit sortieren (`_alt/reviewsort`) | Review-Doku + „was zuerst?“ |
