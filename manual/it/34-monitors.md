# Monitor

Quasi tutto ciò che riguarda i tuoi schermi si imposta in un unico posto: il pannello di visualizzazione nella barra superiore, che apri facendo clic sull'icona dello schermo o premendo `Super + Ctrl + D`. Imposta scala, luminosità, risoluzione, frequenza di aggiornamento, rotazione e posizione di ogni monitor, oltre alla dimensione del testo per l'intero desktop. Questo capitolo illustra il pannello, i tasti di scelta rapida associati e il file di configurazione per le poche cose che il pannello non copre.

![Il pannello di visualizzazione con un cursore per la dimensione del testo, pulsanti di scala da 1x a 4x e una disposizione di due monitor](images/monitors-display-panel.webp)

### Scala

La scala è la dimensione con cui viene disegnato tutto. Omarchy lascia che Hyprland scelga una scala per ogni monitor, così uno schermo a densità inferiore non viene forzato a 2x. Se la scelta non è di tuo gradimento, ad esempio su un 4K da 27" o 32", cambiala:

- Scegli una scala nel pannello di visualizzazione (`Super + Ctrl + D`), oppure
- Scorri le principali (1x, 1.25x, 1.6x, 2x, 3x, 4x) con `Super + /` per aumentare e `Super + Alt + /` per diminuire.

In entrambi i casi, la modifica si applica solo al monitor su cui sei focalizzato, così lo schermo di un laptop e uno schermo esterno possono avere ciascuno la propria scala.

Le tue scelte nel pannello vengono salvate per monitor fisico in `~/.local/state/omarchy/monitors/settings`, quindi persistono dopo un riavvio e seguono il monitor in qualunque porta o dock venga collegato successivamente.

#### Quando alcune app risultano sovradimensionate

Le app GTK e X11 sono l'eccezione alla scala per monitor. Condividono un'unica scala per tutti gli schermi, impostata da una variabile d'ambiente chiamata `GDK_SCALE`, e inizialmente vengono disegnate per uno schermo 2x finché non scegli una scala nel pannello di visualizzazione. Quindi su uno schermo 1080p o 1440p possono risultare sovradimensionate.

La soluzione è scegliere 1x per quel monitor nel pannello, quindi chiudere e riaprire le app sovradimensionate, poiché la modifica raggiunge solo le applicazioni avviate dopo di essa. (Puoi chiudere tutte le finestre contemporaneamente con `Ctrl + Alt + Del`!)

Una volta scelta una scala, `GDK_SCALE` segue il monitor con la scala più bassa, quindi con due schermi diversi, queste app risulteranno un po' piccole su quello più denso invece che sovradimensionate sull'altro.

### Ingrandire o ridurre il testo

La scala del monitor cambia la dimensione di tutto. Se vuoi solo un _testo_ più grande o più piccolo, usa il cursore per la dimensione del testo nel pannello di visualizzazione, o il comando che sta dietro di esso:

```
omarchy display text size 14
```

Accetta una dimensione in pixel tra 9 e 20, e sposta insieme la shell di Omarchy, le applicazioni GTK e il tuo terminale, così l'intero desktop rimane in proporzione. Eseguilo senza argomenti per vedere a che punto sei, e `omarchy display text size reset` per tornare al valore predefinito. Foot è l'unico a restare indietro: non ha modo di ricaricare la sua configurazione, quindi i terminali in esecuzione mantengono la vecchia dimensione finché non ne apri uno nuovo.

### Controllare la luminosità

La luminosità del monitor si controlla con i tasti funzione dedicati per aumentare/diminuire la luminosità. Tieni premuto `Shift` mentre li premi per andare alla luminosità massima o minima. I tasti controllano lo schermo su cui sei focalizzato, quindi i monitor esterni che parlano DDC/CI (lo standard per controllare un monitor tramite il suo cavo) vengono regolati allo stesso modo dello schermo del laptop.

### Estendere e duplicare gli schermi del laptop

Quando colleghi uno schermo esterno al tuo laptop, lo schermo viene esteso automaticamente. Puoi invece cambiarlo in duplicazione con _Estendi_ | _Duplica_ nel pannello di visualizzazione, _Trigger > Hardware_ nel menu di Omarchy, o `Super + Ctrl + Alt + Delete`. Questo è particolarmente utile se quello schermo esterno è un proiettore, e vuoi mostrare qualcosa mentre lavori.

Quando stai estendendo, chiudere il coperchio del laptop spegne automaticamente lo schermo interno, e aprire il coperchio lo riaccende. Puoi anche controllarlo manualmente usando _Trigger > Hardware_ nel menu di Omarchy o `Super + Ctrl + Delete`.

