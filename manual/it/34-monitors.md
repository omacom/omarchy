# Monitor

Quasi tutto ciò che riguarda i tuoi schermi si imposta in un unico posto: il pannello di visualizzazione nella barra superiore, che apri facendo clic sull'icona del display o premendo `Super + Ctrl + D`. Imposta per ciascun monitor scala, luminosità, risoluzione, frequenza di aggiornamento, rotazione e posizione, oltre alla dimensione del testo per l'intero desktop. Questo capitolo tratta il pannello, i tasti di scelta rapida associati e il file di configurazione per le poche cose che il pannello non copre.

![Il pannello di visualizzazione con un cursore per la dimensione del testo, pulsanti di scala da 1x a 4x e un layout di due monitor](images/monitors-display-panel.webp)

### Scala

La scala determina quanto grande viene disegnato tutto. Omarchy lascia che Hyprland scelga una scala per ciascun monitor, così un display a densità inferiore non è costretto a 2x. Se la scelta non ti soddisfa, ad esempio su un 4K da 27" o 32", cambiala:

- Scegli una scala nel pannello di visualizzazione (`Super + Ctrl + D`), oppure
- Passa in rassegna quelle principali (1x, 1.25x, 1.6x, 2x, 3x, 4x) con `Super + /` per salire e `Super + Alt + /` per scendere.

In entrambi i casi, la modifica si applica solo al monitor su cui sei focalizzato, così lo schermo di un portatile e un display esterno possono ciascuno avere la propria scala.

Le tue scelte nel pannello vengono salvate per monitor fisico in `~/.local/state/omarchy/monitors/settings`, quindi persistono dopo un riavvio e seguono il monitor in qualunque porta o dock venga collegato successivamente.

#### Quando alcune app risultano sovradimensionate

Le app GTK e X11 sono l'eccezione alla scala per monitor. Condividono una sola scala per tutti gli schermi, impostata da una variabile d'ambiente chiamata `GDK_SCALE`, e all'inizio vengono disegnate per un display 2x finché non scegli una scala nel pannello di visualizzazione. Quindi su un display 1080p o 1440p possono risultare sovradimensionate.

La soluzione è scegliere 1x per quel monitor nel pannello, poi chiudere e riaprire le app sovradimensionate, poiché la modifica raggiunge solo le applicazioni avviate dopo di essa. (Puoi chiudere tutte le finestre contemporaneamente con `Ctrl + Alt + Del`!)

Una volta scelta una scala, `GDK_SCALE` segue il monitor con la scala più bassa, così con due schermi diversi queste app risultano un po' piccole su quello più denso piuttosto che sovradimensionate sull'altro.

### Ingrandire o rimpicciolire il testo

La scala del monitor cambia la dimensione di tutto. Se vuoi solo un testo più grande o più piccolo, usa il cursore per la dimensione del testo nel pannello di visualizzazione, o il comando che sta dietro di esso:

```
omarchy display text size 14
```

Accetta una dimensione in pixel tra 9 e 20 e sposta insieme la shell di Omarchy, le applicazioni GTK e il tuo terminale, così l'intero desktop resta proporzionato. Eseguilo senza argomenti per vedere a che punto sei, e `omarchy display text size reset` per tornare al valore predefinito. Foot è l'unico ritardatario: non ha modo di ricaricare la sua configurazione, quindi i terminali in esecuzione mantengono la vecchia dimensione finché non ne apri uno nuovo.

### Controllare la luminosità

La luminosità del monitor si controlla con i tasti funzione dedicati per aumentare e diminuire la luminosità. Tieni premuto `Shift` mentre li premi per andare alla luminosità massima o minima. I tasti controllano il display su cui sei focalizzato, quindi i monitor esterni si regolano allo stesso modo dello schermo del portatile, tramite una retroilluminazione del kernel esposta dal monitor o tramite DDC/CI (lo standard per controllare un monitor tramite il suo cavo).

### Estendere e duplicare i display del portatile

Quando colleghi uno schermo esterno al portatile, il display viene esteso automaticamente. Puoi cambiare questa impostazione in duplicazione invece con _Extend_ | _Mirror_ nel pannello di visualizzazione, _Trigger > Hardware_ nel menu Omarchy, o `Super + Ctrl + Alt + Delete`. È particolarmente utile se quello schermo esterno è un proiettore e vuoi mostrare qualcosa mentre lavori.

Quando stai estendendo, chiudere il coperchio del portatile spegne automaticamente lo schermo interno, e aprire il coperchio lo riaccende. Puoi anche controllarlo manualmente usando _Trigger > Hardware_ nel menu Omarchy o `Super + Ctrl + Delete`.

