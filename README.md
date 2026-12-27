<p align="center">
  <img src="assets/starkgram-logo.jpg" alt="Starkgram logo" width="220">
</p>

<h1 align="center">Starkgram</h1>

<p align="center">
  <strong>The Telegram client that remembers what others delete.</strong><br>
  Ghost Mode, deleted &amp; edited message history, audio stickers and
  power-user controls — rebuilt natively for iPhone, with Windows and
  Linux on the roadmap. No relay. No telemetry. Your account talks to
  Telegram only.
</p>

<p align="center">
  <a href="https://github.com/Nikushh/Starkgram/releases"><img alt="Download IPA" src="https://img.shields.io/badge/Download-IPA%20releases-e63b3b"></a>
  <a href="FEATURES.md"><img alt="Feature checklist" src="https://img.shields.io/badge/Features-full%20checklist-1e9bff"></a>
  <a href="https://github.com/Nikushh/Starkgram/stargazers"><img alt="Star Starkgram" src="https://img.shields.io/github/stars/Nikushh/Starkgram?style=social"></a>
</p>

> ⭐ **If Starkgram is the client you always wanted, star the repo** —
> it is the fastest way to help other people find it.

> **Honest status:** Starkgram iOS is in active development. Patches
> `0001`–`0037` are integrated in code on the official Telegram iOS
> 13.5 base, but the current tree has **not yet been verified on a
> real iPhone**. Features are marked `[~]` in [FEATURES.md](FEATURES.md),
> not complete, until an IPA build and on-device test prove them.
> No fake claims, no screenshots of things that do not work yet.

## Why Starkgram?

- 👻 **Ghost Mode** — read messages and stories without sending
  "seen", hide online status, typing and upload progress, per account
  or globally, with per-option locks and scheduled/silent sending.
- 🕘 **Deleted &amp; edited history** — deleted messages stay in chat
  with a customizable mark, edited messages keep every previous
  version. Saving is selectable per chat category (private, bots,
  groups, supergroups, channels, blocked, own); a category that is
  off saves nothing at all. Saved history is browsable **by chat** in
  Data &amp; cache and is only ever deleted by you, manually.
- 🎧 **Animated stickers with audio** — create 512×512, max-3-second
  audio stickers in-app, organise them in local albums, and hear them
  on tap. Other clients just see a normal muted animated sticker.
- 🔁 **Repeat send up to 999** — plus a format/font toolbar that
  applies bold, italic, spoiler, monospace and more to the whole
  message, with a stop button and progress.
- 🏷️ **Profile badge** — shown only on a verified recent Starkgram
  signal (never a false "not using Starkgram" claim), with an opt-in
  `Starkgram🎧` bio marker you add yourself.
- ⬆️ **Update button** — Settings → Starkgram → *Check for updates*
  queries this repository's public
  [GitHub Releases](https://github.com/Nikushh/Starkgram/releases)
  when you tap it. No token, no telemetry, no background polling.
- 🚫 **No third-party relay, ever** — audited forks that phone home to
  their own API/relay were rejected as a base. Starkgram talks to
  Telegram only. The price is honest too: push notifications do not
  work with a personal `api_id`, because there is no relay decrypting
  them for you.
- 🎨 **Your chat, your rules** — StarkForward from restricted chats,
  regex filters and local shadow ban, appearance controls, custom
  fonts, local Premium unlocks, Message Shot, streaks with Home/Lock
  Screen widgets, New Year mode, QR sign-in, on-device voice
  transcription, and a searchable settings menu in Italian, English
  and Russian following Telegram's language.

## Platforms

| Feature | iOS | Windows | Linux |
| --- | --- | --- | --- |
| Ghost Mode (read/story/online/typing) | 🚧 in code, device test pending | 🗓️ planned | 🗓️ planned |
| Deleted &amp; edited history + by-chat browser | 🚧 in code, device test pending | 🗓️ planned | 🗓️ planned |
| Audio stickers (≤3s) + albums | 🚧 in code, device test pending | 🗓️ planned | 🗓️ planned |
| Format toolbar + repeat send ×999 | 🚧 in code, device test pending | 🗓️ planned | 🗓️ planned |
| Profile badge (verified signal only) | 🚧 in code, device test pending | 🗓️ planned | 🗓️ planned |
| In-app update check button | 🚧 in code, device test pending | 🗓️ planned | 🗓️ planned |
| Starkgram icon + branding | 🚧 in code, device test pending | 🗓️ planned | 🗓️ planned |
| Download | [GitHub Releases](https://github.com/Nikushh/Starkgram/releases) (unsigned IPA) | — | — |

Windows and Linux are roadmap targets, not downloads: nothing is
claimed for them until a build exists and is tested. The full,
honest per-feature checklist with limits is in
[FEATURES.md](FEATURES.md).

## Install (iOS)

1. Download the latest `starkgram-build-<n>-by-nikush.ipa` and its
   `.sha256` from
   [GitHub Releases](https://github.com/Nikushh/Starkgram/releases).
2. The IPA is **unsigned**: re-sign it with your own certificate and
   bundle ID (AltStore, SideStore, Sideloadly, ESign, …) and install.
3. Installing over a previous Starkgram build keeps your data: the
   bundle ID is unchanged and pre-rename settings, folders and saved
   history are migrated automatically on first launch.
4. In the app: Settings → Starkgram → **Check for updates** tells you
   when a newer release exists. iOS cannot auto-install a sideloaded
   IPA, so download + re-sign remains a manual step.

> ⚠️ **Embedded credentials:** a published IPA contains the builder's
> Telegram `api_id`/`api_hash`, and anyone who downloads it can extract
> them. If you fork Starkgram, build with your own credentials from
> <https://my.telegram.org>, keep them in GitHub Actions secrets
> (`TELEGRAM_API_ID`, `TELEGRAM_API_HASH`, variable `APP_BUNDLE_ID`),
> and treat credentials in any IPA you distribute as public.

## How it is built

- **Base:** official Telegram iOS, tag `release-13.5`, pinned commit
  `4334a025cfdfcbf10ed5d98d5f07914797e7c19f`. See
  [UPSTREAM.md](UPSTREAM.md) and `upstream.json`.
- The full upstream tree (~40,500 files) is not vendored:
  `scripts/fetch-upstream.sh` downloads it at the pinned commit,
  verifies it, and applies `patches/*.patch` in order (`0001`–`0037`).
- Builds are **manual dispatch only** (`Starkgram iOS` workflow:
  `check` = patch/secret checks on Linux, `build` = unsigned IPA +
  GitHub Release on macOS). Pushing code never starts a build.
- `ci/check.sh` verifies every patch applies cleanly to the pinned
  upstream and scans for plaintext secrets and relay/telemetry
  endpoints.

## Known limits

- Push notifications do not work with a personal `api_id` (no relay).
- Local Premium is client-side only; Telegram's servers still enforce
  the real limits.
- Secret chats are always excluded from saved history; messages
  deleted or edited while Starkgram is closed cannot be recovered.
- Saved history has no automatic deletion: storage grows until you
  clean it up manually.
- Widgets/Live Activity depend on app-group entitlements surviving
  re-signing. Everything above needs on-device verification.

## License and attribution

This is an unofficial project, not affiliated with Telegram or AyuGram.
Telegram iOS and AyuGram Desktop are open-source projects under the GPL;
this repository's patches are distributed under the same terms, and any
distributed IPA must be accompanied by the corresponding source, built
with your own `api_id` and bundle ID, without Telegram's name or logo.
