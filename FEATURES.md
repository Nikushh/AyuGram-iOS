# Funzioni Starkgram da portare su iOS

Elenco completo delle funzioni Starkgram per iOS. Stato: `[ ]` da fare, `[~]` integrata nel codice ma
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
- [~] Toggle Ghost e toggle rapidi Ghost/Streamer nelle impostazioni Starkgram (patch 0008; scorciatoia fuori dalle impostazioni da fare)

## Cronologia messaggi e anti-recall
- [~] Salva messaggi eliminati (patch 0002: conservati al replay, snapshot, marchio in chat; da provare su iPhone)
- [~] Salva cronologia modifiche (patch 0002: versioni precedenti salvate, edit applicato e marchio; da provare)
- [~] Salvataggio anche per i bot (toggle, patch 0002)
- [~] Messaggi eliminati semi-trasparenti (patch 0002, toggle)
- [~] Vista cronologia di un messaggio (menu contestuale → Cronologia Starkgram, patch 0002)
- [~] Persistenza cronologia salvata (patch 0018): store su file in Application Support per account, scrittura atomica, migrazione dal vecchio UserDefaults; NESSUNA cancellazione automatica (rimossi tetti 2000 messaggi/20 versioni e cap 5000 record): eliminati conservati e versioni restano anche chiudendo l'app finché l'utente non li elimina manualmente (singolo messaggio dalla vista cronologia, o tutti da Impostazioni Starkgram, sempre con conferma); media dei salvati protetti dall'eviction automatica della cache; range delete min-available non cancella gli eliminati conservati. Limiti: lo storage cresce senza tetto; logout/rimozione account/cancellazione dati app rimuovono tutto; svuotare manualmente la cache Telegram o la chat può rimuovere file media/messaggio dalla chat (la cronologia testuale resta)
- [~] Cronologia salvata per chat (patch 0035, da compilare/provare su
      iPhone): Starkgram → Dati/cache → "Cronologia salvata per chat"
      (ricercabile nel menu Starkgram). Elenco chat ordinato per tipo —
      private, bot, gruppi, supergruppi, canali, poi bloccati e propri
      solo se ci sono dati, tipo sconosciuto in fondo se il peer non è
      più in cache locale — con nome chat e conteggio messaggi salvati
      eliminati/modificati (un messaggio può contare in entrambi).
      Aprendo una chat: elenco messaggi salvati (anteprima, tipo, data),
      tocco = apri versioni oppure elimina il singolo messaggio con
      conferma; "Elimina tutta la cronologia di questa chat" con
      conferma e conteggio totale/eliminati/modificati. Eliminazione
      manuale rimuove store, record e marker interno di cronologia
      dai messaggi ancora in Postbox (eliminati conservati spariscono
      dalla chat, modificati perdono solo il marchio), come il
      delete-all esistente. Riusa lo store per account esistente;
      categorie OFF restano gate a monte e non nascondono i già
      salvati. Stringhe it/en/ru complete. Limiti: "bloccati" = chat
      privata con utente bloccato secondo i dati peer in cache (bot
      bloccato resta tra i bot; autori bloccati/propri in altre chat
      restano sotto quella chat); "propri" = Messaggi salvati; peer
      canale non in cache = tipo sconosciuto (supergruppo/canale non
      distinguibili); elenco non si aggiorna live se arrivano nuovi
      salvati mentre è aperto (rientrare aggiorna).
- [~] Shadow ban locale (menu messaggio + impostazioni, patch 0003); non conservare da bloccati (patch 0002)
- [~] Filtri messaggi regex in chat (patch 0003), anteprima lista chat (patch 0007) e risultati ricerca globale (patch 0011); notifiche push: LIMITE storage estensione non condiviso senza relay, niente toggle finto; ordinamento/badge da fare
- [~] Aggiungi filtro dal menu contestuale (patch 0003)

## Forward e restrizioni
- [~] StarkForward: copia come nuovo messaggio con media foto/video/file/vocali da chat ristrette e da eliminati conservati (patch 0003; riuso file cloud da verificare su device, esclusi secret/view-once/paid/poll/dice)
- [~] Rimozione restrizioni copia/salvataggio nel menu messaggio (patch 0003) e screenshot/salvataggio da chat e galleria ristrette con toggle separato (patch 0007; secret/view-once/paid restano bloccati)

