#!/usr/bin/env bash
# Statusline-Badge für alle saos-Modes. Zeigt farbig, welche .claude/<mode>.state im Projekt liegen.
# Basis: _alt/workmode/scripts/workmode-badge.sh. Kein jq. Felder laut
# https://code.claude.com/docs/en/statusline.md (workspace.project_dir, cwd, model.display_name).
input=$(cat)
field() { printf '%s' "$input" | grep -o "\"$1\": *\"[^\"]*\"" | head -1 | cut -d'"' -f4; }

dir=$(field project_dir); [ -z "$dir" ] && dir=$(field cwd)
model=$(field display_name)

badge=""
add() { [ -f "$dir/.claude/$1.state" ] && badge+="\033[1;$2m● $3\033[0m │ "; }
add workmode   32 WORK     # grün
add designmode 35 DESIGN   # lila
add docmode    34 DOC      # blau
add budgetmode 33 BUDGET   # gelb

printf '%b\n' "${badge}[${model}] ${dir##*/}"
