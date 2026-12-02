# Navigazione

Tutto in Omarchy avviene tramite la tastiera — _TUTTO!_ Quando il sistema si avvia per la prima volta, letteralmente non puoi fare nulla con il solo mouse. Ma puoi premere `Super + Space` per mostrare il Menu di Omarchy e da qui puoi fare praticamente tutto.

Ma il menu di Omarchy non è nemmeno pensato per essere il modo principale di usare il sistema per la maggior parte del tempo. Possiamo andare più veloci di così! Tutte le applicazioni più importanti sono associate direttamente a singole scorciatoie. Avvii il terminale con `Super + Return` e un browser con `Super + Shift + Return`. Prova a fare una cosa dopo l'altra e vedrai in azione la magia dell'affiancamento di Hyprland:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Puoi poi premere `Super + J` per impilarle una sopra l'altra invece che affiancate:

 ![navigation-stacked](images/navigation-stacked.webp)

Premi di nuovo `Super + J` per riportarle nelle posizioni affiancate. Poi prova `Super + Shift + Arrow Right` mentre sei nel browser per scambiare le finestre.

Ora prova `Super + Shift + T` per avviare il monitor Attività. Apparirà come una finestra mobile, con una barra del titolo da cui trascinarla e pulsanti per ridurla a icona, ingrandirla, affiancarla e chiuderla. Ogni finestra mobile ne ha una, ovunque si trovi. Puoi affiancarla usando il suo pulsante di affiancamento o `Super + T` (e premilo di nuovo per renderla di nuovo mobile, perché una finestra affiancata non ha barra del titolo). Ora premi `Super + Shift + F` per aprire il file manager. Avrai una bella configurazione a quattro vie:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Ti sposti tra le finestre per scegliere quella attiva con `Super + Arrow`. Questo cambierà la finestra attiva e sposterà il cursore al centro della nuova applicazione. Al bordo di uno schermo, continua sul monitor su quel lato.

Se premi `Super + Shift + 2`, sposterai l'applicazione attualmente attiva sulla seconda area di lavoro. `Super + Shift + 1` la riporta indietro. (E `Super + Shift + Alt + 2` sposterà l'applicazione attualmente attiva sulla seconda area di lavoro senza passare ad essa).

Con più di un monitor, ogni monitor ha le proprie aree di lavoro da 1 a 10. `Super + 2` va alla seconda area di lavoro del monitor su cui ti trovi e la barra superiore di ogni monitor mostra le proprie aree di lavoro e quella che sta visualizzando. `Super + Tab` scorre le aree di lavoro sul monitor su cui ti trovi. `Super + Shift + Ctrl + Arrows` sposta la finestra su cui ti trovi sul monitor in quella direzione, sull'area di lavoro che sta visualizzando, e `Super + Shift + Alt + Arrows` sposta l'area di lavoro su cui ti trovi sul monitor in quella direzione, dove prende lo stesso numero se è libero. Un monitor conserva le sue aree di lavoro quando lo scolleghi: si uniscono a quelle di un altro schermo, numerate dopo quelle che ha già, e tornano ai loro vecchi numeri quando il monitor ritorna.

Se tieni premuto `Super` e usi il mouse per fare clic su una finestra, potrai riorganizzare dove si trova. Se tieni premuto `Super` e usi il pulsante destro del mouse, puoi ridimensionare liberamente la finestra.

Chiudi una finestra con `Super + W` o `Super + Q` (e chiudi tutte le finestre con `Ctrl + Alt + Delete`).

Puoi anche andare a schermo intero con `Super + F` o anche solo a tutta larghezza (mantenendo la barra superiore) con `Super + Alt + F` o a schermo intero all'interno di una finestra con `Super + Ctrl + F` (ottimo per YouTube!).

### Layout dwindle e layout a scorrimento

Il layout predefinito di Omarchy si chiama dwindle. Mantiene tutte le finestre che apri su una singola area di lavoro visibili in ogni momento, anche se deve rimpicciolirle.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ma puoi anche scegliere di trasformare un'area di lavoro nel layout a scorrimento, in cui le finestre sono allineate affiancate, oltre il bordo visibile dello schermo. Oppure puoi renderla mobile, in cui le finestre si sovrappongono liberamente e le posizioni tu stesso.

Premere `Super + L` rende mobile una singola area di lavoro, premerlo di nuovo la rende a scorrimento e una terza pressione la riporta a dwindle. `Super + Alt + L` le scorre nell'altro senso. Una finestra che è mobile comunque — una che hai estratto con `Super + T`, o un'app che si apre sempre mobile — resta mobile quando l'area di lavoro torna all'affiancamento. La barra superiore contrassegna l'area di lavoro su cui ti trovi con il suo layout: un quadrato per dwindle, un triangolo per mobile e un cerchio per a scorrimento. Anche fare clic su quel contrassegno scorre il layout, e lo stesso fa il tasto dello schermo sui portatili che ne hanno uno.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

La scelta è per area di lavoro e resta. Così puoi tenere l'area di lavoro 1 su dwindle per navigare e l'area di lavoro 2 su a scorrimento per programmare, e torneranno così dopo un riavvio.

Se vuoi usare il layout a scorrimento come predefinito, puoi impostarlo in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Aree di lavoro mobili

