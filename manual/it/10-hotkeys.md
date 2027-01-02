# Scorciatoie da tastiera

Questa è la guida di riferimento per ogni scorciatoia configurata da Omarchy. Non devi impararla a memoria: `Super + K` mostra tutte le scorciatoie principali sullo schermo (`Super + Alt + K` per quelle di Tmux e `Super + Ctrl + K` per quelle di Herdr). Se hai appena iniziato, leggi prima [finestre e workspace](08-navigation.md).

Super è il tasto Windows su una tastiera PC e Command su una Mac.

## Come sono organizzate le scorciatoie

Ogni scorciatoia si trova su un piano, definito dai suoi modificatori, e ogni piano ha un solo compito. È questo che impedisce alle scorciatoie di confondersi tra loro, e significa che di solito puoi indovinare dove si trova qualcosa.

| Piano | Cosa contiene | Esempi |
| --- | --- | --- |
| `Super + key` | Il sistema: finestre, workspace, layout e menu principali | `Super + Space` menu Omarchy, `Super + W` chiudi finestra, `Super + F` schermo intero |
| `Super + Shift + key` | App | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Pannelli e menu di sistema | `Super + Ctrl + A` audio, `Super + Ctrl + N` rete, `Super + Ctrl + C` menu di acquisizione |
| `Super + Ctrl + Alt + key` | Azioni rapide e avvisi | `Super + Ctrl + Alt + T` mostra l'ora, `Super + Ctrl + Alt + B` batteria, `Super + Ctrl + Alt + C` screenshot |

Aggiungere `Alt` a una scorciatoia ti dà una variante della stessa cosa, mai qualcosa di scollegato:

- `Super + Shift + B` apre il browser; `Super + Shift + Alt + B` apre una finestra privata
- `Super + Shift + E` apre l'email; `Super + Shift + Alt + E` ne inizia una nuova
- `Super + F` va a schermo intero; `Super + Alt + F` va a tutta larghezza
- `Super + Ctrl + C` apre il menu di acquisizione; `Super + Ctrl + Alt + C` salta il menu e fa uno screenshot

Quando aggiungi una scorciatoia:

1. Scegli il piano in base a cosa fa, poi scegli il tasto.
2. Non spostare una scorciatoia esistente per fare spazio. Trova un tasto libero sul piano giusto.
3. Usa `Alt` solo per una variante della scorciatoia senza `Alt`.

Qualche scorciatoia infrange queste regole perché è comoda. `Shift` con una freccia o `Tab` sposta o inverte invece di aprire un'app, e `Print`, i tasti multimediali, `Alt + Tab` e `Ctrl + Alt + Del` funzionano come ovunque. Sono eccezioni, non modelli da copiare.

Se un'impostazione predefinita non ti va bene (diciamo che vuoi `Super + Shift + S` per gli screenshot come su Windows), riassegnala in _Setup > Keyboard > Keybindings_ nel menu Omarchy.

## Navigazione

Vedi [finestre e workspace](08-navigation.md) per una panoramica di queste scorciatoie.

### Menu e aiuto

