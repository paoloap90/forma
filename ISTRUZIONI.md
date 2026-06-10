# FORMA — PWA Habit Tracker

Checklist quotidiana per abitudini salutari. Installabile come app sul telefono.

---

## Come pubblicarla su GitHub Pages (gratis, 5 minuti)

### 1. Crea un account GitHub
Vai su [github.com](https://github.com) e registrati se non ce l'hai.

### 2. Crea un nuovo repository
- Clicca su **"New repository"**
- Nome: `forma` (o quello che vuoi)
- Metti **Public**
- Clicca **"Create repository"**

### 3. Carica i file
Nella pagina del repository, clicca **"uploading an existing file"** e trascina questi 5 file:
- `index.html`
- `manifest.json`
- `sw.js`
- `icon-192.png`
- `icon-512.png`

Poi clicca **"Commit changes"**.

### 4. Attiva GitHub Pages
- Vai in **Settings** → **Pages**
- Source: **"Deploy from a branch"**
- Branch: **main** → **/ (root)**
- Clicca **Save**

Dopo 1-2 minuti avrai un link tipo:
`https://tuonome.github.io/forma/`

---

## Come installare sul telefono

### iPhone (Safari)
1. Apri il link in **Safari** (non Chrome)
2. Tocca l'icona **condividi** (quadrato con freccia su)
3. Scorri e tocca **"Aggiungi a schermata Home"**
4. Conferma → FORMA appare come un'app

### Android (Chrome)
1. Apri il link in **Chrome**
2. Tocca i tre puntini **⋮**
3. Tocca **"Aggiungi a schermata Home"** o **"Installa app"**
4. Conferma → FORMA appare come un'app

---

## Funziona offline?
Sì. Dopo la prima apertura, il Service Worker mette tutto in cache.
I dati sono salvati in `localStorage` sul dispositivo — non si perdono mai finché non disinstalli il browser o cancelli i dati del sito.
