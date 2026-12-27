#!/usr/bin/env bash
# Fetch the pinned official Telegram iOS source (see upstream.json) into
# upstream/telegram-ios and apply the Starkgram patches on top.
# The full upstream tree (~40k files, ~850 MB) is not vendored in this repo:
# it is fetched at the exact pinned commit, verified, and patched. This keeps
# updates maintainable: bump upstream.json, re-apply patches, fix conflicts.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="${1:-$ROOT/upstream/telegram-ios}"
COMMIT="$(python3 -c 'import json; print(json.load(open("'"$ROOT"'/upstream.json"))["telegram_ios"]["commit"])')"
REPO="$(python3 -c 'import json; print(json.load(open("'"$ROOT"'/upstream.json"))["telegram_ios"]["repository"])')"

if [ ! -d "$DEST/.git" ]; then
  mkdir -p "$(dirname "$DEST")"
  git clone --filter=blob:none "$REPO" "$DEST"
fi

cd "$DEST"
git fetch --tags origin
git checkout --detach "$COMMIT"
git submodule update --init --recursive

ACTUAL="$(git rev-parse HEAD)"
if [ "$ACTUAL" != "$COMMIT" ]; then
  echo "error: upstream commit mismatch: $ACTUAL != $COMMIT" >&2
  exit 1
fi

# Apply Starkgram patches in order. Skip patches already applied.
for patch in "$ROOT"/patches/*.patch; do
  [ -e "$patch" ] || continue
  if git apply --reverse --check "$patch" >/dev/null 2>&1; then
    echo "already applied: $(basename "$patch")"
  else
    echo "applying: $(basename "$patch")"
    git apply "$patch"
  fi
done

echo "Upstream ready at $DEST ($COMMIT) with Starkgram patches applied."
