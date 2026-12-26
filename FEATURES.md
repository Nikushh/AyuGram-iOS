# Funzioni AyuGram da portare su iOS

Elenco completo rilevato da AyuGram Desktop (README, documentazione e
impostazioni AyuGram). Stato: `[ ]` da fare, `[~]` integrata nel codice ma
non ancora provata su iPhone, `[x]` completata e provata su iPhone reale.
Le funzioni legate al desktop sono adattate all'equivalente iOS indicato
tra parentesi. Obiettivo: completare TUTTA la checklist, blocco per blocco.

## Ghost Mode (per account, anche globale)
- [~] Non inviare "letto" per i messaggi (patch 0001, da provare su iPhone)
- [~] Non inviare "visto" per le storie (patch 0001, da provare su iPhone)
- [~] Non inviare stato online (patch 0001, da provare su iPhone)
- [~] Non inviare progresso upload (patch 0001, da provare su iPhone)
- [~] Non inviare sta scrivendo/registrando (patch 0001, da provare su iPhone)
- [ ] Invia offline dopo essere stato online
- [~] Segna come letto dopo un'azione (toggle presente; menzioni/reazioni Ghost soppresse patch 0004, da provare)
- [ ] Invio tramite messaggi programmati in Ghost Mode
- [ ] Invio senza suono (mai / in Ghost Mode / sempre)
- [ ] Suggerisci Ghost Mode prima di vedere una storia
- [ ] Blocco (lock) delle singole opzioni Ghost
- [~] Toggle Ghost (Impostazioni → Privacy e sicurezza → AyuGram; scorciatoia rapida da fare)

## Cronologia messaggi e anti-recall
- [~] Salva messaggi eliminati (patch 0002: conservati al replay, snapshot, marchio in chat; da provare su iPhone)
- [~] Salva cronologia modifiche (patch 0002: versioni precedenti salvate, edit applicato e marchio; da provare)
- [~] Salvataggio anche per i bot (toggle, patch 0002)
- [~] Messaggi eliminati semi-trasparenti (patch 0002, toggle)
- [~] Vista cronologia di un messaggio (menu contestuale → Cronologia AyuGram, patch 0002)
- [~] Shadow ban locale (menu messaggio + impostazioni, patch 0003); non conservare da bloccati (patch 0002)
- [~] Filtri messaggi regex in chat (patch 0003); fuori chat (lista/ricerca/notifiche) da fare
- [~] Aggiungi filtro dal menu contestuale (patch 0003)

## Forward e restrizioni
- [~] AyuForward: copia come nuovo messaggio con media foto/video/file/vocali da chat ristrette e da eliminati conservati (patch 0003; riuso file cloud da verificare su device, esclusi secret/view-once/paid/poll/dice)
- [~] Rimozione restrizioni copia/salvataggio nel menu messaggio (patch 0003; galleria/screenshot da fare)

## Premium locale e contenuti sponsorizzati
- [ ] Premium locale (funzioni Premium lato client)
- [~] Disattiva annunci sponsorizzati in chat/gallery (patch 0004; ricerca/News da fare)
- [ ] Nascondi stati Premium altrui
- [ ] Solo emoji/sticker aggiunti dall'utente
- [ ] Sticker recenti illimitati / fino a 100

## Traduttore
- [~] Traduzione singolo messaggio e intera chat (toggle AyuGram sulle impostazioni traduzione Telegram/Apple, patch 0002)
- [~] Provider: Telegram e nativo Apple; Google/Yandex/Microsoft esclusi (servizi terzi nuovi)

## Streamer mode
- [~] Nascondi dati sensibili: anteprima app recenti coperta e anteprime notifiche in-app off (patch 0004; push/lockscreen e schermata condivisa da fare)
- [ ] Toggle rapido streamer mode

## Aspetto e personalizzazione
- [ ] Font personalizzato e font monospace
- [ ] Icona app personalizzabile
- [ ] Raggio bolle messaggi e rimozione coda messaggi
- [ ] Citazioni/risposte semplici (senza colori)
- [ ] Angoli avatar personalizzabili
- [ ] Switch stile Material
- [ ] Disattiva sfondi personalizzati delle chat
- [~] Nascondi storie (striscia in chat list, patch 0004; anelli avatar/profilo da fare)
- [ ] Collassa/nascondi canali simili
- [ ] Colore copertina adattivo e anteprime link migliorate
- [ ] Larghezza chat (desktop: moltiplicatore finestra → iOS: iPad/split view)

## Chat e messaggi
- [ ] Mostra ID peer in profilo (Telegram API / Bot API)
- [ ] Secondi nell'orario dei messaggi e orario messaggi di servizio
- [ ] Conteggio inoltri
- [ ] Reazioni visibili/nascoste per canali, gruppi e chat private
- [ ] Pannelli reazioni e visualizzazioni nel menu contestuale
- [ ] Dettagli messaggio (incluso autore pacchetto sticker)
- [ ] Messaggi dell'utente dal menu contestuale
- [ ] Ripeti messaggio dal menu contestuale
- [ ] Nascondi singolo messaggio
- [ ] Message Shot: immagine del messaggio con tema/sfondo/data/reazioni
      configurabili e spoiler rivelati
- [ ] Conferma prima di inviare sticker, GIF, vocali e video rotondi
- [ ] Filtro Zalgo
- [ ] Nascondi condivisione rapida
- [ ] Icone al posto delle info inferiori del messaggio
- [ ] Pulsante inferiore canale configurabile (muto, discussione, notizie)
- [ ] Scorciatoie admin rapide
- [ ] Disattiva sticker di benvenuto
- [ ] Avvio automatico widget/bot webapp, webview più alta/larga,
      webview spoofata come Android

## Barra di scrittura e menu
- [ ] Mostra/nascondi pulsanti: allegati, comandi, emoji, microfono,
      auto-eliminazione, regalo, editor AI
- [ ] Popup allegati ed emoji attivabili/disattivabili
- [ ] Voci menu principale configurabili (profilo, bot, gruppo, canale,
      contatti, chiamate, salvati, denaro, notizie, modalità notte)

## Notifiche e sistema
- [ ] Nascondi contatori e badge notifiche
- [ ] Disattiva ritardo notifiche
- [ ] Nascondi cartella "Tutte le chat"
- [ ] Disattiva avviso apertura link
- [ ] Riduzione attività di rete
- [ ] Segnalazione crash attivabile/disattivabile

## Media (adattamenti iOS)
- [ ] Anteprima media e reazione rapida (desktop macOS: force click →
      iOS: long press)
- [ ] Controlli GIF (loop, velocità)
- [ ] Seek in vocali e video rotondi

## Piano blocchi successivi (ordine)
1. Verifica build IPA + prova iPhone Ghost/anti-recall, correzioni.
2. Cronologia completa: database versioni, marchi eliminato/modificato in
   chat, vista cronologia, semi-trasparenza, eccezioni bot/bloccati.
3. Filtri regex + shadow ban + AyuForward/restrizioni copia-download.
4. Traduttore (provider) + streamer mode + nascondi sponsorizzati/storie.
5. Aspetto: font, icona app, bolle/code, citazioni semplici, avatar,
   switch, sfondi, canali simili, copertine/anteprime.
6. Chat/messaggi: ID peer, secondi, inoltri, reazioni, menu contestuali,
   dettagli, ripeti/nascondi, Message Shot, conferme invio, Zalgo, ecc.
7. Barra scrittura/menu configurabili, notifiche/sistema, media
   (long-press preview/reazione, GIF, seek vocali/round).
8. Premium locale lato client e rifiniture, poi aggiornamento base a ogni
   nuova Telegram.
