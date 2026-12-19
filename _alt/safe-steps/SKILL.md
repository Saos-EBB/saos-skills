---
name: safe-steps
description: >
  Aktiviert schrittweise Commits nach jedem logischen Step bei großen oder kritischen Prompts.
  Verwende diesen Skill automatisch wenn: (1) ein Prompt mehr als ~3 Dateien anfasst, (2) ein
  Prompt Module umbaut, Interfaces ändert, Services löscht, Trigger/Migrations ändert, oder
  Breaking Changes enthält. Auch abrufbar via "/safe-steps". Ziel: jeder logische Schritt wird
  als eigener Commit gesichert damit der User den Verlauf nachvollziehen und bei Bedarf gezielt
  zurückrollen kann. Kein Push — nur lokale Commits.
---

# safe-steps

Sichert große oder kritische Prompts durch einen Commit nach jedem logischen Step.

## Wann aktivieren

**Automatisch** wenn einer dieser Punkte zutrifft:
- Prompt berührt ≥ 4 Dateien
- Prompt enthält Wörter wie: refactor, collapse, delete, extract, migrate, replace, move, umbau, löschen, zusammenführen
- Prompt ändert: Interfaces, Entities, DB-Migrations, Trigger, Module-Struktur, Enums
- Prompt löscht oder merged Module/Services

**Manuell** via `/safe-steps` — dann immer aktivieren, unabhängig von Größe.

---

## Vorgehen

### 0. Ankündigen

Bevor du anfängst, sage dem User:
```
safe-steps aktiv — ich commite nach jedem logischen Step.
Geplante Steps: [liste die Steps kurz auf]
```

### 1. Prompt in logische Steps zerlegen

Analysiere den Prompt und identifiziere die logischen Steps. Beispiele:

| Aufgabe | Logische Steps |
|---|---|
| Notification Facade | 1. Interface definieren → 2. Implementierung → 3. Caller updaten |
| Modul collapse | 1. Ziel-Service erweitern → 2. Logik verschieben → 3. Shell löschen → 4. Injections updaten |
| Entity + Service + Controller | 1. Entity → 2. Service → 3. Controller → 4. Module registrieren |
| Migration | 1. Migration schreiben → 2. Entity updaten → 3. Service anpassen |

Faustregel: ein Step = eine in sich abgeschlossene, testbare Einheit. Nicht zu granular (keine Commits pro Funktion), nicht zu grob (kein Commit für 8 Dateien).

### 2. Step ausführen

Führe genau einen logischen Step aus. Nicht weitermachen bis der Commit gemacht ist.

### 3. Nach jedem Step committen

```bash
git add -A
git commit -m "<type>(<scope>): <was wurde in diesem Step gemacht>"
```

**Commit-Message Format:**
```
<type>(<scope>): <präzise Beschreibung des Steps>
```

Types: `feat`, `refactor`, `fix`, `chore`, `delete`
Scope: Modulname oder Dateibereich, z.B. `notifications`, `payments`, `profile`, `auth`

**Beispiele:**
```
refactor(notifications): define domain method interface
refactor(notifications): implement domain methods in NotificationsService  
refactor(notifications): update PaymentService to use domain methods
refactor(notifications): update ChatService and AdminService callers
delete(payments): remove BadgeService shell module
feat(payments): add RefundResolutionService with single resolve() method
```

### 4. Status melden

Nach jedem Commit kurz melden:
```
✅ Step N/X committed: "<commit message>"
→ weiter mit Step N+1: <was kommt als nächstes>
```

### 5. Abschluss

Nach dem letzten Step:
```
✅ Fertig — X Commits erstellt:
  1. <message>
  2. <message>
  ...
Kein Push — du pushst wenn du bereit bist.
```

---

## Wichtige Regeln

- **Kein `git push`** — niemals, auch nicht wenn der User es nicht explizit verbietet
- **Kein leerer Commit** — vor jedem `git add -A` prüfen ob es tatsächlich Änderungen gibt: `git status`
- **Nicht vorausgreifen** — Step N+1 erst anfangen wenn Step N committed ist
- **Bei Fehler:** sofort stoppen, dem User den Fehler zeigen, nicht weitermachen und nicht auto-fixen ohne Rückfrage
- **Wenn git dirty beim Start:** erst melden `⚠️ Es gibt uncommitted Änderungen vor dem Start — soll ich die zuerst committen oder ignorieren?` — auf Antwort warten

---

## Beispiel-Ablauf

```
safe-steps aktiv — ich commite nach jedem logischen Step.
Geplante Steps:
  1. NotificationsService: domain methods definieren
  2. NotificationsService: Implementierung + type mapping
  3. PaymentService: auf domain methods umstellen
  4. ChatService + AdminService: auf domain methods umstellen

--- Step 1 ---
[Code-Änderungen...]
✅ Step 1/4 committed: "refactor(notifications): define domain method interface"
→ weiter mit Step 2: Implementierung in NotificationsService

--- Step 2 ---
[Code-Änderungen...]
✅ Step 2/4 committed: "refactor(notifications): implement domain methods with type mapping"
→ weiter mit Step 3: PaymentService umstellen

[...]

✅ Fertig — 4 Commits erstellt:
  1. refactor(notifications): define domain method interface
  2. refactor(notifications): implement domain methods with type mapping
  3. refactor(notifications): update PaymentService to use domain methods
  4. refactor(notifications): update ChatService and AdminService callers
Kein Push — du pushst wenn du bereit bist.
```
