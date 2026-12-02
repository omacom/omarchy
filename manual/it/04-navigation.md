# Navigazione

Tutto in Omarchy avviene tramite la tastiera — _TUTTO!_ Quando il sistema si avvia per la prima volta, letteralmente non puoi fare nulla con il solo mouse. Ma puoi premere `Super + Space` per aprire il Menu Omarchy e da qui puoi fare praticamente tutto.

Ma il menu Omarchy non è nemmeno pensato per essere il modo principale di usare il sistema per la maggior parte del tempo. Possiamo andare più veloci di così! Tutte le applicazioni più importanti sono associate direttamente a singole scorciatoie. Avvii il terminale con `Super + Return` e un browser con `Super + Shift + Return`. Prova a farlo uno dopo l'altro e vedrai la magia dell'affiancamento di Hyprland in azione:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Puoi poi premere `Super + J` per impilarle una sopra l'altra invece che affiancate:

 ![navigation-stacked](images/navigation-stacked.webp)

Premi di nuovo `Super + J` per riportarle nelle loro posizioni affiancate. Poi prova `Super + Shift + Arrow Right` mentre sei nel browser per scambiare le finestre.

Ora prova `Super + Shift + T` per avviare il monitor Activity. Apparirà come una finestra fluttuante, con una barra del titolo da cui trascinarla e pulsanti per ridurla a icona, ingrandirla, affiancarla e chiuderla. Ogni finestra fluttuante ne ha una, ovunque si trovi. Puoi affiancarla usando il suo pulsante di affiancamento o `Super + T` (e premerlo di nuovo per renderla di nuovo fluttuante, dato che una finestra affiancata non ha barra del titolo). Ora premi `Super + Shift + F` per aprire il gestore file. Avrai una bella configurazione a quattro:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Ti sposti tra le finestre per attivare quella che vuoi con `Super + Arrow`. Questo cambierà il focus e sposterà il cursore al centro della nuova applicazione. Al bordo di uno schermo, prosegue sul monitor su quel lato.

Se premi `Super + Shift + 2`, sposterai l'applicazione attualmente attiva sul secondo workspace. `Super + Shift + 1` la riporta indietro. (E `Super + Shift + Alt + 2` sposterà l'applicazione attualmente attiva sul secondo workspace senza passare a esso).

Con più di un monitor, ogni monitor ha i suoi workspace da 1 a 10. `Super + 2` va al secondo workspace del monitor su cui ti trovi, e la barra superiore di ogni monitor mostra i suoi workspace e quello che sta visualizzando. `Super + Tab` scorre i workspace sul monitor su cui ti trovi. `Super + Shift + Ctrl + Arrows` sposta la finestra su cui ti trovi sul monitor in quella direzione, sul workspace che sta visualizzando, e `Super + Shift + Alt + Arrows` sposta il workspace su cui ti trovi sul monitor in quella direzione, dove prende lo stesso numero se è libero. Un monitor conserva i suoi workspace quando lo scolleghi: si uniscono a quelli di un altro schermo, numerati dopo quelli che ha già, e tornano ai loro vecchi numeri quando il monitor ritorna.

Se tieni premuto `Super` e usi il mouse per fare clic su una finestra, potrai riorganizzare la sua posizione. Se tieni premuto `Super` e usi il pulsante destro del mouse, puoi ridimensionare liberamente la finestra.

Chiudi una finestra con `Super + W` o `Super + Q` (e chiudi tutte le finestre con `Ctrl + Alt + Delete`).

Puoi anche andare a schermo intero con `Super + F` o anche solo a larghezza intera (mantenendo la barra superiore) con `Super + Alt + F` o a schermo intero all'interno di una finestra con `Super + Ctrl + F` (ottimo per YouTube!).

### Layout dwindle vs scrolling

Il layout predefinito di Omarchy si chiama dwindle. Mantiene tutte le finestre che apri su un singolo workspace visibili in ogni momento, anche se deve rimpicciolirle.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ma puoi anche scegliere di trasformare un workspace nel layout scrolling, dove le finestre sono allineate una accanto all'altra, oltre il bordo visibile dello schermo. Oppure puoi renderlo fluttuante, dove le finestre si sovrappongono liberamente e le posizioni tu stesso.

Premendo `Super + L` un singolo workspace diventa fluttuante, premendolo di nuovo diventa scrolling, e una terza pressione lo riporta a dwindle. `Super + Alt + L` li scorre nell'altro senso. Una finestra che fluttua comunque — una che hai estratto con `Super + T`, o un'app che si apre sempre fluttuante — resta fluttuante quando il workspace torna all'affiancamento. La barra superiore contrassegna il workspace su cui ti trovi con il suo layout: un quadrato per dwindle, un triangolo per fluttuante e un cerchio per scrolling. Anche facendo clic su quel contrassegno si scorre il layout, e lo stesso fa il tasto display sui portatili che ne hanno uno.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

La scelta è per workspace, ed è permanente. Quindi puoi tenere il workspace 1 su dwindle per navigare e il workspace 2 su scrolling per il codice, e torneranno così dopo un riavvio.

Se desideri usare il layout scrolling come predefinito, puoi impostarlo in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Workspace fluttuanti

