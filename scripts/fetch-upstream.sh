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

# Upstream is public: fetch anonymously. actions/checkout persists an
# Authorization extraheader scoped to THIS repo; if git reuses it for
# github.com/TelegramMessenger/Telegram-iOS, GitHub answers 404
# "Repository not found" for a repo that exists (run 30). Strip credential
# helpers and the extraheader for every upstream/submodule fetch.
export GIT_TERMINAL_PROMPT=0
anon_git() {
  git -c credential.helper= \
      -c http.https://github.com/.extraheader= \
      -c protocol.version=2 \
      "$@"
}

retry() {
  local attempt=1 delay=5
  until "$@"; do
    if [ "$attempt" -ge 4 ]; then
      echo "error: command failed after $attempt attempts: $*" >&2
      return 1
    fi
    echo "retry $attempt failed, waiting ${delay}s: $*" >&2
    sleep "$delay"
    attempt=$((attempt + 1))
    delay=$((delay * 2))
  done
}

clone_upstream() {
  rm -rf "$DEST.partial"
  anon_git clone --filter=blob:none --no-checkout "$REPO" "$DEST.partial" \
    && mv "$DEST.partial" "$DEST"
}

if [ ! -d "$DEST/.git" ]; then
  mkdir -p "$(dirname "$DEST")"
  retry clone_upstream
fi

cd "$DEST"
# Fallback cache: if a previous tree already contains the pinned commit,
# a transient fetch failure must not kill the build.
if ! retry anon_git fetch --tags origin; then
  if anon_git cat-file -e "$COMMIT^{commit}" 2>/dev/null; then
    echo "warning: upstream fetch failed, using cached tree with pinned commit" >&2
  else
    echo "error: upstream fetch failed and pinned commit not in cache" >&2
    exit 1
  fi
fi
anon_git checkout --detach "$COMMIT"
retry anon_git -c protocol.file.allow=always submodule update --init --recursive

ACTUAL="$(anon_git rev-parse HEAD)"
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
