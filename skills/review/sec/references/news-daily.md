# sec news und daily

Quelle: `_alt/sec`.

## news (6 Monate)
Pro Komponente mit exakter Version:
1. OSV: `curl -s https://api.osv.dev/v1/query -d '{"package":{"name":"<n>","ecosystem":"<npm|PyPI|crates.io|Go|...>"},"version":"<v>"}'`
2. GitHub Advisories (falls `gh` eingeloggt): `gh api "/advisories?ecosystem=<eco>&affects=<n>@<v>&published=>=<datum-6M>"`
3. Runtimes, Frameworks, Base-Images, DBs (node, python, nginx, postgres, …): WebSearch "<produkt> vulnerability <monat jahr>" + Security-Seite des Herstellers; EOL via endoflife.date.
4. Supply-Chain-Incidents: WebSearch "npm compromised package <monat jahr>" (analog PyPI etc.) → betroffene Paketnamen + Versionen gegen Lockfile prüfen (auch transitiv).
5. Host blockiert (403/ENOTFOUND) → mit WebFetch/WebSearch weiter, Host im Report unter „blockiert“.
6. Filtern: nur was die installierte Version betrifft oder eine Stack-Komponente mit offenem Problem.

Stufen:
- 🔴 **offen, kein Fix** – betroffen, kein gepatchtes Release → Mitigation/Workaround nennen
- 🟠 **Fix da, nicht angewendet** – Fix-Version nennen
- 🟡 **beobachten** – Incident ohne CVE, umstritten, oder nur unter Bedingung ausnutzbar → Bedingung nennen + ob sie im Code zutrifft (Beleg)

## daily
1. Neueste frühere Datei `update.logs/*/<repo>.md` (Ordner = Datum) lesen → bekannte IDs + Status. Keine vorhanden → `news` + `scan`, Ende.
2. Zeitraum = Datum dieser Datei → heute. news-Schritte 1–5 nur dafür + Dependency-Audit + gitleaks.
3. Melden: nur neue IDs oder Statuswechsel (z. B. 🔴 → 🟠). Einträge aus `update.logs/accepted.md` (nur lesen; pflegt nur der User: `ID | grund | bis`) bis Ablauf ignorieren.
4. Nichts Neues → Datei mit einer Zeile: `nichts Neues, n offen bekannt`.

