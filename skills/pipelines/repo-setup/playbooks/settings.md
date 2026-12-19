# .claude/settings.json im Ziel-Repo

Quelle: Settings-Referenz, `extraKnownMarketplaces` + `enabledPlugins`
(https://code.claude.com/docs/en/settings-reference.md). Damit hat jede Session in diesem Repo das
Plugin `saos-skills` mit dem Hook `git-guard` aktiv.

```json
{
  "extraKnownMarketplaces": {
    "saos": {
      "source": { "source": "github", "repo": "Saos-EBB/saos-skills" }
    }
  },
  "enabledPlugins": {
    "saos-skills@saos": true
  }
}
```

- Existiert die Datei: beide Keys ergänzen, alle anderen Keys unverändert lassen (JSON parsen,
  nicht per Text anhängen). Danach `python3 -m json.tool .claude/settings.json` als Check.
- Wirkt erst, wenn der Ordner in Claude Code als vertrauenswürdig bestätigt ist (Workspace-Trust).
- Projekt-Settings aktivieren das Plugin, installieren es aber nicht. Das macht jeder Nutzer einmal selbst
  (`/plugin install saos-skills@saos`). Das gehört als Hinweis in den PR-Body.
