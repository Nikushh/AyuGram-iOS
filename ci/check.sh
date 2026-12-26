#!/usr/bin/env bash
# Cheap preliminary checks (Linux): patches apply cleanly to the pinned
# upstream, no secrets or third-party relay/telemetry endpoints in our files.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "== secret / relay scan (our files only) =="
if grep -RInE 'api_hash[[:space:]]*[:=][[:space:]]*"?[0-9a-f]{16,}|workers\.dev|relay\.|api\.swiftgram|mapixdev' \
    --exclude-dir=upstream --exclude=check.sh . ; then
  echo "error: possible secret or third-party relay endpoint found" >&2
  exit 1
fi
echo "clean"

echo "== patch apply check against pinned upstream =="
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
COMMIT="$(python3 -c 'import json; print(json.load(open("upstream.json"))["telegram_ios"]["commit"])')"
REPO="$(python3 -c 'import json; print(json.load(open("upstream.json"))["telegram_ios"]["repository"])')"
git clone --quiet --filter=blob:none --no-checkout "$REPO" "$TMP/telegram-ios"
cd "$TMP/telegram-ios"
git checkout --quiet --detach "$COMMIT"
for patch in "$ROOT"/patches/*.patch; do
  [ -e "$patch" ] || continue
  echo "checking $(basename "$patch")"
  git apply --check "$patch"
  git apply "$patch"
done
echo "all patches apply cleanly to $COMMIT"
