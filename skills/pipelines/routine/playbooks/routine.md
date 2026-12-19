# Routine-Playbook

Quellen: `_alt/sec`, `_alt/update-tec`, `_alt/update-sync`. Ort von update.logs: Pfad aus dem Prompt,
sonst `~/dev/update.logs`, sonst `../update.logs`. Nicht gefunden → alles nur im Chat ausgeben.

## Täglich, pro Repo
1. Rufe das Skill-Tool mit `sec` auf, Argument `daily`, und gib mit: den gefundenen update.logs-Pfad und
   „update.logs nicht committen, das macht routine“. sec legt `update.logs/YYYY-MM-DD/<repo>.md` an,
   fixt sicher Fixbares auf `sec/YYYY-MM-DD` und öffnet den PR.

## Sonntags zusätzlich, pro Repo
2. **update-tec** (Report + „jetzt“-Updates), siehe unten → `update.logs/YYYY-MM-DD/<repo>-update-tec.md`
3. **update-sync check**, nur wenn das Repo eine `facts.md` hat → `update.logs/YYYY-MM-DD/<repo>-update-sync.md`

## Übersicht
`update.logs/docs/overview.md`: Lies `${CLAUDE_PLUGIN_ROOT}/skills/modes/docmode/SKILL.md` und wende dessen Regeln auf diese eine Datei an (docmode ist nur für Saos aufrufbar):
neuester Tag oben, pro Repo eine Zeile mit 🔴/🟠/🟡 (sec), „n jetzt · n planen“ (update-tec),
„n Abweichungen“ (update-sync), Link auf die Tagesdatei. Einträge älter als 30 Tage raus.

---

## update-tec (unbeaufsichtigt = nur „jetzt“, nie Major)
1. **Stack:** Manifeste, Lockfiles, Dockerfile-Base-Images, `.nvmrc`/`.tool-versions`/`engines`,
   Action-Versionen in `.github/workflows`. Ausgabe: komponente – Version aus Lockfile – Datei.
2. **Neueste Version mit Beleg:** `npm outdated --json` / `pnpm outdated --format json`,
   `pip list --outdated --format=json`, `cargo outdated`, `dotnet list package --outdated`,
   Registry-Tags für Images, EOL über `https://endoflife.date/api/<produkt>.json`.
   Tool fehlt → Registry-API per curl. Kein Wert ohne Quelle.
3. **Bewerten:** `| komponente | ist | neueste | sprung | eol | empfehlung | grund + link |`
   - **jetzt:** Security-Fix, EOL erreicht oder < 3 Monate, Patch/Minor ohne Breaking Changes
   - **planen:** Major mit Breaking Changes → Migration-Guide + betroffene Stellen per grep
   - **lassen:** kein Nutzen, oder Release < 7 Tage alt (Supply-Chain-Schutz), außer Security-Fix
4. **Anwenden (nur „jetzt“):** Arbeitsbaum sauber? Sonst „übersprungen“. Default-Branch pullen →
   Branch `update-tec/YYYY-MM-DD` → pro Gruppe update → install → build/lint/test →
   grün: gezielt `git add <manifest> <lockfile>`, Commit `chore(deps): <paket> a → b` ·
   rot: `git restore <manifest> <lockfile>`, „blockiert: <fehler>“. Mindestens ein Commit →
   `git push -u origin update-tec/YYYY-MM-DD`, `gh pr create --title "update-tec: YYYY-MM-DD"`.
   PR existiert schon → nur pushen. Keine Tests → „ungetestet“ in den PR-Body.

## update-sync check (ändert nichts)
1. `facts.md` im Repo-Root lesen (Format: Ziele-Liste + Tabelle `key | wert | beleg`).
   Fehlt → Repo überspringen, kein Report.
2. Belege vom Typ Befehl ausführen und Werte neu berechnen (nur im Speicher, nicht schreiben).
   Beleg `User` → Wert fix.
3. Pro Fakt alle Ziele durchsuchen (Varianten, alte Werte, Umschreibungen wie „seit 2023“).
4. Report: `| fakt | soll | datei:zeile | ist | aktion |`, nur Abweichungen. Keine →
   „alles synchron, stand <datum>“. Externe Ziele: „manuell ändern: URL – alt → neu“.
5. Interne Links zwischen Zielen prüfen, kaputte melden.
Angleichen (`sync`) und `init` laufen nie in der Routine, nur auf Saos' Ansage im Chat.
