<!-- modjolt:generated start -->

# astral-sh/uv: I want to define tasks in pyproject.toml and run them with uv run, like npm…

**Author not named**

A community mod. Not reviewed by ModJolt. Not endorsed by uv.

I want to define tasks in pyproject.toml and run them with uv run, like npm scripts: [tool.uv.tasks] with plain commands, lists, environment variables and chains (astral-sh/uv#5903)

No evidence has been approved.

## Use

**1.** Once, in Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

**2.** There is no link to paste. The request appears when the mod is published. Until then this copy is the mod.

To run it yourself: approve it in your own terminal, then `modjolt use`.

Nothing from the mod runs until you approve it in your own terminal. ModJolt is tested with Node.js 20, 22 and 24.

## Share

Nothing is sent until you approve a publish plan in your own terminal. The repository would be under your GitHub account. The description would not call it an official ModJolt mod.

## Where it runs, and what was checked

| | Application runtime | Check record |
|---|---|---|
| macOS | Native. The checks ran the app on the host. | Code: commit `8787597ab484` (from tag `0.13.16`), mod content `8104b49dde40`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: tasks-run passed, stock-unchanged passed. Date: 2026-12-16. ModJolt 0.4.0-rc.6. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it.

## What it does and does not do

It changes these files of astral-sh/uv at commit `8787597ab484` (from tag `0.13.16`):

- `crates/uv-project-commands/src/lib.rs`
- `crates/uv-project-commands/src/run.rs`
- `crates/uv-project-commands/src/tasks.rs`
- `crates/uv-settings/src/lib.rs`
- `crates/uv-settings/src/settings.rs`
- `crates/uv-workspace/src/lib.rs`
- `crates/uv-workspace/src/pyproject.rs`
- `crates/uv-workspace/src/tasks.rs`
- `crates/uv/src/lib.rs`
- `crates/uv/tests/project/run.rs`
- `docs/concepts/projects/run.md`
- `uv.schema.json`

| Check | What it shows | Command |
|---|---|---|
| `tasks-run` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/tasks-run.sh"` |
| `stock-unchanged` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/stock-unchanged.sh"` |

Flagged by the automatic screen (shown again before you approve):

- runs other programs or evaluates code (crates/uv-project-commands/src/run.rs)

It does not touch your existing copies of uv or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package hosts, pinned by the lock file, and runs nothing; the rest of the install and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [astral-sh/uv](https://github.com/astral-sh/uv), Apache-2.0 and MIT; its licence files: [UPSTREAM-LICENSE-APACHE](UPSTREAM-LICENSE-APACHE) (`LICENSE-APACHE`), [UPSTREAM-LICENSE-MIT](UPSTREAM-LICENSE-MIT) (`LICENSE-MIT`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- Independent of the astral-sh/uv project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
