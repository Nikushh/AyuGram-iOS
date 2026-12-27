# Starkgram iOS

An unofficial iOS port of the AyuGram Desktop feature set, rewritten in
Swift on top of the official Telegram iOS client.

> **Project status:** patches `0001`–`0036` are integrated in code, but the
> current tree has **not yet been compiled into an IPA or tested on a real
> iPhone**. Features are therefore marked `[~]` in
> [FEATURES.md](FEATURES.md), not complete. A feature only counts as done
> after a successful IPA build and on-device verification.

## Base and design choices

- **Official Telegram iOS**, tag `release-13.5`, pinned commit
  `4334a025cfdfcbf10ed5d98d5f07914797e7c19f` (public source 13.5; the App
  Store build at the time of pinning was 13.5.1, whose source had not been
  published yet). See [UPSTREAM.md](UPSTREAM.md) and `upstream.json`.
- AyuGram Desktop is a C++/Qt client, so its code cannot be compiled for
  iOS. Every feature here is a Swift reimplementation on the official
  Telegram iOS base, with desktop-only interactions adapted to iOS
  equivalents.
- Existing iOS forks were audited and rejected as a base: Swiftgram
  (phones home to its own API/bot/remote-config and has no Ghost Mode or
  anti-recall), mapix3/AyuGram-iOS (third-party relay enabled by default,
  remote moderation checks, a push relay that decrypts notifications,
  AI/marketplace through the relay), and Wraithgram (GPL snapshot with
  out-of-scope extras such as VLESS, spoofing and session backup).
- **No third-party relay, telemetry or extra server is used by this
  project.** The app talks to Telegram only, plus the on-device services
  explicitly described below and, only when the user taps
  "Check for updates" in Starkgram settings, the public GitHub
  Releases API of this repository (no token, no telemetry, no
  background polling).

## Features

The complete, honest checklist with per-feature status and limits is in
[FEATURES.md](FEATURES.md). In summary, the patches currently implement:

### Ghost Mode

- Per-account or global granular options: do not send message read
  receipts, story views, online status, typing/recording activity, or
  upload progress; mention/reaction read contents are suppressed too.
- Send offline after having been online, scheduled sending in Ghost Mode
  (12-second delay, as on Desktop), silent sending (never / in Ghost Mode
  / always), per-option locks, a Ghost suggestion before opening a story,
  and quick Ghost/Streamer toggles in the Starkgram settings.

### Deleted and edited message history

- Deleted messages are kept in chat with a customizable mark and optional
  translucency; edited messages keep their previous versions, viewable
  from the message context menu (Starkgram History).
- Saving is selectable **per chat category**: private chats, bots,
  groups, supergroups, channels, blocked users, and your own messages /
  Saved Messages. Turning a category off means its deleted/edited
  messages are **not saved anywhere** — no store entry, no marker, no
  media protection — and behave exactly like stock Telegram. Secret
  chats are always excluded.
- Saved history persists across app restarts in a per-account file in
  Application Support. There is **no automatic deletion**: no caps, no
  TTL, no pruning. Entries stay until you delete them manually (single
  message from the history view, or everything from Starkgram settings,
  always with confirmation), remove the account, or clear the app data.
  Storage therefore grows until you clean it up.
- **Saved history by chat** (Starkgram settings → Data & cache, searchable
  in the Starkgram menu): chats with saved deleted/edited messages ordered
  by type — private, bots, groups, supergroups, channels, then blocked
  and own (Saved Messages) when present — with per-chat deleted/edited
  counts. Opening a chat lists its saved messages; delete a single
  message or the chat's whole saved history, always with confirmation
  and counts. Manual deletion also removes the Starkgram marker from
  messages still in the local database. Not yet compiled/device-tested
  for this increment.
- Regex message filters (chat, chat-list previews, global search
  results) and a local shadow ban.

### Forwarding and restrictions