## Premium locale e contenuti sponsorizzati
- [~] Premium locale lato client (patch 0007; il server continua ad applicare i limiti veri: emoji Premium, upload grandi, trascrizione, download, status)
- [~] Disattiva annunci sponsorizzati in chat/gallery (patch 0004), ricerca e feed News (patch 0007)
- [~] Nascondi stati Premium altrui (patch 0010+0016: account proprio esentato dopo registrazione in impostazioni Starkgram, presentazionale)
- [~] Solo emoji/sticker aggiunti dall'utente (patch 0015: nasconde trending/featured e lista Premium completa nel pannello; ricerca remota da verificare)
- [~] Sticker recenti fino a 100 in locale (patch 0008+0016: merge persistente server+extra locali; hash diverso dal server, sync può rifetchare)

## Traduttore
- [~] Traduzione singolo messaggio e intera chat (toggle Starkgram sulle impostazioni traduzione Telegram/Apple, patch 0002)
- [~] Provider: Telegram e nativo Apple; Google/Yandex/Microsoft esclusi (servizi terzi nuovi)
- [~] Patch 0057 — traduzione intera chat gratuita per tutti (da
      compilare/provare): via gate Premium locale in impostazioni Lingua,
      barra in chat, pannello e rendering messaggi; voce menu chat con
      stato reale on/off e feedback, toggle per-chat che crea lo stato se
      manca, riapre la barra nascosta e vince su toggle globale spento e
      lingua ignorata; barra deterministica (niente contatore suggerimenti,
      riconoscimento anche con 1 messaggio breve, niente sparizione in
      ri-riconoscimento); originale/tradotto e scelta lingua dal pannello;
      lingua target da impostazioni Starkgram/Lingua. LIMITE SERVER: la
      traduzione usa l'API Telegram (o Apple sul dispositivo se scelto);
      se il server rifiuta senza Premium/limiti, Starkgram mostra un
      avviso chiaro e lascia l'originale, non finge la traduzione.
