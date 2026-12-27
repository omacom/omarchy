# Finestre e spazi di lavoro

Omarchy è un desktop tiling: le finestre si dispongono da sole per riempire lo schermo invece di sovrapporsi, e ci si sposta tra di esse, e tra gli spazi di lavoro (desktop virtuali), dalla tastiera. Tutto in Omarchy avviene tramite la tastiera. _TUTTO!_

Al primo avvio del sistema, hai uno spazio di lavoro vuoto con la barra superiore e il dock, e puoi fare clic su un'app nel dock o sul logo Omarchy nella barra superiore. Ma la via veloce è premere `Super + Space` per aprire il menu Omarchy, e da qui puoi fare praticamente tutto.

![Uno spazio di lavoro vuoto con la barra superiore in alto e il dock delle app bloccate in basso](images/navigation-dock.webp)

Ma il menu Omarchy non è nemmeno pensato per essere il modo principale per usare il sistema la maggior parte del tempo. Puoi andare più veloce di così! Tutte le app più importanti sono legate direttamente a singole scorciatoie. Avvii il terminale con `Super + Return` e un browser con `Super + Shift + Return`. Prova a farlo uno dopo l'altro, e vedrai la magia del tiling di Hyprland in azione:

![Un browser e un terminale affiancati in tiling](images/navigation-browser-terminal.webp)

Puoi poi premere `Super + J` per impilarli uno sull'altro invece che affiancati:

![Il browser impilato sopra il terminale](images/navigation-stacked.webp)

Premi di nuovo `Super + J` per riportarli nelle posizioni affiancate. Poi prova `Super + Shift + Arrow Right` mentre sei nel browser per scambiare le finestre.

Ora prova `Super + Shift + T` per avviare Activity Monitor. Apparirà come una finestra mobile, con una barra del titolo da cui trascinarla e pulsanti per ridurla a icona, ingrandirla, metterla in tiling e chiuderla. Ogni finestra mobile ne ha una, ovunque si trovi. Puoi metterla in tiling usando il suo pulsante tiling o `Super + T` (e premere di nuovo per farla tornare mobile, dato che una finestra in tiling non ha barra del titolo). Ora premi `Super + Shift + F` per aprire il file manager. Avrai una bella configurazione a quattro:

![Quattro finestre in tiling: browser, terminale, activity monitor e file manager](images/navigation-fourway-tiling.webp)

### Spostarsi

Queste sono le scorciatoie che userai tutto il giorno. L'elenco completo è in [scorciatoie](10-hotkeys.md), e `Super + K` lo mostra sullo schermo.

| Scorciatoia | Funzione |
| --- | --- |
| `Super + Arrow` | Sposta il focus sulla finestra in quella direzione. Il cursore si sposta al centro di essa, e al bordo di uno schermo il focus prosegue sul monitor su quel lato |
| `Super + Shift + Arrow` | Scambia la finestra con quella in quella direzione |
| `Super + 2` | Vai al secondo spazio di lavoro |
| `Super + Shift + 2` | Sposta la finestra attiva sul secondo spazio di lavoro (`Super + Shift + 1` la riporta indietro) |
| `Super + Shift + Alt + 2` | Sposta la finestra attiva sul secondo spazio di lavoro senza passare a esso |
| `Super + W` o `Super + Q` | Chiudi la finestra |
| `Ctrl + Alt + Delete` | Chiudi tutte le finestre |
| `Super + F` | Schermo intero |
| `Super + Alt + F` | Larghezza intera, mantenendo la barra superiore |
| `Super + Ctrl + F` | Schermo intero all'interno della finestra (ottimo per YouTube!) |

Se tieni premuto `Super` e usi il mouse per fare clic su una finestra, potrai riorganizzare dove si trova. Se tieni premuto `Super` e usi il pulsante destro del mouse, puoi ridimensionare liberamente la finestra.

### Più di un monitor

Con più di un monitor, ogni monitor ha i propri spazi di lavoro da 1 a 10, e la barra superiore di ogni monitor mostra i suoi spazi di lavoro e quello che sta visualizzando.

- `Super + 2` va al secondo spazio di lavoro del monitor su cui ti trovi.
- `Super + Tab` scorre gli spazi di lavoro sul monitor su cui ti trovi.
- `Super + Shift + Ctrl + Arrows` sposta la finestra su cui ti trovi sul monitor in quella direzione, sullo spazio di lavoro che sta visualizzando.
- `Super + Shift + Alt + Arrows` sposta lo spazio di lavoro su cui ti trovi sul monitor in quella direzione, dove prende lo stesso numero se è libero.

Un monitor conserva i suoi spazi di lavoro quando lo scolleghi: si uniscono a quelli di un altro schermo, numerati dopo quelli che ha già, e tornano sotto i loro vecchi numeri quando il monitor ritorna.

### Layout dwindle vs scrolling

