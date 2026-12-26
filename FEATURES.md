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
- [~] Invia offline dopo essere stato online (patch 0008)
- [~] Segna come letto dopo un'azione (toggle presente; menzioni/reazioni Ghost soppresse patch 0004, da provare)
- [~] Invio tramite messaggi programmati in Ghost Mode, ritardo 12s come Desktop (patch 0008)
- [~] Invio senza suono (mai / in Ghost Mode / sempre, patch 0008)
- [~] Suggerisci Ghost Mode prima di vedere una storia (patch 0013; solo apertura da lista chat)
- [~] Blocco (lock) delle singole opzioni Ghost (patch 0008)
- [~] Toggle Ghost e toggle rapidi Ghost/Streamer nelle impostazioni AyuGram (patch 0008; scorciatoia fuori dalle impostazioni da fare)

## Cronologia messaggi e anti-recall
- [~] Salva messaggi eliminati (patch 0002: conservati al replay, snapshot, marchio in chat; da provare su iPhone)
- [~] Salva cronologia modifiche (patch 0002: versioni precedenti salvate, edit applicato e marchio; da provare)
- [~] Salvataggio anche per i bot (toggle, patch 0002)
- [~] Messaggi eliminati semi-trasparenti (patch 0002, toggle)
- [~] Vista cronologia di un messaggio (menu contestuale → Cronologia AyuGram, patch 0002)
- [~] Shadow ban locale (menu messaggio + impostazioni, patch 0003); non conservare da bloccati (patch 0002)
- [~] Filtri messaggi regex in chat (patch 0003), anteprima lista chat (patch 0007) e risultati ricerca globale (patch 0011); notifiche push e ordinamento/badge da fare
- [~] Aggiungi filtro dal menu contestuale (patch 0003)

## Forward e restrizioni
- [~] AyuForward: copia come nuovo messaggio con media foto/video/file/vocali da chat ristrette e da eliminati conservati (patch 0003; riuso file cloud da verificare su device, esclusi secret/view-once/paid/poll/dice)
- [~] Rimozione restrizioni copia/salvataggio nel menu messaggio (patch 0003) e screenshot/salvataggio da chat e galleria ristrette con toggle separato (patch 0007; secret/view-once/paid restano bloccati)

## Premium locale e contenuti sponsorizzati
- [~] Premium locale lato client (patch 0007; il server continua ad applicare i limiti veri: emoji Premium, upload grandi, trascrizione, download, status)
- [~] Disattiva annunci sponsorizzati in chat/gallery (patch 0004), ricerca e feed News (patch 0007)
- [~] Nascondi stati Premium altrui (patch 0010, presentazionale)
- [ ] Solo emoji/sticker aggiunti dall'utente
- [~] Sticker recenti fino a 100 in locale (patch 0008; la sincronizzazione server può comunque troncare)

## Traduttore
- [~] Traduzione singolo messaggio e intera chat (toggle AyuGram sulle impostazioni traduzione Telegram/Apple, patch 0002)
- [~] Provider: Telegram e nativo Apple; Google/Yandex/Microsoft esclusi (servizi terzi nuovi)

## Streamer mode
- [~] Nascondi dati sensibili: anteprima app recenti coperta e anteprime notifiche in-app off (patch 0004; push/lockscreen e schermata condivisa da fare)
- [~] Toggle rapido streamer mode nelle impostazioni AyuGram (patch 0008)

## Aspetto e personalizzazione
- [~] Font monospace per il testo dei messaggi (patch 0005); font personalizzato da file e per tutta l'interfaccia da fare
- [~] Icone app Premium già presenti sbloccate localmente (patch 0005); icona AyuGram proprietaria da fare (richiede asset nel bundle)
- [~] Rimozione coda bolle messaggi (patch 0005); raggio bolle personalizzabile da fare
- [~] Citazioni/risposte semplici (patch 0005)
- [~] Avatar squadrati (patch 0005); raggio angoli personalizzabile da fare
- [ ] Switch stile Material
- [~] Disattiva sfondi/temi personalizzati delle chat (patch 0005)
- [~] Nascondi storie: striscia in chat list (patch 0004) e anelli avatar (patch 0005)
- [~] Nascondi canali simili (patch 0005)
- [ ] Colore copertina adattivo e anteprime link migliorate
- [ ] Larghezza chat (desktop: moltiplicatore finestra → iOS: iPad/split view)

