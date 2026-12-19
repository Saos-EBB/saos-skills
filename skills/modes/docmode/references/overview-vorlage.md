# Vorlage docs/overview.md

Quelle: `_alt/docmode`.

```markdown
# <Projekt> — Übersicht
> 1–2 Sätze: was ist das, für wen.

## Loslegen
3–5 Befehle, die man wirklich braucht. Mehr → [README](../README.md#setup)

## Aufbau
| Teil | Was es macht | Details |
|---|---|---|
| `src/auth/` | Login, Sessions | [auth/README](../src/auth/README.md) |

## ⚠ Besonderheiten
- Seed-Script löscht die DB vorher → [seed.ts](../scripts/seed.ts#L12)

## Wo steht was
- Entscheidungen → [decisions.md](decisions.md)
- Bekannte Fehler → [errors.md](errors.md)
```
