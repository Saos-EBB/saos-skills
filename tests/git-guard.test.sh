#!/usr/bin/env bash
# Tests für hooks/git-guard.sh. Aufruf: bash tests/git-guard.test.sh
# Format der Fälle: erwarteter-exit | befehl   (0 = erlaubt, 2 = geblockt)
set -u
GUARD="$(cd "$(dirname "$0")/.." && pwd)/hooks/git-guard.sh"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT

mkrepo() { git init -q -b "$2" "$T/$1" && git -C "$T/$1" -c user.name=t -c user.email=t@t commit -q --allow-empty -m init; }
mkrepo onmain main
mkrepo onfeat feat/x
mkrepo update.logs main

esc() { local s=${1//\\/\\\\}; s=${s//\"/\\\"}; s=${s//$'\n'/\\n}; s=${s//$'\t'/\\t}; printf '%s' "$s"; }

pass=0 fail=0
run() {  # run <exit> <cwd> <befehl>
  local want=$1 cwd=$2 cmd=$3 got
  printf '{"session_id":"x","cwd":"%s","hook_event_name":"PreToolUse","tool_name":"Bash","tool_input":{"command":"%s","description":"t"}}' \
    "$(esc "$cwd")" "$(esc "$cmd")" | bash "$GUARD" 2>/dev/null
  got=$?
  if [[ $got == "$want" ]]; then pass=$((pass + 1)); else fail=$((fail + 1)); printf 'FAIL  %s | %q  (bekam %s, cwd %s)\n' "$want" "$cmd" "$got" "${cwd##*/}"; fi
}
M=$T/onmain F=$T/onfeat U=$T/update.logs

# --- push
run 2 "$M" 'git push origin main'
run 2 "$F" 'git push origin HEAD:main'
run 2 "$F" 'git push origin feat/x:refs/heads/master'
run 2 "$F" 'git push --force origin feat/x'
run 2 "$F" 'git push -f origin feat/x'
run 2 "$F" 'git push --force-with-lease origin feat/x'
run 2 "$F" 'git push -uf origin feat/x'
run 2 "$F" 'git push origin +feat/x'
run 2 "$M" 'git push'
run 2 "$M" 'git push -u origin'
run 2 "$M" 'git push origin HEAD'
run 2 "$F" 'git push --all origin'
run 0 "$F" 'git push'
run 0 "$F" 'git push -u origin feat/x'
run 0 "$M" 'git push origin umbau/skills'
run 0 "$U" 'git push origin main'
run 0 "$U" 'git push'
run 2 "$U" 'git push --force origin main'
# --- -C und cd
run 2 "$F" "git -C $M push"
run 0 "$M" "git -C $F push"
run 2 "$F" "cd $M && git push"
run 0 "$M" "cd $F && git push origin feat/x"
run 2 "$F" "cd $T && cd onmain; git status && git push"
run 2 "$F" "bash -c 'git push origin main'"
run 2 "$F" "sudo git push origin main"
# --- merge, reset, clean, branch
run 2 "$F" 'git merge main'
run 0 "$F" 'git merge --abort'
run 2 "$F" 'gh pr merge 12 --squash'
run 0 "$F" 'gh pr create --fill'
run 2 "$F" 'git reset --hard HEAD~1'
run 0 "$F" 'git reset HEAD~1'
run 2 "$F" 'git clean -fd'
run 2 "$F" 'git clean --force'
run 0 "$F" 'git clean -n'
run 2 "$F" 'git branch -D alt'
run 2 "$F" 'git branch --delete --force alt'
run 0 "$F" 'git branch -d alt'
# --- add / commit
run 2 "$F" 'git add -A'
run 2 "$F" 'git add .'
run 2 "$F" 'git add --all'
run 2 "$F" 'git status && git add -A && git commit -m x'
run 0 "$F" 'git add hooks/git-guard.sh tests/'
run 2 "$F" 'git add -u'
run 2 "$F" 'git add --update'
run 2 "$F" 'git add -uv src/'
run 2 "$F" 'eval "git push origin main"'
run 2 "$F" 'eval ls'
run 2 "$F" 'X=1 eval "$CMD"'
run 0 "$F" 'echo eval ist verboten'
run 0 "$F" 'git commit -m "eval und add -u geblockt"'
run 2 "$F" 'git commit -a -m x'
run 2 "$F" 'git commit -am x'
run 0 "$F" 'git commit -m "fix: git add -A raus; kein git push --force mehr"'
run 0 "$F" 'git commit -m "-a ist kein flag hier"'
run 0 "$F" "git commit -F - <<'EOF'
chore: text
git push --force origin main
EOF"
run 0 "$F" 'git commit -m "$(cat <<EOF
git merge main
EOF
)"'
run 0 "$F" 'git commit --amend --no-edit'
# --- harmlos + kaputter Input
run 0 "$F" 'ls -la && git status && git log --oneline | head'
run 0 "$F" 'echo "git push --force" > notes.txt'

got=$(printf 'kein json' | bash "$GUARD" 2>/dev/null; echo $?)
if [[ $got == 2 ]]; then pass=$((pass + 1)); else fail=$((fail + 1)); echo "FAIL  2 | <unlesbarer Input> (bekam $got)"; fi

echo "git-guard: $pass ok, $fail fehlgeschlagen"
((fail == 0))
