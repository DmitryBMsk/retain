#!/usr/bin/env bash
# Create wayfinder:* GitHub labels if missing (idempotent).
# Usage: ./scripts/bootstrap-wayfinder-labels.sh [owner/repo]
set -euo pipefail

REPO="${1:-}"

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI is required" >&2
  exit 1
fi

if [[ -n "$REPO" ]]; then
  owner_repo="$(gh repo view "$REPO" --json nameWithOwner -q .nameWithOwner)"
  label_list=(gh label list --repo "$REPO")
  label_create=(gh label create)
  label_create_repo=(--repo "$REPO")
else
  owner_repo="$(gh repo view --json nameWithOwner -q .nameWithOwner)"
  label_list=(gh label list)
  label_create=(gh label create)
  label_create_repo=()
fi

echo "Wayfinder labels on ${owner_repo}"

existing_labels="$("${label_list[@]}" --limit 500 --json name -q '.[].name')"

label_exists() {
  grep -qxF "$1" <<< "$existing_labels"
}

ensure_label() {
  local name="$1" description="$2" color="$3"
  if label_exists "$name"; then
    echo "  ok  ${name}"
    return 0
  fi
  "${label_create[@]}" "$name" "${label_create_repo[@]}" --description "$description" --color "$color"
  echo "  new ${name}"
}

while IFS='|' read -r name description color; do
  [[ -z "$name" ]] && continue
  ensure_label "$name" "$description" "$color"
done <<'EOF'
wayfinder:map|Wayfinder map and decisions|5319E7
wayfinder:research|Wayfinder research ticket|1D76DB
wayfinder:prototype|Wayfinder prototype ticket|0E8A16
wayfinder:grilling|Wayfinder grilling ticket|FBCA04
wayfinder:task|Wayfinder task ticket|0052CC
EOF

echo "Done."
