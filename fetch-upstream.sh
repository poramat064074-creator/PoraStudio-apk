#!/usr/bin/env bash
set -euo pipefail

REPO="https://github.com/appdevforall/CodeOnTheGo.git"
COMMIT="e4530964e425c81a6fd1ec251bc4df206b9efeab"
DEST="${1:-CodeOnTheGo-PoraBuilder}"

echo "This clones the full upstream IDE repository; it is very large."
git clone --filter=blob:none --no-checkout "$REPO" "$DEST"
git -C "$DEST" checkout "$COMMIT"
echo
echo "Upstream checked out at:"
git -C "$DEST" rev-parse HEAD
echo
echo "Next: follow ../LICENSE-COMPLIANCE.md and ../INTEGRATION_CHECKLIST.md"
