# Finestre e spazi di lavoro

Omarchy è un desktop tiling: le finestre si dispongono da sole per riempire lo schermo invece di sovrapporsi, e ti sposti tra loro, e tra gli spazi di lavoro (desktop virtuali), dalla tastiera. In Omarchy tutto avviene tramite la tastiera. _TUTTO!_

Alla prima accensione del sistema, ottieni uno spazio di lavoro vuoto con la barra superiore e il dock, e puoi fare clic su un'app nel dock o sul logo di Omarchy nella barra superiore. Ma il modo rapido è premere `Super + Space` per mostrare il menu di Omarchy, e da qui puoi fare praticamente tutto.

![Uno spazio di lavoro vuoto con la barra superiore in alto e il dock delle app fissate in basso](images/navigation-dock.webp)

Ma il menu di Omarchy non è nemmeno pensato per essere il modo principale di usare il sistema la maggior parte del tempo. Puoi andare ancora più veloce! Tutte le app più importanti sono associate direttamente a singole scorciatoie. Avvii il terminale con `Super + Return` e un browser con `Super + Shift + Return`. Prova a farlo uno dopo l'altro, e vedrai la magia del tiling di Hyprland in azione:

![Un browser e un terminale affiancati fianco a fianco](images/navigation-browser-terminal.webp)

Poi puoi premere `Super + J` per impilarle una sopra l'altra invece che affiancate:

![Il browser impilato sopra il terminale](images/navigation-stacked.webp)

Premi di nuovo `Super + J` per riportarle nelle posizioni affiancate. Poi prova `Super + Shift + Arrow Right` mentre sei nel browser per scambiare le finestre.

Ora prova `Super + Shift + T` per avviare Activity Monitor. Apparirà come finestra mobile, con una barra del titolo da cui trascinarla e pulsanti per ridurla a icona, ingrandirla, affiancarla e chiuderla. Ogni finestra mobile ne riceve una, ovunque si trovi. Puoi affiancarla usando il suo pulsante di affiancamento o `Super + T` (e premilo di nuovo per renderla di nuovo mobile, dato che una finestra affiancata non ha barra del titolo). Ora premi `Super + Shift + F` per aprire il gestore di file. Otterrai una bella disposizione a quattro:

![Quattro finestre affiancate: browser, terminale, activity monitor e gestore di file](images/navigation-fourway-tiling.webp)

### Spostarsi

Queste sono le scorciatoie che userai tutto il giorno. L'elenco completo è in [scorciatoie](10-hotkeys.md), e `Super + K` lo mostra sullo schermo.

| Scorciatoia | Funzione |
| --- | --- |
| `Super + Arrow` | Sposta il focus sulla finestra in quella direzione. Il cursore si sposta al centro di essa, e al bordo di uno schermo il focus prosegue sul monitor da quel lato |
| `Super + Shift + Arrow` | Scambia la finestra con quella in quella direzione |
| `Super + 2` | Vai al secondo spazio di lavoro |
| `Super + Shift + 2` | Sposta la finestra con focus sul secondo spazio di lavoro (`Super + Shift + 1` la riporta indietro) |
| `Super + Shift + Alt + 2` | Sposta la finestra con focus sul secondo spazio di lavoro senza passare a esso |
| `Super + W` o `Super + Q` | Chiudi la finestra |
| `Ctrl + Alt + Delete` | Chiudi tutte le finestre |
| `Super + F` | Schermo intero |
| `Super + Alt + F` | Larghezza intera, mantenendo la barra superiore |
| `Super + Ctrl + F` | Schermo intero all'interno della finestra (ideale per YouTube!) |

Se tieni premuto `Super` e usi il mouse per fare clic su una finestra, potrai riorganizzare la sua posizione. Se tieni premuto `Super` e usi il pulsante destro del mouse, puoi ridimensionare liberamente la finestra.

### Più di un monitor

Con più di un monitor, ogni monitor ha i propri spazi di lavoro da 1 a 10, e la barra superiore di ogni monitor mostra i propri spazi di lavoro e quello che sta visualizzando.

- `Super + 2` va al secondo spazio di lavoro del monitor su cui ti trovi.
- `Super + Tab` scorre gli spazi di lavoro sul monitor su cui ti trovi.
- `Super + Shift + Ctrl + Arrows` sposta la finestra su cui ti trovi sul monitor in quella direzione, sullo spazio di lavoro che sta visualizzando.
- `Super + Shift + Alt + Arrows` sposta lo spazio di lavoro su cui ti trovi sul monitor in quella direzione, dove prende lo stesso numero se è libero.

