. "$(dirname "$0")/lib.sh"
project < /dev/null
run 0 python -c 'print(5)'; said 5
run 0 scripts/seed.py y; said "script ['y']"
printf '#!/bin/sh\necho "tool $1"\n' > "$DIR/app/.venv/bin/mytool"; chmod +x "$DIR/app/.venv/bin/mytool"
run 0 mytool z; said "tool z"
run 2 nosuch; grep -q "Failed to spawn" "$DIR/err" || fail "an unknown command is reported differently"
run 7 python -c 'raise SystemExit(7)'
run 2; ! grep -q "tasks" "$DIR/out" || fail "tasks are mentioned in a project without any"
echo "OK: without tasks, uv run does what it did"
