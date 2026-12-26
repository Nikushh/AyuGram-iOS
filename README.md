# AyuGram iOS

Port iOS **non ufficiale** delle funzioni di AyuGram Desktop, costruito sulla base
open source di Telegram per iOS e aggiornato all'ultima versione disponibile.

> Stato: progetto appena avviato. La base Telegram iOS e le funzioni AyuGram
> vengono integrate e verificate una alla volta; una funzione è considerata
> completa solo dopo build IPA e prova su iPhone reale. Vedi
> [FEATURES.md](FEATURES.md) per l'elenco completo e lo stato di ciascuna.

## Base

- Telegram iOS ufficiale (open source): ultima versione disponibile al momento
  dell'integrazione, registrata in [UPSTREAM.md](UPSTREAM.md).
- Riferimento funzioni: AyuGram Desktop
  (https://github.com/AyuGram/AyuGramDesktop).

Il codice desktop (C++/Qt) non può essere compilato su iOS: ogni funzione viene
riscritta in Swift sul client iOS ufficiale, adattando le funzioni legate al
desktop (tray, drawer, force click, finestre) agli equivalenti iPhone
(impostazioni, long press, schermata app recenti).

## Requisiti per la build

- `api_id` / `api_hash` propri, da https://my.telegram.org (mai nel repo).
- Bundle ID e firma propri; nome e logo diversi da Telegram ufficiale.
- Build IPA tramite GitHub Actions (macOS), come per gli altri progetti iOS.

## Licenza

Telegram iOS e AyuGram Desktop sono distribuiti con licenza GPL: anche questo
progetto deve rispettarla, inclusa la pubblicazione del codice sorgente in caso
di distribuzione dell'app.
