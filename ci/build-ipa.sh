#!/usr/bin/env bash
# Build an unsigned AyuGram iOS IPA on a Mac runner.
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
with open("ayugram-configuration.json", "w") as f:
    json.dump(config, f, indent=2)
print("configuration written (api values not printed)")
PY

# Refresh the expired fake profiles into ./ayugram-codesigning and import +
# verify the signing identity (fails early, before the long compile, if the
# identity is not visible to codesign).
python3 -u "$ROOT/ci/refresh-fake-codesigning.py" \
  --source build-system/fake-codesigning \
  --destination ayugram-codesigning
python3 -u build-system/Make/Make.py \
  --cacheDir="${BAZEL_CACHE_DIR:-$HOME/telegram-bazel-cache}" \
  build \
  --configurationPath="ayugram-configuration.json" \
  --codesigningInformationPath=ayugram-codesigning \
  --configuration=release_arm64 \
  --buildNumber="$BUILD_NUMBER"

mkdir -p "$ROOT/build-output"
IPA="$(find bazel-out -path '*bin/Telegram/Telegram.ipa' | head -1)"
if [ -z "$IPA" ]; then
  echo "::error::Telegram.ipa not found after build" >&2
  exit 1
fi
cp "$IPA" "$ROOT/build-output/AyuGram-unsigned.ipa"
echo "IPA: $ROOT/build-output/AyuGram-unsigned.ipa"
echo "Re-sign with bundle id: ${APP_BUNDLE_ID:-<set APP_BUNDLE_ID>}"
