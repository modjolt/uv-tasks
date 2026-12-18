#!/usr/bin/env bash
# Unpacks the download for this machine and runs a task from a pyproject.toml with it.
set -euo pipefail
dist=$(cd "$1" && pwd)
work=$(mktemp -d)
case "$(uname -s)" in
  Linux) tar -xzf "$dist"/uv-tasks-linux-x64.tar.gz -C "$work"; uv="$work/uv" ;;
  Darwin) tar -xzf "$dist"/uv-tasks-macos-arm64.tar.gz -C "$work"; uv="$work/uv" ;;
  *) python -m zipfile -e "$dist"/uv-tasks-windows-x64.zip "$work"; uv="$work/uv.exe" ;;  # Windows runners have no unzip
esac
"$uv" --version | grep -q '^uv 0\.13\.16' || { echo "expected uv 0.13.16"; exit 1; }
mkdir "$work/app" && cd "$work/app"
cat > pyproject.toml <<'TOML'
[project]
name = "app"
version = "0.1.0"
requires-python = ">=3.9"

[tool.uv.tasks]
hello = ["python", "-c", "import sys; print('hello', *sys.argv[1:])"]
second = ["python", "-c", "print('second')"]
both = { chain = ["hello", "second"] }
TOML
out=$("$uv" run hello world | tr -d '\r')
[ "$out" = "hello world" ] || { echo "uv run hello said: $out"; exit 1; }
"$uv" run both | tr -d '\r' | grep -qx second || { echo "uv run both did not run its second step"; exit 1; }
echo OK
