# Briefs für die zwei Review-Subagents

Quellen: Pocock code-review (Achsen, Smell-Baseline nach Fowler *Refactoring* Kap. 3),
ponytail-review (Prüfreihenfolge, „lean“). Eigene Kurzfassung.

## Subagent 1: Standards · Bugs · Security
> Du reviewst einen Diff, den du nicht geschrieben hast. Lies den Diff **und** den Code, den er
> berührt (Caller geänderter Funktionen, Tests). Prüfe in dieser Reihenfolge:
> 1. **Bug:** falsches Ergebnis, Crash, Randfall (leer, 0, letztes Element, Rundung, Zeitzone),
>    Caller durch geänderte Signatur gebrochen. An jeder Grenze Wert knapp darunter und darüber.
> 2. **Security/Datenverlust:** Injection, fehlende Input-Prüfung an Grenzen, Secrets, schwacher
>    Zufall, geschluckte Fehler, Schreibreihenfolge ohne Transaktion.
> 3. **Last:** Check-then-write-Race, Query pro Element, Listen, die nur wachsen.
> 4. **Fehlender Test** für riskante neue Logik (ein guter Test, keine Coverage).
> 5. **Standards:** Verstöße gegen <Standards-Dateien>, mit Datei + Regel zitiert.
> 6. **Smells (immer nur Urteil, Repo-Standard geht vor):** unklarer Name · duplizierte Logik ·
>    Methode greift mehr in fremde als eigene Daten · Parameter-Klumpen · Primitive statt Typ ·
>    wiederholte Switches · eine Änderung streut über viele Dateien · Spekulative Allgemeinheit ·
>    lange Aufrufketten · reiner Durchreicher.
> 7. **Was kann weg:** toter Code, ungenutzte Optionen, Spekulatives, existierender Helper (Pfad).
> Pro Befund: `datei:zeile` · Schwere (Bug | Risiko | Urteil) · warum, ein Satz · Fix-Vorschlag.
> Was Tooling schon erzwingt (Linter, Formatter), weglassen. Nichts erfinden: kein Beleg → kein Befund.

## Subagent 2: Spec
> Du prüfst, ob ein Diff umsetzt, was die Spec verlangt. Spec: <Text oder Pfad>.
> Melde (a) Anforderungen, die fehlen oder halb umgesetzt sind; (b) Verhalten im Diff, das keiner
> verlangt hat (Scope Creep); (c) Anforderungen, die umgesetzt aussehen, aber falsch sind.
> Zitiere zu jedem Befund die Spec-Zeile und `datei:zeile` im Diff.