Un workspace fluttuante funziona come un desktop tradizionale: le finestre si sovrappongono, e le sposti e le ridimensioni tu stesso. Ogni finestra riceve una barra del titolo nei colori del tuo tema, con pulsanti per ridurre a icona, ingrandire, affiancare e chiudere. Anche `Super + M` riduce a icona la finestra attiva. Una finestra ridotta a icona aspetta nel dock; fai clic sulla sua app per riportarla. Fai clic su una finestra per portarla in primo piano. Ridimensionala da qualsiasi bordo o angolo. Fai doppio clic su una barra del titolo per ingrandire la finestra mantenendo visibile la barra superiore, e di nuovo per ripristinare le sue vecchie dimensioni. Chrome e altri browser basati su Chromium, Disks e Document Viewer saltano la barra del titolo e usano invece la propria intestazione; `Super + Alt + F` li ingrandisce, e `Super + M` li riduce a icona.

Ogni workspace ha un dock, con le tue app fissate, tutto ciò che è in esecuzione, e una griglia di ogni app dietro il pulsante delle app, che anche `Super + Alt + Space` e _App_ nel menu Omarchy aprono. Fai clic con il pulsante destro su un'app nella griglia, o premi `Delete`, per disinstallarla. Fai clic su un'app per aprirla, o per portare in primo piano la sua finestra; fai di nuovo clic per scorrere le sue finestre. Files riporta solo una finestra dal workspace su cui ti trovi e altrimenti ne apre una nuova, e Terminal e Agent ne avviano sempre un'altra, anche se una finestra ridotta a icona torna per prima. Il clic centrale apre una nuova finestra. Trascina un'icona lungo il dock per spostarla; trascinare un'app in esecuzione in mezzo alle altre la mantiene lì. Fai clic con il pulsante destro per mantenere un'app nel dock, toglierla o chiuderla. Il dock resta visibile mentre un workspace è vuoto, e una volta che il workspace ha una finestra si nasconde finché il puntatore non raggiunge il suo bordo. Una finestra a schermo intero lo nasconde del tutto. Trascina il pulsante delle app verso un altro bordo dello schermo per spostare lì il dock. Fai clic con il pulsante destro su di esso per _Posizione_, per scegliere un bordo, _Layout_, per impostare il layout predefinito come fa _Aspetto > Layout workspace_, e _Visibilità_, per mantenere il dock sempre attivo, fare in modo che la prima app lo nasconda, o mantenerlo sempre nascosto. `omarchy dock visibility always` lo imposta da un terminale. Le icone stanno nude su qualsiasi cosa ci sia dietro di loro; _Sfondo_ nello stesso menu mette una mensola sfocata sotto di loro, come fanno _Aspetto > Dock > Sfondo del dock_ e `omarchy dock backdrop on`. La posizione si trova anche sotto _Aspetto > Dock > Posizione del dock_, e `omarchy dock position left` la imposta da un terminale. Le app che mantieni nel dock sono sbiadite mentre non sono in esecuzione. Per disattivare il dock, usa _Aspetto > Dock > Visibilità del dock > Disattiva dock_ o `omarchy dock visibility off`.

I nuovi workspace, e qualsiasi workspace a cui non hai assegnato un layout proprio con `Super + L`, usano il layout predefinito. Cambiare il predefinito reimposta su di esso ogni workspace senza finestre, mentre uno con finestre sopra mantiene il layout che ha. Una finestra ridotta a icona nel dock conta ancora come una finestra sul workspace che ha lasciato. Sceglilo sotto _Aspetto > Layout workspace_: Affiancato, Fluttuante o Scrolling. `omarchy hyprland workspace layout default scrolling` lo imposta da un terminale.

### Raggruppare le finestre

Le finestre possono essere raggruppate usando `Super + G`. Una volta che sei in un gruppo, ogni finestra che avvii mentre è attivo apparterrà al gruppo. Puoi spostarti tra queste finestre raggruppate usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per andare direttamente alle finestre raggruppate in ordine.

Puoi spostare una finestra fuori dal raggruppamento con `Super + Alt + G` o smontare l'intero gruppo premendo di nuovo `Super + G`. Infine, puoi spostare finestre fuori dal gruppo al suo interno con `Super + Alt + Arrows`.

### Estrarre le finestre

Puoi estrarre una finestra dalla sua allocazione nel workspace con `Super + O`. La fisserà come una finestra fluttuante che ti segue su qualsiasi workspace tu vada. Ottimo per i lettori video e simili.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Workspace scratchpad

C'è uno speciale workspace scratchpad a dimensione intera che si sovrappone a qualsiasi workspace su cui ti trovi attualmente. Accedi a ciò che contiene usando `Super + S`, e posizioni lì le finestre usando `Super + Alt + S`.

Funziona bene per controlli o un terminale con cui vuoi interagire rapidamente senza lasciare il workspace corrente.

### Console Quake

Infine, c'è una console Quake a mezza altezza che scende sopra qualsiasi workspace su cui ti trovi attualmente. Attivala o disattivala con `Super + the key above Tab` (accento grave nei layout US), e posiziona lì una finestra usando `Super + Shift + the key above Tab`.

La prima volta che si apre, avvia il tuo agent predefinito, o ti chiede di sceglierne uno se non ne hai ancora scelto uno. Mentre la console contiene una singola finestra, scende come un pannello centrato invece di estendersi su tutto lo schermo. Metti una seconda app su di essa e torna alla larghezza intera, così le due hanno spazio per stare affiancate.

Per spostare una finestra fuori dallo scratchpad o dalla console, inviala direttamente a un altro workspace con qualcosa come `Super + Shift + 1`.

### Ci vuole un po' per abituarsi!

Ci vuole un po' per abituarsi a navigare il desktop in questo modo, ma una volta che lo fai, sarà difficile tornare a un'esperienza desktop tradizionale guidata dal mouse!
