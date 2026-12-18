# uv, with tasks

<!-- modjolt:generated start -->
<img src="images/modjolt-mark.png" alt="ModJolt" width="160">

**Official [ModJolt](https://github.com/modjolt/modjolt) mod.** ModJolt: you describe the feature you want in an app, Claude Code builds it, and ModJolt keeps it working when the app updates. Not endorsed by Astral or the uv project.

![A pyproject.toml with three tasks, test, lint and ci, next to a terminal where uv run ci runs lint and then test, and uv run test -k empty passes the extra arguments to pytest](images/uv-tasks.png)

Give your project's commands a name in `pyproject.toml` and run them with `uv run <name>`, the way `npm run` does. For [uv](https://github.com/astral-sh/uv) **0.13.16**.

Using `uv run` as a task runner is the open request with the most votes in uv's repository: [724 votes](https://github.com/astral-sh/uv/issues/5903) (counted on 2026-12-16). In January 2025 a uv maintainer wrote there that its design is on their roadmap. This is not that design, and theirs may look different.

**Get it.** Two files, `uv` and `uvx`, in a folder of your own; the uv you have stays as it is. On Linux x64:

```bash
mkdir -p ~/uv-tasks && curl -fsSL https://github.com/modjolt/uv-tasks/releases/download/v2/uv-tasks-linux-x64.tar.gz | tar xz -C ~/uv-tasks
```

Then run `~/uv-tasks/uv run <task>`. [All downloads](https://github.com/modjolt/uv-tasks/releases/latest): Linux x64, macOS (Intel; on Apple silicon it runs through Rosetta 2) and Windows x64.

**Asked for in** [uv #5903](https://github.com/astral-sh/uv/issues/5903).

## Install

**Runs on macOS.** Not tried on Linux yet. Builds uv with Cargo (Rust toolchain needed).

**1.** Once, in Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

**2.** Paste:

```text
Give me astral-sh/uv with this exact mod: https://github.com/modjolt/uv-tasks/tree/55f6cda6212540762106d9ffe5ba4fc0c87c9645/uv-tasks and nothing else. Use ModJolt from its Claude Code plugin; if ModJolt is not installed, stop and ask me to run /plugin install modjolt --marketplace modjolt/modjolt first. Use a fresh copy of the uv version the mod names. Before the import, run modjolt config install "cargo fetch --locked" and modjolt config build 'cargo build --profile fast-build --offline --locked -p uv --bin uv --target-dir "$MODJOLT_BUILD/target"' in that copy. Show me what the mod changes and stop for my own approval before any third-party code runs. Then open the working app.
```

Nothing from the mod runs until you approve it in your own terminal. The link is pinned to commit `55f6cda6212540762106d9ffe5ba4fc0c87c9645`.

## What it does and does not do

```toml
[tool.uv.tasks]
test = "pytest -q"
lint = ["ruff", "check", "."]
serve = { cmd = "flask run", env = { FLASK_DEBUG = "1" }, help = "Start the server" }
ci = { chain = ["lint", "test"] }
```

- `uv run test -k login` passes the extra arguments to the command.
- `uv run ci` runs each task in order and stops at the first one that fails, with its exit code.
- `uv run` alone lists the tasks, with their help.
- A task runs in the project's environment, from the folder of the `pyproject.toml` that defines it, also when you are in a subfolder.
- In a workspace, the tasks of the current member come first, then those of the root.

**What it does not do.** Tasks do not run in a shell: variables are not expanded, and `&&` or `|` in a command is an error that says what to use instead. There are no task dependencies, parallel runs or file watching. A task wins over an installed command with the same name, but not over `python` or an existing script. An ordinary uv does not know `tool.uv.tasks`: it prints a warning and may skip the other uv settings in that `pyproject.toml`. Keep that in mind before you commit tasks to a project you share.

**Other ways to do this.** [Poe the Poet](https://github.com/nat-n/poethepoet) and [just](https://github.com/casey/just) run tasks without changing uv, and so does a separate tool that is also called [uv-tasks](https://github.com/krzkaczor/uv-tasks). This mod is not related to them. It is for trying tasks inside uv itself.

**Without ModJolt.** It is an ordinary patch. With Rust installed:

```bash
git clone --depth 1 -b 0.13.16 https://github.com/astral-sh/uv.git uv-tasks-app
cd uv-tasks-app
curl -fsSL https://raw.githubusercontent.com/modjolt/uv-tasks/main/uv-tasks/patch.diff | git apply
cargo build --profile fast-build -p uv --bin uv
./target/fast-build/uv --version
```

This builds a separate uv in that folder. The uv you have installed is not changed.

**Tests.** uv's own tests for `uv run`: 124 passed, none failed, including one added for tasks. The patch also has the documentation page and the settings schema. Windows was not tried.

**Create.** Ask Claude to extend this mod and keep these checks. That stays on your machine until you share it.

**Share.** A mod you publish is a community mod under your name. It is not an official ModJolt mod.

## Checks and the tested code

| | Application runtime | Check record |
|---|---|---|
| macOS | Native. | 2026-12-16, on a Mac, with ModJolt 0.4.0-rc.6. Code: uv 0.13.16, mod tree `55f6cda6212540762106d9ffe5ba4fc0c87c9645`. Evidence: `uv-tasks/images/uv-tasks.png` in that tree. Checks: `tasks-run` and `stock-unchanged`. |
| Linux | The app can run on Linux. | Not recorded. |

No Node.js requirement. Builds uv with Cargo (Rust toolchain needed). The checks need Python 3.8 or newer. The download at the top needs neither Rust nor ModJolt.

## Licence

Independent mod, not endorsed by Astral or the uv project; the code change follows uv's MIT OR Apache-2.0 licence ([UPSTREAM-LICENSE](uv-tasks/UPSTREAM-LICENSE)); this repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)).

Made with [ModJolt](https://github.com/modjolt/modjolt). Make the feature. Keep the change. Share the feature, not the fork.
<!-- modjolt:generated end -->