- **AyuForward**: forward from restricted chats and from kept deleted
  messages by copying as a new message with media (photo, video, file,
  voice, round video, GIF, sticker; albums, captions and entities kept).
  Secret media, view-once/TTL media, paid content, polls and dice are
  excluded.
- Copy/save restrictions can be lifted in the message menu, with a
  separate toggle for screenshots/saving from restricted chats and
  gallery (secret, view-once and paid content stay blocked).

### Appearance and chat

- Bubble tails off, adjustable bubble radius, square/adjustable avatars,
  simple quotes, chat wallpapers off, similar channels and story rings
  hidden, monospace message font, custom `.ttf`/`.otf` message font from
  a local file, Material-style switches, Premium app icons unlocked
  locally, a proprietary Starkgram alternate app icon, adaptive cover
  color from cache, larger link-preview thumbnails, iPad chat-width
  presets.
- Peer IDs in profiles, seconds in message timestamps, forward counts,
  Zalgo filter, reactions hideable per chat type, message details /
  hide / repeat, messages-by-user search, reactions/views/forwards row,
  send confirmations for stickers/GIFs/voice/round video, welcome
  sticker off, quick-share hidden, Message Shot (image of a message with
  share/copy/save, cached media, theme modes).

### Menus, composer, media and system

- The Starkgram settings menu is rebuilt from scratch into ordered
  categories with **function search**, and follows the **language chosen
  in Telegram** (Italian, English and Russian are complete; other
  Telegram languages fall back to English for now).
- Configurable context-menu entries (Starkgram and native), hideable
  composer buttons, attachment/emoji popup toggles, hideable
  Contacts/Calls/News tabs and compose button, hideable Settings rows,
  channel bottom-button modes, admin-management shortcut, bot webview
  options (fullscreen, wider, Android user-agent spoof, auto-open).
- Sponsored messages blocked in chat, gallery, search and News; stories
  strip hidden; app-icon/tab/chat-row/folder badges hideable; All-chats
  folder hideable; crash-report toggle; network reduction (no sponsored
  media, auto-download only up to 1 MB and never for unknown sizes, no
  predownload — manual downloads and streaming are never limited, and an
  approved download is never interrupted or restarted by the gate).
- GIF seek/play-pause and loop toggle, recent stickers up to 100 with a
  persistent local merge, own emoji/stickers only, hide other users'
  Premium status, translator toggle mirroring Telegram/Apple settings,
  streamer mode (recent-apps preview cover and in-app notification
  previews off).

### Format toolbar, audio stickers and profile badge (patch 0027)

- **Format toolbar** (toggle in Starkgram settings): a row above the
  composer with every Telegram text style — bold, italic, underline,
  strikethrough, spoiler, monospace, quote, code block — applied to
  the **whole written message**, plus repeat send: the same message
  from 1 to 999 times, dispatched sequentially with a stop button
  and a confirmation for high counts. Telegram rate limits still
  apply; a refused send stops the sequence.
- **Animated stickers with audio**: created only in the in-app
  sticker editor when enabled (max 3 seconds, the official Telegram limit, 512x512, VP9 + Opus).
  An in-file marker plus the document filename identify them; other
  clients see a normal muted animated sticker, Starkgram plays the
  audio on tap after strict validation. Normal videos, GIFs and
  other people's stickers are never treated as audio stickers.
  Audio stickers can be organised in local **albums** (create,
  rename, delete, move; destination album chosen at creation) and
  resent from the album picker in chat. Whether Telegram's servers
  accept sticker documents with an audio track must be verified on
  device; duration already matches the official 3-second limit.
- **Profile badge**: your own badge is a local toggle. For other
  users Telegram does not reveal which app they are using and
  Starkgram has no server or relay, so there is no live "using
  Starkgram right now" signal: the active badge appears only with a
  recent verified Starkgram signal (an audio sticker received in the
  last 15 minutes), known Starkgram users without a recent signal get
  an honest "no recent signal" text, and an opt-in bio marker
  (`Starkgram🎧`, added by the user themselves) can identify Starkgram
  users. Unknown users show nothing.

