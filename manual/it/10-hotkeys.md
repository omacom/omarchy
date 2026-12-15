# Scorciatoie da tastiera

Questo è il riferimento per ogni scorciatoia da tastiera configurata da Omarchy. Non devi impararle a memoria: `Super + K` mostra tutte le scorciatoie principali sullo schermo (`Super + Alt + K` per quelle di Tmux e `Super + Ctrl + K` per quelle di Herdr). Se hai appena iniziato, leggi prima [finestre e spazi di lavoro](08-navigation.md).

Super è il tasto Windows su una tastiera PC e Command su una tastiera Mac.

## Come sono organizzate le scorciatoie

Ogni scorciatoia si trova su un piano, definito dai suoi modificatori, e ogni piano ha un compito. È questo che impedisce alle scorciatoie di confondersi tra loro, e significa che di solito puoi indovinare dove si trova qualcosa.

| Piano | Cosa si trova qui | Esempi |
| --- | --- | --- |
| `Super + key` | Il sistema: finestre, spazi di lavoro, layout e menu principali | `Super + Space` menu Omarchy, `Super + W` chiudi finestra, `Super + F` schermo intero |
| `Super + Shift + key` | App | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Pannelli e menu di sistema | `Super + Ctrl + A` audio, `Super + Ctrl + N` rete, `Super + Ctrl + C` menu di acquisizione |
| `Super + Ctrl + Alt + key` | Azioni rapide e avvisi | `Super + Ctrl + Alt + T` mostra l'ora, `Super + Ctrl + Alt + B` batteria, `Super + Ctrl + Alt + C` screenshot |

Aggiungere `Alt` a una scorciatoia ti dà una variante della stessa cosa, mai qualcosa di non correlato:

- `Super + Shift + B` apre il browser; `Super + Shift + Alt + B` apre una finestra privata
- `Super + Shift + E` apre l'email; `Super + Shift + Alt + E` ne inizia una nuova
- `Super + F` va a schermo intero; `Super + Alt + F` va a larghezza intera
- `Super + Ctrl + C` apre il menu di acquisizione; `Super + Ctrl + Alt + C` salta il menu e fa uno screenshot

Quando aggiungi una scorciatoia:

1. Scegli il piano in base a cosa fa, poi scegli il tasto.
2. Non spostare una scorciatoia esistente per fare spazio. Trova un tasto libero sul piano giusto.
3. Usa `Alt` solo per una variante della scorciatoia senza di esso.

Alcune scorciatoie infrangono queste regole perché sono comode. `Shift` con una freccia o `Tab` sposta o inverte invece di aprire un'app, e `Print`, i tasti multimediali, `Alt + Tab` e `Ctrl + Alt + Del` funzionano come ovunque. Sono eccezioni, non modelli da copiare.

Se un'impostazione predefinita non ti va bene (ad esempio vuoi `Super + Shift + S` per gli screenshot come su Windows), riassegnala in _Setup > Keyboard > Keybindings_ nel menu Omarchy.

## Navigazione

Vedi [finestre e spazi di lavoro](08-navigation.md) per una panoramica di queste.

### Menu e aiuto

| Scorciatoia | Funzione |
| --- | --- |
| `Super + Space` | Menu Omarchy (app e tutto il resto) |
| `Super + Alt + Space` | Griglia delle app |
| `Super + D` | Avvia o interrompi il dialogo con l'agente (di' "stop" per terminarlo) |
| `Super + Escape` | Menu di sistema (sospendi, riavvia, ecc.) |
| `Super + Ctrl + L` | Blocca il computer |
| `Super + K` | Mostra tutte le scorciatoie |
| `Super + Alt + K` | Mostra le scorciatoie di tmux |
| `Super + Ctrl + K` | Mostra le scorciatoie di herdr |
| `Super + I` | Cambia lingua di input (con più di un layout o metodo di input) |
| `Super + Shift + I` | Torna alla lingua di input precedente |

### Finestre e focus

