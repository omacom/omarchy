# Navigazione

Tutto in Omarchy avviene tramite la tastiera — _TUTTO!_ Quando il sistema si avvia per la prima volta, trovi un'area di lavoro vuota con la barra superiore e il dock, e puoi fare clic su un'app nel dock o sul logo di Omarchy nella barra. Ma il modo rapido è premere `Super + Space` per aprire il Menu di Omarchy, e da lì puoi fare praticamente tutto.

Ma il menu di Omarchy non è nemmeno pensato per essere il modo principale di usare il sistema per la maggior parte del tempo. Possiamo andare più veloci di così! Tutte le applicazioni più importanti sono associate direttamente a singole scorciatoie. Avvii il terminale con `Super + Return` e un browser con `Super + Shift + Return`. Prova a farlo uno dopo l'altro e vedrai la magia dell'affiancamento di Hyprland in azione:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Puoi poi premere `Super + J` per impilarle una sopra l'altra invece che affiancarle:

 ![navigation-stacked](images/navigation-stacked.webp)

Premi di nuovo `Super + J` per riportarle nelle loro posizioni affiancate. Poi prova `Super + Shift + Arrow Right` mentre sei nel browser per scambiare le finestre.

Ora prova `Super + Shift + T` per avviare il monitor delle attività. Apparirà come una finestra fluttuante, con una barra del titolo da trascinare e pulsanti per ridurla a icona, ingrandirla, affiancarla e chiuderla. Ogni finestra fluttuante ne ha una, ovunque si trovi. Puoi affiancarla usando il suo pulsante di affiancamento o `Super + T` (e premi di nuovo per renderla di nuovo fluttuante, dato che una finestra affiancata non ha barra del titolo). Ora premi `Super + Shift + F` per aprire il file manager. Avrai una bella configurazione a quattro:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navighi tra le finestre per attivare quella che vuoi con `Super + Arrow`. In questo modo cambi il focus e sposti il cursore al centro della nuova applicazione. Al bordo di uno schermo, prosegue verso il monitor su quel lato.

Se premi `Super + Shift + 2`, sposti l'applicazione attualmente attiva sulla seconda area di lavoro. `Super + Shift + 1` la riporta indietro. (E `Super + Shift + Alt + 2` sposta l'applicazione attualmente attiva sulla seconda area di lavoro senza passarci).

Con più di un monitor, ogni monitor ha le sue aree di lavoro da 1 a 10. `Super + 2` va alla seconda area di lavoro del monitor su cui ti trovi, e la barra superiore di ogni monitor mostra le sue aree di lavoro e quella che sta visualizzando. `Super + Tab` scorre le aree di lavoro sul monitor su cui ti trovi. `Super + Shift + Ctrl + Arrows` sposta la finestra su cui ti trovi sul monitor in quella direzione, sull'area di lavoro che sta visualizzando, e `Super + Shift + Alt + Arrows` sposta l'area di lavoro su cui ti trovi sul monitor in quella direzione, dove assume lo stesso numero se è libero. Un monitor conserva le sue aree di lavoro quando lo scolleghi: si uniscono a quelle di un altro schermo, numerate dopo quelle che ha già, e tornano sotto i loro vecchi numeri quando il monitor ritorna.

Se tieni premuto `Super` e usi il mouse per fare clic su una finestra, potrai riorganizzare la sua posizione. Se tieni premuto `Super` e usi il pulsante destro del mouse, puoi ridimensionare liberamente la finestra.

Chiudi una finestra con `Super + W` o `Super + Q` (e chiudi tutte le finestre con `Ctrl + Alt + Delete`).

Puoi anche andare a schermo intero con `Super + F` o anche solo a tutta larghezza (mantenendo la barra superiore) con `Super + Alt + F` o a schermo intero all'interno di una finestra con `Super + Ctrl + F` (ottimo per YouTube!).

### Dwindle contro layout a scorrimento