Cosa fa la chiusura del coperchio dipende dall'alimentazione e dagli schermi:

| Situazione | Chiusura del coperchio |
| --- | --- |
| Collegato alla corrente, schermo esterno collegato | Il laptop rimane sveglio, anche se lo schermo esterno si disconnette brevemente |
| Collegato alla corrente, nessuno schermo esterno | Il laptop si blocca, ma non va in sospensione |
| A batteria | Il laptop va in sospensione come al solito |

### Disporre più schermi

Il pannello di visualizzazione disegna i tuoi schermi dove si trovano: trascina uno contro il lato di un altro per spostarlo lì, e la disposizione viene salvata insieme alle altre impostazioni di ogni monitor.

Per tutto ciò che il pannello non copre, aggiungi voci `hl.monitor` a `~/.config/hypr/monitors.lua`. Il file include esempi commentati per mantenere un monitor spento, modalità che il pannello non offre, colore a 10-bit e frequenza di aggiornamento variabile, e [la documentazione sui monitor di Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) ha il resto. Puoi anche dare un'occhiata a [Hyprmon](https://github.com/erans/hyprmon/), se vuoi un TUI che ti aiuti con il posizionamento di più schermi.

Omarchy non modifica mai `monitors.lua`, e le scelte fatte nel pannello hanno la precedenza su qualsiasi regola per lo stesso monitor contenuta in esso. Se preferisci impostare i tuoi monitor interamente in quel file, aggiungi `omarchy_monitor_panel_settings = false` al suo interno, e le modifiche del pannello dureranno solo finché Hyprland non si ricarica.

### Spostarsi tra gli schermi

I tasti freccia funzionano tra monitor che condividono un bordo nella tua disposizione. Gli schermi che si toccano solo in un angolo, o che hanno uno spazio tra loro, non sono vicini, quindi usa `Ctrl + Alt + Tab` per spostarti tra loro.

| Tasto di scelta rapida | Tra monitor |
| --- | --- |
| `Super + Arrow` | Sposta il focus sul monitor su quel lato una volta che non c'è più nessuna finestra in quella direzione |
| `Super + Shift + Arrow` | Scambia con una finestra sul monitor su quel lato |
| `Super + Alt + Arrow` | Sposta la finestra in un gruppo sul monitor su quel lato |
| `Super + Shift + Ctrl + Arrow` | Sposta la finestra sul monitor su quel lato, sul workspace che sta mostrando |
| `Super + Shift + Alt + Arrow` | Sposta il workspace sul monitor su quel lato, mantenendone il numero se è libero |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Sposta il focus sul monitor successivo o precedente, qualunque sia la disposizione |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Rimangono sul monitor su cui sei |

### Workspace su ogni monitor

Ogni monitor ha i propri workspace da 1 a 10, quindi `Super + 1` significa sempre il primo workspace del monitor su cui sei.

Il resto ti serve solo se scrivi [regole per i workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) di Hyprland o regole per le finestre per un monitor specifico. Dietro le quinte, Hyprland numera comunque i workspace su tutti i monitor: lo schermo del tuo laptop (o il primo monitor) ottiene 1–10, il monitor successivo 11–20, e così via, e ogni monitor mantiene il suo blocco ogni volta che lo colleghi. Usa quei numeri nelle tue regole, così il workspace 12 è il secondo workspace del tuo secondo monitor. `~/.local/state/omarchy/monitors/workspaces` elenca quale blocco ha ogni monitor.

### Schermi Apple

Se stai usando uno schermo Apple, i normali tasti della tastiera per la luminosità funzionano anche automaticamente quando sei focalizzato su di esso. Questo viene fatto tramite il comando `asdcontrol`.

Sulle macchine Intel, collegati agli schermi Apple usando un normale cavo Thunderbolt. Su altre macchine senza Thunderbolt, in genere dovrai usare un [cavo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) per farlo funzionare. Quel cavo è anche ciò che fa funzionare in modo affidabile gli altoparlanti e la webcam di uno Studio Display.

Se stai usando uno schermo Apple 6K XDR, potresti vedere uno schermo fantasma nel tuo elenco `hyprctl monitors`. Puoi disattivarlo con qualcosa come `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

### Quale monitor acquistare

Omarchy dà il meglio di sé su uno schermo di classe retina con capacità 2x. È ciò che ti serve per ottenere quei bei caratteri nitidi da programmatore, ed è ciò per cui sono ottimizzati quasi tutti i nuovi laptop premium con schermi ad alta risoluzione. Sul desktop, significa un 5K da 27" [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o un 6K da 32" [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