| Scorciatoia | Funzione |
| --- | --- |
| `Super + W` or `Super + Q` | Chiudi finestra |
| `Ctrl + Alt + Del` | Chiudi tutte le finestre |
| `Super + M` | Riduci la finestra nella dock |
| `Super + T` | Alterna la finestra tra tiling e floating |
| `Super + J` | Alterna la posizione della finestra (orizzontale/verticale) |
| `Super + O` | Attiva o disattiva la finestra popup in sticky'n'floating |
| `Super + F` | Vai a schermo intero |
| `Super + Alt + F` | Vai a larghezza intera |
| `Super + Ctrl + F` | Vai a schermo intero dentro la finestra |
| `Super + Arrow` | Sposta il focus sulla finestra nella direzione della freccia, passando al monitor su quel lato al bordo dello schermo |
| `Super + Shift + Arrow` | Scambia la finestra con un'altra nella direzione della freccia, inclusa una sul monitor su quel lato |
| `Super + Left Mouse` | Trascina la finestra |
| `Super + Right Mouse` | Ridimensiona la finestra |
| `Alt + Tab` | Scorri in avanti tra le finestre nello spazio di lavoro attivo |
| `Alt + Shift + Tab` | Scorri indietro tra le finestre nello spazio di lavoro attivo |

### Layout

| Scorciatoia | Funzione |
| --- | --- |
| `Super + L` | Scorri tra i layout dwindle, floating e scrolling |
| `Super + Alt + L` | Scorri tra i layout in ordine inverso |

### Spazi di lavoro

| Scorciatoia | Funzione |
| --- | --- |
| `Super + 1…9/0` | Vai allo spazio di lavoro specifico (0 è 10) sul monitor con focus |
| `Super + Tab` | Vai allo spazio di lavoro successivo sul monitor con focus |
| `Super + Shift + Tab` | Vai allo spazio di lavoro precedente sul monitor con focus |
| `Super + Ctrl + Tab` | Vai allo spazio di lavoro precedente sul monitor con focus |
| `Super + Shift + 1…9/0` | Sposta la finestra nello spazio di lavoro sul monitor con focus |
| `Super + Shift + Alt + 1…9/0` | Sposta la finestra nello spazio di lavoro sul monitor con focus senza seguirla |
| `Super + Scroll Wheel` | Scorri tra gli spazi di lavoro sul monitor con focus |
| `Super + S` | Attiva o disattiva lo scratchpad completo |
| `Super + Alt + S` | Sposta la finestra nello scratchpad completo |
| `Super + U` | Mostra o nascondi lo spazio di lavoro degli agenti, dove gli agenti lavorano senza intralciarti |
| `Super + the key above Tab` (grave on US layouts) | Attiva o disattiva la console Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Sposta la finestra nella console Quake |

Sul touchpad, gli scorrimenti con tre e quattro dita cambiano spazio di lavoro, spostano finestre e aprono il menu e la console Quake; vedi [tastiera, mouse e trackpad](35-keyboard-mouse-trackpad.md) per i gesti.

### Monitor e zoom

| Scorciatoia | Funzione |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Sposta la finestra sul monitor in quella direzione |
| `Super + Shift + Alt + Arrows` | Sposta lo spazio di lavoro sul monitor in quella direzione |
| `Ctrl + Alt + Tab`| Scorri il focus in avanti tra i monitor |
| `Ctrl + Alt + Shift + Tab`| Scorri il focus indietro tra i monitor |
| `Super + /` | Avanza tra le opzioni di ridimensionamento del monitor |
| `Super + Alt + /` | Indietreggia tra le opzioni di ridimensionamento del monitor |
| `Super + Ctrl + Z` | Ingrandisci sullo schermo (ripeti per ingrandire di più) |
| `Super + Ctrl + Alt + Z` | Riduci completamente lo zoom dallo schermo |

### Ridimensionamento delle finestre

| Scorciatoia | Funzione |
| --- | --- |
| `Super + Minus` | Espandi la finestra a sinistra |
| `Super + Equal` | Riduci la finestra a sinistra |
| `Super + Shift + Minus` | Riduci la finestra verso l'alto |
| `Super + Shift + Equal` | Espandi la finestra verso il basso |
| `Super + Alt + Minus/Equal` | Stesso ridimensionamento a passi più piccoli |
| `Super + Ctrl + Minus/Equal` | Stesso ridimensionamento a passi più grandi |
| `Super + Alt + Home` | Salva la larghezza della finestra |
| `Super + Home` | Ripristina la larghezza salvata della finestra |

