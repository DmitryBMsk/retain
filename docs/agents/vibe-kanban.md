# Vibe Kanban Integration

How `retain` uses Vibe Kanban alongside Matt Pocock's engineering skills.

## Division of Responsibilities

- **GitHub Issues (`DmitryBMsk/retain`)** are the single source of truth for specs, wayfinder maps, triage, and tickets (`to-spec`, `to-tickets`, `wayfinder`, `triage`). See `docs/agents/issue-tracker.md`.
- **Vibe Kanban** (`vibe_kanban` MCP / local app) manages isolated git worktree workspaces and coding-agent sessions (`start_workspace`, `create_session`, `run_session_prompt`, `list_workspaces`).
- **VK Cloud Issues API note**: Local Vibe Kanban MCP (`list_repos`, `list_workspaces`, `start_workspace`) is active; remote VK Cloud Issues API (`list_organizations`) is not used as the issue tracker for this repo.

## Recommended Vibe Kanban Repository Scripts

Once `/Users/dmitrybakhtin/PythonHome/retain` is registered in Vibe Kanban, configure these scripts (via `update_setup_script` / `update_cleanup_script` or in Repository Settings):

- **Setup script** (runs when initializing a new worktree workspace):
  ```bash
  #!/usr/bin/env bash
  set -euo pipefail
  gh repo set-default DmitryBMsk/retain
  swift package resolve
  ```
- **Cleanup script** (runs when tearing down a workspace):
  ```bash
  #!/usr/bin/env bash
  set -euo pipefail
  rm -rf .build dist
  ```
- **Dev server script**: leave empty — `Retain` is a native macOS app; run manually when needed with `swift build && .build/debug/Retain`.

## Local Toolchain Status

Observed during setup (`2026-12-05`):
- Active developer directory (`xcode-select -p`): `/Library/Developer/CommandLineTools` (Apple Swift `6.4.2`, `MacOSX27.2.sdk`); no `/Applications/Xcode*.app` is installed and `XCTest` is not present in CommandLineTools.
- `swift package resolve` fails at manifest linking (`error: 'retain': Invalid manifest` / `Undefined symbols for architecture arm64: "PackageDescription.Package.__allocating_init(...)"`), so `swift build` and `swift test` cannot run until full Xcode (`15.4+`, selected via `sudo xcode-select -s`) is installed.
- Until Xcode is installed and selected, remove `swift package resolve` from the Vibe Kanban setup script (keep only `gh repo set-default DmitryBMsk/retain`) if creating workspaces immediately.

