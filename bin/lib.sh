# Helpers used by every check.sh. t "what is checked" "hint if it fails" 'shell test'
ok() { echo "  ${G:-}✔${N:-} $1"; }
no() { echo "  ${R:-}✘${N:-} $1"; [ -n "${2:-}" ] && echo "      → $2"; FAILS=$((FAILS+1)); }
t() { if bash -c "$3" >/dev/null 2>&1; then ok "$1"; else no "$1" "$2"; fi; }
G=$'\e[32m'; R=$'\e[31m'; N=$'\e[0m'
