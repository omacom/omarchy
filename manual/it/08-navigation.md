# Finestre e spazi di lavoro

Omarchy è un desktop tiling: le finestre si dispongono da sole per riempire lo schermo invece di sovrapporsi, e ti sposti tra di esse, e tra gli spazi di lavoro (desktop virtuali), dalla tastiera. In Omarchy tutto avviene tramite la tastiera. _TUTTO!_

Il modo più rapido per imparare è lasciare che te lo mostri Omi: scegli _Learn > Tour with Omi_ nel menu di Omarchy, oppure fai clic sulla notifica che ricevi dopo una nuova installazione. Lei apre alcune app, le sposta qua e là e poi ti fa provare le scorciatoie da tastiera in prima persona. Richiede un paio di minuti, attiva l'audio se è disattivato e si interrompe con `Super + D`.

All'avvio del sistema, trovi uno spazio di lavoro vuoto con la barra superiore e il dock, e puoi fare clic su un'app nel dock o sul logo di Omarchy nella barra superiore. Ma il modo rapido è premere `Super + Space` per aprire il menu di Omarchy, e da lì puoi fare praticamente tutto.

![Uno spazio di lavoro vuoto con la barra superiore in alto e il dock con le app fissate in basso](images/navigation-dock.webp)

Ma il menu di Omarchy non è nemmeno pensato per essere il modo principale di usare il sistema per la maggior parte del tempo. Puoi andare ancora più veloce! Tutte le app più importanti sono associate direttamente a singole scorciatoie da tastiera. Avvii il terminale con `Super + Return` e un browser con `Super + Shift + Return`. Prova a farlo uno dopo l'altro e vedrai in azione la magia del tiling di Hyprland:

![Un browser e un terminale affiancati](images/navigation-browser-terminal.webp)

Poi puoi premere `Super + J` per impilarli uno sopra l'altro invece di affiancarli:

![Il browser impilato sopra il terminale](images/navigation-stacked.webp)

Premi di nuovo `Super + J` per riportarli nelle posizioni affiancate. Poi prova `Super + Shift + Arrow Right` mentre sei nel browser per scambiare le finestre.

Ora prova `Super + Shift + T` per avviare Activity Monitor. Apparirà come finestra floating, con una barra del titolo da trascinare e pulsanti per ridurla a icona, ingrandirla, affiancarla e chiuderla. Ogni finestra floating ne ha una, ovunque si trovi. Puoi affiancarla usando il suo pulsante di affiancamento o `Super + T` (e premilo di nuovo per renderla di nuovo floating, perché una finestra affiancata non ha barra del titolo). Ora premi `Super + Shift + F` per aprire il file manager. Avrai una bella configurazione a quattro vie:

![Quattro finestre affiancate: browser, terminale, Activity Monitor e file manager](images/navigation-fourway-tiling.webp)

### Spostarsi

Queste sono le scorciatoie da tastiera che userai tutto il giorno. L'elenco completo si trova in [scorciatoie da tastiera](10-hotkeys.md), e `Super + K` lo mostra sullo schermo.

| Scorciatoia | Funzione |
| --- | --- |
| `Super + Arrow` | Sposta lo stato attivo sulla finestra in quella direzione. Il cursore si sposta al centro di essa e, al bordo di uno schermo, lo stato attivo passa al monitor su quel lato |
| `Super + Shift + Arrow` | Scambia la finestra con quella in quella direzione |
| `Super + 2` | Vai al secondo spazio di lavoro |
| `Super + Shift + 2` | Sposta la finestra attiva sul secondo spazio di lavoro (`Super + Shift + 1` la riporta indietro) |
| `Super + Shift + Alt + 2` | Sposta la finestra attiva sul secondo spazio di lavoro senza passare a esso |
| `Super + W` or `Super + Q` | Chiudi la finestra |
| `Ctrl + Alt + Delete` | Chiudi tutte le finestre |
| `Super + F` | Schermo intero |
| `Super + Alt + F` | Larghezza intera, mantenendo la barra superiore |
| `Super + Ctrl + F` | Schermo intero all'interno della finestra (ottimo per YouTube!) |

