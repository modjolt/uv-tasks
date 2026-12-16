# Shared by the checks: a throwaway project and the uv that was just built.
set -eu
UV="${UV_BIN:-}"
for profile in fast-build release debug; do
  [ -n "$UV" ] || [ ! -x "${MODJOLT_BUILD:-}/target/$profile/uv" ] || UV="$MODJOLT_BUILD/target/$profile/uv"
done
[ -x "$UV" ] || { echo "no built uv in ${MODJOLT_BUILD:-}/target (run the build first)"; exit 2; }
# the first Python that works completely (uv refuses a damaged one)
PY=""
for p in $(which -a python3 2>/dev/null) /opt/homebrew/bin/python3 /usr/local/bin/python3 /usr/bin/python3; do
  if "$p" -c 'import sys, sysconfig, venv; sysconfig.get_config_vars(); sys.exit(sys.version_info < (3, 8))' 2>/dev/null; then PY="$p"; break; fi
done
[ -n "$PY" ] || { echo "a working Python 3.8 or newer is needed"; exit 2; }
DIR="$(mktemp -d "${TMPDIR:-/tmp}/uv-tasks.XXXXXX")"
trap 'rm -rf "$DIR"' EXIT
export UV_CACHE_DIR="$DIR/cache" UV_PYTHON="$PY" UV_OFFLINE=1 UV_PYTHON_DOWNLOADS=never NO_COLOR=1
mkdir -p "$DIR/app/scripts" "$DIR/app/src/deep"
cd "$DIR/app"
echo 'import sys; print("script", sys.argv[1:])' > scripts/seed.py
project() { printf '[project]\nname = "app"\nversion = "0.1.0"\nrequires-python = ">=3.8"\n' > pyproject.toml; cat >> pyproject.toml; }
fail() { echo "FAIL: $1"; echo "--- it said:"; cat "$DIR/out" "$DIR/err" 2>/dev/null; exit 1; }
# run <expected exit code> <arguments of uv run...>
run() { want=$1; shift; code=0; "$UV" run "$@" > "$DIR/out" 2> "$DIR/err" || code=$?; [ "$code" = "$want" ] || fail "uv run $*: exit code $code, expected $want"; }
said() { [ "$(cat "$DIR/out")" = "$1" ] || fail "expected: $1"; }
