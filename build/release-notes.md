uv 0.13.16 with one patch: [`uv-tasks/patch.diff`](https://github.com/modjolt/uv-tasks/blob/main/uv-tasks/patch.diff). Name your project's commands under `[tool.uv.tasks]` in `pyproject.toml` and run them with `uv run <name>`.

Built from uv's source at commit `8787597ab4842eb878e819fd0620e74ea7188d1e` (0.13.16) by [the workflow in this repository](https://github.com/modjolt/uv-tasks/blob/main/.github/workflows/release.yml). The mod's checks ran with the Linux and macOS builds, and each download ran a task on its own system before the release. Check a file with `gh attestation verify <file> -R modjolt/uv-tasks`, or with `SHA256SUMS.txt`.

| File | For |
|---|---|
| `uv-tasks-linux-x64.tar.gz` | Linux, x64 (static, any distribution) |
| `uv-tasks-macos-x64.tar.gz` | macOS, Intel. On Apple silicon it runs through Rosetta 2 |
| `uv-tasks-windows-x64.zip` | Windows, x64 |

Each holds `uv` and `uvx`. Put them in a folder of your own and run them from there; the uv you have stays as it is. Everything else is uv 0.13.16 as Astral released it.

Not made or endorsed by Astral.