Il layout predefinito di Omarchy si chiama dwindle. Mantiene tutte le finestre che apri su una singola area di lavoro visibili in ogni momento, anche se deve ridurle.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ma puoi anche scegliere di trasformare un'area di lavoro nel layout a scorrimento, dove le finestre sono allineate una accanto all'altra, oltre il bordo visibile dello schermo. Oppure puoi renderla fluttuante, dove le finestre si sovrappongono liberamente e le posizioni tu stesso.

Premendo `Super + L` rendi fluttuante una singola area di lavoro, premendolo di nuovo la rendi a scorrimento, e una terza pressione la riporta a dwindle. `Super + Alt + L` le attraversa nell'altro senso. Una finestra che fluttua comunque — una che hai estratto con `Super + T`, o un'app che si apre sempre fluttuante — continua a fluttuare quando l'area di lavoro torna all'affiancamento. La barra superiore contrassegna l'area di lavoro su cui ti trovi con il suo layout: un quadrato per dwindle, un triangolo per fluttuante e un cerchio per a scorrimento. Anche facendo clic su quel simbolo scorri il layout, e lo stesso fa il tasto dello schermo sui laptop che ne hanno uno.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

La scelta è per area di lavoro, e resta. Quindi puoi mantenere l'area di lavoro 1 su dwindle per navigare e l'area di lavoro 2 su a scorrimento per il codice, e torneranno così dopo un riavvio.

Se desideri usare il layout a scorrimento come predefinito, puoi impostarlo in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Aree di lavoro fluttuanti

Un'area di lavoro fluttuante funziona come un desktop tradizionale: le finestre si sovrappongono, e le sposti e le dimensioni tu stesso. Ogni finestra riceve una barra del titolo nei colori del tuo tema, con pulsanti per ridurre a icona, ingrandire, affiancare e chiudere. Anche `Super + M` riduce a icona la finestra attiva. Una finestra ridotta a icona attende nel dock; fai clic sulla sua app per riportarla. Fai clic su una finestra per portarla in primo piano. Ridimensionala da qualsiasi bordo o angolo. Fai doppio clic su una barra del titolo per ingrandire la finestra mantenendo visibile la barra superiore, e di nuovo per ripristinare le sue vecchie dimensioni. Chrome e gli altri browser basati su Chromium ricevono la stessa barra del titolo, perché Omarchy li imposta in modo che usino la barra del titolo di sistema. Un browser che hai riportato alla sua cornice salta la barra del titolo e usa invece la sua intestazione; `Super + Alt + F` lo ingrandisce, e `Super + M` lo riduce a icona.

Ogni area di lavoro ha un dock, con le tue app fissate, tutto ciò che è in esecuzione, e una griglia di ogni app dietro il pulsante delle app, che anche `Super + Alt + Space` e _App_ nel menu di Omarchy aprono. Fai clic con il pulsante destro su un'app sulla griglia, o premi `Delete`, per disinstallarla. Fai clic su un'app per aprirla, o per portare in primo piano la sua finestra; fai di nuovo clic per scorrere le sue finestre. Files riporta indietro solo una finestra dall'area di lavoro su cui ti trovi e altrimenti ne apre una nuova, e Terminal e Agent ne avviano sempre un'altra, anche se una finestra ridotta a icona torna per prima. Il clic centrale apre una nuova finestra. Trascina un'icona lungo il dock per spostarla; trascinare un'app in esecuzione tra le altre la mantiene lì. Fai clic con il pulsante destro per mantenere un'app nel dock, toglierla o chiuderla. Il dock resta fuori mentre un'area di lavoro è vuota, e una volta che l'area di lavoro ha una finestra si nasconde finché il puntatore non raggiunge il suo bordo. Una finestra a schermo intero lo nasconde del tutto. Trascina il pulsante delle app verso un altro bordo dello schermo per spostare lì il dock. Fai clic con il pulsante destro su di esso per _Posizione_, per scegliere un bordo, _Layout_, per impostare il layout predefinito come fa _Aspetto > Disposizione dell'area di lavoro_, e _Visibilità_, per mantenere il dock sempre attivo, far sì che la prima app lo nasconda, o mantenerlo sempre nascosto. `omarchy dock visibility always` lo imposta da un terminale. Le icone stanno da sole su un'area di lavoro vuota, e su uno scaffale vitreo che sfoca ciò che c'è dietro di loro una volta che l'area di lavoro ha una finestra; _Sfondo_ nello stesso menu le mantiene invece sempre _Vitree_ o _Trasparenti_, come fanno _Aspetto > Dock > Sfondo del dock_ e `omarchy dock background glassy`. La posizione si trova anche sotto _Aspetto > Dock > Posizione del dock_, e `omarchy dock position left` la imposta da un terminale. Le app che mantieni nel dock sono sbiadite mentre non sono in esecuzione. Per disattivare il dock, usa _Aspetto > Dock > Visibilità del dock > Disattiva dock_ o `omarchy dock visibility off`.