Se tieni premuto `Super` e usi il mouse per fare clic su una finestra, potrai riorganizzare la sua posizione. Se tieni premuto `Super` e usi il pulsante destro del mouse, puoi ridimensionare liberamente la finestra.

### Più di un monitor

Con più di un monitor, ogni monitor ha i propri spazi di lavoro da 1 a 10, e la barra superiore di ogni monitor mostra i suoi spazi di lavoro e quello attualmente visualizzato.

- `Super + 2` va al secondo spazio di lavoro del monitor su cui ti trovi.
- `Super + Tab` scorre gli spazi di lavoro sul monitor su cui ti trovi.
- `Super + Shift + Ctrl + Arrows` sposta la finestra su cui ti trovi sul monitor in quella direzione, sullo spazio di lavoro che sta mostrando.
- `Super + Shift + Alt + Arrows` sposta lo spazio di lavoro su cui ti trovi sul monitor in quella direzione, dove prende lo stesso numero se è libero.

Un monitor conserva i suoi spazi di lavoro quando lo scolleghi: si uniscono a quelli di un altro schermo, numerati dopo quelli che ha già, e tornano ai vecchi numeri quando il monitor ritorna.

### Layout dwindle vs scrolling

Il layout predefinito di Omarchy si chiama dwindle. Mantiene tutte le finestre che apri su un singolo spazio di lavoro visibili in ogni momento, anche se deve rimpicciolirle.

![Il layout dwindle con tre finestre che condividono uno spazio di lavoro](images/navigation-dwindle-layout.webp)

Ma puoi anche scegliere di trasformare uno spazio di lavoro nel layout scrolling, dove le finestre sono allineate fianco a fianco, oltre il bordo visibile dello schermo. Oppure puoi renderlo floating, dove le finestre si sovrappongono liberamente e le posizioni tu stesso.

![Il layout scrolling con due finestre a tutta altezza e un avviso che indica che il layout dello spazio di lavoro è impostato su scrolling](images/navigation-scrolling-layout.webp)

Premendo `Super + L` uno spazio di lavoro diventa floating, premendolo di nuovo diventa scrolling e una terza pressione lo riporta a dwindle. `Super + Alt + L` li scorre nell'altro verso.

La barra superiore contrassegna lo spazio di lavoro su cui ti trovi con il suo layout: un quadrato per dwindle, un triangolo per floating e un cerchio per scrolling. Anche facendo clic su quel contrassegno si scorre il layout, e lo stesso fa il tasto display sui laptop che ne hanno uno.

La scelta è per spazio di lavoro e resta. Puoi quindi mantenere lo spazio di lavoro 1 su dwindle per la navigazione e lo spazio di lavoro 2 su scrolling per il codice, e torneranno così dopo un riavvio.

