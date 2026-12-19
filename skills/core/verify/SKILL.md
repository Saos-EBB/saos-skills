---
name: verify
description: "Prüft vor jeder Fertigmeldung die echte Arbeit: Tests, Build und Lint laufen lassen, bei Apps das Programm selbst starten, und das Ergebnis mit Output zeigen. Greift vor „fertig“, vor Commit, PR oder Übergabe."
---
# verify

Rufe das Skill-Tool mit `beleg` auf. Dieser Skill sagt, **was** zu laufen hat.

## 1. Befehle finden
Aus dem Repo, nicht raten: `package.json` scripts, `Makefile`, `justfile`, `pyproject.toml`,
`Cargo.toml`, `*.csproj`, CI-Workflows (`.github/workflows/*`). Hat das Repo einen eigenen
`verify`-Skill oder `docs/feature-map.md` → den/die zuerst nehmen.

## 2. Laufen lassen, in dieser Reihenfolge
1. Tests (ganze Suite, nicht nur die neuen)
2. Typecheck / Build
3. Lint
Fehlt eine Stufe im Repo: „kein Lint konfiguriert“ melden, nicht erfinden.

## 3. Echt ausführen, wenn es eine App ist
- CLI: mit realistischen Argumenten aufrufen, Output zeigen.
- Server/Web: starten, die geänderte Route/Seite aufrufen (curl, Browser), Antwort zeigen.
- UI: Screenshot oder konkrete Beobachtung der geänderten Stelle.
- Bugfix: das **ursprüngliche Symptom** nachstellen und zeigen, dass es weg ist.
Gestartete Prozesse danach beenden.

## 4. Melden
Pro Stufe: Befehl · Exit-Code · Kurzfassung (z. B. `42 passed, 0 failed`). Rot → nicht „fertig“
sagen, sondern den roten Output zeigen. Rufe dann das Skill-Tool mit `fix-root-causes` auf.

Nicht verifizierbar (kein Zugang, kein Testsystem)? So sagen und benennen, was fehlt.

Quellen: [superpowers verification-before-completion](https://github.com/obra/superpowers/blob/main/skills/verification-before-completion/SKILL.md) ·
[pstack prove-it-works](https://github.com/cursor/plugins/blob/main/pstack/skills/principle-prove-it-works/SKILL.md) ·
[poteto/verification-skill-example](https://github.com/poteto/verification-skill-example) (Repo-eigener verify-Skill + Feature-Map)