| Scorciatoia | Funzione |
| --- | --- |
| `Super + Space` | Menu Omarchy (app e tutto il resto) |
| `Super + Alt + Space` | Griglia delle app |
| `Super + D` | Avvia o interrompi la conversazione con Omi (di' "stop" per terminarla) |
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
| `Super + T` | Alterna la finestra tra modalità affiancata e mobile |
| `Super + J` | Alterna la posizione della finestra (orizzontale/verticale) |
| `Super + O` | Alterna la trasformazione della finestra in sticky'n'floating |
| `Super + F` | Vai a schermo intero |
| `Super + Alt + F` | Vai a tutta larghezza |
| `Super + Ctrl + F` | Vai a schermo intero dentro la finestra |
| `Super + Arrow` | Sposta il focus sulla finestra nella direzione della freccia, passando al monitor su quel lato al bordo dello schermo |
| `Super + Shift + Arrow` | Scambia la finestra con un'altra nella direzione della freccia, inclusa una sul monitor su quel lato |
| `Super + Left Mouse` | Trascina la finestra |
| `Super + Right Mouse` | Ridimensiona la finestra |
| `Alt + Tab` | Scorri in avanti le finestre sul workspace attivo |
| `Alt + Shift + Tab` | Scorri indietro le finestre sul workspace attivo |

### Layout

| Scorciatoia | Funzione |
| --- | --- |
| `Super + L` | Scorri i layout dwindle, floating e scrolling |
| `Super + Alt + L` | Scorri i layout in ordine inverso |

### Workspace

| Scorciatoia | Funzione |
| --- | --- |
| `Super + 1…9/0` | Vai al workspace specifico (0 è 10) sul monitor attivo |
| `Super + Tab` | Vai al workspace successivo sul monitor attivo |
| `Super + Shift + Tab` | Vai al workspace precedente sul monitor attivo |
| `Super + Ctrl + Tab` | Vai al workspace usato in precedenza sul monitor attivo |
| `Super + Shift + 1…9/0` | Sposta la finestra sul workspace sul monitor attivo |
| `Super + Shift + Alt + 1…9/0` | Sposta la finestra sul workspace sul monitor attivo senza seguirla |
| `Super + Scroll Wheel` | Scorri i workspace sul monitor attivo |
| `Super + S` | Attiva/disattiva lo scratchpad a schermo intero |
| `Super + Alt + S` | Sposta la finestra nello scratchpad a schermo intero |
| `Super + U` | Mostra o nascondi il workspace degli agenti, dove gli agenti lavorano senza intralciarti |
| `Super + the key above Tab` (accento grave nei layout US) | Attiva/disattiva la console Quake |
| `Super + Shift + the key above Tab` (accento grave nei layout US) | Sposta la finestra nella console Quake |

Sul touchpad, i gesti con tre e quattro dita cambiano workspace, spostano finestre e aprono il menu e la console Quake; vedi [tastiera, mouse e trackpad](35-keyboard-mouse-trackpad.md) per i gesti.

### Monitor e zoom

| Scorciatoia | Funzione |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Sposta la finestra sul monitor in quella direzione |
| `Super + Shift + Alt + Arrows` | Sposta il workspace sul monitor in quella direzione |
| `Ctrl + Alt + Tab`| Scorri in avanti il focus tra i monitor |
| `Ctrl + Alt + Shift + Tab`| Scorri indietro il focus tra i monitor |
| `Super + /` | Avanza tra le opzioni di ridimensionamento del monitor |
| `Super + Alt + /` | Torna indietro tra le opzioni di ridimensionamento del monitor |
| `Super + Ctrl + Z` | Ingrandisci lo schermo (ripeti per ingrandire ancora) |
| `Super + Ctrl + Alt + Z` | Riduci completamente lo zoom dello schermo |

### Ridimensionare le finestre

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

Il ridimensionamento usa i due tasti a destra dello 0, qualunque cosa la tua tastiera vi abbia stampato sopra: `-` e `=` sulle tastiere US, `+` e `´` su quelle danesi e svedesi, `+` e `\` su quelle norvegesi, `ß` e `´` su quelle tedesche, `'` e `¡` su quelle spagnole e `-` e `^` su quelle giapponesi (JIS). `Super + K` li elenca come li stampa la tua tastiera. Su JIS, `Super + ^` è `Super + Equal`, mentre `Super + Shift + -` (che digita `=`) è `Super + Shift + Minus`. Il ridimensionamento del monitor e il gestore password usano `/`; sui layout che digitano `/` solo con Shift, come la maggior parte di quelli europei, usano invece il tasto a sinistra di Shift destro (`-` su danese e tedesco).

### Gruppi di finestre

| Scorciatoia | Funzione |
| --- | --- |
| `Super + G` | Attiva/disattiva il raggruppamento delle finestre |
| `Super + Alt + G` | Sposta la finestra fuori dal gruppo |
| `Super + Alt + Tab` | Scorri le finestre nel gruppo |
| `Super + Alt + Shift + Tab` | Scorri indietro le finestre nel gruppo |
| `Super + Alt + Scroll Wheel` | Scorri le finestre nel gruppo |
| `Super + Alt + 1/2/3/4/5` | Vai a una finestra specifica nel gruppo |
| `Super + Alt + Arrow` | Sposta la finestra nel gruppo nella direzione della freccia, inclusa una sul monitor su quel lato |
| `Super + Ctrl + Left/Right` | Spostati tra le finestre dentro un gruppo affiancato |

## Controlli di sistema

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Pannello audio    |
| `Super + Ctrl + B`           | Pannello Bluetooth    |
| `Super + Ctrl + N`           | Pannello Wi-Fi/rete    |
| `Super + Ctrl + D`           | Pannello schermo    |
| `Super + Ctrl + P`           | Pannello alimentazione    |
| `Super + Ctrl + X`           | Pannello agenti    |
| `Super + Ctrl + Alt + D`           | Pannello calendario    |
| `Super + Ctrl + Alt + E`           | Pannello orologi mondiali    |
| `Super + Ctrl + 1-9`           | Attiva/disattiva il pannello della barra per posizione    |
| `Super + Ctrl + S` | Menu di condivisione (tramite LocalSend) |
| `Super + Ctrl + C` | Menu di acquisizione (screenshot, registrazione, selettore colore) |
| `Super + Ctrl + O` | Menu di attivazione/disattivazione |
| `Super + Ctrl + H` | Menu hardware |
| `Super + Ctrl + E` | Selettore emoji |
| `Super + Ctrl + .` | Transcodifica contenuti multimediali |
| `Super + Shift + Ctrl + A` | Avvia il tuo agente predefinito |
| `Power` key | Menu di sistema |
| `Copilot` key | Avvia o interrompi la conversazione con Omi |

## Regolazioni

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Luminosità massima dello schermo |
| `Shift + Brightness Down` | Luminosità minima dello schermo |
| `Alt + Brightness Up/Down` | Regolazioni precise della luminosità all'1% |
| `Alt + Volume Up/Down` | Regolazioni precise del volume all'1% |
| `Keyboard Brightness Up/Down` | Retroilluminazione della tastiera più luminosa/più tenue |
| `Keyboard Backlight` | Scorri i livelli di retroilluminazione della tastiera |
| `Ctrl + Brightness Up/Down` | Retroilluminazione della tastiera più luminosa/più tenue, su tastiere senza tasti dedicati |
| `Mic Mute` | Silenzia il microfono |
| `Shift + Mute` | Cambia uscita audio |
| `Touchpad Toggle` | Attiva o disattiva il touchpad |
| `Display` key | Scorri il layout del workspace |
| `Alt + Play` | Traccia successiva |
| `Alt + Shift + Play` | Traccia precedente |

## Avvio delle app

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminale    |
| `Super + Alt + Return` | Terminale Tmux |
| `Super + Ctrl + Return` | Herdr (gestore degli agenti) |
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

Nell'edizione per la Cina, le scorciatoie per i servizi che non funzionano nella Cina continentale portano ai loro sostituti locali: `Super + Shift + A` apre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap e `Super + Shift + X` Weibo. Le scorciatoie per Spotify, Signal, HEY, WhatsApp, Google Messages e Google Photos sono lasciate non assegnate lì.

## Appunti universali

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + A`           | Seleziona tutto nelle app che supportano `Ctrl + A`    |
| `Super + C`           | Copia    |
| `Super + X`           | Taglia (non nel terminale)    |
| `Super + V`           | Incolla    |
| `Super + Ctrl + V`           | Gestore degli appunti    |

Funzionano ovunque, anche nel terminale. Vedi [appunti](11-unified-clipboard-history.md).

## Acquisizione

| Scorciatoia              | Funzione                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (la stessa acquisizione, per tastiere senza tasto Print Screen) |
| `Super + Ctrl + C` | Menu di acquisizione |
| `Alt + Print Screen`            | Registrazione dello schermo                     |
| `Super + Shift + Ctrl + Alt + C` | Registrazione dello schermo senza audio, saltando il menu (premi di nuovo per interromperla) |
| `Super + Print Screen` | Selettore colore |
| `Super + Ctrl + Print Screen` | Estrazione del testo negli appunti |
| `Super + Alt + [` | Riduci la sovrapposizione della webcam durante la registrazione |
| `Super + Alt + ]` | Ingrandisci la sovrapposizione della webcam durante la registrazione |
| `Alt + Shift + L` | Copia l'URL corrente dalla webapp o dal browser |
| `Alt + Shift + D` | Scarica il video nella pagina corrente in `~/Videos` |
| `Alt + Space` | Avvia/interrompi la dettatura (richiede _Setup > Dictation > Engine_) |
| `Right Alt` | Tieni premuto per dettare (richiede _Setup > Dictation > Engine_) |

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
| `Super + Ctrl + Alt + ,` | Attiva/disattiva il silenziamento delle notifiche  |

## Stile

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Scegli un nuovo tema (anche `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Scegli lo sfondo del tema (anche `Super + Ctrl + Space`) |
| `Super + Backspace` | Attiva/disattiva la trasparenza su una finestra |
| `Super + Ctrl + Backspace` | Attiva/disattiva le proporzioni quadrate per la singola finestra |

Aggiungi le tue immagini di sfondo con _Appearance > Background > Install_ nel menu Omarchy.

Tutte le opzioni di stile sono accessibili anche in _Appearance_ nel menu Omarchy (`Super + Space`).

## Interruttori

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Attiva/disattiva il blocco quando inattivo |
| `Super + Ctrl + Delete` | Accendi/spegni lo schermo del portatile |
| `Super + Ctrl + Alt + Delete` | Attiva/disattiva la duplicazione dello schermo del portatile |
| `Super + Shift + Space` | Mostra/nascondi la barra superiore  |
| `Shift + Play` | Passa alla sorgente multimediale successiva |
| `Super + Shift + Backspace` | Attiva/disattiva gli spazi tra le finestre |
| `Super + Ctrl + Alt + F` | Attiva/disattiva il desktop a schermo intero (barra superiore + spazi tra le finestre) |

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
| `Super + Ctrl + Alt + W` | Attiva/disattiva il meteo come notifica  |

## Tmux

La maggior parte delle scorciatoie di Tmux inizia con il tasto prefisso: premilo, lascialo andare, poi premi il tasto successivo. Il prefisso è `Ctrl + Space` (`Ctrl + B` funziona anche). Puoi cambiare queste scorciatoie in `~/.config/tmux/tmux.conf`. Vedi [terminale](25-terminal.md#tmux) per sapere cos'è Tmux.

### Riquadri

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dividi il riquadro di lato (verticale) |
| `Prefix + h` | Dividi il riquadro sotto (orizzontale) |
| `Prefix + x` | Chiudi il riquadro |
| `Prefix + z` | Attiva/disattiva lo zoom del riquadro (schermo intero) |
| `Alt + Return` | Dividi il riquadro sotto (senza prefisso) |
| `Alt + Shift + Return` | Dividi il riquadro di lato (senza prefisso) |
| `Alt + Escape` | Chiudi il riquadro (senza prefisso) |
| `Ctrl + Alt + Arrows` | Spostati tra i riquadri |
| `Ctrl + Alt + Shift + Arrows` | Ridimensiona i riquadri |

### Finestre

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nuova finestra |
| `Prefix + k` | Chiudi finestra |
| `Prefix + r` | Rinomina finestra |
| `Alt + 1-9` | Vai alla finestra specifica |
| `Alt + Arrow Left/Right` | Spostati tra le finestre |
| `Alt + Shift + Arrow Left/Right` | Sposta la finestra a sinistra/destra |

### Sessioni

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nuova sessione |
| `Prefix + K` | Chiudi sessione |
| `Prefix + R` | Rinomina sessione |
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
| `Prefix + ?` | Mostra le scorciatoie di Tmux |
| `Prefix + :` | Prompt dei comandi |

### Funzioni di layout di Tmux

Queste funzioni devono essere eseguite dentro una sessione Tmux. Vedi [funzioni di layout di Tmux](25-terminal.md#tmux-layout-functions) per vedere com'è ciascuna.

| Comando | Funzione |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Crea un layout di sviluppo con editor, AI e terminale |
| `tdlm <ai> [<second_ai>]` | Crea un layout di sviluppo per sottodirectory |
| `tds` | Crea un quadrato di sviluppo con editor, osservatore diff, terminale e opencode |
| `tsl <count> <command>` | Crea un layout swarm con più riquadri |

## Terminale Ghostty

Ghostty è uno dei [terminali](25-terminal.md) che puoi installare con _Install > Terminal_ nel menu Omarchy.

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nuova divisione sotto |
| `Ctrl + Shift + O` | Nuova divisione di lato |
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
| `Alt + Up`       | Vai su alla cartella superiore        |

## Neovim (con lazyvim)

### Navigazione

| Scorciatoia                   | Funzione                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostra le opzioni dei comandi            |
| `Space Space`              | Apri un file con la ricerca fuzzy      |
| `Space E`                  | Mostra/nascondi la barra laterale                  |
| `Space G G`                | Mostra i controlli git               |
| `Space S G`                | Cerca nel contenuto dei file             |
| `Ctrl + W W`               | Salta tra barra laterale ed editor |
| `Ctrl + Left/right arrow`  | Cambia la dimensione della barra laterale          |
| `Shift + H`                      | Vai alla scheda file a sinistra             |
| `Shift + L`                      | Vai alla scheda file a destra            |
| `Space B D`                | Chiudi la scheda file                  |

### Nella barra laterale

| Scorciatoia                   | Funzione                        |
| ------------------------ | ------------------------------- |
| `A`                        | Aggiungi un nuovo file nella directory superiore      |
| `Shift + A`                | Aggiungi una nuova sottodirectory nella directory superiore    |
| `D`                        | Elimina il file/la directory evidenziati     |
| `M`                        | Sposta il file/la directory evidenziati       |
| `R`                        | Rinomina il file/la directory evidenziati     |
| `?`                        | Mostra l'aiuto per tutti i comandi      |

[Vedi tutte le scorciatoie di Neovim configurate da LazyVim](https://www.lazyvim.org/keymaps).

## Emoji rapide

Puoi usare `Super + Ctrl + E` per mostrare un selettore emoji completo che digita la tua scelta direttamente nell'app in cui ti trovi, oppure puoi usare queste opzioni di accesso rapido. Premi `Shift + CapsLock`, lascia andare, poi digita i due tasti che seguono.

| Scorciatoia       | EM | Indizio       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | sorriso      |
| `Shift + CapsLock M C` | 😂 | pianto        |
| `Shift + CapsLock M L` | 😍 | amore       |
| `Shift + CapsLock M V` | ✌️ | vittoria    |
| `Shift + CapsLock M H` | ❤️ | cuore      |
| `Shift + CapsLock M Y` | 👍 | sì        |
| `Shift + CapsLock M N` | 👎 | no         |
| `Shift + CapsLock M F` | 🖕 | fanculo       |
| `Shift + CapsLock M W` | 🤞 | desiderio       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | bacio       |
| `Shift + CapsLock M E` | 🙄 | occhi al cielo    |
| `Shift + CapsLock M I` | 😉 | occhiolino       |
| `Shift + CapsLock M P` | 🙏 | preghiera |
| `Shift + CapsLock M D` | 🤤 | sbavare      |
| `Shift + CapsLock M M` | 💰 | soldi      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | brindisi      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | saluto |
| `Shift + CapsLock M A` |💪 | braccio |
| `Shift + CapsLock M B` |🤯 | mente che esplode |

## Completamenti rapidi

| Scorciatoia       | Completamento       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (trattino lungo)   |
| `Shift + CapsLock Space N` | Il tuo nome (come inserito durante la configurazione)  |
| `Shift + CapsLock Space E` | La tua email (come inserita durante la configurazione)  |

Puoi aggiungerne altri tuoi modificando `~/.XCompose`, poi eseguendo `omarchy restart xcompose` nel terminale per fare applicare le modifiche.
