#!/usr/bin/env bash
# git-guard: PreToolUse-Hook (Matcher Bash). Blockt riskante git/gh-Befehle mit Exit 2.
# Input: Hook-JSON auf stdin (tool_input.command, cwd). Ohne jq: eigener Mini-Parser.
# Quelle Format: https://code.claude.com/docs/en/hooks.md (Exit 2 = blocken, Grund auf stderr)

block() { printf 'git-guard: %s\n' "$1" >&2; exit 2; }

input=$(cat) || block "Hook-Input nicht lesbar"

# JSON-String-Wert zu einem Key lesen (erstes Vorkommen). Gibt 1 zurück, wenn nicht gefunden.
json_str() {
  local key="\"$1\"" s=$input rest i c out="" hex
  [[ $s == *"$key"* ]] || return 1
  rest=${s#*"$key"}
  rest=${rest#"${rest%%[![:space:]]*}"}
  [[ ${rest:0:1} == ":" ]] || return 1
  rest=${rest:1}; rest=${rest#"${rest%%[![:space:]]*}"}
  [[ ${rest:0:1} == '"' ]] || return 1
  for ((i = 1; i < ${#rest}; i++)); do
    c=${rest:i:1}
    if [[ $c == '\' ]]; then
      i=$((i + 1)); c=${rest:i:1}
      case $c in
        n) out+=$'\n' ;; t) out+=$'\t' ;; r) out+=$'\r' ;; b|f) ;;
        u) hex=${rest:i+1:4}; [[ $hex =~ ^[0-9a-fA-F]{4}$ ]] || return 1
           out+=$(printf "\\u$hex"); i=$((i + 4)) ;;
        *) out+=$c ;;
      esac
    elif [[ $c == '"' ]]; then
      REPLY=$out; return 0
    else
      out+=$c
    fi
  done
  return 1
}

json_str command || block "Hook-Input unlesbar (kein tool_input.command)"
cmd=$REPLY
start_dir=$PWD
json_str cwd && [[ -d $REPLY ]] && start_dir=$REPLY

# --- Befehl in Segmente zerlegen: unquotierte ; & | und Zeilenumbrüche trennen, Quotes entfernen.
# Heredoc-Körper (<<EOF … EOF) werden übersprungen, damit Commit-Texte nicht als Befehle zählen.
SEGS=()   # jedes Segment: Tokens getrennt durch \x1f
split_cmd() {
  local s=$1; local n=${#s} i c q="" tok="" seg="" have=0 delim line
  flush_tok() { if ((have)); then seg+="$tok"$'\x1f'; tok=""; have=0; fi; }
  flush_seg() { flush_tok; [[ -n $seg ]] && SEGS+=("$seg"); seg=""; }
  for ((i = 0; i < n; i++)); do
    c=${s:i:1}
    if [[ -n $q ]]; then
      if [[ $c == "$q" ]]; then q=""
      elif [[ $q == '"' && $c == '\' ]]; then i=$((i + 1)); tok+=${s:i:1}
      else tok+=$c; fi
      continue
    fi
    case $c in
      "'"|'"') q=$c; have=1 ;;
      '\') i=$((i + 1)); [[ ${s:i:1} != $'\n' ]] && { tok+=${s:i:1}; have=1; } ;;
      ' '|$'\t') flush_tok ;;
      ';'|'&'|'|'|$'\n'|'('|')') flush_seg ;;
      '<')
        if [[ ${s:i:2} == '<<' && ${s:i:3} != '<<<' ]]; then
          # Heredoc: Delimiter lesen, Körper bis zur Delimiter-Zeile überspringen
          local j=$((i + 2)); [[ ${s:j:1} == '-' ]] && j=$((j + 1))
          while [[ ${s:j:1} == ' ' ]]; do j=$((j + 1)); done
          delim=${s:j}; delim=${delim%%[[:space:];&|]*}; delim=${delim//[\'\"]/}
          local nl=${s:j}; nl=${nl%%$'\n'*}; i=$((j + ${#nl}))
          if [[ -n $delim ]]; then
            flush_seg
            local body=${s:i+1}
            while [[ -n $body ]]; do
              line=${body%%$'\n'*}
              if [[ $body == *$'\n'* ]]; then body=${body#*$'\n'}; else body=""; fi
              i=$((i + ${#line} + 1))
              line=${line#"${line%%[!$'\t']*}"}
              [[ $line == "$delim" ]] && break
            done
          fi
        else
          flush_tok
        fi ;;
      '>') flush_tok ;;
      *) tok+=$c; have=1 ;;
    esac
  done
  flush_seg
}

branch_of() { git -C "$1" symbolic-ref --short -q HEAD 2>/dev/null; }

is_update_logs() {
  local top url
  top=$(git -C "$1" rev-parse --show-toplevel 2>/dev/null)
  [[ ${top##*/} == update.logs ]] && return 0
  url=$(git -C "$1" remote get-url origin 2>/dev/null)
  [[ $url == *"/update.logs" || $url == *"/update.logs.git" ]]
}

is_main_ref() {
  local r=${1#+}; r=${r##*:}; r=${r#refs/heads/}
  [[ $r == main || $r == master ]]
}

check_push() {  # $1 = dir, Rest = Argumente nach "push"
  local dir=$1; shift
  local a pos=() skip=0
  for a in "$@"; do
    if ((skip)); then skip=0; continue; fi
    case $a in
      --force|--force-with-lease|--force-with-lease=*|--force-if-includes) block "git push $a ist verboten" ;;
      --mirror|--all) block "git push $a schiebt auch main/master" ;;
      --repo|--receive-pack|--exec|-o|--push-option) skip=1 ;;
      --*) ;;
      -*) [[ ${a:1} == *f* ]] && block "git push $a (force) ist verboten" ;;
      *) pos+=("$a") ;;
    esac
  done
  local refs=("${pos[@]:1}") r br
  for r in "${refs[@]}"; do
    [[ $r == +* ]] && block "git push mit +refspec (force) ist verboten"
  done
  is_update_logs "$dir" && return 0
  if ((${#refs[@]} == 0)); then
    br=$(branch_of "$dir")
    [[ $br == main || $br == master ]] && block "git push ohne Branch auf $br — nur Feature-Branches pushen"
    return 0
  fi
  for r in "${refs[@]}"; do
    if [[ $r == HEAD ]]; then
      br=$(branch_of "$dir"); [[ $br == main || $br == master ]] && block "git push HEAD auf $br ist verboten"
    fi
    is_main_ref "$r" && block "git push auf main/master ist verboten ($r)"
  done
  return 0
}

check_git() {  # $1 = dir, Rest = Argumente nach "git"
  local dir=$1; shift
  while (($#)); do
    case $1 in
      -C) [[ $2 == /* ]] && dir=$2 || dir=$dir/$2; shift 2 ;;
      -c|--git-dir|--work-tree|--namespace) shift 2 ;;
      -*) shift ;;
      *) break ;;
    esac
  done
  local sub=$1; shift || true
  local a
  case $sub in
    push) check_push "$dir" "$@" ;;
    merge)
      [[ $1 == --abort ]] && return 0
      block "git merge ist verboten — Merges macht nur der User" ;;
    reset)
      for a in "$@"; do [[ $a == --hard ]] && block "git reset --hard ist verboten"; done ;;
    clean)
      for a in "$@"; do
        [[ $a == --force || ($a == -* && $a != --* && ${a:1} == *f*) ]] && block "git clean -f ist verboten"
      done ;;
    branch)
      local del=0 force=0
      for a in "$@"; do
        case $a in
          -D) block "git branch -D ist verboten" ;;
          --delete) del=1 ;; --force) force=1 ;;
          --*) ;;
          -*) [[ ${a:1} == *D* ]] && block "git branch -D ist verboten"
              [[ ${a:1} == *d* ]] && del=1; [[ ${a:1} == *f* ]] && force=1 ;;
        esac
      done
      ((del && force)) && block "git branch --delete --force ist verboten" ;;
    add)
      for a in "$@"; do
        case $a in
          --all|-A|--update|-u|.|./|:/) block "git add $a — gezielt stagen: git add <dateien>" ;;
          --*) ;;
          -*) [[ ${a:1} == *[Au]* ]] && block "git add $a — gezielt stagen: git add <dateien>" ;;
        esac
      done ;;
    commit)
      local skip=0
      for a in "$@"; do
        if ((skip)); then skip=0; continue; fi
        case $a in
          --all) block "git commit --all — gezielt stagen: git add <dateien>" ;;
          --message|--file|--reuse-message|--reedit-message|--author|--date|--fixup|--squash) skip=1 ;;
          --*) ;;
          -*) local f=${a:1}; f=${f%%[mFCc]*}   # alles nach -m/-F/-C/-c ist deren Wert
              [[ $f == *a* ]] && block "git commit $a staged alles — gezielt stagen: git add <dateien>"
              [[ ${a: -1} == [mFCc] ]] && skip=1 ;;
        esac
      done ;;
  esac
  return 0
}

check_cmd() {  # $1 = Befehlsstring, $2 = Startverzeichnis
  local SEGS=() seg dir=$2 toks t i
  split_cmd "$1"
  for seg in "${SEGS[@]}"; do
    IFS=$'\x1f' read -r -a toks <<<"${seg%$'\x1f'}"
    i=0
    # Vorspann überspringen: VAR=wert, sudo, env, command, time, exec, nohup
    while ((i < ${#toks[@]})); do
      t=${toks[i]}
      if [[ $t =~ ^[A-Za-z_][A-Za-z0-9_]*= || $t == sudo || $t == env || $t == command || $t == time || $t == exec || $t == nohup ]]; then
        i=$((i + 1))
      else break; fi
    done
    t=${toks[i]}
    case ${t##*/} in
      cd)
        local target=${toks[i + 1]:-$HOME}
        target=${target/#\~/$HOME}
        [[ $target == /* ]] && dir=$target || dir=$dir/$target ;;
      git) check_git "$dir" "${toks[@]:i+1}" ;;
      gh)
        [[ ${toks[i + 1]} == pr && ${toks[i + 2]} == merge ]] && block "gh pr merge ist verboten — Merges macht nur der User" ;;
      eval) block "eval ist verboten — versteckt Befehle vor dem Guard, Befehl direkt ausführen" ;;
      bash|sh|zsh)
        [[ ${toks[i + 1]} == -c || ${toks[i + 1]} == -lc ]] && check_cmd "${toks[i + 2]}" "$dir" ;;
    esac
  done
}

check_cmd "$cmd" "$start_dir"
exit 0
