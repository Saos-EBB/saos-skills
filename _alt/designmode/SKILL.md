---
name: "designmode"
description: "Mode-Skill: Design-Entscheidungen erst fragen, dann Mockup, dann besprechen, dann bauen; achtet auf Lesbarkeit, Schriftgröße, Kontrast. Trigger: /designmode, designmode an/aus/status."
---

# designmode

An = jede UI-/Design-Aufgabe läuft durch vier Phasen. **Kein Produktivcode vor Phase 4.**

1. **Fragen** → 2. **Mockup** → 3. **Besprechen** → 4. **Bauen**

## Schalter

| Sagt der User | Tu das | Melde |
|---|---|---|
| `/designmode`, "designmode an" | `mkdir -p .claude && touch .claude/designmode.state` | `🎨 designmode an: fragen → mockup → besprechen → bauen` |
| `/designmode off`, "designmode aus" | `rm -f .claude/designmode.state` | `⚪ designmode aus.` |
| "läuft designmode?" | `ls .claude/designmode.state` | was die Datei sagt |

Gilt für jeden weiteren Prompt der Session, bis ausgeschaltet. `.claude/*.state` gehört in `.gitignore`.

## Zusammen mit anderen Modes

Modes stapeln sich, jeder hat seine eigene State-Datei.
- **+ workmode:** Phase 4 läuft nach workmode-Regeln (Gate, Steps, Commits). Mockups werden nicht committet.
- **+ docmode:** Design-Entscheidungen landen in `docs/design.md`, docmode verlinkt sie nur.

---

## Phase 1 — Fragen

Vorher **immer** fragen. Max. 4 Fragen, nur was nicht schon im Prompt, Repo oder `docs/design.md` steht:

- Wer nutzt das, auf welchem Gerät (Handy / Desktop / beides)?
- Was ist die **eine** Hauptaktion auf dem Screen?
- Bestehendes Design-System / Tokens / Vorbild?
- Stimmung in 2–3 Worten (z. B. ruhig, verspielt, technisch)

Keine Antwort = nicht raten. Warten.

## Phase 2 — Mockup

- Eine statische HTML-Datei: `mockups/<name>.html`. Inline CSS, kein Framework, keine Logik.
- Echte Inhalte statt Lorem Ipsum, wenn bekannt.
- Richtung unklar → **2 Varianten** nebeneinander, nicht mehr.
- Mockup prüft sich gegen die Checkliste unten, bevor es gezeigt wird.

## Phase 3 — Besprechen

Mockup zeigen + max. 3 Zeilen: was ist die Idee, wo sind offene Entscheidungen.
Dann **stoppen und auf OK warten**. Änderungswunsch → zurück zu Phase 2.
OK heißt OK für genau dieses Mockup, nicht für Extras.

## Phase 4 — Bauen

Umsetzen was abgenommen wurde. Weicht der Code vom Mockup ab (technischer Grund) → sagen, nicht still ändern.
Entscheidungen in `docs/design.md` nachziehen (siehe unten).

**Ausnahme:** reine Bugfixes oder 1-Zeilen-Tweaks ("Button 4px mehr Padding") brauchen keine Phasen 1–3. Einmal sagen "kleiner Fix, ohne Mockup" und machen.

---

## Checkliste — jedes Mockup, jeder UI-Step

**Lesbarkeit**
- Fließtext ≥ 16px, Zeilenhöhe 1.4–1.6
- Zeilenlänge ~45–75 Zeichen (`max-width: 65ch`)
- Max. 2 Schriftfamilien, max. ~5 Schriftgrößen (feste Skala)

**Kontrast** (WCAG AA)
- Text ≥ 4.5:1, großer Text (≥ 24px bzw. ≥ 18.5px fett) ≥ 3:1
- UI-Elemente/Icons ≥ 3:1
- Info nie **nur** über Farbe

**Bedienung**
- Klickflächen ≥ 44×44px auf Touch, sonst mindestens 24×24px
- Sichtbarer Fokus-Stil, nicht `outline: none` ohne Ersatz
- Bei 320px Breite: kein horizontales Scrollen

**Konsistenz**
- Abstände aus einer Skala (z. B. 4/8/16/24/32), keine Zufallswerte
- Farben/Größen als Variablen, keine Hex-Werte verstreut im Code
- Ein Hauptbutton-Stil pro Screen

Verstoß gegen die Checkliste, den der User will: bauen, einmal kurz sagen was es kostet. Er entscheidet.

---

## `docs/design.md` — das Gedächtnis

Wird **editiert, nicht angehängt** — aktueller Stand. Anlegen erst wenn die erste Entscheidung fällt.

```markdown
# Design
## Tokens        — Schriften, Größenskala, Farben, Abstände
## Komponenten   — Button, Card, … : wie sie aussehen, wann welche
## Entscheidungen — Datum, Entscheidung, Grund. Neue oben.
```

Vor Phase 1 lesen, falls vorhanden — was dort steht, wird nicht nochmal gefragt.