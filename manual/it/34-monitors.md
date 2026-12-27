# Monitor

Quasi tutto ciò che riguarda i tuoi schermi si imposta in un unico posto: il pannello display nella barra superiore, che apri facendo clic sull'icona del display o premendo `Super + Ctrl + D`. Imposta per ogni monitor scala, luminosità, risoluzione, frequenza di aggiornamento, rotazione e posizione, oltre alla dimensione del testo per tutto il desktop. Questo capitolo tratta il pannello, le scorciatoie che lo accompagnano e il file di configurazione per le poche cose che il pannello non raggiunge.

![Il pannello display con un cursore per la dimensione del testo, pulsanti di scala da 1x a 4x e un layout di due monitor](images/monitors-display-panel.webp)

### Scala

La scala è la dimensione con cui viene disegnato tutto. Omarchy lascia che Hyprland scelga una scala per ogni monitor, così un display a densità inferiore non è costretto a 2x. Se la scelta non ti convince, ad esempio su un 4K da 27" o 32", cambiala:

- Scegli una scala nel pannello display (`Super + Ctrl + D`), oppure
- Passa in rassegna le principali (1x, 1.25x, 1.5x, 2x, 3x, 4x) con `Super + /` per aumentare e `Super + Alt + /` per diminuire.

In entrambi i casi, la modifica si applica solo al monitor su cui sei focalizzato, così lo schermo di un portatile e un display esterno possono avere ciascuno la propria scala.

Le tue scelte nel pannello vengono salvate per monitor fisico in `~/.local/state/omarchy/monitors/settings`, così sopravvivono a un riavvio e seguono il monitor alla porta o dock a cui lo collegherai la prossima volta.

#### Quando alcune app risultano sovradimensionate

Le app GTK e X11 sono l'eccezione al ridimensionamento per monitor. Condividono una sola scala per tutti gli schermi, impostata da una variabile d'ambiente chiamata `GDK_SCALE`, e all'inizio vengono disegnate per un display 2x finché non scegli una scala nel pannello display. Così su un display 1080p o 1440p possono risultare sovradimensionate.

La soluzione è scegliere 1x per quel monitor nel pannello, poi chiudere e riaprire le app sovradimensionate, perché la modifica raggiunge solo le applicazioni avviate dopo di essa. (Puoi chiudere tutte le finestre in una volta con `Ctrl + Alt + Del`!)

Una volta che hai scelto una scala, `GDK_SCALE` segue il monitor con la scala più bassa, così con due schermi diversi queste app risultano un po' piccole su quello più denso, anziché sovradimensionate sull'altro.

### Ingrandire o rimpicciolire il testo

La scala del monitor cambia la dimensione di tutto. Se vuoi solo un _testo_ più grande o più piccolo, usa il cursore per la dimensione del testo nel pannello display, o il comando che ci sta dietro:

```
omarchy display text size 14
```

Prende una dimensione in pixel tra 9 e 20, e sposta insieme la shell di Omarchy, le applicazioni GTK e il tuo terminale, così tutto il desktop resta in proporzione. Eseguilo senza argomenti per vedere a che punto sei, e `omarchy display text size reset` per tornare al valore predefinito. Foot è l'unico a restare indietro: non ha un modo per ricaricare la sua configurazione, così i terminali in esecuzione mantengono la vecchia dimensione finché non ne apri uno nuovo.

### Controllo della luminosità

La luminosità del monitor si controlla con i tasti funzione dedicati per aumentare/diminuire la luminosità. Tieni premuto `Shift` mentre li premi per andare alla luminosità massima o minima. I tasti controllano il display su cui sei focalizzato, così i monitor esterni si regolano allo stesso modo dello schermo del portatile, tramite una retroilluminazione del kernel esposta dal monitor o tramite DDC/CI (lo standard per controllare un monitor tramite il suo cavo).

### Estendere e duplicare i display del portatile

Quando colleghi uno schermo esterno al portatile, il display viene esteso automaticamente. Puoi passare invece alla duplicazione con _Extend_ | _Mirror_ nel pannello display, _Trigger > Hardware_ nel menu Omarchy, o `Super + Ctrl + Alt + Delete`. È particolarmente utile se quello schermo esterno è un proiettore e vuoi mostrare qualcosa mentre lavori.

Quando estendi, chiudere il coperchio del portatile spegne automaticamente lo schermo interno, e aprirlo lo riaccende. Puoi anche controllarlo manualmente usando _Trigger > Hardware_ nel menu Omarchy o `Super + Ctrl + Delete`.

