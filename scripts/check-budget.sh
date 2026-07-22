#!/bin/sh
# Token-budget guard (spec §9): SKILL.md <= 8192 B, each recipe <= 2048 B,
# reminder.txt <= 400 B. Prints OK/OVER/MISSING per file; exit 1 on any problem.
set -u

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
fail=0

check() {
  # $1 = path, $2 = max bytes
  if [ ! -f "$1" ]; then
    echo "MISSING  ${1#"$ROOT"/}"
    fail=1
    return
  fi
  size=$(wc -c < "$1" | tr -d ' ')
  if [ "$size" -gt "$2" ]; then
    echo "OVER     ${1#"$ROOT"/} ($size > $2 bytes)"
    fail=1
  else
    echo "OK       ${1#"$ROOT"/} ($size/$2 bytes)"
  fi
}

check "$ROOT/skill/SKILL.md" 8192

found_recipe=0
for f in "$ROOT"/skill/recipes/*.md; do
  [ -e "$f" ] || break
  found_recipe=1
  check "$f" 2048
done
if [ "$found_recipe" -eq 0 ]; then
  echo "MISSING  skill/recipes/*.md (no recipes yet)"
  fail=1
fi

check "$ROOT/skill/hooks/reminder.txt" 400

exit "$fail"
