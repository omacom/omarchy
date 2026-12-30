# Monitor

Quasi tutto ciò che riguarda i tuoi schermi si imposta in un unico posto: il pannello di visualizzazione nella barra superiore, che apri facendo clic sull'icona dello schermo o premendo `Super + Ctrl + D`. Imposta scala, luminosità, risoluzione, frequenza di aggiornamento, rotazione e posizione di ciascun monitor, oltre alla dimensione del testo per l'intero desktop. Questo capitolo tratta il pannello, i tasti di scelta rapida che lo accompagnano e il file di configurazione per le poche cose che il pannello non gestisce.

![Il pannello di visualizzazione con un cursore per la dimensione del testo, pulsanti di scala da 1x a 4x e un layout di due monitor](images/monitors-display-panel.webp)

### Ridimensionamento

La scala determina quanto grande viene disegnato tutto. Omarchy lascia che Hyprland scelga una scala per ciascun monitor, così uno schermo a densità inferiore non è costretto a 2x. Se la scelta non ti convince, ad esempio su un 4K da 27" o 32", cambiala:

- Scegli una scala nel pannello di visualizzazione (`Super + Ctrl + D`), oppure
- Scorri quelle principali (1x, 1.25x, 1.5x, 2x, 3x, 4x) con `Super + /` per salire e `Super + Alt + /` per scendere.

In entrambi i casi, la modifica si applica solo al monitor su cui sei focalizzato, quindi lo schermo del portatile e uno schermo esterno possono avere ciascuno la propria scala.

Le tue scelte nel pannello vengono salvate per ciascun monitor fisico in `~/.local/state/omarchy/monitors/settings`, quindi sopravvivono a un riavvio e seguono il monitor su qualsiasi porta o dock lo colleghi la volta successiva.

#### Quando alcune app risultano troppo grandi

Le app GTK e X11 condividono una sola scala per tutti gli schermi. Omarchy imposta `GDK_SCALE` in base alla scala più bassa tra i monitor collegati, arrotondata a un numero intero, ancora prima che tu apra il pannello di visualizzazione. Su due schermi diversi, quelle app possono sembrare un po' piccole su quello più denso.

Se la scala automatica è sbagliata per il tuo schermo, scegli una scala nel pannello e riavvia le app che sembrano sbagliate. Se le app aperte dal launcher usano ancora la scala precedente, esci dalla sessione e accedi di nuovo. Puoi anche impostare `GDK_SCALE` con una riga come `hl.env("GDK_SCALE", "1")` in `~/.config/hypr/monitors.lua`. Una scala salvata nel pannello per un monitor collegato ha la precedenza.

### Ingrandire o rimpicciolire il testo

Il ridimensionamento del monitor cambia la dimensione di tutto. Se vuoi solo testo più grande o più piccolo, usa il cursore per la dimensione del testo nel pannello di visualizzazione, o il comando che sta dietro:

```
omarchy display text size 14
```

Accetta una dimensione in pixel tra 9 e 20 e sposta insieme la shell di Omarchy, le applicazioni GTK e il tuo terminale, così l'intero desktop resta in proporzione. Eseguilo senza argomenti per vedere a che punto sei, e `omarchy display text size reset` per tornare al valore predefinito. Foot è l'unico ritardatario: non ha modo di ricaricare la sua configurazione, quindi i terminali già aperti mantengono la vecchia dimensione finché non ne apri uno nuovo.

### Controllare la luminosità

La luminosità del monitor si controlla con gli appositi tasti funzione per aumentarla e diminuirla. Tieni premuto `Shift` mentre li premi per andare alla luminosità massima o minima. I tasti controllano lo schermo su cui sei focalizzato, quindi i monitor esterni si regolano allo stesso modo dello schermo del portatile, tramite una retroilluminazione del kernel esposta dal monitor oppure tramite DDC/CI (lo standard per controllare un monitor attraverso il suo cavo).

### Estendere e duplicare gli schermi del portatile

Quando colleghi uno schermo esterno al portatile, lo schermo viene esteso automaticamente. Puoi passare invece alla duplicazione con _Extend_ | _Mirror_ nel pannello di visualizzazione, _Trigger > Hardware_ nel menu di Omarchy, oppure `Super + Ctrl + Alt + Delete`. È particolarmente utile se quello schermo esterno è un proiettore e vuoi mostrare qualcosa mentre lavori.

Quando stai estendendo, chiudere il coperchio del portatile spegne automaticamente lo schermo interno, e aprirlo lo riaccende. Puoi controllare questa funzione anche manualmente tramite _Trigger > Hardware_ nel menu di Omarchy oppure `Super + Ctrl + Delete`.

