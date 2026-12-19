---
name: fix-root-causes
description: "Führt beim Debuggen vom Symptom zur ersten falschen Stelle und fixt dort. Greift bei Bugs, roten Tests und unerwartetem Verhalten, bevor ein Guard, Retry oder Workaround eingebaut wird."
user-invocable: false
---
# fix-root-causes

Fixen, wo das System zuerst falsch abgebogen ist, nicht wo es aufgefallen ist.

1. **Reproduzieren**, bevor irgendwas geändert wird.
2. **Warum fragen**, bis die Antwort eine falsche Entscheidung im Code ist. Hängt es: den
   echten Zustand ausgeben und lesen, nicht raten.
3. **Ist der auslösende Zustand legitim?** Ja → dort behandeln, wo es bricht. Nein → ein
   Check an der Stelle versteckt den Bug. Suchen, wer den Zustand erzeugt hat.
4. **Muster fixen, nicht Einzelfall:** gleiche Stelle per grep überall suchen.

Typische Verstecke: Guard, Retry, geschluckter Fehler, geklemmter Wert, verworfener State.

**Ursache unklar?** Genau so notieren: „Ursache unklar, Workaround: …“. Eine erfundene
Ursache kostet beim nächsten Mal den ganzen Tag nochmal.

Quellen: [pstack principle-fix-root-causes](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-fix-root-causes/SKILL.md) ·
`_alt/workmode` (Regel 3, `docs/errors.md` mit Feld „Ursache“)
