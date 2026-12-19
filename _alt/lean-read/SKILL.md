---
name: lean-read
description: >
  Minimiert Token-Verbrauch beim Lesen und Wiederlesen von Dateien. Wird automatisch
  angewendet sobald Claude Code eine Datei liest, einen Abschnitt sucht, oder eine
  bereits gelesene Datei erneut öffnet. Niemals eine ganze Datei lesen wenn nur ein
  Teil benötigt wird. Niemals eine Datei re-lesen die bereits im Kontext ist.
---

# lean-read

Reduziert Token-Verbrauch durch diszipliniertes Datei-Lesen.

## Grundregeln — immer aktiv

### 1. Nie die ganze Datei lesen wenn ein Teil reicht

Vor jedem Read: Was genau brauche ich?

- Einen Funktionsnamen → `grep` zuerst, dann gezielter Read mit offset/limit
- Einen Abschnitt → Zeilennummer schätzen via `wc -l` + `grep -n`, dann offset/limit
- Einen Typ oder Interface → `grep -n "interface\|type\|enum"` zuerst

```bash
# Statt: read ganze Datei
# So:
grep -n "createNotification\|notifyBan" src/modules/core/notifications/notifications.service.ts
# → gibt Zeilennummer zurück → dann nur die relevanten Zeilen lesen
```

### 2. offset und limit immer nutzen

Wenn ein Read-Tool offset/limit unterstützt — immer angeben:

```
# Nur Zeilen 45-90 lesen statt 400 Zeilen gesamt
read_file(path, offset=45, limit=45)
```

Faustregel für limit:
- Einzelne Funktion: 20-40 Zeilen
- Klasse/Service: 60-100 Zeilen
- Modul-Übersicht: max 50 Zeilen (nur Imports + Exports)

### 3. Nie re-lesen was bereits im Kontext ist

Vor jedem Read prüfen: Ist der Inhalt dieser Datei bereits in diesem Kontext sichtbar?
- Ja → direkt verwenden, kein erneuter Read
- Nur ein kleiner neuer Teil nötig → gezielter Read nur des neuen Abschnitts, nicht die ganze Datei nochmal

### 4. grep vor read

Wenn der genaue Ort unbekannt ist:

```bash
# Zeilennummer finden
grep -n "funcName\|ClassName" path/to/file.ts

# Dann nur dort lesen
read_file(path, offset=<gefundene Zeile - 2>, limit=30)
```

### 5. Struktur-Übersicht ohne vollen Read

Für "was ist in dieser Datei":
```bash
# Exports/Klassen/Funktionen ohne vollen Read
grep -n "export\|class\|function\|const.*=.*(" src/file.ts | head -30
```

---

## Wann welche Strategie

| Ziel | Strategie |
|---|---|
| Funktion finden | grep -n → offset/limit Read |
| Interface/Typ prüfen | grep -n "interface\|type" → gezielter Read |
| Service-Struktur verstehen | grep exports → max 50 Zeilen |
| Bereits gelesene Datei updaten | Kontext nutzen, kein Re-Read |
| Fehler in bekannter Zeile fixen | Direkt offset auf Fehlzeile |
| Modul komplett unbekannt | Erst grep, dann max 100 Zeilen |

---

## Was nie passieren darf

- Ganze Datei lesen nur um eine Funktion zu finden
- Dieselbe Datei zweimal vollständig lesen in derselben Session
- `read_file` ohne offset/limit auf Dateien > 100 Zeilen
- Re-Read nach einem Edit um "zu prüfen ob es geklappt hat" — stattdessen: nur die editierten Zeilen lesen

---

## Nach einem Edit

Statt die ganze Datei re-lesen:
```bash
# Nur die editierten Zeilen bestätigen
read_file(path, offset=<edit_start - 2>, limit=<edit_lines + 4>)
```
