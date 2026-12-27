#!/usr/bin/env bash
# Build an unsigned Starkgram iOS IPA on a Mac runner.
#
# Required environment (GitHub Actions secrets, never committed):
#   TELEGRAM_API_ID, TELEGRAM_API_HASH   own values from https://my.telegram.org
# Optional:
#   APP_BUNDLE_ID   bundle id to use when re-signing (documented in the artifact)
#   BUILD_NUMBER    default 1
#
# The build itself uses Telegram's fake codesigning profiles (the official
# unsigned-build pattern), so the intermediate bundle id is the fake one; the
# IPA must be re-signed with your own certificate/bundle id before installing
# (AltStore/SideStore/Sideloadly/ESign). Push notifications will not work with
# a personal api_id: that is the price of having no third-party push relay.
#
# The fake profiles shipped upstream expire (pinned copies: 2026-10-30), after
# which the codesigning step fails with "App Provisioning Profile is expired"
# and a keychain item-not-found error. ci/refresh-fake-codesigning.py therefore
# prepares an ephemeral refreshed copy on the runner (fresh validity dates,
# re-signed with the same bundled self-signed identity, identity verified in
# the keychain before compiling) and Make.py uses that copy instead.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="${UPSTREAM_DIR:-$ROOT/upstream/telegram-ios}"
BUILD_NUMBER="${BUILD_NUMBER:-1}"

case "$BUILD_NUMBER" in
  ''|0|0[0-9]*|*[!0-9]*)
    echo "::error::BUILD_NUMBER must be a positive integer without leading zeros, got: $BUILD_NUMBER" >&2
    exit 1
    ;;
esac

if [ -z "${TELEGRAM_API_ID:-}" ] || [ -z "${TELEGRAM_API_HASH:-}" ]; then
  echo "::error::TELEGRAM_API_ID / TELEGRAM_API_HASH secrets are required. Refusing to build with Telegram's public api_id." >&2
  exit 1
fi

if [ ! -d "$SRC/.git" ]; then
  "$ROOT/scripts/fetch-upstream.sh" "$SRC"
fi

cd "$SRC"

# Ephemeral build configuration generated from secrets; never committed.
python3 - <<'PY'
import json, os
config = {
    "bundle_id": "ph.telegra.Telegraph",
    "api_id": os.environ["TELEGRAM_API_ID"],
    "api_hash": os.environ["TELEGRAM_API_HASH"],
    "team_id": "C67CF9S4VU",
    "is_internal_build": "true",
    "is_appstore_build": "false",
    "appstore_id": "0",
    "app_specific_url_scheme": "tg",
    "premium_iap_product_id": "",
    "enable_siri": False,
    "enable_icloud": False,
}
with open("starkgram-configuration.json", "w") as f:
    json.dump(config, f, indent=2)
print("configuration written (api values not printed)")
PY

# Refresh the expired fake profiles into ./starkgram-codesigning and import +
# verify the signing identity (fails early, before the long compile, if the
# identity is not visible to codesign).
python3 -u "$ROOT/ci/refresh-fake-codesigning.py" \
  --source build-system/fake-codesigning \
  --destination starkgram-codesigning
python3 -u build-system/Make/Make.py \
  --cacheDir="${BAZEL_CACHE_DIR:-$HOME/telegram-bazel-cache}" \
  build \
  --configurationPath="starkgram-configuration.json" \
  --codesigningInformationPath=starkgram-codesigning \
  --configuration=release_arm64 \
  --buildNumber="$BUILD_NUMBER"

mkdir -p "$ROOT/build-output"
# Bazel reports the artifact as bazel-bin/Telegram/Telegram.ipa, where
# bazel-bin and bazel-out are symlinks into the output base. A plain
# `find bazel-out ...` does not descend into a symlinked starting point
# (run #17 compiled all 14,892 actions, then failed to collect the IPA),
# so check the reported path first and follow symlinks in the fallback.
IPA=""
if [ -f "bazel-bin/Telegram/Telegram.ipa" ]; then
  IPA="bazel-bin/Telegram/Telegram.ipa"
else
  # Fallback stays inside bazel-bin (the current configuration only):
  # searching all of bazel-out could collect a stale IPA built for a
  # different configuration and publish it silently.
  IPA="$(find -L bazel-bin -type f -path '*/Telegram/Telegram.ipa' 2>/dev/null | head -1 || true)"
fi
if [ -z "$IPA" ] || [ ! -f "$IPA" ]; then
  echo "::error::Telegram.ipa not found after build (looked in bazel-bin/Telegram and under bazel-bin following symlinks)" >&2
  ls -la bazel-bin/Telegram 2>/dev/null >&2 || true
  exit 1
fi
ASSET="starkgram-build-${BUILD_NUMBER}-by-nikush.ipa"
# Bazel outputs are read-only (0444) and cp propagates that mode, so a
# collected IPA cannot be overwritten later: run #18 compiled fine, then
# the release step died on `cp: build-output/<asset>.ipa: Permission
# denied` copying over the read-only asset this script had just created.
# Remove any previous outputs first (rm needs only a writable directory),
# then make the fresh copies user-writable for the artifact/release steps.
chmod u+w "$ROOT/build-output"
rm -f "$ROOT/build-output/Starkgram-unsigned.ipa" \
      "$ROOT/build-output/$ASSET" \
      "$ROOT/build-output/$ASSET.sha256"
cp "$IPA" "$ROOT/build-output/Starkgram-unsigned.ipa"
cp "$IPA" "$ROOT/build-output/$ASSET"
chmod u+w "$ROOT/build-output/Starkgram-unsigned.ipa" \
          "$ROOT/build-output/$ASSET"
if [ ! -s "$ROOT/build-output/$ASSET" ]; then
  echo "::error::Collected IPA is empty: $ROOT/build-output/$ASSET" >&2
  ls -l "$ROOT/build-output" >&2 || true
  exit 1
fi
if command -v shasum >/dev/null 2>&1; then
  (cd "$ROOT/build-output" && shasum -a 256 "$ASSET" > "$ASSET.sha256")
else
  (cd "$ROOT/build-output" && sha256sum "$ASSET" > "$ASSET.sha256")
fi
chmod u+w "$ROOT/build-output/$ASSET.sha256"
echo "IPA: $ROOT/build-output/Starkgram-unsigned.ipa"
echo "Release asset: $ROOT/build-output/$ASSET (+ $ASSET.sha256)"
ls -lh "$ROOT/build-output/Starkgram-unsigned.ipa" \
       "$ROOT/build-output/$ASSET" \
       "$ROOT/build-output/$ASSET.sha256"
echo "Re-sign with bundle id: ${APP_BUNDLE_ID:-<set APP_BUNDLE_ID>}"
