# docs/ im workmode

Quelle: `_alt/workmode` Regel 3.

## build-log.md (jeder Step, neu oben)
```markdown
## 2026-07-17 — feat(mail): PDF-Anhang an jedem Entwurf
**Was:** MailComposer ersetzt den handgebauten MIME-Builder, der kann nur single-part.
**Nicht gebaut:** kein Multi-Slot-Upload, kein Mimetype-Check.
```
Keine Dateiliste, die steht im Diff. Der Log trägt **warum** und **was nicht**.

## errors.md (nur Fehler mit mehr als einem Versuch)
```markdown
## 2026-07-17 — Ollama-Lauf bricht bei langen Inseraten ab
**Symptom:** Generierung hängt, keine Fehlermeldung.
**Ursache:** HTML-Reste im `description`-Feld sprengen das Context-Limit.
**Fix:** `stripHtml()` im Scraper vor dem Speichern.
```
Ursache unklar → „Ursache unklar, Workaround: X“. Nie eine erfinden.

## architecture.md (aktueller Stand, wird editiert)
```markdown
# Architektur
## Überblick       — 3–5 Sätze
## Module          — wer macht was, wer ruft wen
## Datenfluss      — nur wenn nicht offensichtlich
## Entscheidungen  — Datum, Entscheidung, Grund. Neue oben.
```
Anfassen nur bei neuem Modul, geändertem Vertrag, neuer Abhängigkeitsrichtung oder neuem Datenmodell.
Ein Bugfix ändert die Architektur nicht.
