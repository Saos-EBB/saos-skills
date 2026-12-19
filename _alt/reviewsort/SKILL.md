---
name: reviewsort
description: >
  Sortiert Architecture Review Kandidaten (Backend oder Frontend) nach Aufwand (Lines of Code)
  und logischer Implementierungsreihenfolge für ein Web-Projekt (NestJS + Next.js).
  Verwende diesen Skill immer wenn der User ein Architecture Review Dokument teilt und eine
  priorisierte Umsetzungsreihenfolge will — auch wenn er nur "/reviewsort", "sortier das",
  "welche Reihenfolge", "was zuerst" oder "priorisier die Kandidaten" schreibt.
---

# reviewsort

Sortiert Architecture Review Kandidaten für ein Web-Projekt nach Aufwand und logischer Reihenfolge.

## Stack-Kontext

- **Backend:** NestJS · TypeScript · TypeORM · PostgreSQL 16 + PostGIS · EventEmitter2
- **Frontend:** Next.js 16.2.4 · Tailwind v4 · Zustand · React Hooks
- **Pattern:** Module-based, DB-level constraints, DSGVO-first

---

## Vorgehen

### 1. Kandidaten extrahieren

Lies das Review-Dokument und extrahiere pro Kandidat:
- Name / Kurzbeschreibung
- Betroffene Dateien (Files-Liste)
- Genannte LOC-Schätzung (z. B. "~30 lines") — falls keine angegeben, schätze anhand der Dateien und Komplexität
- Stärke des Signals: `Strong` / `Worth exploring` / `Speculative`
- Abhängigkeiten zu anderen Kandidaten (explizit oder implizit)

### 2. Sortierkriterien anwenden

Sortiere nach dieser Priorität:

**Primär — Aufwand (LOC aufsteigend):**
- Klein: < 30 LOC
- Mittel: 30–80 LOC
- Groß: > 80 LOC

**Sekundär — Logische Reihenfolge:**
Wenn ein Kandidat die Grundlage für einen anderen legt (z. B. ein Store-Selector der dann in 3 Komponenten genutzt wird), kommt er zuerst — auch wenn er etwas mehr LOC hat.

Konkrete Projekt-Regeln:
- Auth / Store-Selectors vor Komponenten, die den Store nutzen
- Pure Functions / Utilities vor Callers
- Notification-Facade vor allen Services die Notifications auslösen
- i18n-Schema-Types vor Locale-Dateien
- State Machine vor Service-Methoden die Status schreiben
- EventBus-Typisierung zuletzt (spekulativ, hoher Boilerplate-Aufwand)

**Tertiär — Signal-Stärke:**
Bei gleichem Aufwand: `Strong` vor `Worth exploring` vor `Speculative`

### 3. Output-Format

Gib eine nummerierte Liste aus. Pro Eintrag:

```
N. [Kandidatenname] — ~XX LOC · [Strong / Worth exploring / Speculative]
   Warum jetzt: <1 Satz warum diese Reihenfolge>
   Dateien: <betroffene Files kommasepariert>
```

Danach eine kurze **Gesamtbegründung** (2–3 Sätze) warum die Reihenfolge so ist.

---

## Beispiel-Output

```
1. Auth Selectors (selectUserRole / selectUserId) — ~20 LOC · Strong
   Warum jetzt: Andere Kandidaten (Notification, Pages) nutzen User-Identität — Basis zuerst.
   Dateien: lib/store/authStore.ts

2. mergeNotification() pure function — ~30 LOC · Strong
   Warum jetzt: Kleinste Änderung mit sofort testbarer Oberfläche; kein Umbau nötig.
   Dateien: lib/store/notificationStore.ts, hooks/useSocketBus.ts

3. normalise() + FormData in lib/api.ts — ~20 LOC · Strong
   Warum jetzt: Eliminiert Duplikation in 3 Pages gleichzeitig mit einer Änderung.
   Dateien: lib/api.ts, app/(app)/chat/page.tsx, app/(app)/dashboard/page.tsx, app/(app)/profile/page.tsx

4. i18n Translations-Typ (satisfies) — ~15 LOC + 8 Dateien · Worth exploring
   Warum jetzt: Schema-Enforcement muss vor neuen Strings rein — sonst wächst das Problem.
   Dateien: lib/i18n/types.ts, lib/i18n/de.ts, ...alle Locale-Dateien

5. accessibilityStore fontSizeClass getter — ~10 LOC · Worth exploring
   Warum jetzt: Isoliert, kein Risiko, schnell erledigt.
   Dateien: lib/store/accessibilityStore.ts, hooks/useBootstrap.ts, app/(app)/layout.tsx

6. letterPhysics runLogoBreak() — ~15 LOC · Speculative
   Warum jetzt: Nur sinnvoll wenn ein zweiter Caller entsteht — niedrige Priorität.
   Dateien: lib/physics/letterPhysics.ts, components/nav/HiddenShortcut.tsx
```

---

## Hinweise

- Falls ein Kandidat explizit als `Speculative` markiert ist und < 2 direkte Vorteile hat → ans Ende, unabhängig von LOC
- Falls LOC nicht angegeben: schätze konservativ anhand Anzahl betroffener Dateien × durchschnittliche Änderungsgröße
- Falls Backend + Frontend Reviews gleichzeitig vorliegen: trenne die Listen, sortiere jede separat, kein Mischen
- Keine langen Erklärungen — die Liste soll direkt als Arbeitsplan nutzbar sein