Un monitor conserva i suoi spazi di lavoro quando lo scolleghi: si uniscono a quelli di un altro schermo, numerati dopo quelli che ha già, e tornano ai loro vecchi numeri quando il monitor ritorna.

### Layout dwindle vs layout a scorrimento

Il layout predefinito di Omarchy si chiama dwindle. Mantiene tutte le finestre che apri su un singolo spazio di lavoro visibili in ogni momento, anche se deve ridurle.

![Il layout dwindle con tre finestre che condividono uno spazio di lavoro](images/navigation-dwindle-layout.webp)

Ma puoi anche scegliere di trasformare uno spazio di lavoro nel layout a scorrimento, dove le finestre sono allineate affiancate, oltre il bordo visibile del display. Oppure puoi renderlo mobile, dove le finestre si sovrappongono liberamente e le posizioni tu stesso.

![Il layout a scorrimento con due finestre a tutta altezza e un avviso che il layout dello spazio di lavoro è impostato su a scorrimento](images/navigation-scrolling-layout.webp)

Premendo `Super + L` un singolo spazio di lavoro diventa mobile, premendolo di nuovo diventa a scorrimento, e una terza pressione lo riporta a dwindle. `Super + Alt + L` li scorre nell'altro verso.

La barra superiore contrassegna lo spazio di lavoro su cui ti trovi con il suo layout: un quadrato per dwindle, un triangolo per mobile e un cerchio per a scorrimento. Anche facendo clic su quel contrassegno si scorre il layout, e lo stesso fa il tasto display sui laptop che ne hanno uno.

La scelta è per spazio di lavoro, e rimane. Così puoi tenere lo spazio di lavoro 1 su dwindle per navigare e lo spazio di lavoro 2 su a scorrimento per il codice, e torneranno così dopo un riavvio.