### Local Premium

Client-side Premium features are unlocked locally for your own account.
This only affects the client: Telegram's servers still enforce the real
limits (Premium emoji, large uploads, transcription quotas, download
speed, status, and so on).

### Extras (each individually toggleable)

- **New Year mode** — frosted glass, northern lights above the chat
  list, winter tab icons, shake the phone in the chat list to make it
  snow.
- **New Year countdown** — a Live Activity / Dynamic Island countdown
  during the last hour before local midnight, with optional Lunar New
  Year and Nowruz variants.
- **Streaks** — local, per-account streaks for private chats, Home
  Screen and Lock Screen widgets showing who to message today, and
  in-chat restore until midnight if a streak ends. No server; counting
  starts when the feature is enabled.
- **Sign-in** — visible QR-code sign-in, tap-the-flag country choice,
  smooth phone-number → code → password transitions.
- **Transcription** — voice messages transcribed on device without
  Telegram Premium; when enabled it never falls back to a server.
- **Chats** — seconds in timestamps and a configurable swipe threshold
  to prevent accidental chat actions.
- Fixes for channel/profile backgrounds spilling past rounded corners,
  gaps after rearranging gifts, and regular visual gifts missing from
  the list until upgraded.

## Known limits

- **Push notifications do not work** with a personal `api_id`: there is
  deliberately no third-party push relay decrypting notifications.
- Streamer mode cannot hide push/lock-screen notifications, regex
  filters cannot cover push notifications, and notification delay is
  server-side. These are iOS/server limits without a relay; there are no
  fake toggles for them.
- Widgets and the countdown Live Activity depend on app-group/extension
  entitlements surviving re-signing; verify on device.
- Some settings rows are not individually configurable yet, the custom
  font applies to message text only, and a few surfaces (Material
  switches, avatar radius) are partial. Details in
  [FEATURES.md](FEATURES.md).

## Repository structure

The full upstream tree (~40,500 files, ~850 MB) is not vendored.
`scripts/fetch-upstream.sh` downloads it at the commit pinned in
`upstream.json`, verifies it, and applies `patches/*.patch` in order.
Updating to a new Telegram release means: bump the pinned commit,
re-apply the patches, resolve conflicts, rebuild, and re-test on device
before calling anything working.

- `patches/0001-*.patch` — Ghost Mode, anti-recall base, Starkgram settings.
- `patches/0002-*.patch` — full deleted/edited history, marks, history view.
- `patches/0003-*.patch` — regex filters, shadow ban, AyuForward, copy/save.
- `patches/0004-*.patch` — sponsored/stories/streamer toggles, Ghost read contents.
- `patches/0005-*.patch` — appearance basics.
- `patches/0006-*.patch` — peer IDs, seconds, forwards, Zalgo, message actions.
- `patches/0007-*.patch` — search/News ads, local Premium, badge, GIF controls.
- `patches/0008-*.patch`–`0013-*.patch` — remaining Ghost options, Message
  Shot, configurable menus/composer, filters in search.
- `patches/0014-*.patch`–`0017-*.patch` — tabs/font/icon/Material, webview,
  channel/admin, network reduction, Message Shot media/themes, stickers.
- `patches/0018-*.patch` — saved-history persistence with manual-only
  deletion, download anti-stall latch.
- `patches/0019-*.patch` — per-category history saving, redesigned
  searchable Starkgram menu, Telegram-language localization.
- `patches/0020-*.patch` — New Year mode/countdown, streaks/widgets,
  on-device transcription, swipe threshold.
- `patches/0021-*.patch` — QR sign-in, flag country choice, profile/gift fixes.
- `patches/0022-*.patch` — runtime winter tab icons, New Year overlay on
  the V2 chat list, Live Activity plist entry, gift-tile clipping.