Una finestra che è comunque floating (una che hai estratto con `Super + T`, o un'app che si apre sempre floating) resta floating quando lo spazio di lavoro torna al tiling.

### Il layout predefinito

I nuovi spazi di lavoro, e quelli a cui non hai assegnato un layout proprio con `Super + L`, usano il layout predefinito. Sceglilo in _Appearance > Workspace Layout_: Tiling, Floating o Scrolling. `omarchy hyprland workspace layout default scrolling` lo imposta da un terminale.

Modificare il predefinito reimposta su di esso ogni spazio di lavoro senza finestre, mentre uno con finestre mantiene il layout che ha. Una finestra ridotta a icona nel dock conta comunque come finestra sullo spazio di lavoro che ha lasciato.

### Spazi di lavoro floating

Uno spazio di lavoro floating funziona come un desktop tradizionale: le finestre si sovrappongono e le sposti e le dimensioni tu stesso. Ogni finestra riceve una barra del titolo nei colori del tuo tema, con pulsanti per ridurre a icona, ingrandire, affiancare e chiudere.

![Uno spazio di lavoro floating con finestre sovrapposte, ciascuna con barra del titolo e pulsanti per ridurre a icona, ingrandire, affiancare e chiudere](images/navigation-floating-workspace.webp)

- Fai clic su una finestra per portarla in primo piano.
- Ridimensionala da qualsiasi bordo o angolo.
- Fai doppio clic su una barra del titolo per ingrandire la finestra mantenendo visibile la barra superiore, e di nuovo per ripristinarne le dimensioni precedenti.
- Anche `Super + M` riduce a icona la finestra attiva. Una finestra ridotta a icona attende nel dock; fai clic sulla sua app per riportarla indietro.

Chrome e gli altri browser basati su Chromium ricevono la stessa barra del titolo, perché Omarchy li imposta per usare la barra del titolo di sistema. Un browser che hai riportato alla sua cornice proprietaria salta la barra del titolo e usa invece la propria intestazione; `Super + Alt + F` lo ingrandisce e `Super + M` lo riduce a icona.

### Il dock

Ogni spazio di lavoro ha un dock, con le tue app fissate, tutto ciò che è in esecuzione e un pulsante app che apre una griglia di ogni app. Anche `Super + Alt + Space` e _Apps_ nel menu di Omarchy aprono quella griglia. Il dock resta visibile mentre uno spazio di lavoro è vuoto, e una volta che lo spazio di lavoro ha una finestra si nasconde finché il puntatore non raggiunge il suo bordo. Una finestra a schermo intero lo nasconde del tutto.

![Il dock mostrato sopra due finestre affiancate, il file manager e Neovim](images/navigation-dock-windows.webp)

![La griglia delle app con un campo di ricerca e un'icona per ogni app installata](images/navigation-apps-grid.webp)

| Fai questo | Per |
| --- | --- |
| Fai clic su un'app | Aprirla, o portare in primo piano la sua finestra. Fai di nuovo clic per scorrere le sue finestre |
| Fai clic con il pulsante centrale su un'app | Aprire una nuova finestra |
| Fai clic con il pulsante destro su un'app | Mantenerla nel dock, rimuoverla o chiuderla |
| Trascina un'icona lungo il dock | Spostarla. Trascinando un'app in esecuzione tra le altre, la mantieni lì |
| Trascina il pulsante app verso un altro bordo dello schermo | Spostare il dock lì |
| Fai clic con il pulsante destro sul pulsante app | Impostare _Position_, _Layout_, _Visibility_ e _Background_ |
| Fai clic con il pulsante destro su un'app nella griglia, o premi `Delete` | Disinstallarla |

Alcune app rispondono a un clic in modo diverso. Files riporta indietro solo una finestra dallo spazio di lavoro su cui ti trovi e altrimenti ne apre una nuova. Terminal e Agent avviano sempre un'altra finestra, anche se prima torna una finestra ridotta a icona. Le app che mantieni nel dock sono attenuate mentre non sono in esecuzione.

Il menu del pulsante app, _Appearance_ nel menu di Omarchy e i comandi in un terminale modificano tutti le stesse impostazioni:

| Impostazione | Cosa fa | Nel menu di Omarchy | Da un terminale |
| --- | --- | --- | --- |
| _Position_ | Sceglie il bordo dello schermo su cui si trova il dock | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Imposta [il layout predefinito](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Mantiene il dock sempre attivo, fa in modo che la prima app lo nasconda, o lo mantiene sempre nascosto | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Mantiene le icone _Glassy_ o _Clear_ sempre | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

A meno che tu non imposti uno sfondo, le icone stanno da sole su uno spazio di lavoro vuoto, e su una mensola vitrea che sfoca ciò che c'è dietro di esse una volta che lo spazio di lavoro ha una finestra.

Per disattivare il dock, usa _Appearance > Dock > Visibility > Disable_ o `omarchy dock visibility off`. Allora compare solo mentre una finestra è ridotta a icona, così puoi riportare indietro quella finestra, a meno che la barra non abbia un [elenco delle finestre o barra dei menu](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Icone sul desktop

Il desktop è spoglio così come viene fornito. _Appearance > Desktop Icons_ mette le icone lungo il lato sinistro o destro, per il computer, la cartella home, i documenti, il disco, la rete, il browser, il terminale, le impostazioni e il cestino. Fai doppio clic su una per aprirla.

Per averne solo alcune, indica per nome quelle che vuoi, in ordine:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

Apri _Aspetto > Layout workspace > Layout abilitati_ per scegliere una combinazione di Affiancamento, Scorrimento e Flottanti. Le scorciatoie passano tra i layout abilitati. Gli spazi di lavoro il cui layout è disabilitato usano il layout predefinito abilitato finché non lo riabiliti. Se disabiliti il predefinito, Omarchy usa il primo layout abilitato in quest’ordine. Da terminale, usa `omarchy hyprland workspace layout cycle scrolling floating` per abilitare Scorrimento e Flottanti.

### Raggruppare le finestre

Un gruppo è composto da diverse finestre che condividono un'unica tessera, come schede. Raggruppi le finestre usando `Super + G`. Una volta che sei in un gruppo, ogni finestra che avvii mentre è attivo apparterrà al gruppo. Puoi spostarti tra queste finestre raggruppate usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per andare direttamente alle finestre raggruppate in ordine.

Puoi spostare una finestra fuori dal raggruppamento con `Super + Alt + G` o smontare l'intero gruppo premendo di nuovo `Super + G`. Infine, puoi spostare le finestre fuori dal gruppo al suo interno con `Super + Alt + Arrows`.

### Estrarre le finestre

Puoi estrarre una finestra dalla sua allocazione nello spazio di lavoro con `Super + O`. La fisserà come finestra floating che ti segue in qualsiasi spazio di lavoro tu vada. Ottimo per i lettori video e simili.

![Activity Monitor estratto e floating sopra due finestre affiancate](images/navigation-popped-window.webp)

### Spazio di lavoro scratchpad

C'è uno speciale spazio di lavoro scratchpad a dimensione intera che si sovrappone a qualsiasi spazio di lavoro su cui ti trovi attualmente. Accedi a ciò che contiene usando `Super + S`, e vi posizioni le finestre usando `Super + Alt + S`.

Funziona bene per controlli o un terminale con cui vuoi interagire rapidamente senza lasciare lo spazio di lavoro corrente.

### Console Quake

Infine, c'è una console Quake a mezza altezza che scende sopra qualsiasi spazio di lavoro su cui ti trovi attualmente. Attivala o disattivala con `Super + the key above Tab` (grave sui layout US), e posiziona lì una finestra usando `Super + Shift + the key above Tab`.

La prima volta che si apre, avvia un terminale. Se preferisci avere lì il tuo [agent](32-ai.md) predefinito, sceglilo in _Setup > Keyboard > Qconsole_. Le macchine installate prima che questa impostazione esistesse restano sull'agent finché non la modifichi.

Mentre la console contiene una singola finestra, scende come pannello centrato invece di estendersi su tutto lo schermo. Metti una seconda app su di essa e torna alla larghezza intera, così le due hanno spazio per stare fianco a fianco.

Per spostare una finestra fuori dallo scratchpad o dalla console, inviala direttamente a un altro spazio di lavoro con qualcosa come `Super + Shift + 1`.

### Ci vuole un po' per abituarsi!

Ci vuole un po' di tempo per abituarsi a navigare il desktop in questo modo, ma una volta che lo fai, sarà difficile tornare a un'esperienza desktop tradizionale guidata dal mouse!
