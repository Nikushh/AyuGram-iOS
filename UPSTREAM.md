# Versioni upstream

## Telegram iOS (base)

- Repository: https://github.com/TelegramMessenger/Telegram-iOS
- Tag: `release-13.5` (è un tag, non un branch)
- Commit pinnato: `4334a025cfdfcbf10ed5d98d5f07914797e7c19f` (2026-11-30)
- Versione sorgente: **13.5**, Xcode 27.1, Bazel 9.2.0 (`versions.json`)
- Ultima versione App Store rilevata il 2026-12-26: **13.5.1**
  (2026-12-14). La sorgente pubblica corrispondente non è ancora uscita:
  appena Telegram pubblica il tag 13.5.1/13.6 si aggiorna `upstream.json`.

## Riferimento funzioni desktop (attribuzione)

- Repository: https://github.com/AyuGram/AyuGramDesktop
- Branch `dev`, commit `b4ae06c3e4b9831027c863e5dbb0a70fe8b66404`
  (2026-12-15). Cartella `ayu/`: ~151 file, ~72.000 righe C++/Qt.

## Fork valutati e scartati come base (2026-12-26)

- Swiftgram/Telegram-iOS `ce4d535a` (13.5.1): chiamate automatiche a
  `api.swiftgram.app`, bot Swiftgram e remote-config a ogni avvio; nessuna
  funzione ghost/anti-recall.
- Fork iOS di mapix3 `c1656d06`: relay `relay.mapixdev.com` attivo di
  default, moderation/ban remoto con hash account non salati, push relay
  che decifra notifiche, AI/marketplace via relay, anti-tamper anti-fork.
- Wraithgram/ios `1bce7ff3` (13.5): snapshot GPL-2.0 con ghost/anti-delete
  ma anche VLESS/spoof/session-backup fuori scope; non importato.

## Regola di aggiornamento

A ogni nuova versione Telegram iOS: aggiornare `upstream.json`, eseguire
`ci/check.sh`, risolvere eventuali conflitti patch, build IPA e riprova su
iPhone prima di dichiarare le funzioni funzionanti.