Il layout predefinito di Omarchy si chiama dwindle. Mantiene tutte le finestre che apri su un singolo spazio di lavoro visibili in ogni momento, anche se deve rimpicciolirle.

![Il layout dwindle con tre finestre che condividono uno spazio di lavoro](images/navigation-dwindle-layout.webp)

Ma puoi anche scegliere di trasformare uno spazio di lavoro nel layout scrolling, in cui le finestre sono allineate affiancate, oltre il bordo visibile dello schermo. Oppure puoi renderlo floating, in cui le finestre si sovrappongono liberamente e le posizioni tu stesso.

![Il layout scrolling con due finestre a tutta altezza e un avviso che il layout dello spazio di lavoro è impostato su scrolling](images/navigation-scrolling-layout.webp)

Premere `Super + L` rende floating un singolo spazio di lavoro, premerlo di nuovo lo rende scrolling, e una terza pressione lo riporta a dwindle. `Super + Alt + L` li percorre nell'altro senso.

La barra superiore contrassegna lo spazio di lavoro su cui ti trovi con il suo layout: un quadrato per dwindle, un triangolo per floating e un cerchio per scrolling. Anche fare clic su quel contrassegno scorre il layout, e lo stesso fa il tasto display sui portatili che ne hanno uno.

La scelta è per spazio di lavoro, e rimane. Quindi puoi mantenere lo spazio di lavoro 1 su dwindle per navigare e lo spazio di lavoro 2 su scrolling per il codice, e torneranno così dopo un riavvio.

