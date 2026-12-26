# AyuGram iOS

Port iOS **non ufficiale** di tutte le funzioni di AyuGram Desktop, riscritte
in Swift sulla base ufficiale Telegram iOS più recente disponibile.

> Stato: Ghost Mode, cronologia eliminati/modificati con marchi e vista
> versioni, filtri regex, shadow ban, AyuForward media, sponsorizzati/
> storie/streamer/traduttore, aspetto base, ID peer/secondi/inoltri/
> reazioni/dettagli/ripeti/nascondi/conferme/Zalgo, annunci ricerca/News,
> Premium locale, badge icona, screenshot ristrette, controlli GIF,
> Ghost offline/programmati/senza suono/lock/suggerimento storie,
> Message Shot, menu contestuale e composer configurabili, filtri in
> ricerca, sticker recenti 100, tab/compose/badge configurabili, switch
> Material, font da file, icona AyuGram, raggio bolle/avatar, iPad,
> copertina adattiva, webview opzioni/auto-open, popup, pulsante canale,
> admin, solo propri, GIF loop, riduzione rete, Message Shot media/tema
> (patch 0001-0018). NON è ancora
> tutto implementato: la checklist
> completa con stato reale è in [FEATURES.md](FEATURES.md). Una funzione è
> "fatta" solo dopo build IPA e prova su iPhone reale.

## Base scelta e perché

- **Telegram iOS ufficiale**, tag `release-13.5`, commit
  `4334a025cfdfcbf10ed5d98d5f07914797e7c19f` (sorgente pubblica 13.5;
  App Store 13.5.1). Vedi [UPSTREAM.md](UPSTREAM.md) e `upstream.json`.
- Scartati come base: Swiftgram (telefona a casa a ogni avvio verso
  `api.swiftgram.app`/bot/remote-config e non ha ghost/anti-recall),
  mapix3/AyuGram-iOS (relay attivo di default con moderation check su hash
  account, push relay che decifra le notifiche, AI/marketplace via relay),
  Wraithgram (snapshot GPL con extra fuori scope: VLESS, spoof, session
  backup). Nessun relay, telemetria o server terzo in questo progetto.

## Struttura

L'albero upstream completo (~40.500 file, ~850 MB) non è vendorizzato:
`scripts/fetch-upstream.sh` lo scarica al commit pinnato in `upstream.json`,
lo verifica e applica `patches/*.patch` in ordine. Così gli aggiornamenti
Telegram futuri sono: bump del commit, riapplica patch, risolvi conflitti.

- `patches/0001-ayugram-ghost-antirecall.patch` — Ghost Mode (letto messaggi,
  visto storie, online, typing/recording, progresso upload; per account o
  globale), anti-recall/cronologia base, schermata impostazioni AyuGram
  (Impostazioni → Privacy e sicurezza → AyuGram).
- `patches/0002-ayugram-history.patch` — cronologia completa: snapshot
  versioni, marchi eliminato/modificato personalizzabili, semi-trasparenza,
  vista cronologia dal menu, bot/bloccati.
- `patches/0003-ayugram-filters-forward.patch` — filtri regex, shadow ban
  locale, AyuForward (copia con media da chat ristrette/eliminati),
  restrizioni copia/salvataggio rimovibili.
- `patches/0004-ayugram-toggles-ghost.patch` — sponsorizzati, storie,
  streamer mode, Ghost menzioni/reazioni.
- `patches/0005-ayugram-appearance.patch` — bolle senza coda, font
  monospace messaggi, icone Premium locali, sfondi chat off, canali
  simili/anelli storie nascosti, citazioni semplici, avatar squadrati.
- `patches/0006-ayugram-chat-messages.patch` — ID peer, secondi, conteggio
  inoltri, Zalgo, reazioni nascondibili, dettagli/nascondi/ripeti
  messaggio, conferme invio, sticker benvenuto off, condivisione rapida.
- `patches/0007-ayugram-system-media-premium.patch` — annunci ricerca/News,
  avviso link, Premium locale (solo client), badge icona, screenshot/
  salvataggio ristrette, controlli GIF, filtri anteprima chat.
- `patches/0008-...0013-*.patch` — Ghost restante e sistema, Message Shot,
  composer configurabile, filtri in ricerca, menu contestuale
  configurabile/messaggi utente/reazioni-viste, suggerimento Ghost storie.
- `patches/0018-*.patch` — persistenza cronologia salvata senza
  cancellazione automatica (eliminazione solo manuale) e latch
  anti-stall per i download già approvati.
- `patches/0014-...0017-*.patch` — aspetto/tab/font/icona/Material,
  webview/canale/admin/composer/solo propri, rete/Message Shot/sticker/
  Premium/V2.
- `patches/0019-*.patch` — categorie salvataggio cronologia, menu AyuGram
  rifatto con ricerca, localizzazione it/en/ru agganciata alla lingua Telegram.
- `patches/0020-*.patch` — Extra: New Year mode, countdown Live Activity,
  streaks + widget, soglia swipe, trascrizione on-device forzata.
- `patches/0021-*.patch` — sign-in QR/bandiera/transizioni, fix clipping
  sfondo profilo e gifts (gap riordino, regular visual).
- `ci/check.sh` — controlli economici: patch applicabili al commit pinnato,
  scan segreti/relay.
- `ci/build-ipa.sh` + workflow `AyuGram iOS` — build IPA non firmata su
  runner macOS `xcode-27` (Xcode 27.1), solo manuale (`workflow_dispatch`, nessun trigger su push: pubblicare codice non crea build automatiche).

## Segreti richiesti (GitHub Actions, mai nel repo)

- `TELEGRAM_API_ID`, `TELEGRAM_API_HASH`: propri, da https://my.telegram.org.
  Senza, la build si ferma: niente fallback all'api_id pubblico di Telegram.
- Variabile `APP_BUNDLE_ID`: bundle id da usare nella rifirma dell'IPA.

L'IPA prodotta è **non firmata** (profili fake ufficiali) e va rifirmata con
certificato/bundle propri (AltStore/SideStore/Sideloadly/ESign). Con api_id
personale le notifiche push non funzionano: è il prezzo di non avere un
relay push di terzi che decifra le notifiche.

## Licenza

Repo privata. Telegram iOS/AyuGram sono progetti open source con obblighi di
licenza (GPL): prima di distribuire qualsiasi IPA va pubblicato il sorgente
corrispondente, con api_id/bundle propri e senza nome/logo Telegram.