- `patches/0035-*.patch` — saved history by chat in Data & cache
  (per-type chat list, single-message and per-chat manual deletion).
- `ci/check.sh` — cheap checks: patches apply to the pinned upstream,
  secret scan, relay/telemetry endpoint scan.
- `ci/build-ipa.sh` and the `Starkgram iOS` workflow — unsigned IPA build
  on a macOS `xcode-27` runner (Xcode 27.1), **manual dispatch only**
  (`workflow_dispatch`; pushing code never starts a build).

## Building

You need your **own** Telegram API credentials from
<https://my.telegram.org>. Store them as GitHub Actions repository
secrets — never commit them, never paste them into issues, pull requests
or chat:

- Secret `TELEGRAM_API_ID`
- Secret `TELEGRAM_API_HASH`
- Variable `APP_BUNDLE_ID` — the bundle ID to use when re-signing

Without the secrets the build refuses to run; there is no fallback to
Telegram's public `api_id`. Repository secrets are not visible in this
public repository: GitHub only exposes their names to people with access
to the repository settings, and their values cannot be read back after
being saved, not even by the owner. Forks must configure their own
secrets; a fork's workflow runs never receive this repository's secrets.

Then run the `Starkgram iOS` workflow manually from the Actions tab:
`check` runs the cheap Linux checks, `build` produces the unsigned IPA
on macOS. Builds are manual on purpose — batch changes instead of
burning CI minutes/credits on every push.

The IPA is **unsigned** (official fake codesigning profiles) and must be
re-signed with your own certificate/bundle ID (AltStore, SideStore,
Sideloadly, ESign, …) before installing.

### IPA releases and embedded credentials — read this

When a manual `build` run succeeds, the workflow also publishes the IPA
as a GitHub Release asset (`starkgram-build-<build_number>-by-nikush.ipa`,
tag `starkgram-build-<build_number>-by-nikush`) with a SHA-256
checksum file.

**The IPA contains the builder's `api_id`/`api_hash` embedded in the
app.** Anyone who downloads that IPA can extract those credentials from
it. That is unavoidable for a Telegram client build: the credentials
have to ship inside the binary. Consequences:

- If you build with your personal credentials and publish the IPA, treat
  those credentials as public. Use a dedicated Telegram app registration
  for builds you distribute, and be ready to revoke/rotate it.
- If you want your credentials to stay secret, do not distribute an IPA
  built with them: build locally/for yourself, or let every user build
  with their own credentials from this source.
- Never commit credentials to the repository itself. The secret scan in
  `ci/check.sh` blocks plaintext `api_id`/`api_hash` values, private
  keys, tokens and credential-bearing URLs.

To rotate credentials safely: create a new pair first, update the
repository secrets, rebuild, and only then revoke the old pair —
revoking first breaks every already-built IPA that embeds it.

## Checking for updates

Starkgram settings include a searchable **Check for updates** button
(localized following Telegram's language: Italian/English/Russian).
Tapping it queries this repository's public GitHub Releases, compares
the latest `starkgram-build-<n>-by-nikush` release (legacy
`ayugram-build-<n>-by-nikush` tags are also recognised) with the
installed build number, and reports up-to-date / new version available
(with a button opening the release page to download the IPA) / error /
no releases yet. iOS cannot auto-install a sideloaded IPA, so the
download is then re-signed and installed as usual. The bundle ID is
intentionally unchanged by the Starkgram rename so installing over the
previous build keeps app data.

## License and attribution

This is an unofficial project, not affiliated with Telegram or AyuGram.
Telegram iOS and AyuGram Desktop are open-source projects under the GPL;
this repository's patches are distributed under the same terms, and any
distributed IPA must be accompanied by the corresponding source, built
with your own `api_id` and bundle ID, without Telegram's name or logo.