Una finestra che comunque galleggia (una che hai estratto con `Super + T`, o un'app che si apre sempre floating) continua a galleggiare quando lo spazio di lavoro torna al tiling.

### Il layout predefinito

I nuovi spazi di lavoro, e quelli a cui non hai dato un layout proprio con `Super + L`, usano il layout predefinito. Sceglilo in _Aspetto > Layout spazio di lavoro_: Tiling, Floating o Scrolling. `omarchy hyprland workspace layout default scrolling` lo imposta da un terminale.

Cambiare il valore predefinito reimposta a esso ogni spazio di lavoro senza finestre, mentre uno con finestre sopra mantiene il layout che ha. Una finestra ridotta a icona nel dock conta ancora come una finestra sullo spazio di lavoro che ha lasciato.

### Spazi di lavoro floating

Uno spazio di lavoro floating funziona come un desktop tradizionale: le finestre si sovrappongono, e le sposti e ridimensioni tu stesso. Ogni finestra riceve una barra del titolo nei colori del tuo tema, con pulsanti per ridurre a icona, ingrandire, mettere in tiling e chiudere.

![Uno spazio di lavoro floating con finestre sovrapposte, ciascuna con una barra del titolo e pulsanti per ridurre a icona, ingrandire, mettere in tiling e chiudere](images/navigation-floating-workspace.webp)

- Fai clic su una finestra per portarla in primo piano.
- Ridimensionala da qualsiasi bordo o angolo.
- Fai doppio clic su una barra del titolo per ingrandire la finestra mantenendo visibile la barra superiore, e di nuovo per ripristinare la sua vecchia dimensione.
- Anche `Super + M` riduce a icona la finestra attiva. Una finestra ridotta a icona aspetta nel dock; fai clic sulla sua app per riportarla indietro.

Chrome e altri browser basati su Chromium ricevono la stessa barra del titolo, perché Omarchy li imposta in modo che usino la barra del titolo di sistema. Un browser che hai riportato alla sua cornice propria salta la barra del titolo e usa invece la sua intestazione; `Super + Alt + F` lo ingrandisce, e `Super + M` lo riduce a icona.

### Il dock

Ogni spazio di lavoro ha un dock, con le tue app bloccate, tutto ciò che è in esecuzione e un pulsante app che apre una griglia di ogni app. Anche `Super + Alt + Space` e _Apps_ nel menu Omarchy aprono quella griglia. Il dock resta fuori mentre uno spazio di lavoro è vuoto, e una volta che lo spazio di lavoro ha una finestra si nasconde finché il puntatore non raggiunge il suo bordo. Una finestra a schermo intero lo nasconde del tutto.

![Il dock mostrato sopra due finestre in tiling, il file manager e Neovim](images/navigation-dock-windows.webp)

![La griglia delle app con un campo di ricerca e un'icona per ogni app installata](images/navigation-apps-grid.webp)

| Fai questo | Per |
| --- | --- |
| Fai clic su un'app | Aprirla, o portare in primo piano la sua finestra. Fai di nuovo clic per scorrere le sue finestre |
| Fai clic con il pulsante centrale su un'app | Aprire una nuova finestra |
| Fai clic con il pulsante destro su un'app | Mantenerla nel dock, toglierla o chiuderla |
| Trascina un'icona lungo il dock | Spostarla. Trascinare un'app in esecuzione tra le altre la mantiene lì |
| Trascina il pulsante app verso un altro bordo dello schermo | Spostare il dock lì |
| Fai clic con il pulsante destro sul pulsante app | Impostare _Posizione_, _Layout_, _Visibilità_ e _Sfondo_ |
| Fai clic con il pulsante destro su un'app nella griglia, o premi `Delete` | Disinstallarla |

Alcune app rispondono a un clic in modo diverso. Files riporta indietro solo una finestra dallo spazio di lavoro su cui ti trovi e altrimenti ne apre una nuova. Terminal e Agent avviano sempre un'altra finestra, anche se una finestra ridotta a icona torna indietro per prima. Le app che mantieni nel dock sono sbiadite mentre non sono in esecuzione.

Il menu del pulsante app, _Aspetto_ nel menu Omarchy e i comandi in un terminale cambiano tutti le stesse impostazioni:

| Impostazione | Che cosa fa | Nel menu Omarchy | Da un terminale |
| --- | --- | --- | --- |
| _Posizione_ | Sceglie il bordo dello schermo su cui si trova il dock | _Aspetto > Dock > Posizione_ | `omarchy dock position left` |
| _Layout_ | Imposta [il layout predefinito](#the-default-layout) | _Aspetto > Layout spazio di lavoro_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilità_ | Mantiene il dock sempre attivo, fa in modo che la prima app lo nasconda, o lo mantiene sempre nascosto | _Aspetto > Dock > Visibilità_ | `omarchy dock visibility always` |
| _Sfondo_ | Mantiene le icone sempre _Glassy_ o _Clear_ | _Aspetto > Dock > Sfondo_ | `omarchy dock background glassy` |

A meno che tu non imposti uno sfondo, le icone stanno nude su uno spazio di lavoro vuoto, e su uno scaffale vetroso che sfoca tutto ciò che c'è dietro di esse una volta che lo spazio di lavoro ha una finestra.

Per disattivare il dock, usa _Aspetto > Dock > Visibilità > Disabilita_ o `omarchy dock visibility off`.

### Icone sul desktop

Il desktop è spoglio così come arriva. _Aspetto > Icone sul desktop_ mette le icone lungo il lato sinistro o destro di esso, per il tuo computer, la cartella home, i documenti, il disco, la rete, il browser, il terminale, le impostazioni e il cestino. Fai doppio clic su una per aprirla.

Per averne solo alcune, nomina quelle che vuoi, in ordine:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Raggruppare le finestre

Un gruppo è costituito da più finestre che condividono un unico tile, come schede. Raggruppi le finestre usando `Super + G`. Una volta che sei in un gruppo, ogni finestra che avvii mentre quello è attivo apparterrà al gruppo. Puoi spostarti tra queste finestre raggruppate usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per andare direttamente alle finestre raggruppate in ordine.

Puoi spostare una finestra fuori dal raggruppamento con `Super + Alt + G` o smontare l'intero gruppo premendo di nuovo `Super + G`. Infine, puoi spostare finestre fuori dal gruppo al suo interno con `Super + Alt + Arrows`.

### Estrarre le finestre

Puoi estrarre una finestra dalla sua allocazione nello spazio di lavoro con `Super + O`. Questo la bloccherà come una finestra mobile che ti segue su qualsiasi spazio di lavoro tu vada. Ottimo per i lettori video e simili.

![Activity Monitor estratto e mobile sopra due finestre in tiling](images/navigation-popped-window.webp)

### Spazio di lavoro scratchpad

C'è uno speciale spazio di lavoro scratchpad a dimensione intera che si sovrappone a qualsiasi spazio di lavoro su cui ti trovi attualmente. Accedi a ciò che c'è sopra usando `Super + S`, e posizioni le finestre lì usando `Super + Alt + S`.

Funziona bene per i controlli o un terminale con cui vuoi interagire rapidamente senza lasciare lo spazio di lavoro corrente.

### Console Quake

Infine, c'è una console Quake a mezza altezza che scende sopra qualsiasi spazio di lavoro su cui ti trovi attualmente. Attivala/disattivala con `Super + the key above Tab` (grave sui layout US), e posiziona una finestra lì usando `Super + Shift + the key above Tab`.

La prima volta che si apre, avvia un terminale. Se preferisci avere lì il tuo [agent](32-ai.md) predefinito, sceglilo in _Configurazione > Tastiera > Qconsole_. Le macchine installate prima che questa impostazione esistesse rimangono sull'agent finché non la cambi.

Mentre la console contiene una singola finestra, scende come un pannello centrato invece di estendersi su tutto lo schermo. Metti una seconda app su di essa e torna alla larghezza intera, così le due hanno spazio per stare affiancate.

Per spostare una finestra fuori dallo scratchpad o dalla console, inviala direttamente a un altro spazio di lavoro con qualcosa come `Super + Shift + 1`.

### Ci vuole un po' per abituarsi!

Ci vuole un po' di tempo per abituarsi a navigare il desktop in questo modo, ma una volta che lo fai, sarà difficile tornare a un'esperienza desktop tradizionale guidata dal mouse!