## Chat e messaggi
- [~] Mostra ID peer in profilo, formato Bot API e Telegram API, copia al tocco (patch 0006)
- [~] Secondi nell'orario dei messaggi (patch 0006); orario messaggi di servizio da verificare
- [~] Conteggio inoltri nei canali (patch 0006)
- [~] Nascondi reazioni separatamente in chat private, gruppi e canali (patch 0006; presentazionale: anteprime/ricerca/pinned/notifiche da verificare)
- [~] Riga reazioni/visualizzazioni/inoltri nel menu contestuale (patch 0012; lista dettagliata resta quella nativa dove il server la fornisce)
- [~] Dettagli messaggio dal menu contestuale (patch 0006)
- [~] Messaggi dell'utente dal menu contestuale via ricerca in chat per autore (patch 0012)
- [~] Ripeti messaggio come nuova copia dal menu contestuale (patch 0006; esclusi secret/poll/action media, reply/quote e album non conservati)
- [~] Nascondi singolo messaggio localmente, ripristino dalle impostazioni AyuGram (patch 0006; presentazionale)
- [~] Message Shot: immagine messaggio con autore/data/testo (spoiler rivelati), descrizione media, reazioni/viste/inoltri; condividi/copia/salva (patch 0009; tema configurabile e media vero da fare)
- [~] Conferma prima di inviare sticker, GIF, vocali e video rotondi (patch 0006; stato registratore dopo annullamento da provare su iPhone)
- [~] Filtro Zalgo (patch 0006; presentazionale)
- [~] Nascondi condivisione rapida (patch 0006)
- [ ] Icone al posto delle info inferiori del messaggio
- [ ] Pulsante inferiore canale configurabile (muto, discussione, notizie)
- [ ] Scorciatoie admin rapide
- [~] Disattiva sticker di benvenuto casuale (patch 0006; sticker personalizzati/business intatti)
- [ ] Avvio automatico widget/bot webapp, webview più alta/larga,
      webview spoofata come Android

## Barra di scrittura e menu
- [~] Mostra/nascondi pulsanti composer: allegati, comandi, emoji, microfono,
      auto-eliminazione, regalo, editor AI (patch 0010)
- [ ] Popup allegati ed emoji attivabili/disattivabili
- [ ] Voci menu principale configurabili (profilo, bot, gruppo, canale,
      contatti, chiamate, salvati, denaro, notizie, modalità notte)
- [~] Voci menu contestuale configurabili: voci AyuGram singole e
      nascondi Rispondi/Copia/Traduci/Fissa/Inoltra/Segnala/Seleziona (patch 0009/0012)

## Notifiche e sistema
- [~] Nascondi badge non letti sull'icona app (patch 0007) e badge cartelle (patch 0008); badge tab/righe chat da fare
- [ ] Disattiva ritardo notifiche
- [~] Nascondi cartella "Tutte le chat" (patch 0008; resta raggiungibile se è l'unica)
- [~] Disattiva avviso link nascosti (patch 0007; protezioni login-part/proxy/anti-phishing mantenute)
- [ ] Riduzione attività di rete
- [~] Segnalazione crash disattivabile (patch 0008, richiede riavvio app)

## Media (adattamenti iOS)
- [ ] Anteprima media e reazione rapida (desktop macOS: force click →
      iOS: long press)
- [~] Controlli GIF in galleria: seek e play/pausa (patch 0007; loop/velocità da fare)
- [ ] Seek in vocali e video rotondi

## Piano blocchi successivi (ordine)
1. Verifica build IPA + prova iPhone Ghost/anti-recall, correzioni.
2. Cronologia completa: database versioni, marchi eliminato/modificato in
   chat, vista cronologia, semi-trasparenza, eccezioni bot/bloccati.
3. Filtri regex + shadow ban + AyuForward/restrizioni copia-download.
4. Traduttore (provider) + streamer mode + nascondi sponsorizzati/storie.
5. Fatto in codice (patch 0005-0007, da compilare/provare): aspetto base,
   ID peer/secondi/inoltri/reazioni/dettagli/ripeti/nascondi/conferme/Zalgo,
   annunci ricerca/News, Premium locale, badge icona, screenshot ristrette,
   controlli GIF, filtri anteprima chat.
6. Fatto in codice (patch 0008-0013, da compilare/provare): Ghost offline
   dopo online/programmati/senza suono/lock/suggerimento storie/toggle
   rapidi, Message Shot, menu contestuale e pulsanti composer configurabili,
   messaggi utente, riga reazioni/viste, filtri in ricerca, cartella
   "Tutte le chat", badge cartelle, crash reporting, sticker recenti 100,
   Premium altrui nascosto.
   Restano: menu principale configurabile, popup allegati/emoji, switch
   Material, font da file, icona proprietaria, raggio bolle/avatar,
   larghezza chat iPad, copertina adattiva/anteprime link, seek
   vocali/round dedicato, long-press preview/reazione media, ritardo
   notifiche, riduzione rete, pulsante inferiore canale, scorciatoie
   admin, icone info messaggio, webview opzioni, solo emoji/sticker propri,
   filtri notifiche push, streamer push/lockscreen (senza relay: limite iOS).
7. Build IPA solo quando Emanuele la chiede (crediti GitHub), prova iPhone,
   correzioni, poi aggiornamento base a ogni nuova Telegram.
