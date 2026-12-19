#!/usr/bin/env bash
# workmode badge für die Claude Code Statusline.
# Grün "● WORKMODE" solange .claude/workmode.state im Projekt existiert.
# Kein jq nötig — die zwei Felder holt grep aus dem JSON auf stdin.

input=$(cat)

field() { printf '%s' "$input" | grep -o "\"$1\": *\"[^\"]*\"" | head -1 | cut -d'"' -f4; }

project_dir=$(field project_dir)
[ -z "$project_dir" ] && project_dir=$(field cwd)
model=$(field display_name)

badge=""
[ -f "$project_dir/.claude/workmode.state" ] && badge='\033[1;32m● WORKMODE\033[0m │ '

printf '%b\n' "${badge}[${model}] ${project_dir##*/}"
