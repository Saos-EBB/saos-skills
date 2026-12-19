---
name: docmode
description: "Hält docs/overview.md als kurze, verlinkte Übersicht für Menschen aktuell, nach jeder Änderung, die für die Übersicht zählt. Wird mit /docmode an- und mit /docmode off ausgeschaltet, einmalig mit /docmode once."
disable-model-invocation: true
argument-hint: "[off|status|once]"
---
# docmode 🔵

Schalter, Dauer, Stapeln: `${CLAUDE_PLUGIN_ROOT}/skills/modes/references/modes-common.md`.
Ansage: `🔵 docmode an: docs/overview.md bleibt aktuell`. Beim Einschalten die Übersicht bauen
oder aktualisieren. `once` baut sie einmal, ohne den Mode anzuschalten.

Eine Datei, die ein Mensch in 5 Minuten liest und danach weiß, wo er nachschauen muss. Sie fasst
zusammen und verlinkt, sie ersetzt nichts.

**Wann nachziehen:** neues Modul, neuer Befehl, neue Besonderheit. Bugfix oder Refactor ohne
sichtbare Wirkung: nichts tun.

**Quellen:** nur `README*`, `docs/**`, Kommentare, Manifeste (Befehle). Jede Aussage muss dort
stehen. Unklar → weglassen oder `⚠ unklar:`.

**Form** (Vorlage: `references/overview-vorlage.md`): Einzeiler · Loslegen (3–5 Befehle) ·
Aufbau (Tabelle, je 1 Satz + Link) · ⚠ Besonderheiten · Wo steht was.

**Regeln**
- 1–2 Bildschirme. Wird es länger: zusammenfassen, nicht anhängen.
- **Besonderheiten** sind der wichtigste Teil: Fallen und Unerwartetes, nichts Selbstverständliches.
- Jeden Link prüfen (`ls`, `grep`). Kaputter Link = Fehler.
- Wird editiert, nicht angehängt. Detail-Doku nicht umschreiben.

Mit workmode: Update im selben Commit wie der Step.

Quellen: `_alt/docmode`