Una finestra che è mobile comunque (una che hai estratto con `Super + T`, o un'app che si apre sempre mobile) resta mobile quando lo spazio di lavoro torna al tiling.

### Il layout predefinito

I nuovi spazi di lavoro, e quelli a cui non hai assegnato un layout proprio con `Super + L`, usano il layout predefinito. Sceglilo in _Appearance > Workspace Layout_: Tiling, Floating o Scrolling. `omarchy hyprland workspace layout default scrolling` lo imposta da un terminale.

Cambiare il predefinito reimposta su di esso ogni spazio di lavoro senza finestre, mentre uno con finestre mantiene il layout che ha. Una finestra ridotta a icona nel dock conta ancora come finestra sullo spazio di lavoro che ha lasciato.

### Spazi di lavoro mobili

Uno spazio di lavoro mobile funziona come un desktop tradizionale: le finestre si sovrappongono, e le sposti e le dimensioni tu stesso. Ogni finestra riceve una barra del titolo nei colori del tuo tema, con pulsanti per ridurre a icona, ingrandire, affiancare e chiudere.

![Uno spazio di lavoro mobile con finestre sovrapposte, ognuna con una barra del titolo e pulsanti per ridurre a icona, ingrandire, affiancare e chiudere](images/navigation-floating-workspace.webp)

- Fai clic su una finestra per portarla in primo piano.
- Ridimensionala da qualsiasi bordo o angolo.
- Fai doppio clic su una barra del titolo per ingrandire la finestra mantenendo la barra superiore in vista, e di nuovo per riottenere le sue vecchie dimensioni.
- `Super + M` riduce a icona anche la finestra con focus. Una finestra ridotta a icona attende nel dock; fai clic sulla sua app per riportarla indietro.

Chrome e gli altri browser basati su Chromium ricevono la stessa barra del titolo, perché Omarchy li imposta per usare la barra del titolo di sistema. Un browser che hai riportato alla sua cornice salta la barra del titolo e usa invece la sua intestazione; `Super + Alt + F` lo ingrandisce, e `Super + M` lo riduce a icona.

### Il dock

Ogni spazio di lavoro ha un dock, con le tue app fissate, tutto ciò che è in esecuzione, e un pulsante app che apre una griglia di ogni app. Anche `Super + Alt + Space` e _Apps_ nel menu di Omarchy aprono quella griglia. Il dock resta fuori mentre uno spazio di lavoro è vuoto, e una volta che lo spazio di lavoro ha una finestra si nasconde finché il puntatore non raggiunge il suo bordo. Una finestra a schermo intero lo nasconde del tutto.

![Il dock mostrato sopra due finestre affiancate, il gestore di file e Neovim](images/navigation-dock-windows.webp)

![La griglia delle app con un campo di ricerca e un'icona per ogni app installata](images/navigation-apps-grid.webp)

| Fai questo | Per |
| --- | --- |
| Fai clic su un'app | Aprila, o porta in primo piano la sua finestra. Fai clic di nuovo per scorrere le sue finestre |
| Fai clic centrale su un'app | Apri una nuova finestra |
| Fai clic destro su un'app | Tenerla nel dock, toglierla o chiuderla |
| Trascina un'icona lungo il dock | Spostala. Trascinando un'app in esecuzione in mezzo alle altre la tieni lì |
| Trascina il pulsante app verso un altro bordo dello schermo | Sposta il dock lì |
| Fai clic destro sul pulsante app | Imposta _Position_, _Layout_, _Visibility_ e _Background_ |
| Fai clic destro su un'app nella griglia, o premi `Delete` | Disinstallarla |

Alcune app rispondono a un clic in modo diverso. Files riporta solo una finestra dallo spazio di lavoro su cui ti trovi e altrimenti ne apre una nuova. Terminal e Agent avviano sempre un'altra finestra, anche se una finestra ridotta a icona torna prima. Le app che tieni nel dock sono sbiadite mentre non sono in esecuzione.

Il menu del pulsante app, _Appearance_ nel menu di Omarchy, e i comandi in un terminale cambiano tutti le stesse impostazioni:

| Impostazione | Cosa fa | Nel menu di Omarchy | Da un terminale |
| --- | --- | --- | --- |
| _Position_ | Sceglie il bordo dello schermo su cui si trova il dock | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Imposta [il layout predefinito](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Tiene il dock sempre attivo, fa in modo che la prima app lo nasconda, o lo tiene sempre nascosto | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Tiene le icone sempre _Glassy_ o _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

A meno che tu non imposti uno sfondo, le icone stanno nude su uno spazio di lavoro vuoto, e su un ripiano vetroso che sfoca ciò che c'è dietro di loro una volta che lo spazio di lavoro ha una finestra.

Per spegnere il dock, usa _Appearance > Dock > Visibility > Disable_ o `omarchy dock visibility off`.

### Raggruppare le finestre

Un gruppo è più finestre che condividono un riquadro, come schede. Raggruppi le finestre usando `Super + G`. Una volta che sei in un gruppo, ogni finestra che avvii mentre è attivo apparterrà al gruppo. Puoi spostarti tra queste finestre raggruppate usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per andare direttamente alle finestre raggruppate in ordine.

Puoi spostare una finestra fuori dal gruppo con `Super + Alt + G` o smontare l'intero gruppo premendo di nuovo `Super + G`. Infine, puoi spostare finestre fuori dal gruppo dentro di esso con `Super + Alt + Arrows`.

### Estrarre le finestre

Puoi estrarre una finestra dalla sua assegnazione allo spazio di lavoro con `Super + O`. La fisserà come finestra mobile che ti segue in qualsiasi spazio di lavoro tu vada. Ideale per i lettori video e simili.

![Activity monitor estratto e mobile sopra due finestre affiancate](images/navigation-popped-window.webp)

### Spazio di lavoro scratchpad

C'è uno speciale spazio di lavoro scratchpad a dimensione intera che si sovrappone a qualsiasi spazio di lavoro su cui ti trovi attualmente. Accedi a ciò che c'è sopra usando `Super + S`, e posizioni le finestre lì usando `Super + Alt + S`.

Funziona bene per controlli o un terminale con cui vuoi interagire rapidamente senza lasciare lo spazio di lavoro corrente.

### Console Quake

Infine, c'è una console Quake a mezza altezza che scende sopra qualsiasi spazio di lavoro su cui ti trovi attualmente. Attivala e disattivala con `Super + the key above Tab` (grave sui layout US), e posiziona una finestra lì usando `Super + Shift + the key above Tab`.

La prima volta che si apre, avvia il tuo [agent](32-ai.md) predefinito, o ti chiede di sceglierne uno se non ne hai ancora scelto uno. Mentre la console contiene una singola finestra, scende come pannello centrato invece di estendersi sullo schermo. Metti una seconda app sopra e torna alla larghezza intera, così le due hanno spazio per stare affiancate.

Per spostare una finestra fuori dallo scratchpad o dalla console, inviala direttamente a un altro spazio di lavoro con qualcosa come `Super + Shift + 1`.

### Ci vuole un po' per abituarsi!

Ci vuole un po' per abituarsi a navigare il desktop in questo modo, ma una volta che lo fai, sarà difficile tornare a un'esperienza desktop tradizionale guidata dal mouse!
