#!/usr/bin/env bash
# Statusline für alle saos-Modes. Links: farbige Mode-Badges + [Modell] Projekt.
# Rechts (bündig): ctx <im Kontext>/<Fenster> <%> · Σ <Tokens der Session>.
# Basis: _alt/workmode/scripts/workmode-badge.sh. Kein jq. Felder laut
# https://code.claude.com/docs/en/statusline.md (workspace.project_dir, context_window.*,
# transcript_path; Breite in $COLUMNS, 4 Spalten Rand).
export LC_ALL=C.UTF-8   # ${#var} zählt Zeichen (● │), nicht Bytes
input=$(cat)
field() { printf '%s' "$input" | grep -o "\"$1\": *\"[^\"]*\"" | head -1 | cut -d'"' -f4; }
num() { printf '%s' "$input" | grep -o "\"$1\": *[0-9]*" | head -1 | grep -o '[0-9]*$'; }

dir=$(field project_dir); [ -z "$dir" ] && dir=$(field current_dir); [ -z "$dir" ] && dir=$(field cwd)
model=$(field display_name)

badge=""
add() { [ -f "$dir/.claude/$1.state" ] && badge+="\033[1;$2m● $3\033[0m │ "; }
add workmode   32 WORK     # grün
add designmode 35 DESIGN   # lila
add docmode    34 DOC      # blau
add budgetmode 33 BUDGET   # gelb
# batmanmode (gelb auf schwarz, Vorlage workmode.skill): State-Datei nur lesen, nie ausführen. Pro Feld nur erlaubte Zeichen behalten.
bat=0
if [ -f "$dir/.claude/batmanmode.state" ]; then
  st=$(head -c 200 "$dir/.claude/batmanmode.state")
  bis=$(printf '%s' "$st" | grep -o 'bis=[^ ]*' | head -1 | cut -d= -f2 | tr -cd '0-9:' | cut -c1-5)
  prs=$(printf '%s' "$st" | grep -o 'prs=[^ ]*' | head -1 | cut -d= -f2 | tr -cd '0-9/' | cut -c1-7)
  badge+="\033[1;33;40m🦇 BATMAN${bis:+ bis $bis}${prs:+ · PRs $prs}\033[0m │ "; bat=1
fi
left="${badge}[${model}] ${dir##*/}"

# Zahl kurz: 950 → 950, 84200 → 84k, 1234567 → 1.2M
short() { awk -v n="$1" 'BEGIN{ if (n>=1e6) printf "%.1fM", n/1e6; else if (n>=1e3) printf "%dk", n/1e3; else printf "%d", n }'; }

right=""
used=$(num total_input_tokens); size=$(num context_window_size); pct=$(num used_percentage)
[ -n "$used" ] && [ -n "$size" ] && right="ctx $(short "$used")/$(short "$size")${pct:+ $pct%}"

# Σ: input + cache-write + output aller Antworten des Transcripts, je message.id einmal.
# Cache-Lesen zählt nicht (würde den Kontext jede Runde neu zählen). Inkrementell über einen
# Cache in $TMPDIR, damit ein großes Transcript nicht bei jedem Update ganz gelesen wird.
tp=$(field transcript_path)
if [ -n "$tp" ] && [ -f "$tp" ]; then
  sid=$(field session_id); cache="${TMPDIR:-/tmp}/saos-statusline-${sid:-$(printf '%s' "$tp" | cksum | cut -d' ' -f1)}"
  sum=$(python3 - "$tp" "$cache" <<'PY' 2>/dev/null
import json, os, sys
tp, cache = sys.argv[1], sys.argv[2]
off, total, last_id, last_val = 0, 0, None, 0
try:
    off, total, last_id, last_val = json.load(open(cache))
except Exception:
    pass
if os.path.getsize(tp) < off:          # Transcript neu/gekürzt → von vorn
    off, total, last_id, last_val = 0, 0, None, 0
with open(tp, 'rb') as f:
    f.seek(off)
    for raw in f:
        if not raw.endswith(b'\n'):
            break                       # halbe Zeile: beim nächsten Mal
        off += len(raw)
        try:
            m = json.loads(raw).get('message') or {}
        except Exception:
            continue
        u = m.get('usage') if isinstance(m, dict) else None
        if not u:
            continue
        val = sum(u.get(k) or 0 for k in ('input_tokens', 'cache_creation_input_tokens', 'output_tokens'))
        if m.get('id') == last_id:      # gleiche Antwort, mehrere Zeilen → letzte zählt
            total += val - last_val
        else:
            total += val
        last_id, last_val = m.get('id'), val
json.dump([off, total, last_id, last_val], open(cache, 'w'))
print(total)
PY
)
  [ -n "$sum" ] && right="${right:+$right · }Σ $(short "$sum")"
fi

if [ -z "$right" ]; then
  printf '%b\n' "$left"
  exit 0
fi
# Rechtsbündig: sichtbare Länge ohne Escape-Codes, 4 Spalten Rand laut Docs.
plain=$(printf '%b' "$left" | sed 's/\x1b\[[0-9;]*m//g')
width=$(( ${COLUMNS:-80} - 4 ))
gap=$(( width - ${#plain} - bat - ${#right} ))   # 🦇 belegt 2 Spalten
(( gap < 1 )) && gap=1
printf '%b%*s\033[2m%s\033[0m\n' "$left" "$gap" "" "$right"