Cosa succede quando chiudi il coperchio dipende da alimentazione e schermi:

| Situazione | Chiusura del coperchio |
| --- | --- |
| Collegato alla corrente, schermo esterno collegato | Il portatile resta sveglio, anche se lo schermo esterno si disconnette brevemente |
| Collegato alla corrente, nessun schermo esterno | Il portatile si blocca, ma non va in sospensione |
| A batteria | Il portatile va in sospensione come al solito |

### Disporre più schermi

Il pannello di visualizzazione disegna i tuoi schermi dove si trovano: trascina uno contro il lato di un altro per spostarlo lì, e la disposizione viene salvata insieme alle altre impostazioni di ciascun monitor.

Per tutto ciò che il pannello non gestisce, aggiungi voci `hl.monitor` in `~/.config/hypr/monitors.lua`. Il file include esempi commentati per tenere spento un monitor, modalità che il pannello non offre, colore a 10 bit e frequenza di aggiornamento variabile, e [la documentazione di Hyprland sui monitor](https://wiki.hypr.land/Configuring/Basics/Monitors/) contiene il resto. Puoi anche dare un'occhiata a [Hyprmon](https://github.com/erans/hyprmon/), se vuoi una TUI che ti aiuti a posizionare più schermi.

Omarchy non modifica mai `monitors.lua`, e le scelte fatte nel pannello hanno la precedenza su qualsiasi regola per lo stesso monitor presente nel file. Se preferisci impostare i monitor interamente in quel file, aggiungi `omarchy_monitor_panel_settings = false` al file, e le modifiche del pannello dureranno solo finché Hyprland non si ricarica.

### Spostarsi tra gli schermi

I tasti freccia funzionano tra monitor che condividono un bordo nel tuo layout. Gli schermi che si toccano solo a un angolo, o che hanno uno spazio tra loro, non sono vicini, quindi usa `Ctrl + Alt + Tab` per spostarti tra loro.

| Tasto di scelta rapida | Tra monitor |
| --- | --- |
| `Super + Arrow` | Sposta il focus sul monitor da quel lato quando non restano finestre in quella direzione |
| `Super + Shift + Arrow` | Si scambia con una finestra sul monitor da quel lato |
| `Super + Alt + Arrow` | Sposta la finestra in un gruppo sul monitor da quel lato |
| `Super + Shift + Ctrl + Arrow` | Sposta la finestra sul monitor da quel lato, sul workspace che sta mostrando |
| `Super + Shift + Alt + Arrow` | Sposta il workspace sul monitor da quel lato, mantenendo il suo numero se è libero |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Sposta il focus sul monitor successivo o precedente, qualunque sia il layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Restano sul monitor su cui sei |

### Workspace su ciascun monitor

Ogni monitor ha i suoi workspace da 1 a 10, quindi `Super + 1` significa sempre il primo workspace del monitor su cui sei.

Ti serve il resto solo se scrivi [regole per i workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) di Hyprland o regole per le finestre per un monitor specifico. Dietro le quinte, Hyprland numera comunque i workspace su tutti i monitor: lo schermo del portatile (o il primo monitor) riceve 1–10, il monitor successivo 11–20 e così via, e ciascun monitor mantiene il suo blocco ogni volta che lo colleghi. Usa quei numeri nelle tue regole, quindi il workspace 12 è il secondo workspace del tuo secondo monitor. `~/.local/state/omarchy/monitors/workspaces` elenca quale blocco ha ciascun monitor.

### Schermi Apple

Se usi uno schermo Apple, i normali tasti della tastiera per la luminosità funzionano automaticamente anche quando sei focalizzato su di esso. Questo avviene tramite la retroilluminazione del kernel quando lo schermo ne espone una, e tramite il comando `asdcontrol` in caso contrario.

Sulle macchine Intel, collegati agli schermi Apple con un normale cavo Thunderbolt. Su altre macchine senza Thunderbolt, in genere dovrai usare un [cavo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) per farlo funzionare. Quel cavo è anche ciò che fa funzionare in modo affidabile altoparlanti e webcam di uno Studio Display.

Se usi uno schermo Apple 6K XDR, potresti vedere uno schermo fantasma nell'elenco di `hyprctl monitors`. Puoi disattivarlo con qualcosa come `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

### Quale monitor comprare

Omarchy dà il meglio di sé su uno schermo di classe retina capace di 2x. È ciò che ti serve per ottenere quei bei font da programmatore nitidi, ed è ciò per cui sono ottimizzati quasi tutti i nuovi portatili premium con schermi ad alta risoluzione. Sul desktop, questo significa un 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) oppure un 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
