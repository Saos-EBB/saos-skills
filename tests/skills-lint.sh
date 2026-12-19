#!/usr/bin/env bash
# Prüft alle skills/*/*/SKILL.md gegen die Regeln aus docs/handoff.md.
# Aufruf: bash tests/skills-lint.sh [plugin-root]   (Default: dieses Repo)
set -u
export LC_ALL=C.UTF-8   # ${#var} zählt Zeichen, nicht Bytes
cd "${1:-$(dirname "$0")/..}" || exit 1
fail=0 n=0
err() { printf 'FAIL %s: %s\n' "$1" "$2"; fail=$((fail + 1)); }

for f in skills/*/*/SKILL.md; do
  n=$((n + 1))
  dir=${f%/SKILL.md}; name=${dir##*/}; cat=${dir#skills/}; cat=${cat%%/*}
  lines=$(wc -l < "$f"); max=60; [[ $cat == principles ]] && max=30
  ((lines <= max)) || err "$f" "$lines Zeilen (max $max)"
  fm=$(awk 'NR==1&&$0=="---"{on=1;next} on&&$0=="---"{exit} on' "$f")
  grep -qx "name: $name" <<<"$fm" || err "$f" "name ≠ Ordnername $name"
  grep -qE '^description: ".+"$' <<<"$fm" || err "$f" "description fehlt oder nicht in Anführungszeichen"
  desc=$(sed -n 's/^description: "\(.*\)"$/\1/p' <<<"$fm"); desc=${desc//\\\"/\"}   # \" zählt als ein Zeichen
  ((${#desc} <= 1024)) || err "$f" "description ${#desc} Zeichen (max 1024)"   # agentskills.io/specification
  case $cat in
    # ship/routine bleiben modellaufrufbar, sonst führt /loop sie nicht aus (docs/decisions.md)
    pipelines) case $name in
        ship|routine) grep -q '^disable-model-invocation:' <<<"$fm" && err "$f" "$name muss für /loop modellaufrufbar bleiben" ;;
        *) grep -qx 'disable-model-invocation: true' <<<"$fm" || err "$f" "braucht disable-model-invocation: true" ;;
      esac ;;
    modes|prompt) grep -qx 'disable-model-invocation: true' <<<"$fm" || err "$f" "braucht disable-model-invocation: true" ;;
    principles) grep -qx 'user-invocable: false' <<<"$fm" || err "$f" "braucht user-invocable: false" ;;
    *) grep -qE '^(disable-model-invocation|user-invocable):' <<<"$fm" && err "$f" "Kategorie $cat soll Standard-Frontmatter haben" ;;
  esac
  grep -q "\./$dir\"" .claude-plugin/plugin.json || err "$f" "fehlt im skills-Array von plugin.json"
  # Unterordner nur eine Ebene tief
  find "$dir" -mindepth 3 -type f | grep -q . && err "$f" "Dateien tiefer als eine Ebene unter dem Skill"
done
# Umgekehrt: jeder Eintrag in plugin.json hat eine SKILL.md
for p in $(grep -oE '"\./skills/[^"]+"' .claude-plugin/plugin.json | tr -d '"'); do
  [[ -f $p/SKILL.md ]] || err "$p" "in plugin.json, aber keine SKILL.md"
done
echo "skills-lint: $n Skills, $fail Fehler"
((fail == 0))
