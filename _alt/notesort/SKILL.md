---
name: notesort
description: >
  Sortiert rohe, unstrukturierte Notizen nach Kategorie und Aufwand (S/M/L/XL).
  Verwende diesen Skill immer wenn der User "/notesort" eingibt oder einen Block
  roher Notizen teilt und sagt "sortier das", "kategorisier das", "was hab ich notiert",
  "mach was draus" oder ähnliches. Der User gibt den Notiz-Block als Text im Chat.
  Output ist eine strukturierte Liste zum Besprechen — keine Datei.
---

# notesort

Bringt Chaos-Notizen in eine strukturierte, priorisierbare Form.

## Input-Format

Der User gibt rohe Notizen — eine Zeile pro Notiz, beliebiges Format:
- Tippfehler, Großschreibung, Ausrufezeichen, Emojis — alles normal
- `×` am Ende = bereits erledigt oder durchgestrichen → **ignorieren, nicht ausgeben**
- `#` = unsicher / Frage → als solches markieren
- `!!` oder `!!!` = hohe Priorität für den User → berücksichtigen bei Aufwand-Einschätzung
- Manche Zeilen sind keine Tasks sondern Gedanken, Witze, Referenzen (z.B. "DAVID GOGGINS", "POKEMON BATTLE") → als `💡 Idee / Spaß` kategorisieren oder weglassen wenn klar kein Handlungsbedarf

---

## Kategorien

Leite Kategorien selbst aus dem Inhalt ab. Typische Kategorien für ein Web-Projekt:

| Kategorie | Wann |
|---|---|
| 🔒 Auth & Sicherheit | Login, 2FA, Passwort, Sessions, Tokens |
| 🛡️ Moderation & Safety | Reports, Bans, Tickets, Meldungen, Filter |
| 💬 Chat & Messaging | Nachrichten, Medien im Chat, Emotes |
| 👤 Profil & User | Profilansicht, Settings, Rollen, Sichtbarkeit |
| 🎨 UI & Design | Layout, Farben, Responsive, Landing Page |
| ⚙️ Admin & Tools | Admin-Features, Owner-Rechte, Notifications für Admins |
| 💰 Payment & Business | Subscription, Google Pay, Premium, B2B |
| 🎮 Extras | Gamification, Coins, Easter Eggs |
| ♿ Accessibility | Leichte Sprache, Toggle, Screenreader |
| 🚀 Performance & Infra | Rate Limiting, Tabs begrenzen, Multi-Browser |
| 💡 Idee / Spaß | Wilde Ideen, Referenzen, noch unklar ob Feature |

Wenn eine Notiz nicht eindeutig zuzuordnen ist → frag den User kurz nach, gruppiere nicht falsch.

---

## Aufwand-Schätzung

| Größe | Bedeutung |
|---|---|
| S | Kleine Änderung, 1 Datei, < 1h |
| M | Mehrere Dateien, klarer Scope, halber Tag |
| L | Modul-Arbeit, Backend + Frontend, > 1 Tag |
| XL | Neues Feature, Architektur-Entscheidung, mehrere Tage |

Bei `!!` oder `!!!` in der Notiz: Priorität in der Ausgabe mit ⚡ markieren.
Bei `#`: mit ❓ markieren und ans Ende der Kategorie stellen.

---

## Output-Format

Pro Kategorie ein Block:

```
### 🔒 Auth & Sicherheit
- ⚡ 2-Faktor Authentifizierung — XL
- PW Reset Dev-Endpoint (testen ohne kompletten Flow) — S
- Problem: 1 User in 2 verschiedenen Browsern eingeloggt — M

### 💬 Chat & Messaging
- Jede Nachricht einzeln meldbar (inkl. Bilder) — M
- Emotes — S
- Medien in Tickets (als Zeile mit Text) — S
```

Nach allen Kategorien eine kurze **Zusammenfassung**:
```
---
Gesamt: X Items · S: X · M: X · L: X · XL: X
Hohe Priorität: X Items
Unklar / Rückfrage nötig: [liste diese explizit auf]
```

---

## Regeln

- Durchgestrichene Items (`×`) **komplett ignorieren** — nicht ausgeben, nicht kommentieren
- Keine Wertung ob eine Idee gut oder schlecht ist
- Tippfehler in der Notiz stillschweigend korrigieren im Output
- Wenn eine Zeile eindeutig ein Witz/Meme ist ohne Handlungsbedarf → weglassen oder kurz in `💡 Idee / Spaß` einsortieren
- Maximal **eine** Rückfrage am Ende wenn wirklich unklar — nicht für jede Notiz einzeln fragen
- Kein langer Fließtext — die Liste soll direkt als Arbeitsplan nutzbar sein