Le nuove aree di lavoro, e quelle a cui non hai dato un layout proprio con `Super + L`, usano il layout predefinito. Cambiare il predefinito reimposta a esso ogni area di lavoro senza finestre, mentre una con finestre mantiene il layout che ha. Una finestra ridotta a icona nel dock conta ancora come una finestra sull'area di lavoro che ha lasciato. Sceglilo sotto _Aspetto > Disposizione dell'area di lavoro_: Affiancato, Fluttuante o A scorrimento. `omarchy hyprland workspace layout default scrolling` lo imposta da un terminale.

### Raggruppamento delle finestre

Le finestre possono essere raggruppate usando `Super + G`. Una volta che sei in un gruppo, ogni finestra che avvii mentre è attivo apparterrà al gruppo. Puoi spostarti tra queste finestre raggruppate usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per andare direttamente alle finestre raggruppate in ordine.

Puoi spostare una finestra fuori dal raggruppamento con `Super + Alt + G` o smontare l'intero gruppo premendo di nuovo `Super + G`. Infine, puoi spostare le finestre fuori dal gruppo al suo interno con `Super + Alt + Arrows`.

### Estrarre le finestre

Puoi estrarre una finestra dalla sua assegnazione all'area di lavoro con `Super + O`. La fisserà come una finestra fluttuante che ti segue su qualsiasi area di lavoro tu vada. Ottimo per i lettori video e simili.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Area di lavoro scratchpad

C'è una speciale area di lavoro scratchpad a dimensione intera che si sovrappone a qualsiasi area di lavoro su cui ti trovi attualmente. Accedi a ciò che c'è su di essa usando `Super + S`, e collochi lì le finestre usando `Super + Alt + S`.

Funziona bene per controlli o un terminale con cui vuoi interagire rapidamente senza lasciare l'area di lavoro corrente.

### Console Quake

Infine, c'è una console Quake a mezza altezza che scende sopra qualsiasi area di lavoro su cui ti trovi attualmente. Attivala o disattivala con `Super + the key above Tab` (accento grave sui layout US), e colloca lì una finestra usando `Super + Shift + the key above Tab`.

La prima volta che si apre, avvia il tuo agente predefinito, o ti chiede di sceglierne uno se non ne hai ancora scelto uno. Mentre la console contiene una singola finestra, scende come un pannello centrato anziché estendersi su tutto lo schermo. Metti una seconda app su di essa e torna alla larghezza completa, così le due hanno spazio per stare affiancate.

Per spostare una finestra fuori dallo scratchpad o dalla console, inviala direttamente a un'altra area di lavoro con qualcosa come `Super + Shift + 1`.

### Ci vuole un po' per abituarsi!

Ci vuole un po' per abituarsi a navigare il desktop in questo modo, ma una volta che lo fai, sarà difficile tornare a un'esperienza desktop tradizionale guidata dal mouse!
