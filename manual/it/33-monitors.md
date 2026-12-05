# Monitor

Omarchy dà il meglio di sé su un display di classe retina con capacità 2x. È ciò che ti serve per ottenere quei bei font da programmatore nitidi. È ciò per cui sono ottimizzati quasi tutti i nuovi laptop premium con schermi ad alta risoluzione. È ciò che vorresti usare su un 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy lascia che Hyprland scelga una scala per ciascun monitor, così un display a densità inferiore non viene forzato a 2x. Se la scelta non è di tuo gradimento, ad esempio su un 27" o 32" 4K, scegli una scala frazionaria dal pannello display nella barra superiore (`Super + Ctrl + D`), oppure imposta il valore predefinito per ogni monitor aprendo `~/.config/hypr/monitors.lua` e passando alla raccomandazione per quella combinazione:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Le app GTK e X11 sono l'eccezione: all'inizio vengono disegnate per un display 2x finché non scegli una scala nel pannello display. Se usi un display 1080p o 1440p e risultano sovradimensionate, scegli 1x nel pannello, oppure impostalo tu stesso:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Le modifiche a `GDK_SCALE` si applicano alle applicazioni avviate dopo la modifica (e GTK accetta solo numeri interi, quindi mantienilo all'intero più vicino alla scala del tuo monitor). Assicurati quindi di chiudere le finestre sovradimensionate che hai dopo la modifica (o chiudi tutte le finestre con `Ctrl + Alt + Del`!).

Puoi anche passare rapidamente tra i principali rapporti di scala del monitor (1x, 1.25x, 1.6x, 2x, 3x, 4x) usando `Super + /` per salire e `Super + Alt + /` per scendere, oppure sceglierne uno dal pannello display nella barra superiore. Queste modifiche riguardano solo il monitor su cui sei focalizzato, così lo schermo di un laptop e un display esterno possono avere ciascuno la propria scala. Il pannello imposta anche la luminosità, la risoluzione, la frequenza di aggiornamento e la rotazione di ciascun monitor, e ha il cursore per la dimensione del testo descritto qui sotto. Le tue scelte vengono salvate per quel monitor fisico in `~/.local/state/omarchy/monitors/settings`, quindi persistono dopo il riavvio e seguono il monitor in qualunque porta o dock venga collegato successivamente. Hanno la precedenza su qualsiasi regola per lo stesso monitor in `~/.config/hypr/monitors.lua`, che Omarchy non modifica mai. Se preferisci impostare i tuoi monitor interamente in quel file, aggiungi `omarchy_monitor_panel_settings = false` al suo interno, e le modifiche del pannello dureranno solo finché Hyprland non viene ricaricato. Poiché `GDK_SCALE` è un unico valore per tutti gli schermi, una scala scelta lo imposta a partire dal monitor con la scala più bassa, così le app X11 risultano un po' piccole sullo schermo più denso invece che sovradimensionate sull'altro.

### Ingrandire o rimpicciolire il testo

La scala del monitor cambia la dimensione di tutto. Se vuoi solo un _testo_ più grande o più piccolo, c'è una singola manopola per quello:

```
omarchy display text size 14
```

Accetta una dimensione in pixel tra 9 e 20, e sposta insieme la shell di Omarchy, le applicazioni GTK e il tuo terminale, così l'intero desktop resta in proporzione. Eseguilo senza argomenti per vedere a che punto sei, e `omarchy display text size reset` per tornare al valore predefinito. Foot è l'unico ritardatario: non ha modo di ricaricare la sua configurazione, quindi i terminali in esecuzione mantengono la vecchia dimensione finché non ne apri uno nuovo.

### Estendere e duplicare i display del laptop

Quando colleghi uno schermo esterno al tuo laptop, il display viene automaticamente esteso. Ma puoi cambiare questa impostazione in duplicazione invece con _Estendi_ | _Duplica_ nel pannello display nella barra superiore, _Trigger > Hardware_ nel menu Omarchy, oppure `Super + Ctrl + Alt + Delete`. Questo è particolarmente utile se quello schermo esterno è un proiettore e vuoi mostrare qualcosa mentre lavori.

Quando stai estendendo, chiudere il coperchio del laptop spegnerà automaticamente lo schermo interno. Aprendo il coperchio lo riaccenderai. Puoi anche controllarlo manualmente usando _Trigger > Hardware_ nel menu Omarchy o `Super + Ctrl + Delete`.

Mentre il laptop è collegato alla corrente, chiudere il coperchio non lo mette mai in sospensione, così un laptop in dock resta sveglio anche se lo schermo esterno si disconnette brevemente. Senza uno schermo esterno collegato, chiudere il coperchio quando è alimentato lo blocca soltanto. A batteria, chiudere il coperchio sospende come al solito.

### Disporre più schermi

Hyprland funziona benissimo con più schermi. Il pannello display nella barra superiore li disegna dove si trovano: trascinane uno contro il lato di un altro per spostarlo lì, e la disposizione viene salvata insieme alle altre impostazioni di ciascun monitor. Per tutto ciò che il pannello non copre, leggi di più su come disporli nella [documentazione sui monitor di Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). In Omarchy, questi vanno in `~/.config/hypr/monitors.lua` come voci `hl.monitor` — il file viene fornito con esempi commentati per mantenere un monitor spento, modalità che il pannello non offre, colore a 10-bit e frequenza di aggiornamento variabile.

Ogni monitor ha i propri workspace da 1 a 10, quindi `Super + 1` significa sempre il primo workspace del monitor su cui sei. Dietro le quinte, Hyprland numera comunque i workspace su tutti i monitor: lo schermo del tuo laptop (o il primo monitor) ottiene 1–10, il monitor successivo 11–20, e così via, e ciascun monitor mantiene il suo blocco ogni volta che lo colleghi. Usa quei numeri se scrivi [regole per i workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) o regole per le finestre per un monitor specifico, così il workspace 12 è il secondo workspace del tuo secondo monitor. `~/.local/state/omarchy/monitors/workspaces` elenca quale blocco ha ciascun monitor.

I tasti freccia funzionano tra monitor che condividono un bordo nel tuo layout. Gli schermi che si toccano solo a un angolo, o che hanno uno spazio tra loro, non sono vicini, quindi usa `Ctrl + Alt + Tab` per passare tra loro.

| Scorciatoia | Tra monitor |
| --- | --- |
| `Super + Arrow` | Sposta il focus sul monitor su quel lato una volta che non c'è più nessuna finestra in quella direzione |
| `Super + Shift + Arrow` | Scambia con una finestra sul monitor su quel lato |
| `Super + Alt + Arrow` | Sposta la finestra in un gruppo sul monitor su quel lato |
| `Super + Shift + Ctrl + Arrow` | Sposta la finestra sul monitor su quel lato, sul workspace che sta mostrando |
| `Super + Shift + Alt + Arrow` | Sposta il workspace sul monitor su quel lato, mantenendo il suo numero se è libero |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Sposta il focus sul monitor successivo o precedente, qualunque sia il layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Restano sul monitor su cui sei |

Puoi anche dare un'occhiata a [Hyprmon](https://github.com/erans/hyprmon/), se vuoi un TUI che ti aiuti con il posizionamento di più schermi.

### Controllare la luminosità

La luminosità del monitor è controllata dai tasti funzione dedicati per aumentare/diminuire la luminosità. Se tieni premuto shift mentre premi questi tasti, andrai alla luminosità massima o minima. I tasti controllano il display su cui sei focalizzato, quindi i monitor esterni che parlano DDC/CI vengono regolati allo stesso modo dello schermo del laptop.

### Display Apple

Se usi un display Apple, i normali tasti per la luminosità della tastiera funzioneranno automaticamente anche, se sei focalizzato sul display Apple. Questo avviene tramite il comando `asdcontrol`.

Nota che se usi un display Apple 6K XDR, potresti vedere uno schermo fantasma nell'elenco di `hyprctl monitors`. Puoi disattivarlo con qualcosa come `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

Sulle macchine Intel, dovresti collegarti ai display Apple usando un normale cavo Thunderbolt. Su altre macchine senza Thunderbolt, in genere dovrai usare un [cavo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) per farlo funzionare.