Il ridimensionamento usa i due tasti a destra dello 0, qualunque cosa stampi la tua tastiera: `-` e `=` sulle tastiere US, `+` e `´` su quelle danesi e svedesi, `+` e `\` su quelle norvegesi, `ß` e `´` su quelle tedesche, `'` e `¡` su quelle spagnole, e `-` e `^` su quelle giapponesi (JIS). `Super + K` li elenca come li stampa la tua tastiera. Su JIS, `Super + ^` è `Super + Equal`, mentre `Super + Shift + -` (che digita `=`) è `Super + Shift + Minus`. Il ridimensionamento del monitor e il gestore password usano `/`; sui layout che digitano `/` solo con Shift, come la maggior parte di quelli europei, usano invece il tasto a sinistra di Shift destro (`-` su danese e tedesco).

### Gruppi di finestre

| Scorciatoia | Funzione |
| --- | --- |
| `Super + G` | Attiva o disattiva il raggruppamento delle finestre |
| `Super + Alt + G` | Sposta la finestra fuori dal gruppo |
| `Super + Alt + Tab` | Scorri tra le finestre nel gruppo |
| `Super + Alt + Shift + Tab` | Scorri indietro tra le finestre nel gruppo |
| `Super + Alt + Scroll Wheel` | Scorri tra le finestre nel gruppo |
| `Super + Alt + 1/2/3/4/5` | Vai alla finestra specifica nel gruppo |
| `Super + Alt + Arrow` | Sposta la finestra nel gruppo nella direzione della freccia, inclusa una sul monitor su quel lato |
| `Super + Ctrl + Left/Right` | Spostati tra le finestre dentro un gruppo tiling |

## Controlli di sistema

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Pannello audio    |
| `Super + Ctrl + B`           | Pannello Bluetooth    |
| `Super + Ctrl + N`           | Pannello Wi-Fi/rete    |
| `Super + Ctrl + D`           | Pannello display    |
| `Super + Ctrl + P`           | Pannello alimentazione    |
| `Super + Ctrl + X`           | Pannello agenti    |
| `Super + Ctrl + Alt + D`           | Pannello calendario    |
| `Super + Ctrl + Alt + E`           | Pannello orologio mondiale    |
| `Super + Ctrl + 1-9`           | Attiva o disattiva il pannello della barra per posizione    |
| `Super + Ctrl + S` | Menu di condivisione (tramite LocalSend) |
| `Super + Ctrl + C` | Menu di acquisizione (screenshot, registrazione, selettore colore) |
| `Super + Ctrl + O` | Menu di attivazione |
| `Super + Ctrl + H` | Menu hardware |
| `Super + Ctrl + E` | Selettore emoji |
| `Super + Ctrl + .` | Transcodifica media |
| `Super + Shift + Ctrl + A` | Avvia il tuo agente predefinito |
| `Power` key | Menu di sistema |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Regolazioni

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Luminosità massima dello schermo |
| `Shift + Brightness Down` | Luminosità minima dello schermo |
| `Alt + Brightness Up/Down` | Modifiche precise della luminosità dell'1% |
| `Alt + Volume Up/Down` | Modifiche precise del volume dell'1% |
| `Keyboard Brightness Up/Down` | Retroilluminazione della tastiera più luminosa o più debole |
| `Keyboard Backlight` | Scorri tra i livelli di retroilluminazione della tastiera |
| `Ctrl + Brightness Up/Down` | Retroilluminazione della tastiera più luminosa o più debole, sulle tastiere senza tasti dedicati |
| `Mic Mute` | Silenzia il microfono |
| `Shift + Mute` | Cambia uscita audio |
| `Touchpad Toggle` | Attiva o disattiva il touchpad |
| `Display` key | Scorri tra i layout dello spazio di lavoro |
| `Alt + Play` | Traccia successiva |
| `Alt + Shift + Play` | Traccia precedente |

