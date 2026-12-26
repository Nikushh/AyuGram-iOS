#!/usr/bin/env bash
# Cheap preliminary checks (Linux): patches apply cleanly to the pinned
# upstream, no secrets or third-party relay/telemetry endpoints in our files.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "== secret scan (all our files, docs included) =="
# Plaintext credentials are secrets wherever they appear, documentation
# included, so this scan has no documentation exemption. check.sh itself is
# scanned too: the patterns below are written so they cannot match their own
# source text. Only file names are printed on a hit (grep -l), never the
# matching line, so a real credential cannot leak into public CI logs.
# Treat any hit as a real leak until proven otherwise, rotate the
# credential, and purge it from history before publishing.
secret_patterns=(
  # api_hash assigned a hex value (real hashes are 32 hex chars)
  'api[_-]?hash[[:space:]]*[:=][[:space:]]*["'"'"']?[0-9a-f]{16,}'
  # api_id assigned a numeric value (references like ${{ secrets.X }} or
  # os.environ[...] do not match: a literal digit run is required)
  '(telegram[_-]?)?api[_-]?id[[:space:]]*[:=][[:space:]]*["'"'"']?[0-9]{5,}'
  # private keys
  'BEGIN (RSA |EC |OPENSSH )?PRIVATE KE[Y]'
  # GitHub tokens
  '(gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,})'
  # credentials embedded in URLs
  'https?://[^/[:space:]:@]+:[^/[:space:]@]+@'
)
for pattern in "${secret_patterns[@]}"; do
  if grep -RIlEi "$pattern" --exclude-dir=upstream --exclude-dir=.git . ; then
    echo "error: possible plaintext credential found (pattern: $pattern)" >&2
    exit 1
  fi
done
echo "clean"

echo "== relay / telemetry endpoint scan (code, config, patches, scripts) =="
# Markdown docs are excluded here only: README/UPSTREAM/FEATURES legitimately
# name the rejected forks' endpoints (api.swiftgram.app, relay.mapixdev.com)
# as audit evidence. Executable code, config, patches and scripts are all
# scanned. "relay" must look like a hostname (relay.<domain>.<tld>) so prose
# such as "...no third-party push relay." in a script comment does not trip
# the check, while a real relay endpoint still does.
if grep -RInE 'workers\.dev|relay\.[a-z0-9-]+\.[a-z]{2,}|api\.swiftgram|mapixdev' \
    --exclude-dir=upstream --exclude-dir=.git --exclude='*.md' \
    --exclude=check.sh . ; then
  echo "error: possible third-party relay/telemetry endpoint found" >&2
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
