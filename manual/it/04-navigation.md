# Navigazione

Tutto in Omarchy avviene tramite la tastiera — _TUTTO!_ Quando il sistema si avvia per la prima volta, letteralmente non puoi fare nulla con il solo mouse. Ma puoi premere `Super + Space` per aprire il Menu Omarchy e da qui puoi fare praticamente tutto.

Ma il menu Omarchy non è nemmeno pensato per essere il modo principale di utilizzare il sistema per la maggior parte del tempo. Possiamo andare più veloci di così! Tutte le applicazioni più importanti sono associate direttamente a singole scorciatoie. Avvii il terminale con `Super + Return` e un browser con `Super + Shift + Return`. Prova a fare una cosa dopo l'altra e vedrai la magia del tiling di Hyprland in azione:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Puoi poi premere `Super + J` per impilarle una sopra l'altra invece che affiancate:

 ![navigation-stacked](images/navigation-stacked.webp)

Premi di nuovo `Super + J` per riportarle nelle loro posizioni affiancate. Poi prova `Super + Shift + Arrow Right` mentre sei nel browser per scambiare le finestre.

Ora prova `Super + Shift + T` per avviare il monitor Activity. Apparirà come una finestra fluttuante, con una barra del titolo da cui trascinarla e pulsanti per minimizzarla, massimizzarla, affiancarla e chiuderla. Ogni finestra fluttuante ne ha una, ovunque si trovi. Puoi affiancarla usando il suo pulsante di affiancamento o `Super + T` (e premi di nuovo per renderla di nuovo fluttuante, poiché una finestra affiancata non ha barra del titolo). Ora premi `Super + Shift + F` per aprire il gestore dei file. Avrai una bella configurazione a quattro:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navighi tra le finestre per scegliere quella attiva con `Super + Arrow`. Questo sposterà il focus e porterà il cursore al centro della nuova applicazione. Al bordo di uno schermo, continua sul monitor su quel lato.

Se premi `Super + Shift + 2`, sposterai l'applicazione attualmente attiva sul secondo workspace. `Super + Shift + 1` la riporta indietro. (E `Super + Shift + Alt + 2` sposterà l'applicazione attualmente attiva sul secondo workspace senza passare a esso).

Con più di un monitor, ogni monitor ha i propri workspace da 1 a 10. `Super + 2` va al secondo workspace del monitor su cui ti trovi, e la barra superiore di ogni monitor mostra i propri workspace e quello che sta visualizzando. `Super + Tab` scorre i workspace sul monitor su cui ti trovi. `Super + Shift + Ctrl + Arrows` sposta la finestra su cui ti trovi sul monitor in quella direzione, sul workspace che sta visualizzando, e `Super + Shift + Alt + Arrows` sposta il workspace su cui ti trovi sul monitor in quella direzione, dove prende lo stesso numero se è libero. Un monitor conserva i suoi workspace quando lo scolleghi: si uniscono a quelli di un altro schermo, numerati dopo quelli che ha già, e tornano ai loro vecchi numeri quando il monitor ritorna.

Se tieni premuto `Super` e usi il mouse per fare clic su una finestra, potrai riorganizzare la sua posizione. Se tieni premuto `Super` e usi il pulsante destro del mouse, puoi ridimensionare liberamente la finestra.

Chiudi una finestra con `Super + W` o `Super + Q` (e chiudi tutte le finestre con `Ctrl + Alt + Delete`).

Puoi anche andare a schermo intero con `Super + F` o anche solo a tutta larghezza (mantenendo la barra superiore) con `Super + Alt + F` o a schermo intero all'interno di una finestra con `Super + Ctrl + F` (ottimo per YouTube!).

### Layout dwindle vs scrolling

Il layout predefinito di Omarchy si chiama dwindle. Mantiene tutte le finestre che apri su un singolo workspace sempre visibili, anche se deve ridurle.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ma puoi anche scegliere di trasformare un workspace nel layout scrolling, dove le finestre sono allineate affiancate, oltre il bordo visibile dello schermo. Oppure puoi renderlo floating, dove le finestre si sovrappongono liberamente e le posizioni tu stesso.

Premendo `Super + L` un singolo workspace diventa floating, premendolo di nuovo diventa scrolling e una terza pressione lo riporta a dwindle. `Super + Alt + L` li scorre nell'altro verso. Una finestra che è comunque fluttuante — una che hai estratto con `Super + T`, o un'app che si apre sempre come fluttuante — resta fluttuante quando il workspace torna al tiling. La barra superiore contrassegna il workspace su cui ti trovi con il suo layout: un quadrato per dwindle, un triangolo per floating e un cerchio per scrolling. Anche facendo clic su quel contrassegno si scorre il layout, e lo stesso fa il tasto display sui laptop che ne hanno uno.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

La scelta è per workspace e rimane. Così puoi tenere il workspace 1 su dwindle per la navigazione e il workspace 2 su scrolling per il codice, e torneranno così dopo un riavvio.

Se desideri usare il layout scrolling come predefinito, puoi impostarlo in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Workspace floating

