# Wayfinder Labels

Used by `/wayfinder`. `gh issue create --label` requires labels to exist on the repo first.

| Label | Role |
| ----- | ---- |
| `wayfinder:map` | Single map issue (Notes / Decisions-so-far / Fog) |
| `wayfinder:research` | Research ticket |
| `wayfinder:prototype` | Prototype ticket |
| `wayfinder:grilling` | Grilling ticket |
| `wayfinder:task` | Task ticket |

## Bootstrap

On a new fork, provision labels once (safe to re-run):

```bash
./scripts/bootstrap-wayfinder-labels.sh
# or: ./scripts/bootstrap-wayfinder-labels.sh DmitryBMsk/retain
```

Requires `gh` authentication. Confirm the target with `gh repo view --json nameWithOwner` before creating issues.
