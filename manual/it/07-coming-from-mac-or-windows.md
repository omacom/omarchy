# Arrivare da Mac o Windows

Se hai passato anni su macOS o Windows, le tue dita sanno cento cose che il tuo cervello ha dimenticato di aver mai imparato. Questo capitolo è lo strato di traduzione: dove vanno a finire quegli istinti in Omarchy. Le funzionalità in sé sono trattate in dettaglio altrove. Questa è solo la mappa.

### Super è il centro di tutto

Tutta la memoria muscolare che hai costruito intorno a Cmd o al tasto Windows si trasferisce su un unico tasto: Super. È il tasto Windows su una tastiera PC, ed è l'ancora di quasi ogni scorciatoia in Omarchy.

Il tuo riflesso per Spotlight o Raycast o per il menu Start diventa `Super + Space`. Apre il menu di Omarchy, che avvia app, cambia impostazioni, installa software, cattura lo schermo e fa praticamente tutto il resto. Inizia a digitare per filtrare. `Super + Alt + Space` mostra ogni app in un'unica griglia, come fa Launchpad. Vedi [finestre e workspace](08-navigation.md).

### Niente icone sul desktop, e il dock resta fuori dai piedi

Non ci sono icone da disporre sul desktop. Un dock c'è, ma si nasconde non appena un workspace ha una finestra, finché non spingi il puntatore contro il suo bordo dello schermo (quello in basso, a meno che tu non lo sposti). Vedi [il dock](08-navigation.md#the-dock).

Le app si avviano con una scorciatoia o dal menu: `Super + Return` per il terminale, `Super + Shift + Return` per il browser e `Super + K` per un elenco di tutto ciò che è mappato.

L'unico elemento persistente dell'interfaccia è [la barra superiore](09-the-top-bar.md), che copre ciò che prima facevano per te la barra dei menu, l'area di notifica e il Notification Center. Quasi ogni widget su di essa fa qualcosa con il clic sinistro, destro e centrale.

### Le finestre si posizionano da sole

Il cambiamento di mentalità più grande: non trascini le finestre qua e là né le ancori a metà schermo. Apri una finestra e occupa tutto lo schermo. Ne apri una seconda e si dividono lo schermo. Non devi mai pescare una finestra da sotto un'altra, perché le finestre non si sovrappongono.

Quando hai davvero bisogno di una finestra mobile, `Super + T` fa uscire quella attiva dal tiling (e ce la rimette). Ma prima dai al tiling una vera possibilità. È il cuore di tutto. [Windows & workspaces](08-navigation.md) ti guida passo passo.

I workspace ti sembreranno familiari: sono gli Spaces di macOS o i desktop virtuali di Windows, con la differenza che li userai davvero, perché `Super + 1/2/3/4` salta direttamente a uno di essi e `Super + Shift + 1/2/3/4` ci manda la finestra attiva. Nessun ritardo da animazione, solo salti istantanei. Questo significa che potresti non aver nemmeno bisogno di più monitor, se prima eri abituato a usarli.

### Copia e incolla funzionano e basta

Sul Mac avevi Cmd + C ovunque. Su Windows avevi Ctrl + C ovunque, tranne nel terminale, dove uccide il tuo programma. Omarchy ti dà `Super + C`, `Super + X` e `Super + V`, e funzionano ovunque, terminale incluso. Nessun riflesso separato da imparare per la shell.

Utenti Windows: la vostra cronologia degli appunti di Win + V vive su `Super + Ctrl + V`, e conserva immagini oltre che testo. Vedi [appunti](11-unified-clipboard-history.md).

### La tabella di traduzione

| Cerchi | In Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / menu Start | `Super + Space`, il menu di Omarchy |
| AirDrop | LocalSend, tramite `Super + Ctrl + S`. Vedi [app desktop](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` o `Print Screen`. Vedi [screenshot e registrazione](14-screenshots-recording.md) |
| Condividere lo schermo in una chiamata | Avviala dalla chiamata, poi scegli uno schermo, una finestra o una regione. Vedi [condivisione dello schermo](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Stampanti e scanner | _Print Settings_ nella griglia delle app (`Super + Alt + Space`). Vedi [come aggiungo una stampante?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Cronologia delle notifiche su `Super + Shift + Alt + ,` |
| Time Machine (per il sistema) | [Snapshot di sistema](48-system-snapshots.md) automatici a ogni aggiornamento |
| App Store / scaricare un installer | _Install_ nel menu, oppure `omarchy pkg add`. Vedi [altri pacchetti](17-other-packages.md) |
| Impostazioni di Sistema / Pannello di controllo | _Setup_ nel menu, che modifica semplici file di configurazione. Vedi [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, su `Super + Shift + F`. Vedi [app desktop](20-guis.md#files) |
| Safari / Edge | Google Chrome su `Super + Shift + Return`; scegline un altro in _Setup > Defaults > Browser_. Vedi [browser](18-browsers.md) |
| Preview / Photos | Omaview per immagini, video e musica, Document Viewer per i PDF. Vedi [app desktop](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, su `Super + Shift + N`; scegline un altro in _Setup > Defaults > Editor_ |

### Alcune cose sono davvero diverse

Molte impostazioni vivono in file di testo che modifichi, non in pannelli in cui fai clic in giro. Sembra primitivo, finché non capisci che significa che ogni modifica può essere vista, copiata sulla tua prossima macchina e messa sotto controllo di versione. Il menu _Setup_ ti porta dritto al file giusto e riavvia ciò che deve essere riavviato quando hai finito.

Gli aggiornamenti arrivano tramite un unico comando, _Update > Omarchy_, che aggiorna Omarchy stessa e ogni pacchetto sul sistema, creando prima uno snapshot. Nessun aggiornatore per singola app che ti tormenta a caso. Vedi [aggiornamenti](47-updates.md).

Il software arriva da un gestore di pacchetti, non da installer scaricati. Vedi [altri pacchetti](17-other-packages.md).

E quando chiudi una finestra, l'app si chiude davvero. Non c'è nessun limbo in stile macOS in cui il programma continua a girare senza finestre. `Super + W` (o `Super + Q`, se è quella la memoria nelle dita con cui sei arrivato) significa sparita.

### Su hardware Mac

Omarchy gira bene sui Mac Intel, e sui Mac M1, M2 e M3 con Omarchy for Apple Silicon. Vedi [supporto Mac](05-mac-support.md). E la tastiera è gentile con te: Omarchy non rimappa nulla, e Linux tratta il tasto Command come Super, quindi Super si trova proprio dove Cmd è sempre stato. Il tuo pollice non si accorgerà del passaggio.

### Dagli due settimane

Gli istinti si trasferiscono più in fretta di quanto pensi. Dai una scorsa una volta al capitolo sulle [scorciatoie](10-hotkeys.md), e ogni volta che hai un vuoto su un'associazione, premi `Super + K`. Te le mostra tutte. È l'unica scorciatoia che devi davvero memorizzare.