Ciò che accade chiudendo il coperchio dipende dall'alimentazione e dagli schermi:

| Situazione | Chiusura del coperchio |
| --- | --- |
| Collegato all'alimentazione, schermo esterno collegato | Il portatile resta sveglio, anche se lo schermo esterno si disconnette brevemente |
| Collegato all'alimentazione, nessuno schermo esterno | Il portatile si blocca, ma non va in sospensione |
| A batteria | Il portatile va in sospensione come al solito |

### Disporre più schermi

Il pannello di visualizzazione disegna i tuoi schermi dove si trovano: trascina uno contro il lato di un altro per spostarlo lì, e la disposizione viene salvata insieme alle altre impostazioni di ciascun monitor.

Per tutto ciò che il pannello non copre, aggiungi voci `hl.monitor` a `~/.config/hypr/monitors.lua`. Il file viene fornito con esempi commentati per mantenere un monitor spento, modalità che il pannello non offre, colore a 10 bit e frequenza di aggiornamento variabile, e [la documentazione sui monitor di Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) contiene il resto. Puoi anche dare un'occhiata a [Hyprmon](https://github.com/erans/hyprmon/), se vuoi una TUI che ti aiuti con il posizionamento di più schermi.

Omarchy non modifica mai `monitors.lua`, e le scelte fatte nel pannello hanno la precedenza su qualsiasi regola per lo stesso monitor presente in esso. Se preferisci impostare i tuoi monitor interamente in quel file, aggiungi `omarchy_monitor_panel_settings = false` ad esso, e le modifiche del pannello dureranno solo fino al ricaricamento di Hyprland.

### Spostarsi tra schermi

I tasti freccia funzionano tra monitor che condividono un bordo nel tuo layout. Gli schermi che si toccano solo in un angolo, o che hanno un vuoto tra loro, non sono vicini, quindi usa `Ctrl + Alt + Tab` per spostarti tra loro.

| Tasto di scelta rapida | Tra monitor |
| --- | --- |
| `Super + Arrow` | Sposta il focus sul monitor da quel lato quando non c'è più nessuna finestra in quella direzione |
| `Super + Shift + Arrow` | Si scambia con una finestra sul monitor da quel lato |
| `Super + Alt + Arrow` | Sposta la finestra in un gruppo sul monitor da quel lato |
| `Super + Shift + Ctrl + Arrow` | Sposta la finestra sul monitor da quel lato, sul workspace che sta mostrando |
| `Super + Shift + Alt + Arrow` | Sposta il workspace sul monitor da quel lato, mantenendo il suo numero se è libero |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Sposta il focus sul monitor successivo o precedente, qualunque sia il layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Restano sul monitor su cui sei |

### Workspace su ciascun monitor

Ogni monitor ha i propri workspace da 1 a 10, quindi `Super + 1` significa sempre il primo workspace del monitor su cui sei.

Hai bisogno del resto solo se scrivi [regole per i workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) di Hyprland o regole per le finestre per un monitor specifico. Dietro le quinte, Hyprland numera comunque i workspace su tutti i monitor: lo schermo del portatile (o il primo monitor) ottiene 1–10, il monitor successivo 11–20, e così via, e ciascun monitor mantiene il suo blocco ogni volta che lo colleghi. Usa quei numeri nelle tue regole, così il workspace 12 è il secondo workspace del tuo secondo monitor. `~/.local/state/omarchy/monitors/workspaces` elenca quale blocco ha ciascun monitor.

### Display Apple

Se usi un display Apple, i normali tasti di luminosità della tastiera funzionano automaticamente anche quando sei focalizzato su di esso. Ciò avviene tramite la retroilluminazione del kernel quando il display ne espone una, e tramite il comando `asdcontrol` in caso contrario.

Sulle macchine Intel, collegati ai display Apple usando un normale cavo Thunderbolt. Su altre macchine senza Thunderbolt, di solito dovrai usare un [cavo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) per farlo funzionare. Quel cavo è anche ciò che fa funzionare in modo affidabile gli altoparlanti e la webcam di uno Studio Display.

Se usi un display Apple 6K XDR, potresti vedere uno schermo fantasma nell'elenco di `hyprctl monitors`. Puoi disattivarlo con qualcosa come `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

### Quale monitor comprare

Omarchy dà il meglio di sé su un display di classe retina capace di 2x. È ciò che ti serve per ottenere quei bei caratteri da programmatore nitidi, ed è ciò per cui sono ottimizzati quasi tutti i nuovi portatili premium con schermi ad alta risoluzione. Sul desktop, questo significa un 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o un 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