## Avvio delle app

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminale    |
| `Super + Alt + Return` | Terminale Tmux |
| `Super + Ctrl + Return` | Herdr (gestore agenti) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (privata/in incognito)    |
| `Super + Shift + F`           | Gestore file    |
| `Super + Shift + Alt + F`           | Gestore file nella cwd del terminale    |
| `Super + Shift + M`           | Musica (Spotify)    |
| `Super + Shift + Alt + M`           | Musica (cliamp)    |
| `Super + Shift + /`           | Gestore password (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Calcolatrice (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, una volta installato)    |
| `Super + Shift + T`           | Attività (btop)    |
| `Super + Shift + N`           | Editor (Plain, o quello predefinito che hai scelto)  |
| `Super + Shift + C`           | Calendario ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Email ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nuova email ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Messenger (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messenger (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messenger (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Scrittura (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nuovo post) |
| `Super + Shift + Y`           | YouTube |

Cambia o aggiungi scorciatoie in _Setup > Keyboard > Keybindings_.

Nell'edizione per la Cina, le scorciatoie per i servizi che non funzionano nella Cina continentale portano ai loro sostituti locali: `Super + Shift + A` apre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap e `Super + Shift + X` Weibo. Le scorciatoie per Spotify, Signal, HEY, WhatsApp, Google Messages e Google Photos lì restano non assegnate.

## Appunti universali

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + A`           | Seleziona tutto nelle app che supportano `Ctrl + A`    |
| `Super + C`           | Copia    |
| `Super + X`           | Taglia (non nel terminale)    |
| `Super + V`           | Incolla    |
| `Super + Ctrl + V`           | Gestore appunti    |

Funzionano ovunque, anche nel terminale. Vedi [appunti](11-unified-clipboard-history.md).

## Acquisizione

| Scorciatoia              | Funzione                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (lo stesso scatto, per le tastiere senza tasto Print Screen) |
| `Super + Ctrl + C` | Menu di acquisizione |
| `Alt + Print Screen`            | Registrazione schermo                     |
| `Super + Shift + Ctrl + Alt + C` | Registrazione schermo senza audio, saltando il menu (premi di nuovo per interromperla) |
| `Super + Print Screen` | Selettore colore |
| `Super + Ctrl + Print Screen` | Estrazione del testo negli appunti |
| `Super + Alt + [` | Rendi più piccola la sovrapposizione della webcam durante la registrazione |
| `Super + Alt + ]` | Rendi più grande la sovrapposizione della webcam durante la registrazione |
| `Alt + Shift + L` | Copia l'URL corrente da webapp o browser |
| `Alt + Shift + D` | Scarica il video nella pagina corrente in `~/Videos` |
| `Alt + Space` | Avvia o interrompi la dettatura (richiede _Setup > Defaults > Dictation_) |
| `Right Alt` | Tieni premuto per dettare (richiede _Setup > Defaults > Dictation_) |

Con le registrazioni dello schermo, la scorciatoia chiede prima quale audio vuoi, poi avvia la registrazione. Premila di nuovo per interromperla. Vedi [screenshot e registrazione](14-screenshots-recording.md) per i dettagli.

Tutte le opzioni di acquisizione sono accessibili anche in _Trigger > Capture_ nel menu Omarchy (`Super + Space`).

## Notifiche

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + ,` | Agisci sull'ultima notifica: aprila o premi il suo unico pulsante, scegli tra le sue opzioni, o ignorala quando non ne ha  |
| `Super + Shift + ,` | Ignora tutte le notifiche |
| `Super + Ctrl + ,` | Controlla le notifiche con la tastiera  |
| `Super + Alt + ,` | Ignora l'ultima notifica  |
| `Super + Shift + Alt + ,` | Apri la cronologia delle notifiche  |
| `Super + Ctrl + Alt + ,` | Attiva o disattiva il silenziamento delle notifiche  |

## Stile

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Scegli un nuovo tema (anche `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Scegli lo sfondo del tema (anche `Super + Ctrl + Space`) |
| `Super + Backspace` | Attiva o disattiva la trasparenza su una finestra |
| `Super + Ctrl + Backspace` | Attiva o disattiva le proporzioni quadrate per una singola finestra |

Aggiungi le tue immagini di sfondo con _Install > Style > Background_ nel menu Omarchy.

Tutte le opzioni di stile sono accessibili anche in _Appearance_ nel menu Omarchy (`Super + Space`).

## Attivazioni

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Attiva o disattiva il blocco in inattività |
| `Super + Ctrl + Delete` | Attiva o disattiva il display del portatile |
| `Super + Ctrl + Alt + Delete` | Attiva o disattiva la duplicazione del display del portatile |
| `Super + Shift + Space` | Attiva o disattiva la barra superiore  |
| `Shift + Play` | Passa alla sorgente multimediale successiva |
| `Super + Shift + Backspace` | Attiva o disattiva gli spazi tra le finestre |
| `Super + Ctrl + Alt + F` | Attiva o disattiva il desktop a schermo intero (barra superiore + spazi tra le finestre) |

## Promemoria

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Imposta un promemoria  |
| `Super + Ctrl + Alt + R` | Vedi tutti i promemoria  |
| `Super + Ctrl + Shift + R` | Cancella tutti i promemoria  |

## Avvisi

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Mostra l'ora come notifica  |
| `Super + Ctrl + Alt + B` | Mostra la batteria come notifica  |
| `Super + Ctrl + Alt + W` | Attiva o disattiva il meteo come notifica  |

## Tmux

La maggior parte delle scorciatoie Tmux inizia con il tasto prefisso: premilo, lascialo, poi premi il tasto successivo. Il prefisso è `Ctrl + Space` (`Ctrl + B` funziona anche). Puoi cambiare queste scorciatoie in `~/.config/tmux/tmux.conf`. Vedi [terminale](25-terminal.md#tmux) per sapere cos'è Tmux.

### Pannelli

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dividi il pannello a fianco (verticale) |
| `Prefix + h` | Dividi il pannello sotto (orizzontale) |
| `Prefix + x` | Chiudi il pannello |
| `Prefix + z` | Attiva o disattiva lo zoom del pannello (schermo intero) |
| `Alt + Return` | Dividi il pannello sotto (senza prefisso) |
| `Alt + Shift + Return` | Dividi il pannello a fianco (senza prefisso) |
| `Alt + Escape` | Chiudi il pannello (senza prefisso) |
| `Ctrl + Alt + Arrows` | Spostati tra i pannelli |
| `Ctrl + Alt + Shift + Arrows` | Ridimensiona i pannelli |

### Finestre

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nuova finestra |
| `Prefix + k` | Chiudi la finestra |
| `Prefix + r` | Rinomina la finestra |
| `Alt + 1-9` | Vai alla finestra specifica |
| `Alt + Arrow Left/Right` | Spostati tra le finestre |
| `Alt + Shift + Arrow Left/Right` | Sposta la finestra a sinistra o a destra |

### Sessioni

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nuova sessione |
| `Prefix + K` | Chiudi la sessione |
| `Prefix + R` | Rinomina la sessione |
| `Prefix + N` | Sessione successiva |
| `Prefix + P` | Sessione precedente |
| `Alt + Arrow Up/Down` | Spostati tra le sessioni |
| `Prefix + s` | Elenca le sessioni |
| `Prefix + d` | Scollegati dalla sessione |

### Modalità copia (stile vi)

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entra in modalità copia |
| `v` | Inizia la selezione (in modalità copia) |
| `y` | Copia la selezione (in modalità copia) |

### Generale

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + q` | Ricarica la configurazione |
| `Prefix + ?` | Mostra le scorciatoie Tmux |
| `Prefix + :` | Prompt dei comandi |

### Funzioni di layout Tmux

Queste funzioni devono essere eseguite dentro una sessione Tmux. Vedi [Funzioni di layout Tmux](25-terminal.md#tmux-layout-functions) per vedere come appare ciascuna.

| Comando | Funzione |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Crea un layout di sviluppo con editor, AI e terminale |
| `tdlm <ai> [<second_ai>]` | Crea un layout di sviluppo per sottocartella |
| `tds` | Crea un quadrato di sviluppo con editor, osservatore diff, terminale e opencode |
| `tsl <count> <command>` | Crea un layout swarm a più pannelli |

## Terminale Ghostty

Ghostty è uno dei [terminali](25-terminal.md) che puoi installare usando _Install > Terminal_ nel menu Omarchy.

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nuova divisione sotto |
| `Ctrl + Shift + O` | Nuova divisione a fianco |
| `Ctrl + Alt + Arrows` | Spostati tra le divisioni |
| `Super + Ctrl + Shift + Arrows` | Ridimensiona la divisione di 10 righe |
| `Super + Ctrl + Shift + Alt + Arrows` | Ridimensiona la divisione di 100 righe |
| `Ctrl + Shift + T` | Nuova scheda  |
| `Ctrl + Shift + Arrows` | Spostati tra le schede |
| `Alt + Numbers` | Vai alla scheda specifica |
| `Shift + Pg Up/Down` | Scorri la cronologia |
| `Ctrl + Left mouse` | Apri il link nel browser |

## Gestore file

| Scorciatoia              | Funzione                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Vai al percorso                     |
| `Space`               | Anteprima del file (le frecce navigano) |
| `Alt + Up`       | Vai alla cartella superiore        |

## Neovim (con lazyvim)

### Navigazione

| Scorciatoia                   | Funzione                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostra le opzioni dei comandi            |
| `Space Space`              | Apri un file con la ricerca fuzzy      |
| `Space E`                  | Attiva o disattiva la barra laterale                  |
| `Space G G`                | Mostra i controlli git               |
| `Space S G`                | Cerca nel contenuto dei file             |
| `Ctrl + W W`               | Salta tra barra laterale ed editor |
| `Ctrl + Left/right arrow`  | Cambia la dimensione della barra laterale          |
| `Shift + H`                      | Vai alla scheda file a sinistra             |
| `Shift + L`                      | Vai alla scheda file a destra            |
| `Space B D`                | Chiudi la scheda file                  |

### Mentre sei nella barra laterale

| Scorciatoia                   | Funzione                        |
| ------------------------ | ------------------------------- |
| `A`                        | Aggiungi un nuovo file nella cartella superiore      |
| `Shift + A`                | Aggiungi una nuova sottocartella nella cartella superiore    |
| `D`                        | Elimina il file o la cartella evidenziati     |
| `M`                        | Sposta il file o la cartella evidenziati       |
| `R`                        | Rinomina il file o la cartella evidenziati     |
| `?`                        | Mostra l'aiuto per tutti i comandi      |

[Vedi tutte le scorciatoie Neovim configurate da LazyVim](https://www.lazyvim.org/keymaps).

## Emoji rapide

Puoi usare `Super + Ctrl + E` per mostrare un selettore emoji completo che digita la tua scelta direttamente nell'app in cui ti trovi, oppure puoi usare queste opzioni di accesso rapido. Premi `Shift + CapsLock`, lascia, poi digita i due tasti che seguono.

| Scorciatoia       | EM | Indizio       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | sorriso      |
| `Shift + CapsLock M C` | 😂 | pianto        |
| `Shift + CapsLock M L` | 😍 | amore       |
| `Shift + CapsLock M V` | ✌️ | vittoria    |
| `Shift + CapsLock M H` | ❤️ | cuore      |
| `Shift + CapsLock M Y` | 👍 | sì        |
| `Shift + CapsLock M N` | 👎 | no         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | desiderio       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | bacio       |
| `Shift + CapsLock M E` | 🙄 | occhi al cielo    |
| `Shift + CapsLock M I` | 😉 | occhiolino       |
| `Shift + CapsLock M P` | 🙏 | prega |
| `Shift + CapsLock M D` | 🤤 | sbava      |
| `Shift + CapsLock M M` | 💰 | soldi      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | brindisi      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | saluto |
| `Shift + CapsLock M A` |💪 | braccio |
| `Shift + CapsLock M B` |🤯 | esplosione |

## Completamenti rapidi

| Scorciatoia       | Completamento       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Il tuo nome (come inserito durante la configurazione)  |
| `Shift + CapsLock Space E` | La tua email (come inserita durante la configurazione)  |

Puoi aggiungerne altri tuoi modificando `~/.XCompose`, poi eseguendo `omarchy restart xcompose` nel terminale per far rilevare le modifiche.
