# Punti Cardinali For Work — app

App unica per il progetto Punti Cardinali For Work (Programma Sviluppo, Taranto): calendario eventi, schede dei 15 Comuni della rete, area operatori per aggiungere eventi.

Migrata da artifact Claude.ai a sito statico: database eventi su Supabase (Postgres), autenticazione operatori con account reali (Supabase Auth), hosting statico da definire (Vercel/Netlify).

## File

- `index.html` — l'app (interfaccia, dati dei Comuni, logica).
- `config.js` — URL e chiave pubblica del progetto Supabase (**da completare**, vedi `SETUP.md`).
- `supabase-schema.sql` — script SQL per creare la tabella `eventi` e le regole di accesso.
- `SETUP.md` — guida passo-passo per creare il progetto Supabase, la tabella e gli account operatori.

## Stato

- Interfaccia e dati dei Comuni/Orientation Desk: invariati rispetto alla versione validata su Claude.ai — **non ridisegnare, non modificare i dati dei Comuni senza verifica**.
- Storage eventi: passato da `window.storage` (solo dentro Claude.ai) a Supabase — lettura pubblica, scrittura solo per operatori autenticati.
- Accesso operatori: passato dal PIN condiviso `"2026"` (in chiaro nel JS) a login email+password reale via Supabase Auth. Gli account si creano manualmente da Supabase (nessuna registrazione pubblica), vedi `SETUP.md`.
- Hosting: non ancora deployato. `config.js` contiene placeholder finché non viene creato il progetto Supabase.

## Vincoli di progetto

- Un solo punto di conversione dati: il modulo Fillout collegato al QR ufficiale del progetto (`https://bit.ly/4eoWdcs?r=qr`). L'app è consultativa, non raccoglie dati in autonomia.
- Non inventare dati su Comuni, eventi, orari: se un'informazione non è certa, va segnalata come "da verificare" invece di essere completata a caso.
- Nessun uso di loghi/branding ufficiali (Regione Puglia, Giochi del Mediterraneo, UE) senza autorizzazione formale.
- Nessuno dei Comuni della rete è confermato come sede ufficiale dei Giochi del Mediterraneo: non fare affermazioni in tal senso.

## Prossimi passi

1. Creare il progetto Supabase e completare `config.js` (guida in `SETUP.md`).
2. Creare gli account dei primi operatori.
3. Collegare il repository a Vercel o Netlify per il deploy pubblico.
4. Verificare tutto in responsive/mobile prima della diffusione del QR code.
