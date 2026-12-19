# sec scan

Quelle: `_alt/sec` (ohne govulncheck).

1. Tools – nur was schon installiert ist. Fehlt eins → „nicht geprüft: X (install: <befehl>)“:
   - Deps: `npm audit` / `pnpm audit`, `pip-audit`, `cargo audit`, `osv-scanner` (alle Lockfiles)
   - Secrets: `gitleaks` inkl. Git-History
   - Code: `semgrep scan --config auto`
   - Container/IaC: `trivy fs .`, `trivy config .`
2. Manuelle Review (grep → Stelle lesen):
   - Injection: SQL/NoSQL-Strings mit Input, exec/spawn/eval/new Function, Template-Injection
   - XSS: innerHTML, dangerouslySetInnerHTML, v-html, unescaped Templates; Userscripts: Seitendaten → DOM, GM_*-Rechte
   - Auth: Routes ohne Auth-Check, IDOR (ID aus Request ohne Owner-Check), JWT (alg none, kein exp, Secret hardcoded), Cookie-Flags (HttpOnly, Secure, SameSite)
   - Input: fehlende Validierung an API-Grenzen, Path Traversal, SSRF (fetch auf User-URL), Open Redirect, Upload-Typen/-Größe
   - Config: CORS `*` mit Credentials, Debug an, fehlende Header (CSP, HSTS), kein Rate-Limit bei Login/teuren Endpoints, .env im Repo, Default-Passwörter
   - Krypto: md5/sha1 für Passwörter, Math.random für Tokens, Eigenbau-Krypto
   - Supply-Chain: postinstall-Skripte, GitHub Actions nicht auf SHA gepinnt, Typosquatting-Namen
   - Docker: läuft als root, `latest`-Tags, Secrets in Layern
3. Jede Meldung: datei:zeile + Code-Ausschnitt + Angriffsweg in 1 Satz + Fix-Vorschlag. Kein konkreter Angriffsweg → „verdacht“, nicht „bestätigt“.

