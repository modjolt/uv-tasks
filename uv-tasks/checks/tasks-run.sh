. "$(dirname "$0")/lib.sh"
project <<'T'
[tool.uv.tasks]
hello = "python -c 'print(\"hello from a task\")'"
args = ["python", "-c", "import sys; print(sys.argv[1:])", "one"]
where = { cmd = "python -c 'import os; print(os.path.basename(os.getcwd()), os.environ[\"MODE\"])'", env = { MODE = "dev" }, help = "Show where tasks run" }
seed = "scripts/seed.py x"
broken = "python -c 'raise SystemExit(3)'"
good = { chain = ["hello", "seed"] }
bad = { chain = ["hello", "broken", "seed"] }
loop = { chain = ["loop"] }
shell = "echo a && echo b"
T
run 0 hello; said "hello from a task"; echo "ok: a task runs"
run 0 args two --three; said "['one', 'two', '--three']"; echo "ok: extra arguments reach the command"
(cd src/deep; run 0 where; said "app dev"); echo "ok: it runs from the project folder, with its environment variables"
run 0 seed; said "script ['x']"; echo "ok: a task can be a script of the project"
run 0 good; said "hello from a task
script ['x']"; echo "ok: a chain runs its tasks in order"
run 3 bad; said "hello from a task"; echo "ok: a chain stops at the task that fails, with its exit code"
run 2 loop; grep -q "runs itself" "$DIR/err" || fail "a loop is not explained"; echo "ok: a chain that runs itself is an error"
run 2 shell; grep -q "needs a shell" "$DIR/err" || fail "a shell operator is not explained"; echo "ok: shell syntax is an error, not a wrong argument"
run 2; grep -q "where: Show where tasks run" "$DIR/out" || fail "the tasks are not listed"; echo "ok: uv run alone lists the tasks"
! grep -q "unknown field" "$DIR/err" || fail "uv warns about tool.uv.tasks"
printf '[tasks]\na = "b"\n' > "$DIR/uv.toml"; code=0; "$UV" run --config-file "$DIR/uv.toml" python -c 1 2> "$DIR/err" || code=$?; [ "$code" = 2 ] || fail "tasks in uv.toml are accepted"; echo "ok: tasks belong in pyproject.toml only"
echo "OK: uv run runs the tasks of the project"
