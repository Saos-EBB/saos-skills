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
# --- batmanmode
rm -f "$T/p/.claude/docmode.state"
printf 'bis=07:00 prs=1/3\n' > "$T/p/.claude/batmanmode.state"
check "batman bis + PRs" "${E}[1;33;40m🦇 BATMAN bis 07:00 · PRs 1/3${E}[0m │ [Opus 5.5] p"
printf 'prs=0/3; rm -rf $(touch %s/PWNED)\n' "$T" > "$T/p/.claude/batmanmode.state"
check "Müll in der State-Datei wird gefiltert" "${E}[1;33;40m🦇 BATMAN · PRs 0/3${E}[0m │ [Opus 5.5] p"
if [[ -e $T/PWNED ]]; then fail=$((fail + 1)); echo "FAIL State-Datei wurde ausgeführt"; else pass=$((pass + 1)); fi
printf 'bis=07:00 prs=1/3\n' > "$T/p/.claude/batmanmode.state"; touch "$T/p/.claude/workmode.state"
check "batman + workmode gleichzeitig" "${E}[1;32m● WORK${E}[0m │ ${E}[1;33;40m🦇 BATMAN bis 07:00 · PRs 1/3${E}[0m │ [Opus 5.5] p"
rm -f "$T/p/.claude/batmanmode.state" "$T/p/.claude/workmode.state"; touch "$T/p/.claude/docmode.state"

# --- rechts: ctx + Σ, rechtsbündig
export TMPDIR=$T
tr=$T/t.jsonl
u() { printf '{"type":"assistant","message":{"id":"%s","usage":{"input_tokens":%s,"cache_creation_input_tokens":%s,"cache_read_input_tokens":99999,"output_tokens":%s}}}\n' "$@"; }
{ u m1 100 1000 50; u m1 100 1000 50; printf '{"type":"user","message":{"content":"x"}}\n'; u m2 10 0 5; } > "$tr"
json='{"session_id":"s1","transcript_path":"'"$tr"'","model":{"display_name":"Opus 5.5"},"workspace":{"project_dir":"'"$T/p"'"},"context_window":{"total_input_tokens":84213,"context_window_size":200000,"used_percentage":42}}'
right="${E}[2mctx 84k/200k 42% · Σ 1k${E}[0m"
left="${E}[1;34m● DOC${E}[0m │ [Opus 5.5] p"
check2() {  # check2 <beschreibung> <erwartetes-Σ> <spalten>
  local got want vis; got=$(printf '%s' "$json" | COLUMNS=$3 bash "$B")
  vis=$(printf '%s' "$got" | sed 's/\x1b\[[0-9;]*m//g')
  if [[ $got == "$left"*"Σ $2${E}[0m" && ${#vis} == $(( $3 - 4 )) ]]; then pass=$((pass + 1))
  else fail=$((fail + 1)); printf 'FAIL %s\n  bekam: %q (sichtbar %s, soll %s)\n' "$1" "$got" "${#vis}" "$(( $3 - 4 ))"; fi
}
check2 "Σ entdoppelt je id, ohne cache_read, rechtsbündig" "1k" 80
u m3 2000 0 0 >> "$tr"
check2 "Σ zählt inkrementell weiter" "3k" 80
check2 "andere Breite" "3k" 120
: > "$tr"
check2 "Transcript neu → Σ von vorn" "0" 80

echo "modes-badge: $pass ok, $fail fehlgeschlagen"
((fail == 0))
