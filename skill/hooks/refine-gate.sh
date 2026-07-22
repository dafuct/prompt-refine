#!/bin/sh
# Refine — optional hook gate. Prints the reminder ONLY while the flag file exists,
# so `/refine off` (which deletes the flag) genuinely stops enforcement.
DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
[ -f "$DIR/.refine-active" ] && cat "$DIR/reminder.txt"
exit 0
