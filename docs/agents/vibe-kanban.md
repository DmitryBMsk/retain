# Vibe Kanban Integration

How `retain` uses Vibe Kanban alongside Matt Pocock's engineering skills.

## Division of Responsibilities

- **GitHub Issues (`DmitryBMsk/retain`)** are the single source of truth for specs, wayfinder maps, triage, and tickets (`to-spec`, `to-tickets`, `wayfinder`, `triage`). See `docs/agents/issue-tracker.md`.
- **Vibe Kanban** (`vibe_kanban` MCP / local app) manages isolated git worktree workspaces and coding-agent sessions (`start_workspace`, `create_session`, `run_session_prompt`, `list_workspaces`).
- **Remote Server / Boards**: The local Vibe Kanban app connects to the self-hosted remote server on `localhost:3000` (Docker Compose) for organizations and project boards (`list_organizations`, `list_projects`, `list_issues`). GitHub Issues remain canonical; one-way mirroring to a Vibe Kanban board is optional via `gh_to_vk.py --repo DmitryBMsk/retain`.

## Recommended Vibe Kanban Repository Scripts

Once the repo root is registered in Vibe Kanban, configure these scripts (via `update_setup_script` / `update_cleanup_script` or in Repository Settings):

- **Setup script** (runs when initializing a new worktree workspace):
  ```bash
  #!/usr/bin/env bash
  set -euo pipefail
  if [ "$(git config remote.origin.gh-resolved 2>/dev/null || true)" != "base" ]; then
    gh repo set-default DmitryBMsk/retain
  fi
  if [ "$(xcode-select -p 2>/dev/null || true)" != "/Library/Developer/CommandLineTools" ]; then
    swift package resolve
  else
    echo "Skipping swift package resolve: CommandLineTools active (full Xcode 15.4+ required)" >&2
  fi
  ```
- **Cleanup script**: leave empty. Vibe Kanban `0.1.47` chains `cleanup_script` after successful coding turns while the workspace is still active, so deleting `.build` or `dist` would discard SwiftPM checkouts, build caches, and `dist/Retain.app` before review.
- **Dev server script**: leave empty — `Retain` is a native macOS app; run manually when needed with `swift build && .build/debug/Retain`.

## Swift Toolchain Requirement

- Full **Xcode 15.4+** (selected via `sudo xcode-select -s`) is required to run `swift package resolve`, `swift build`, and `swift test` (`Tests/RetainTests/` depends on `XCTest`, which is not included in `/Library/Developer/CommandLineTools`).