- [~] Patch 0057 — profilo proprio stile riferimento (da
      compilare/provare): My Profile apre sempre su Profile v2 upstream
      (cover foto espandibile che collassa ad avatar circolare, indietro,
      + storia, Modifica, nome/in linea, card cellulare/username con
      QR/bio, tab Post, Tutte le storie + Aggiungi album, stato vuoto
      post reali upstream), con pill ID Starkgram rosso/oro
      (paper-plane oro + #ID, tocco copia ID) sotto lo stato. Altri
      profili: routing upstream invariato. Killswitch server Profile v2
      ancora rispettato.

## Streamer mode
- [~] Nascondi dati sensibili: anteprima app recenti coperta e anteprime notifiche in-app off (patch 0004; push/lockscreen e schermata condivisa: LIMITE iOS senza relay, niente toggle finto)
- [~] Toggle rapido streamer mode nelle impostazioni Starkgram (patch 0008)

## Aspetto e personalizzazione
- [~] Font monospace (patch 0005) e font personalizzato da file .ttf/.otf importato in locale (patch 0014, solo testo messaggi; tutta l'interfaccia da fare)
- [~] Icone app Premium sbloccate localmente (patch 0005) e icona Starkgram proprietaria come icona alternativa (patch 0014+0017: appiconset, .alticon e registrazione AlternateIcons.plist/iPad, nome Starkgram)
- [~] Rimozione coda bolle (patch 0005) e raggio bolle personalizzabile a preset 0-24pt (patch 0014; 0 ripristina default Telegram)
- [~] Citazioni/risposte semplici (patch 0005)
- [~] Avatar squadrati (patch 0005) e raggio angoli avatar a preset % (patch 0014; superfici PeerAvatar/ComponentFlow e cache da verificare)
- [~] Switch stile Material (patch 0014: SwitchNode disegnato Material, controllo nativo per tocchi/stato; SwitchComponent da coprire)
- [~] Disattiva sfondi/temi personalizzati delle chat (patch 0005)
- [~] Nascondi storie: striscia in chat list (patch 0004) e anelli avatar (patch 0005)
- [~] Nascondi canali simili (patch 0005)
- [~] Colore copertina adattivo da cover in cache senza download e anteprime link con thumbnail più grande (patch 0014)
- [~] Larghezza chat iPad/split a preset 50-200% (patch 0014: colonna dettaglio scalata, master clamp)

## Chat e messaggi
- [~] Mostra ID peer in profilo, formato Bot API e Telegram API, copia al tocco (patch 0006)
- [~] Secondi nell'orario dei messaggi (patch 0006); orario messaggi di servizio da verificare
- [~] Conteggio inoltri nei canali (patch 0006)
- [~] Nascondi reazioni separatamente in chat private, gruppi e canali (patch 0006; presentazionale: anteprime/ricerca/pinned/notifiche da verificare)
- [~] Riga reazioni/visualizzazioni/inoltri nel menu contestuale (patch 0012; lista dettagliata resta quella nativa dove il server la fornisce)
- [~] Dettagli messaggio dal menu contestuale (patch 0006)
- [~] Messaggi dell'utente dal menu contestuale via ricerca in chat per autore (patch 0012)
- [~] Ripeti messaggio come nuova copia dal menu contestuale (patch 0006; esclusi secret/poll/action media, reply/quote e album non conservati)
- [~] Nascondi singolo messaggio localmente, ripristino dalle impostazioni Starkgram (patch 0006; presentazionale)
- [~] Message Shot: autore/data/testo (spoiler rivelati), reazioni/viste/inoltri, condividi/copia/salva (patch 0009); media vero solo da cache senza download e tema come app/chiaro/scuro (patch 0016)
- [~] Conferma prima di inviare sticker, GIF, vocali e video rotondi (patch 0006; stato registratore dopo annullamento da provare su iPhone)
- [~] Filtro Zalgo (patch 0006; presentazionale)
- [~] Nascondi condivisione rapida (patch 0006)
- [~] Icone info messaggio (patch 0014: icona al posto etichetta modificato; viste/reazioni già icone native, inoltri nel footer da verificare)
- [~] Pulsante inferiore canale configurabile: predefinito/muto-riattiva/discussione/nascosto (patch 0015; join/notizie non nascosti, titolo non localizzato)
- [~] Scorciatoie admin rapide (patch 0015: Gestione admin nel menu contestuale lista chat per creator/admin, apre profilo/gestione)
- [~] Disattiva sticker di benvenuto casuale (patch 0006; sticker personalizzati/business intatti)
- [~] Webview bot: tutto schermo, più larga senza strip laterali, spoof Android solo user-agent, auto-open una volta per apertura chat con ritardo 0,6s (patch 0015; platform initData resta server)

## Barra di scrittura e menu
- [~] Menu pulsante accanto foto canale/gruppo/privata/bot stile Leadgram (patch 0056): dropdown vetro scuro ancorato in alto a destra, righe icona+testo, scroll interno, Silenzia/Riattiva reale, tutte le azioni Starkgram attivate + Personalizza menu in fondo; niente pill blu (da provare su iPhone)
- [~] Mostra/nascondi pulsanti composer: allegati, comandi, emoji, microfono,
      auto-eliminazione, regalo, editor AI (patch 0010)
- [~] Popup allegati ed emoji disattivabili e pulsante menu comandi/webapp bot nascondibile (patch 0015; layout mic/allegati da provare)
- [~] Menu principale configurabile in parte: nascondi schede Contatti/Chiamate/Notizie e pulsante compose (patch 0014, applicato a rebuild root/cambio account); riga Starkgram in root Impostazioni e nascondi righe Premium/Stars/Business, Supporto/FAQ/Consigli, Denaro (patch 0017); profilo/bot/gruppo/canale/salvati/notte da fare
- [~] Voci menu contestuale configurabili: voci Starkgram singole e
      nascondi Rispondi/Copia/Traduci/Fissa/Inoltra/Segnala/Seleziona (patch 0009/0012)
- [~] Menu messaggio Starkgram unico (patch 0058, da compilare/provare):
      nel long-press niente più voci "(Starkgram)" sparse; sotto
      Seleziona una sola voce "Starkgram" (icona paper-plane rossa in
      anello oro) apre il sottomenu vetro con Indietro e tutte le
      funzioni Starkgram attivate/applicabili a quel messaggio —
      cronologia salvata, nascondi autore, dettagli, nascondi, ripeti,
      messaggi utente, riga reazioni/viste/inoltri, Message Shot,
      Distruggi e segna vista (media a tempo già visto), aggiungi
      filtro, Traduci intera chat, Copia ID messaggio, StarkForward da
      chat con restrizioni — etichette pulite it/en/ru, toggle di
      attivazione e Personalizza menu rispettati; se nessuna funzione
      è applicabile la voce Starkgram non compare

## Notifiche e sistema
- [~] Nascondi badge icona app (patch 0007), badge cartelle legacy+V2 (patch 0008+0016), badge tab e badge righe chat (patch 0014)
- [ ] Disattiva ritardo notifiche — LIMITE: nessun delay client trovato in 13.5, è server-side; niente toggle finto senza relay/server
- [~] Nascondi cartella "Tutte le chat" legacy e V2 (patch 0008+0016; resta se è l'unica, selezione V2 da provare)
- [~] Disattiva avviso link nascosti (patch 0007; protezioni login-part/proxy/anti-phishing mantenute)
- [~] Riduzione attività di rete (patch 0016+0018: niente media sponsorizzati, auto-download solo ≤1MB e mai a dimensione ignota, niente predownload; il limite decide solo se un auto-download può PARTIRE: download manuali e streaming non passano da questo gate e non sono mai limitati, e un download già approvato non viene mai cancellato/riavviato da una rivalutazione del gate — latch anti-stall; presenza/polling/sync non ridotti)
- [~] Segnalazione crash disattivabile (patch 0008, richiede riavvio app)

## Media (adattamenti iOS)
- [~] Anteprima media e reazione rapida: menu contestuale long-press con reazioni già nativo in Telegram iOS 13.5 (verificato nel codice, da provare su iPhone; nessuna reimplementazione)
- [~] Controlli GIF in galleria: seek e play/pausa (patch 0007), loop continuo on/off (patch 0015, default on come nativo; velocità da fare)
- [~] Seek in vocali e video rotondi: seek playlist/media già presente nel codice 13.5 (da provare su iPhone; nessuna reimplementazione dedicata)

## Piano blocchi successivi (ordine)
1. Verifica build IPA + prova iPhone Ghost/anti-recall, correzioni.
2. Cronologia completa: database versioni, marchi eliminato/modificato in
   chat, vista cronologia, semi-trasparenza, eccezioni bot/bloccati.
3. Filtri regex + shadow ban + StarkForward/restrizioni copia-download.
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
7. Fatto in codice (patch 0014-0016, da compilare/provare): tab
   Contatti/Chiamate/Notizie e compose nascondibili, badge tab/righe/V2,
   cartella Tutte le chat V2, switch Material, font da file (messaggi),
   icona Starkgram proprietaria, raggio bolle/avatar, larghezza iPad,
   copertina adattiva/anteprime link, icone info, webview
   full/larga/Android/auto-open, popup allegati/emoji, pulsante bot
   nascosto, pulsante canale, scorciatoie admin, solo emoji/sticker
   propri, GIF loop, riduzione rete, Message Shot media cache/tema,
   merge sticker recenti 100, esenzione Premium proprio.
   Restano/limiti: altre righe Settings/menu, font tutta interfaccia,
   SwitchComponent Material, avatar PeerAvatar/ComponentFlow, velocità
   GIF, filtri push e streamer push/lockscreen e ritardo notifiche
   (senza relay/server: limiti espliciti, niente toggle finti).
8. Build IPA solo quando Emanuele la chiede (crediti GitHub), prova iPhone,
   correzioni, poi aggiornamento base a ogni nuova Telegram.

## Patch 0019-0021 (2026-12-26, da compilare/provare su iPhone)
- [~] Salvataggio eliminati/modificati per categoria (patch 0019): chat
      private, bot, gruppi, supergruppi, canali, utenti bloccati, propri
      messaggi/Messaggi salvati. Categoria OFF = gate a monte in replay:
      nessun salvataggio in store/marker/protezione media, comportamento
      Telegram normale. Disattivare NON cancella già salvati (eliminazione
      manuale separata, patch 0018). Chat segrete sempre escluse.
      Limite: se il peer canale non è in cache locale, supergruppo/canale
      non sono distinguibili e vale OR dei due toggle.
- [~] Menu Starkgram rifatto da 0 (patch 0019): categorie Ghost, Cronologia,
      Forward/restrizioni, Aspetto, Chat/messaggi, Composer/menu, Media,
      Notifiche/sistema, Premium, Traduttore, Streamer, Extra, Dati/cache;
      ricerca funzione in cima (titolo/descrizione/keyword); tutte le
      impostazioni migrate senza perdere valori, niente doppioni.
- [~] Lingua menu = lingua scelta su Telegram (patch 0019): italiano,
      inglese, russo completi per menu/marchi/cronologia/conferme/menu
      contestuale; altre lingue Telegram con fallback inglese; ricerca in
      lingua attiva + keyword inglesi. Alcune schermate secondarie
      (editor filtri, dettagli, Message Shot) possono avere residui.
- [~] New Year mode (patch 0020): frosted glass + aurora sopra lista chat,
      icone tab invernali (Holiday native), shake in lista chat = neve.
- [~] Countdown Capodanno/Capodanno lunare/Nowruz (patch 0020): Live
      Activity/Dynamic Island nell'ultima ora prima mezzanotte locale
      (Nowruz approssimato 20 marzo locale). Richiede Live Activities
      attive per l'app in iOS; parte solo con app aperta almeno una volta
      in quell'ora (niente push/server).
- [~] Streaks locali (patch 0020): giorni con messaggi in entrambe le
      direzioni in chat private non-bot, per account; lista chi
      messaggiare oggi, ripristino streak finita ieri entro mezzanotte,
      widget Home/Lock Screen (snapshot locale in app group). Niente server.
- [~] Sign-in (patch 0021+0055): pulsante visibile "Accedi con codice QR"
      (token nativo tg://login, prima solo debug) con scheda dedicata
      centrata, istruzioni it/en/ru, chiusura/ritorno al numero e
      refresh token solo a scheda aperta; login animato Starkgram con
      entrata a molla, bob e orbita visibili (stop fuori finestra,
      Reduce Motion statico); tap bandiera scelta paese on/off,
      transizioni numero→codice→password on/off (native animate).
      Auth non modificata.
- [~] Trascrizione vocali on-device senza Premium (patch 0020): toggle
      forza il percorso locale tinyasr già presente in 13.5 (mai server
      quando attivo); se modello lingua/dispositivo non supportati, la
      bolla dichiara il motivo (comportamento nativo).
- [~] Secondi timestamp nel nuovo menu + prevenzione swipe accidentali
      (patch 0020): soglia commit swipe azioni chat configurabile
      30/50/70/90% (anche azioni distruttive).
- [~] Fix sfondo canale/profilo che sborda angoli arrotondati (patch 0021):
      banner senza inset extra + clipping angoli superiori.
- [~] Fix gap dopo riordino gifts (patch 0021): gift senza reference non
      più scartati dalla lista riordinata.
- [~] Fix regular visual gifts mancanti (patch 0021): gift generici non
      ancora upgraded restano visibili anche se la lista filtrata li omette.

- [~] Patch 0022: icone tab invernali generate a runtime (asset Holiday
      rimossi in 13.5: caricarli dava tab vuote), overlay New Year anche
      su lista chat V2, NSSupportsLiveActivities nel frammento plist
      autorevole (Telegram/BUILD), clipping tile gift a ogni update.

- [~] Patch 0027 — barra formattazione + invio multiplo: toggle in
      impostazioni Starkgram (Composer); barra sopra il composer con
      grassetto, corsivo, sottolineato, barrato, spoiler, monospace,
      citazione e blocco codice applicati/rimossi su TUTTO il testo
      scritto (backend legacy e rich nativo, selezione ripristinata);
      conteggio 1–999 con preset/stepper, conferma sopra 50, invio
      sequenziale ogni 0,4s con pulsante stop e progresso; stop su
      invio rifiutato (slowmode/flood/paid), forward mai ripetuti,
      Ghost/silent applicati a ogni copia dal percorso normale,
      conteggio resettato dopo l'invio. I limiti server Telegram
      restano: FLOOD_WAIT viene ritentato dal livello rete,
      PEER_FLOOD/SENDING_TOO_FAST possono far fallire copie già
      accodate.
- [~] Patch 0027+0028 — sticker animati con audio: creazione SOLO
      nell'editor sticker in-app con toggle attivo (max 3s, limite
      ufficiale Telegram, 512x512, VP9 + Opus 64kbps, encoder libopus abilitato
      nella build FFmpeg); marker doppio (tag Matroska
      STARKGRAM_AUDIO=1 in-file + filename documento
      starkgram-audio-sticker.webm); altri client vedono sticker
      animato muto; Starkgram riproduce audio al tocco (toggle,
      ambient/silenzioso rispettato) solo dopo prefiltro attributi
      rigido (mime webm, attributo sticker, niente custom
      emoji/audio, 512x512, durata ≤3,25s, filename marker) + probe
      file (1 stream VP9 512x512, 1 stream Opus, durata ≤3,25s, tag
      esatto): video normali, GIF, custom emoji e sticker altrui
      non vengono mai trattati come sticker audio, fallback tocco =
      comportamento normale. Limite da verificare su device: il
      server potrebbe rifiutare/normalizzare documenti sticker con
      traccia audio o non preservare filename/tag; durata al limite
      ufficiale 3s (validazione +0,25s solo arrotondamento container).
- [~] Patch 0027 — album sticker audio: sezione Starkgram in
      impostazioni (Media) con crea/rinomina/elimina album,
      rinomina/elimina/sposta sticker; alla creazione si sceglie
      album destinazione esistente o nuovo (mai un album per
      sticker); picker album dalla barra in chat per inviare;
      storage locale per account (JSON + file deduplicati per hash
      contenuto, mai duplicati tra album); reinvio dall'album
      richiede riferimento cloud salvato alla creazione.
- [~] Patch 0027 — badge profilo: badge proprio locale (toggle);
      altri utenti solo con segnali certi locali — sticker audio
      Starkgram ricevuto (non inoltrato, prefiltro rigido) registra
      segnale; badge attivo solo se segnale recente (15 minuti),
      altrimenti testo onesto "nessun segnale Starkgram recente" per
      utenti noti, niente per sconosciuti; marker bio opt-in
      Starkgram🎧 aggiunto manualmente dall'utente, mai edit bio
      automatico, niente heartbeat/telemetria/server. Telegram non
      espone quale client usa un utente: nessun segnale live
      affidabile "sta usando Starkgram ora" senza server/relay.
- [~] Patch 0027 — tutte le nuove stringhe localizzate it/en/ru,
      lingua = lingua scelta su Telegram, fallback inglese, ricerca
      menu nella lingua attiva.
- [~] Patch 0036 — rinomina Starkgram (nome visibile app/menu/badge/
      widget/icona, localizzazioni it/en/ru, release
      starkgram-build-<n>-by-nikush; identificatori interni, chiavi
      impostazioni, storage e bundle ID invariati per non perdere
      dati/installazione sopra; sticker audio nuovi con marker
      Starkgram, vecchi marker pre-rinomina ancora accettati in
      riproduzione/badge; marker bio Starkgram🎧, vecchio marker
      pre-rinomina ancora riconosciuto) + bottone "Controlla
      aggiornamenti" nelle impostazioni Starkgram (ricercabile,
      it/en/ru): solo al tocco interroga le Release pubbliche GitHub
      del repo (niente token/telemetria/polling), confronta build
      installata con ultima release starkgram-build-<n> (tag pre-rinomina riconosciuti),
      stati aggiornato/nuova versione con apertura pagina
      release/errore/nessuna release; niente auto-install iOS.

- [~] Patch 0037 + rinomina serie patch — Starkgram ovunque: file,
      cartelle, classi, funzioni, chiavi impostazioni e nomi patch
      rinominati (serie 0001–0036 riscritta e riverificata in
      sequenza), entry icona duplicata rimossa, URL controllo
      aggiornamenti puntato al repo Starkgram, icona StarkgramIcon
      generata dal logo ufficiale (8 misure iPhone/iPad/notifiche).
      Migrazione automatica al primo avvio: chiavi UserDefaults,
      cartelle Application Support/Documenti (font), snapshot widget
      streak e hash tipo Postbox del marker cronologia; vecchi
      marker sticker audio (tag in-file + filename), vecchio marker
      bio e vecchi tag release restano accettati in silenzio.
      Bundle ID invariato. Da compilare/provare su iPhone.

- [~] Patch 0040 — menu Starkgram in ordine Leadgram (Chat, Privacy,
      Sblocchi, Aspetto, Media, Altro, poi chat nascoste, aggiornamenti,
      supporto, info; niente Flex/Premium, Premium locale disattivato),
      riga Starkgram sotto Il mio profilo, accenti rosso/oro, preset
      rapidi, JSON export/import, reset; login animato rosso/oro
      (telefono/codice/password, Reduce Motion rispettato); Ghost:
      attivarlo spegne tutti gli invii (letto/visto/online/typing/
      upload), online riportato offline subito, diagnostica in Privacy;
      fix emoji custom nera appena inviata/ricevuta. Da compilare e
      provare su iPhone.

- [~] Patch 0041 — personalizzazione in ordine riferimento (originale,
      rosso/oro, niente asset/testi di terzi): sezione Chat con salva
      eliminati + configura (anteprima live, icone preset/emoji custom,
      opacità, tinta bolla con color picker/hex, bordo colore/spessore,
      esclusioni; segrete mai salvate), salva modifiche + configura
      (anteprima, opacità testo precedente barrato, esclusioni),
      traduttore con servizio Telegram/Apple sul dispositivo iOS 18+
      (Google non offerto: nessun backend/relay) e lingua destinazione,
      leggi tutti ovunque/solo telefono (contatori locali, conferme
      soppresse 30 giorni), invia con Invio, secondi, personalizza menu
      (pulsante Starkgram in chat con azioni Starkgram/Telegram/profilo
      eseguibili, ghost per-chat, segna letto fantasma, nascondi=archivia,
      traccia online locale, copia ID, autodistruzione; azioni profilo
      filtrano anche il menu … del profilo; reset predefiniti; "regalo da
      lui/lei" omesso, nessun backend), serie con badge elenco/intestazione/
      profilo, autodistruzione miei messaggi 15s–1g per chat (eliminazione
      per tutti, alla riapertura se app chiusa). Aspetto: font preset
      Sistema/Helvetica/Avenir/Georgia/Times/Trebuchet/Verdana/Courier/
      Menlo/Palatino + import; chat in vetro (Standard/Liquid Glass iOS 26
      con ripiego smerigliato/Trasparente/Smerigliato, slider
      trasparenza/colore, anteprima); sfondi locali aggiungi/scegli/elimina
      (max 12) applicati in chat + sfondo elenco chat nelle chat; badge
      notch Starkgram originale rosso/oro (scritta+logo procedurali,
      varianti foto/predefinito/mono/silver/carbon/sand/pixel/sky/contour/
      rose, solo notch/Dynamic Island, non blocca i tocchi). Stringhe
      it/en/ru. Da compilare e provare su iPhone.

- [~] Patch 0042 — foto profilo animate senza Premium + cartelle
      illimitate locali + barra formattazione rifatta + chiusura
      pannello 🎧: toggle in Media → Foto profilo (default ON) e
      Sblocchi → Cartelle chat (default ON), stringhe it/en/ru,
      accenti rosso/oro del menu. Avatar animati (video/emoji markup)
      di utenti non Premium visibili/in riproduzione in lista chat,
      intestazione chat e avatar autore in chat, senza sblocco
      Premium locale; guardie: Risparmio energetico iOS, Riduci
      movimento, riduzione rete Starkgram e impostazioni energia
      Telegram (loop emoji/autoplay video) tengono la foto statica
      senza scaricare; con toggle ON le guardie valgono anche per
      peer Premium, con OFF comportamento nativo. Limiti: avatar
      proprio escluso in lista chat (come nativo), riproduzione
      nativa con tetto loop esistente, serve che il server consegni
      video/markup del peer. Cartelle: limiti UI (numero cartelle e
      chat per cartella) alzati localmente; il sync usa i tetti veri
      del server e tiene solo locali (mai inviate, mai cancellate al
      sync, escluse da base server e chiamata ordine) le cartelle
      oltre tetto, con ID fuori range server o con troppe chat;
      promozione automatica quando si libera uno slot (ID normale);
      ID locali ≥100000 oltre 20 cartelle, quindi conteggio senza
      tetto pratico; protezione attiva anche con toggle OFF (niente
      perdita dati, tab oltre limite disabilitate come nativo);
      link condivisione/cartelle condivise oltre limite restano
      lato server. Barra formattazione rifatta da zero rosso/oro:
      B I U S spoiler codice citazione monospace in quest'ordine,
      chip con stato attivo (citazione/codice esclusivi), applica/
      rimuove su tutto il testo su entrambi i backend, chip non si
      attiva a testo vuoto, ripeti ×1–999 con conferma >50 e stop,
      🎧 e ✕ fissi a destra; ✕ nasconde la barra per quel pannello
      chat (riapri rientrando in chat o da impostazioni). Pannello
      album 🎧: header rosso/oro con ‹ indietro (solo dentro album),
      titolo e ✕ sempre visibile, swipe giù su header chiude, swipe
      dal bordo sinistro torna indietro, stato resettato a ogni
      chiusura, doppio tocco non impila picker, invio sticker
      chiude. Crea sticker audio evidente in Media (sopra Album),
      in cima alla lista album e dentro ogni album, e come prima
      riga rossa/oro nel picker chat: importa video da Foto,
      registra video max 3s, importa audio con scelta inizio/
      anteprima max 3s, registra audio max 3s con anteprima/
      ri-registrazione; audio combinato localmente con visual
      rosso/oro 512x512, poi editor sticker esistente per ritaglio,
      anteprima, salvataggio in album scelto e invio (da chat invia
      in quella chat); file temporanei validati e rimossi, toggle
      creazione acceso dal flusso. Toggle Starkgram rosso/oro
      (traccia rossa, bordo/positivo oro, thumb crema) su tutte le
      schermate Starkgram, colori switch riapplicati a ogni layout
      incluso UISwitch nativo; etichette toggle/disclosure/album/
      picker/creator vanno a capo senza troncamento. Guardie crash:
      dimensioni pari/non-zero, base address e piani frame FFmpeg,
      parametri PCM audio, cast argomenti album sicuro, file
      video/audio validati prima dell'editor. Limiti: audio importato
      usa un segmento continuo max 3s scelto con cursore; visual
      generato fisso per soli audio; permessi camera/microfono/Foto
      di sistema. Audit impostazioni: funzioni complesse aprono
      pagine dedicate ordinate (anteprima/valore attuale, righe,
      slider/opzioni con ✓, reset predefiniti in fondo) per
      traduttore, streak, autodistruzione, gesti/soglia swipe,
      dimensioni bolle/avatar/larghezza chat + pulsante canale +
      tema Message Shot, filtri regex, Ghost/Streamer, sticker
      audio, preset/lingua/dati; toggle semplici restano inline,
      niente editing complesso inline nelle categorie e niente
      righe valore che ciclano al tocco (raggio bolle/avatar/
      larghezza iPad/canale/Message Shot/swipe/colore bordo ora
      slider o opzioni). Pagine eliminati/modificati/menu/font/
      vetro/sfondi/notch con reset; import font in cima alla pagina
      font, prima di preset/file. Etichette disclosure con valore
      sotto il titolo a capo (niente sovrapposizione/troncamento),
      slider/preview con etichette a capo e tracce rosso/oro.
      Da compilare e provare su iPhone.

- [~] Patch 0046 — foto/video view-once/TTL riutilizzabili + Burn:
      toggle in Sblocchi → Foto/video a tempo (default ON, stringhe
      it/en/ru, accenti rosso/oro). Solo media in arrivo in chat
      normali: chat segrete e media a pagamento restano bloccati come
      nativo, voce/musica esclusi, protezione copia rispettata.
      All'apertura il timer locale non parte, il contenuto non viene
      segnato consumato e nessuna operazione di consumo viene inviata;
      il timer di visione viene rimosso localmente (il timer di
      autodistruzione della chat resta), quindi il media si riapre e
      si salva in Foto/File dal viewer (share/salva sbloccati, niente
      countdown) e segue l'auto-salvataggio in galleria se attivo.
      Consumo remoto o timer già partito: scadenza locale impedita e
      timer rimosso. Limiti onesti: il mittente potrebbe non vedere
      la visualizzazione; se un altro client ufficiale apre/fa
      scadere il media o il server lo rimuove/sostituisce con
      contenuto scaduto, Starkgram non può recuperarlo. Dopo la
      visione, pulsante rosso "Elimina definitivamente (solo locale)"
      nel viewer, nel menu del viewer e nel menu contestuale chat,
      con conferma esplicita: cancella solo su questo iPhone
      messaggio, risorse media in cache (incl. anteprime/alternative)
      e cronologia/record Starkgram del media; nessuna eliminazione
      dal server o per l'altra persona, copie già salvate in
      Foto/File intatte. Fix collaterale: globalBool rispetta il
      default dei toggle mai specchiati (0042). Da compilare e
      provare su iPhone.

- [~] Patch 0053 — fix batch 2026-12-28 (da compilare/provare):
      Distruggi e segna vista per foto/video a tempo (consume al
      mittente + distruzione locale), placeholder distrutta invece
      di schermo nero; barra font/spam trasparente nel composer con
      icone SF apposite e scroll orizzontale che vince su swipe-back;
      sticker audio: export mai mutato, probe senza marker obbligatorio
      (tag WebM può cadere), tap riproduce anche se da scaricare;
      picker badge notch a griglia 2 colonne con anteprima live;
      menu album sticker audio verticale tutto in schermo con Apri;
      anteprime personalizzazione live per-account e impostazioni
      applicate; meno polling/timer (badge notch, toolbar, sfondo,
      autodistruzione, neve); scheda serie fiamma con livelli/record;
      riga profilo unica serie+ID+badge Starkgram; via emoji generiche
      tipo cuffie come icone (marker bio riconosciuto, non mostrato).

- [~] Patch 0064 — fix bug build 2 (2026-12-29, da compilare/provare):
      indicatori scroll nativi nascosti ovunque; anteprime
      personalizzazione live (colore durante scelta, sfondo selezionato
      subito, reset stato, slider dettaglio/opacità, footer aggiornato);
      badge notch pillola piena rotonda 164x32 con foto aspect-fill e
      anteprima coerente; emblema login animato anche splash primo
      accesso, più piccolo e mai nascosto su telefono/codice/password
      (aggiungi account incluso); menu header 272pt righe 44pt font
      15.5; pulsante miniapp/menu riallineato alla riga composer con
      toolbar formato; foto/video a tempo: registro visto globale,
      risorse protette da eviction automatica, Distruggi e segna vista
      segna vista ma conserva messaggio/cache in chat sempre
      riapribile, viewer non secret per capture (niente nero/report
      screenshot nel percorso gallery); profili utente/bot/canale/
      gruppo su Profile v2 (cover, musica, card, azioni) con pill
      streak+ID. Limiti: media mai scaricato o già sostituito dal
      server con contenuto scaduto non recuperabile; screenshot in
      chat segrete/paid restano bloccati; GUI v2 e allineamento
      miniapp da verificare su iPhone.
