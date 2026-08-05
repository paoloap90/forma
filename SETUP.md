# Setup — Punti Cardinali For Work

Guida per attivare database e accessi operatori. Da fare una volta sola.

## 1. Crea il progetto Supabase

1. Vai su [supabase.com](https://supabase.com) e crea un account (gratuito).
2. Clicca **New project**.
3. Scegli un nome (es. `punti-cardinali`), una password per il database (salvala da qualche parte sicura, non serve nell'app) e una regione vicina all'Italia (es. Frankfurt/EU).
4. Attendi 1-2 minuti che il progetto sia pronto.

## 2. Crea la tabella eventi

1. Nel progetto Supabase, apri **SQL Editor** dal menu a sinistra.
2. Apri il file `supabase-schema.sql` di questo repository, copia tutto il contenuto e incollalo nell'editor.
3. Clicca **Run**. Deve comparire "Success" senza errori.

Questo crea la tabella `eventi` e le regole di accesso (RLS): lettura pubblica per tutti, scrittura solo per operatori con account.

## 3. Recupera URL e chiave del progetto

1. Vai su **Project Settings** (icona ingranaggio) → **API**.
2. Copia il valore **Project URL**.
3. Copia il valore **anon public** (nella sezione "Project API keys"). **Non** usare mai la `service_role key` nel sito: quella va tenuta segreta.
4. Apri `config.js` in questo repository e incolla i due valori al posto dei placeholder:

```js
window.SUPABASE_URL = "https://xxxxxxxx.supabase.co";
window.SUPABASE_ANON_KEY = "eyJhbGciOi...";
```

5. Salva, committa e pusha (o mandami i due valori e lo faccio io).

## 4. Crea gli account degli operatori

Non c'è registrazione pubblica: gli account si creano manualmente da Supabase, uno per ogni operatore/Comune che deve poter aggiungere eventi.

1. Vai su **Authentication** → **Users**.
2. Clicca **Add user** → **Create new user**.
3. Inserisci l'email dell'operatore e una password provvisoria.
4. Spunta **Auto Confirm User** (così non serve un'email di conferma per iniziare a usarlo).
5. Ripeti per ogni operatore. Possono cambiare la password in un secondo momento se serve (funzione da aggiungere in futuro; per ora la password si resetta di nuovo da qui).

Comunica a ciascun operatore email e password: le userà nell'icona ingranaggio in alto a destra dell'app per accedere all'area di inserimento eventi.

## 5. Verifica che funzioni

1. Apri `index.html` (in locale o dopo il deploy).
2. Clicca l'icona ingranaggio in alto a destra.
3. Accedi con le credenziali di un operatore appena creato.
4. Aggiungi un evento di prova e controlla che compaia nel Calendario e nella scheda del Comune.
5. Rimuovilo dall'area operatori per pulizia.

## 6. Deploy online (quando siete pronti)

Il sito è statico (nessuna build, nessun server): basta pubblicare i file così come sono. Opzioni gratuite consigliate, entrambe con HTTPS automatico e deploy diretto da GitHub:

- **Vercel** ([vercel.com](https://vercel.com)) — collega il repository GitHub, "Framework preset: Other", nessuna build command, root directory `/`.
- **Netlify** ([netlify.com](https://netlify.com)) — collega il repository, build command vuota, publish directory `/`.

In entrambi i casi il sito sarà raggiungibile subito con un link `https://....vercel.app` o `https://....netlify.app`; un dominio personalizzato si può collegare in un secondo momento dalle impostazioni del progetto.

## Note di sicurezza

- L'`anon key` in `config.js` è pubblica per progettazione: la protezione reale è nelle policy RLS della tabella `eventi` (solo utenti autenticati possono scrivere).
- Non inserire mai la `service_role key` in nessun file di questo repository.