Un workspace floating funziona come un desktop tradizionale: le finestre si sovrappongono, e le sposti e ridimensioni tu stesso. Ogni finestra riceve una barra del titolo nei colori del tuo tema, con pulsanti per minimizzare, massimizzare, affiancare e chiudere. Anche `Super + M` minimizza la finestra attiva. Una finestra minimizzata aspetta nel dock; fai clic sulla sua app per riportarla. Fai clic su una finestra per portarla in primo piano. Ridimensionala da qualsiasi bordo o angolo. Fai doppio clic su una barra del titolo per massimizzare la finestra mantenendo visibile la barra superiore, e di nuovo per riottenere le sue vecchie dimensioni. Chrome e altri browser basati su Chromium, Disks e Document Viewer saltano la barra del titolo e usano invece la propria intestazione; `Super + Alt + F` li massimizza, e `Super + M` li minimizza.

Ogni workspace ha un dock, con le tue app bloccate, tutto ciò che è in esecuzione e una griglia di ogni app dietro il pulsante delle app, che anche `Super + Alt + Space` e _Apps_ nel menu Omarchy aprono. Fai clic con il pulsante destro su un'app nella griglia, o premi `Delete`, per disinstallarla. Fai clic su un'app per aprirla, o per portare in primo piano la sua finestra; fai di nuovo clic per scorrere le sue finestre. Files riporta solo una finestra dal workspace su cui ti trovi e altrimenti ne apre una nuova, e Terminal e Agent ne avviano sempre un'altra, anche se una finestra minimizzata torna prima. Fai clic con il pulsante centrale per aprire una nuova finestra. Trascina un'icona lungo il dock per spostarla; trascinare un'app in esecuzione tra le altre la mantiene lì. Fai clic con il pulsante destro per mantenere un'app nel dock, rimuoverla o chiuderla. Il dock resta visibile mentre un workspace è vuoto, e una volta che il workspace ha una finestra si nasconde finché il puntatore non raggiunge il suo bordo. Una finestra a schermo intero lo nasconde del tutto. Trascina il pulsante delle app verso un altro bordo dello schermo per spostare lì il dock. Fai clic con il pulsante destro su di esso per _Position_, per scegliere un bordo, _Layout_, per impostare il layout predefinito come fa _Appearance > Workspace Layout_, e _Visibility_, per mantenere il dock sempre visibile, fare in modo che la prima app lo nasconda, o mantenerlo sempre nascosto. `omarchy dock visibility always` lo imposta da un terminale. La posizione si trova anche in _Appearance > Dock > Dock Position_, e `omarchy dock position left` la imposta da un terminale. Le app che mantieni nel dock sono sbiadite mentre non sono in esecuzione. Per spegnere il dock, usa _Appearance > Dock > Dock Visibility > Disable Dock_ o `omarchy dock visibility off`.

I nuovi workspace, e quelli a cui non hai dato un layout proprio con `Super + L`, usano il layout predefinito. Cambiare il predefinito reimposta a esso ogni workspace senza finestre, mentre uno con finestre mantiene il layout che ha. Una finestra minimizzata nel dock conta ancora come una finestra sul workspace che ha lasciato. Sceglilo in _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. `omarchy hyprland workspace layout default scrolling` lo imposta da un terminale.

### Raggruppare le finestre

Le finestre possono essere raggruppate usando `Super + G`. Una volta che sei in un gruppo, ogni finestra che avvii mentre è attivo apparterrà al gruppo. Puoi spostarti tra queste finestre raggruppate usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per andare direttamente alle finestre raggruppate in ordine.

Puoi spostare una finestra fuori dal gruppo con `Super + Alt + G` o smontare l'intero gruppo premendo di nuovo `Super + G`. Infine, puoi spostare nel gruppo finestre che ne sono fuori con `Super + Alt + Arrows`.

### Estrarre le finestre

Puoi estrarre una finestra dalla sua assegnazione al workspace con `Super + O`. Questo la bloccherà come una finestra fluttuante che ti segue su qualsiasi workspace tu vada. Ottimo per i lettori video e simili.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Workspace scratchpad

C'è uno speciale workspace scratchpad a dimensione intera che si sovrappone a qualsiasi workspace su cui ti trovi attualmente. Accedi a ciò che contiene usando `Super + S`, e vi posizioni le finestre usando `Super + Alt + S`.

Funziona bene per controlli o un terminale con cui vuoi interagire rapidamente senza lasciare il workspace corrente.

### Console Quake

Infine, c'è una console Quake a mezza altezza che scende sopra qualsiasi workspace su cui ti trovi attualmente. Attivala e disattivala con `Super + the key above Tab` (grave sui layout US), e posiziona lì una finestra usando `Super + Shift + the key above Tab`.

La prima volta che si apre, avvia il tuo agent predefinito, o ti chiede di sceglierne uno se non ne hai ancora scelto uno. Mentre la console contiene una singola finestra, scende come un pannello centrato invece di estendersi su tutto lo schermo. Mettici una seconda app e torna a tutta larghezza, così le due hanno spazio per stare affiancate.

Per spostare una finestra fuori dallo scratchpad o dalla console, inviala direttamente a un altro workspace con qualcosa come `Super + Shift + 1`.

### Ci vuole un po' per abituarsi!

Ci vuole un po' di tempo per abituarsi a navigare il desktop in questo modo, ma una volta che lo fai, sarà difficile tornare a un'esperienza desktop tradizionale guidata dal mouse!
