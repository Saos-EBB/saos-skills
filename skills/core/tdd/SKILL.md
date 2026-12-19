---
name: tdd
description: "Baut Features und Bugfixes testgetrieben in kleinen Zyklen: erst ein roter Test für genau ein Verhalten, dann minimaler Code bis grün, dann aufräumen. Greift, wenn neuer Code mit Logik entsteht, ein Bug gefixt wird oder Saos „test first“ oder „tdd“ sagt."
---
# tdd

Ein Zyklus = **ein** Verhalten. Kein Code ohne vorher roten Test.

## Vor dem ersten Zyklus
- Öffentliche Schnittstelle benennen, an der getestet wird (die „Naht“). Nie gegen Interna.
  Ist sie unklar: kurz vorschlagen und bestätigen lassen.
- Test-Befehl des Repos finden (scripts, Makefile, CI). Einmal laufen lassen: Ausgangslage grün?

## Zyklus
1. **Red:** einen Test für das nächste Verhalten schreiben. Laufen lassen. Er muss **aus dem
   richtigen Grund** rot sein (fehlendes Verhalten, nicht Tippfehler oder Import). Grün ohne Code →
   der Test prüft nichts, neu schreiben.
2. **Green:** den kleinsten Code, der genau diesen Test grün macht. Nichts für den nächsten Test.
   Ganze Suite laufen lassen.
3. **Refactor:** nur bei Grün. Doppelungen raus, Namen klären. Verhalten bleibt, Tests bleiben grün.
   Nichts zu tun → überspringen.

Dann nächstes Verhalten. Nicht erst alle Tests, dann allen Code („horizontal“), sondern vertikal.

## Gute Tests
- Prüfen Verhalten über die öffentliche Schnittstelle. Refactor ohne Verhaltensänderung bricht sie nicht.
- Erwarteter Wert aus unabhängiger Quelle (Literal, Beispiel, Spec), nicht so berechnet wie der Code.
- Mocks nur an echten Grenzen (Netz, Uhr, Dateisystem). Sie verhalten sich wie das Original.

## Bugfix
Erst ein Test, der den Bug reproduziert (rot). Dann fixen (grün). Rufe das Skill-Tool mit
`fix-root-causes` auf.

Code schon vor dem Test geschrieben? Beiseitelegen, Test zuerst, dann neu.

Quellen: [superpowers test-driven-development](https://github.com/obra/superpowers/blob/main/skills/test-driven-development/SKILL.md) ·
[Pocock tdd](https://github.com/mattpocock/skills/blob/main/skills/engineering/tdd/SKILL.md)
(Naht, vertikale Slices, Anti-Patterns; Pocock zieht Refactor in den Review, hier bleibt er im Zyklus laut Spec)
