#!/usr/bin/env bash
# Test für statusline/modes-badge.sh, wie in _alt/workmode/references/setup.md. Aufruf: bash tests/modes-badge.test.sh
set -u
B="$(cd "$(dirname "$0")/.." && pwd)/statusline/modes-badge.sh"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; mkdir -p "$T/p/.claude"
json='{"cwd":"/x","model":{"display_name":"Opus 5.5"},"workspace":{"project_dir":"'"$T/p"'"}}'
pass=0 fail=0
check() {  # check <beschreibung> <erwartet>
  local got; got=$(printf '%s' "$json" | bash "$B")
  if [[ $got == "$2" ]]; then pass=$((pass + 1)); else fail=$((fail + 1)); printf 'FAIL %s\n  erwartet: %q\n  bekam:    %q\n' "$1" "$2" "$got"; fi
}
E=$'\033'
check "kein Mode" "[Opus 5.5] p"
touch "$T/p/.claude/workmode.state"
check "workmode grün" "${E}[1;32m● WORK${E}[0m │ [Opus 5.5] p"
touch "$T/p/.claude/designmode.state" "$T/p/.claude/docmode.state" "$T/p/.claude/budgetmode.state"
check "alle vier" "${E}[1;32m● WORK${E}[0m │ ${E}[1;35m● DESIGN${E}[0m │ ${E}[1;34m● DOC${E}[0m │ ${E}[1;33m● BUDGET${E}[0m │ [Opus 5.5] p"
rm "$T/p/.claude/workmode.state" "$T/p/.claude/designmode.state" "$T/p/.claude/budgetmode.state"
check "nur docmode blau" "${E}[1;34m● DOC${E}[0m │ [Opus 5.5] p"
json='{"cwd":"'"$T/p"'","model":{"display_name":"Opus 5.5"}}'
check "Fallback auf cwd ohne project_dir" "${E}[1;34m● DOC${E}[0m │ [Opus 5.5] p"
echo "modes-badge: $pass ok, $fail fehlgeschlagen"
((fail == 0))
