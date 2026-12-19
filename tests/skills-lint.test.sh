#!/usr/bin/env bash
# Test für tests/skills-lint.sh mit Fixtures. Aufruf: bash tests/skills-lint.test.sh
set -u
LINT="$(cd "$(dirname "$0")" && pwd)/skills-lint.sh"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
pass=0 fail=0

fixture() {  # fixture <dir> <description>
  mkdir -p "$1/.claude-plugin" "$1/skills/core/demo"
  printf '{ "skills": ["./skills/core/demo"] }\n' > "$1/.claude-plugin/plugin.json"
  printf -- '---\nname: demo\ndescription: "%s"\n---\n# demo\n' "$2" > "$1/skills/core/demo/SKILL.md"
}
expect() {  # expect <name> <exit> <muster> <root>
  local out code; out=$(bash "$LINT" "$4" 2>&1); code=$?
  if [[ $code == "$2" && $out == *"$3"* ]]; then pass=$((pass + 1)); else fail=$((fail + 1)); printf 'FAIL %s (exit %s)\n%s\n' "$1" "$code" "$out"; fi
}

fixture "$T/lang" "$(printf 'x%.0s' {1..1100})"
expect "zu lange Description" 1 "FAIL skills/core/demo/SKILL.md: description 1100 Zeichen (max 1024)" "$T/lang"
fixture "$T/ok" "$(printf 'x%.0s' {1..1024})"
expect "genau 1024 ist ok" 0 "1 Skills, 0 Fehler" "$T/ok"
fixture "$T/grenze" "$(printf 'x%.0s' {1..1025})"
expect "1025 ist zu lang" 1 "description 1025 Zeichen (max 1024)" "$T/grenze"
fixture "$T/umlaut" "$(printf 'ä%.0s' {1..1024})"
expect "Umlaute zählen als Zeichen, nicht Bytes" 0 "1 Skills, 0 Fehler" "$T/umlaut"
fixture "$T/escape" "$(printf 'x%.0s' {1..1023})\\\""
expect "escaptes Quote zählt als ein Zeichen" 0 "1 Skills, 0 Fehler" "$T/escape"

echo "skills-lint.test: $pass ok, $fail fehlgeschlagen"
((fail == 0))