Cosa succede chiudendo il coperchio dipende da alimentazione e schermi:

| Situazione | Chiudendo il coperchio |
| --- | --- |
| Collegato alla corrente, schermo esterno collegato | Il portatile resta sveglio, anche se lo schermo esterno si disconnette brevemente |
| Collegato alla corrente, nessuno schermo esterno | Il portatile si blocca, ma non va in sospensione |
| A batteria | Il portatile va in sospensione come al solito |

### Disporre più schermi

Il pannello display disegna i tuoi schermi dove si trovano: trascina uno contro il lato di un altro per spostarlo lì, e la disposizione viene salvata insieme alle altre impostazioni di ogni monitor.

Per tutto ciò che il pannello non copre, aggiungi voci `hl.monitor` a `~/.config/hypr/monitors.lua`. Il file viene fornito con esempi commentati per mantenere un monitor spento, modalità che il pannello non offre, colore a 10 bit e frequenza di aggiornamento variabile, e [la documentazione sui monitor di Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) contiene il resto. Puoi anche dare un'occhiata a [Hyprmon](https://github.com/erans/hyprmon/), se vuoi un TUI che ti aiuti con il posizionamento di più schermi.

Omarchy non modifica mai `monitors.lua`, e le scelte fatte nel pannello hanno la precedenza su qualsiasi regola per lo stesso monitor contenuta in esso. Se preferisci impostare i tuoi monitor interamente in quel file, aggiungi `omarchy_monitor_panel_settings = false` al suo interno, e le modifiche del pannello dureranno solo finché Hyprland non si ricarica.

### Spostarsi tra gli schermi

I tasti freccia funzionano tra monitor che condividono un bordo nel tuo layout. Gli schermi che si toccano solo a un angolo, o che hanno uno spazio tra loro, non sono vicini, quindi usa `Ctrl + Alt + Tab` per passare dall'uno all'altro.

| Scorciatoia | Tra i monitor |
| --- | --- |
| `Super + Arrow` | Sposta il focus sul monitor da quel lato una volta che non c'è più nessuna finestra in quella direzione |
| `Super + Shift + Arrow` | Scambia con una finestra sul monitor da quel lato |
| `Super + Alt + Arrow` | Sposta la finestra in un gruppo sul monitor da quel lato |
| `Super + Shift + Ctrl + Arrow` | Sposta la finestra sul monitor da quel lato, sul workspace che sta mostrando |
| `Super + Shift + Alt + Arrow` | Sposta il workspace sul monitor da quel lato, mantenendone il numero se è libero |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Sposta il focus sul monitor successivo o precedente, qualunque sia il layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Restano sul monitor su cui sei |

### Workspace su ogni monitor

Ogni monitor ha i propri workspace da 1 a 10, così `Super + 1` significa sempre il primo workspace del monitor su cui sei.

Ti serve il resto solo se scrivi [regole per i workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) di Hyprland o regole per le finestre per un monitor specifico. Dietro le quinte, Hyprland numera comunque i workspace su tutti i monitor: lo schermo del tuo portatile (o il primo monitor) ottiene 1–10, il monitor successivo 11–20, e così via, e ogni monitor mantiene il suo blocco ogni volta che lo colleghi. Usa quei numeri nelle tue regole, così il workspace 12 è il secondo workspace del tuo secondo monitor. `~/.local/state/omarchy/monitors/workspaces` elenca quale blocco ha ogni monitor.

### Display Apple

Se usi un display Apple, i normali tasti di luminosità della tastiera funzionano anche automaticamente quando sei focalizzato su di esso. Questo avviene tramite la retroilluminazione del kernel quando il display ne espone una, e tramite il comando `asdcontrol` negli altri casi.

Sulle macchine Intel, collegati ai display Apple usando un normale cavo Thunderbolt. Su altre macchine senza Thunderbolt, in genere dovrai usare un [cavo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) per farlo funzionare. Quel cavo è anche ciò che fa funzionare in modo affidabile gli altoparlanti e la webcam di uno Studio Display.

Se usi un display Apple 6K XDR, potresti vedere uno schermo fantasma nell'elenco di `hyprctl monitors`. Puoi disattivarlo con qualcosa come `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

### Quale monitor comprare

Omarchy dà il meglio di sé su un display di classe retina con capacità 2x. È ciò che ti serve per ottenere quei bei caratteri da programmatore nitidi, ed è ciò per cui sono ottimizzati quasi tutti i nuovi portatili premium con schermi ad alta risoluzione. Sul desktop, questo significa un [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) da 27" 5K o un [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) da 32" 6K.