Un'area di lavoro mobile funziona come un desktop tradizionale: le finestre si sovrappongono e le sposti e ridimensioni tu stesso. Ogni finestra riceve una barra del titolo nei colori del tuo tema, con pulsanti per ridurre a icona, ingrandire, affiancare e chiudere. Anche `Super + M` riduce a icona la finestra attiva. Una finestra ridotta a icona aspetta nel dock; fai clic sulla sua app per riportarla indietro. Fai clic su una finestra per portarla in primo piano. Ridimensionala da qualsiasi bordo o angolo. Fai doppio clic su una barra del titolo per ingrandire la finestra mantenendo visibile la barra superiore, e di nuovo per ripristinare le sue vecchie dimensioni. Chrome e altri browser basati su Chromium, Disks e Document Viewer saltano la barra del titolo e usano invece la propria intestazione; `Super + Alt + F` li ingrandisce e `Super + M` li riduce a icona.

Ogni area di lavoro ha un dock, con le tue app bloccate, tutto ciò che è in esecuzione e una griglia di ogni app dietro il pulsante delle app, che anche `Super + Alt + Space` e _App_ nel menu di Omarchy aprono. Fai clic con il pulsante destro su un'app sulla griglia, o premi `Delete`, per disinstallarla. Fai clic su un'app per aprirla, o per portare in primo piano la sua finestra; fai di nuovo clic per scorrere le sue finestre. Files riporta indietro solo una finestra dall'area di lavoro su cui ti trovi e altrimenti ne apre una nuova, e Terminal e Agent ne avviano sempre un'altra, anche se una finestra ridotta a icona torna prima. Fai clic con il pulsante centrale per aprire una nuova finestra. Trascina un'icona lungo il dock per spostarla; trascinare un'app in esecuzione tra le altre la mantiene lì. Fai clic con il pulsante destro per mantenere un'app nel dock, toglierla o chiuderla. Il dock resta visibile mentre un'area di lavoro è vuota e, una volta che l'area di lavoro ha una finestra, si nasconde finché il puntatore non raggiunge il suo bordo. Una finestra a schermo intero lo nasconde del tutto. Trascina il pulsante delle app verso un altro bordo dello schermo per spostare lì il dock. Fai clic con il pulsante destro su di esso per _Posizione_, per scegliere un bordo, _Layout_, per impostare il layout predefinito come fa _Aspetto > Layout area di lavoro_, e _Visibilità_, per mantenere il dock sempre attivo, far sì che la prima app lo nasconda, o mantenerlo sempre nascosto. `omarchy dock visibility always` lo imposta da un terminale. Le icone stanno su un ripiano vitreo che sfoca tutto ciò che c'è dietro di loro; _Sfondo > Trasparente_ nello stesso menu le lascia invece nude, come fanno _Aspetto > Dock > Sfondo del dock > Sfondo trasparente_ e `omarchy dock background none`. La posizione si trova anche sotto _Aspetto > Dock > Posizione del dock_, e `omarchy dock position left` la imposta da un terminale. Le app che mantieni nel dock sono sbiadite mentre non sono in esecuzione. Per disattivare il dock, usa _Aspetto > Dock > Visibilità del dock > Disattiva dock_ o `omarchy dock visibility off`.

Le nuove aree di lavoro, e quelle a cui non hai dato un layout proprio con `Super + L`, usano il layout predefinito. Cambiare il predefinito reimposta su di esso ogni area di lavoro senza finestre, mentre una con finestre mantiene il layout che ha. Una finestra ridotta a icona nel dock conta ancora come una finestra sull'area di lavoro che ha lasciato. Sceglilo sotto _Aspetto > Layout area di lavoro_: Affiancamento, Mobile o Scorrimento. `omarchy hyprland workspace layout default scrolling` lo imposta da un terminale.

### Raggruppare le finestre

Le finestre possono essere raggruppate usando `Super + G`. Una volta che sei in un gruppo, ogni finestra che avvii mentre è attivo apparterrà al gruppo. Puoi spostarti tra queste finestre raggruppate usando `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` per andare direttamente alle finestre raggruppate in ordine.

Puoi spostare una finestra fuori dal gruppo con `Super + Alt + G` o smontare l'intero gruppo premendo di nuovo `Super + G`. Infine, puoi spostare nel gruppo le finestre fuori dal gruppo con `Super + Alt + Arrows`.

### Estrarre le finestre

Puoi estrarre una finestra dalla sua allocazione nell'area di lavoro con `Super + O`. Questo la fisserà come una finestra mobile che ti segue in qualsiasi area di lavoro tu vada. Ottimo per i lettori video e simili.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Area di lavoro scratchpad

C'è una speciale area di lavoro scratchpad a dimensione intera che si sovrappone a qualsiasi area di lavoro su cui ti trovi attualmente. Accedi a ciò che c'è su di essa usando `Super + S`, e posizioni lì le finestre usando `Super + Alt + S`.

Funziona bene per controlli o un terminale con cui vuoi interagire rapidamente senza lasciare l'area di lavoro corrente.

### Console Quake

Infine, c'è una console Quake a mezza altezza che scende sopra qualsiasi area di lavoro su cui ti trovi attualmente. Attivala e disattivala con `Super + the key above Tab` (accento grave nei layout statunitensi) e posiziona lì una finestra usando `Super + Shift + the key above Tab`.

La prima volta che si apre, avvia il tuo agent predefinito, o ti chiede di sceglierne uno se non ne hai ancora scelto uno. Mentre la console contiene una singola finestra, scende come un pannello centrato invece di estendersi su tutto lo schermo. Mettici una seconda app e torna alla larghezza intera, così le due hanno spazio per stare affiancate.

Per spostare una finestra fuori dallo scratchpad o dalla console, inviala direttamente a un'altra area di lavoro con qualcosa come `Super + Shift + 1`.

### Ci vuole un po' per abituarsi!

Ci vuole un po' di tempo per abituarsi a navigare sul desktop in questo modo, ma una volta che lo fai, sarà difficile tornare a un'esperienza desktop tradizionale guidata dal mouse!
