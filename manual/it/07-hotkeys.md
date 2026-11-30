# Scorciatoie da tastiera

Puoi vedere tutte le principali combinazioni di tasti con `Super + K` (combinazioni Tmux con `Super + Alt + K` e combinazioni Herdr con `Super + Ctrl + K`).

## Come sono organizzate le scorciatoie

Ogni scorciatoia si trova su un piano, definito dai suoi modificatori, e ogni piano ha un compito. È questo che impedisce alle scorciatoie di confondersi tra loro, e significa che di solito puoi indovinare dove si trova qualcosa.

| Piano | Cosa ci si trova | Esempi |
| --- | --- | --- |
| `Super + key` | Il sistema: finestre, spazi di lavoro, layout e menu principali | `Super + Space` menu Omarchy, `Super + W` chiudi finestra, `Super + F` schermo intero |
| `Super + Shift + key` | App | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Pannelli e menu di sistema | `Super + Ctrl + A` audio, `Super + Ctrl + N` rete, `Super + Ctrl + C` menu di cattura |
| `Super + Ctrl + Alt + key` | Azioni rapide e avvisi | `Super + Ctrl + Alt + T` mostra l'ora, `Super + Ctrl + Alt + B` batteria, `Super + Ctrl + Alt + C` screenshot |

Aggiungere `Alt` a una scorciatoia ti dà una variante della stessa cosa, mai qualcosa di completamente diverso:

- `Super + Shift + B` apre il browser; `Super + Shift + Alt + B` apre una finestra privata
- `Super + Shift + E` apre l'email; `Super + Shift + Alt + E` ne inizia una nuova
- `Super + F` va a schermo intero; `Super + Alt + F` va a tutta larghezza
- `Super + Ctrl + C` apre il menu di cattura; `Super + Ctrl + Alt + C` salta il menu e fa uno screenshot

Quando aggiungi una scorciatoia:

1. Scegli il piano in base a cosa fa, poi scegli il tasto.
2. Non spostare una scorciatoia esistente per fare spazio. Trova un tasto libero sul piano giusto.
3. Usa `Alt` solo per una variante della scorciatoia senza `Alt`.

Alcune scorciatoie infrangono queste regole perché sono comode. `Shift` con una freccia o `Tab` sposta o inverte invece di aprire un'app, e `Print`, i tasti multimediali, `Alt + Tab` e `Ctrl + Alt + Del` funzionano come ovunque. Sono eccezioni, non modelli da copiare.

Se un'impostazione predefinita non ti va bene (diciamo che vuoi `Super + Shift + S` per gli screenshot come su Windows), riassegnala in `~/.config/hypr/bindings.lua`.

## Navigazione

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Space`           | Menu Omarchy (app e tutto il resto)    |
| `Super + Alt + Space` | Griglia delle app |
| `Super + Escape` | Menu di sistema (sospendi, riavvia, ecc.)  |
| `Super + Ctrl + L` | Blocca il computer |
| `Super + W` or `Super + Q` | Chiudi finestra             |
| `Ctrl + Alt + Del` | Chiudi tutte le finestre |
| `Super + K` | Mostra tutte le scorciatoie |
| `Super + Alt + K` | Mostra le scorciatoie tmux |
| `Super + Ctrl + K` | Mostra le scorciatoie herdr |
| `Super + M` | Riduci a icona la finestra nel dock |
| `Super + T`               | Commuta la finestra tra affiancata e fluttuante             |
| `Super + J` | Alterna la posizione della finestra (orizzontale/verticale) |
| `Super + O`               | Alterna la trasformazione della finestra in sticky'n'floating |
| `Super + L`               | Scorri i layout dwindle, floating e scrolling |
| `Super + Alt + L`         | Scorri i layout al contrario |
| `Super + F`                 | Vai a schermo intero              |
| `Super + Alt + F`                 | Vai a tutta larghezza              |
| `Super + Ctrl + F`                 | Vai a schermo intero dentro la finestra              |
| `Super + 1…9/0`         | Vai allo spazio di lavoro specifico (0 è 10) sul monitor attivo |
| `Super + Tab` | Vai allo spazio di lavoro successivo sul monitor attivo |
| `Super + Shift + Tab` | Vai allo spazio di lavoro precedente sul monitor attivo |
| `Super + Ctrl + Tab` | Vai allo spazio di lavoro usato in precedenza sul monitor attivo |
| `Super + Shift + 1…9/0` | Sposta la finestra allo spazio di lavoro sul monitor attivo |
| `Super + Shift + Alt + 1…9/0` | Sposta la finestra allo spazio di lavoro sul monitor attivo senza seguirla |
| `Super + S` | Attiva/disattiva lo scratchpad a schermo intero |
| `Super + Alt + S` | Sposta la finestra nello scratchpad a schermo intero |
| `Super + the key above Tab` (grave on US layouts) | Attiva/disattiva la console Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Sposta la finestra nella console Quake |
| `Super + Shift + Ctrl + Arrows` | Sposta la finestra sul monitor in quella direzione |
| `Super + Shift + Alt + Arrows` | Sposta lo spazio di lavoro sul monitor in quella direzione |
| `Super + Arrow`  | Sposta il focus sulla finestra nella direzione della freccia, passando al monitor su quel lato al bordo dello schermo |
| `Super + Shift + Arrow`  | Scambia la finestra con un'altra nella direzione della freccia, inclusa una sul monitor su quel lato |
| `Super + Minus` | Espandi la finestra a sinistra |
| `Super + Equal` | Riduci la finestra a sinistra |
| `Super + Shift + Minus` | Riduci la finestra verso l'alto |
| `Super + Shift + Equal` | Espandi la finestra verso il basso |
| `Super + Alt + Minus/Equal` | Stesso ridimensionamento a passi più piccoli |
| `Super + Ctrl + Minus/Equal` | Stesso ridimensionamento a passi più grandi |
| `Super + Alt + Home` | Salva la larghezza della finestra |
| `Super + Home` | Ripristina la larghezza salvata della finestra |
| `Super + Left Mouse` | Trascina la finestra |
| `Super + Right Mouse` | Ridimensiona la finestra |
| `Super + Scroll Wheel` | Scorri gli spazi di lavoro sul monitor attivo |
| `Super + G`               | Attiva/disattiva il raggruppamento delle finestre      |
| `Super + Alt + G`               | Sposta la finestra fuori dal gruppo      |
| `Super + Alt + Tab`               | Scorri le finestre nel gruppo      |
| `Super + Alt + Shift + Tab`               | Scorri indietro le finestre nel gruppo      |
| `Super + Alt + Scroll Wheel` | Scorri le finestre nel gruppo |
| `Super + Alt + 1/2/3/4/5`               | Vai alla finestra specifica nel gruppo      |
| `Super + Alt + Arrow`  | Sposta la finestra nel gruppo nella direzione della freccia, inclusa una sul monitor su quel lato |
| `Super + Ctrl + Left/Right`  | Spostati tra le finestre dentro un gruppo affiancato |
| `Super + Ctrl + Z` | Ingrandisci lo schermo (ripeti per ingrandire di più) |
| `Super + Ctrl + Alt + Z` | Riduci completamente lo zoom dello schermo |
| `Super + /` | Avanza tra le opzioni di ridimensionamento del monitor |
| `Super + Alt + /` | Torna indietro tra le opzioni di ridimensionamento del monitor |
| `Alt + Tab` | Scorri in avanti le finestre nello spazio di lavoro attivo |
| `Alt + Shift + Tab` | Scorri indietro le finestre nello spazio di lavoro attivo |
| `Ctrl + Alt + Tab`| Scorri in avanti il focus tra i monitor |
| `Ctrl + Alt + Shift + Tab`| Scorri indietro il focus tra i monitor |
| `Super + I` | Cambia lingua di input (con più di un layout o metodo di input) |
| `Super + Shift + I` | Torna alla lingua di input precedente |

Su un touchpad, i gesti con tre e quattro dita cambiano spazio di lavoro, spostano finestre e aprono il menu e la console Quake; vedi [tastiera, mouse e trackpad](34-keyboard-mouse-trackpad.md) per i gesti.

Il ridimensionamento usa i due tasti a destra di 0, qualunque cosa stampi la tua tastiera su di essi: `-` e `=` sulle tastiere US, `+` e `´` su quelle danesi e svedesi, `+` e `\` su quelle norvegesi, `ß` e `´` su quelle tedesche, `'` e `¡` su quelle spagnole e `-` e `^` su quelle giapponesi (JIS). `Super + K` li elenca come li stampa la tua tastiera. Su JIS, `Super + ^` è `Super + Equal`, mentre `Super + Shift + -` (che digita `=`) è `Super + Shift + Minus`. Il ridimensionamento del monitor e il gestore di password usano `/`; sui layout che digitano `/` solo con Shift, come la maggior parte di quelli europei, usano invece il tasto a sinistra di Shift destro (`-` su danese e tedesco).

## Controlli di sistema

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Pannello audio    |
| `Super + Ctrl + B`           | Pannello Bluetooth    |
| `Super + Ctrl + N`           | Pannello Wi-Fi/rete    |
| `Super + Ctrl + D`           | Pannello schermo    |
| `Super + Ctrl + P`           | Pannello alimentazione    |
| `Super + Ctrl + X`           | Pannello agenti    |
| `Super + Ctrl + Alt + D`           | Pannello calendario    |
| `Super + Ctrl + Alt + E`           | Pannello orologio mondiale    |
| `Super + Ctrl + 1-9`           | Attiva/disattiva il pannello della barra per posizione    |
| `Super + Ctrl + S` | Menu di condivisione (tramite LocalSend) |
| `Super + Ctrl + C` | Controlli di cattura (screenshot/registrazione/selettore) |
| `Super + Ctrl + O` | Attiva/disattiva menu |
| `Super + Ctrl + H` | Menu hardware |
| `Super + Ctrl + E` | Selettore emoji |
| `Super + Ctrl + .` | Transcodifica contenuti multimediali |
| `Super + Shift + Ctrl + A` | Avvia il tuo agente predefinito |
| `Power` key | Menu di sistema |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Regolazioni

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Luminosità massima dello schermo |
| `Shift + Brightness Down` | Luminosità minima dello schermo |
| `Alt + Brightness Up/Down` | Modifiche precise della luminosità dell'1% |
| `Alt + Volume Up/Down` | Modifiche precise del volume dell'1% |
| `Keyboard Brightness Up/Down` | Retroilluminazione tastiera più luminosa/più tenue |
| `Keyboard Backlight` | Scorri i livelli di retroilluminazione della tastiera |
| `Ctrl + Brightness Up/Down` | Retroilluminazione tastiera più luminosa/più tenue, sulle tastiere senza tasti dedicati |
| `Mic Mute` | Silenzia il microfono |
| `Shift + Mute` | Cambia uscita audio |
| `Touchpad Toggle` | Attiva o disattiva il touchpad |
| `Display` key | Scorri il layout dello spazio di lavoro |
| `Alt + Play` | Brano successivo |
| `Alt + Shift + Play` | Brano precedente |

## Avvio delle app

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminale    |
| `Super + Alt + Return` | Terminale Tmux |
| `Super + Ctrl + Return` | Herdr (gestore di agenti) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (privata/in incognito)    |
| `Super + Shift + F`           | Gestore di file    |
| `Super + Shift + Alt + F`           | Gestore di file nella cwd del terminale    |
| `Super + Shift + M`           | Musica (Spotify)    |
| `Super + Shift + Alt + M`           | Musica (cliamp)    |
| `Super + Shift + /`           | Gestore di password (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Calcolatrice (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, una volta installato)    |
| `Super + Shift + T`           | Attività (btop)    |
| `Super + Shift + N`           | Editor (Plain, o quello predefinito che hai scelto)  |
| `Super + Shift + C`           | Calendario ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Email ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nuova email ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Messaggistica (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messaggistica (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messaggistica (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Scrittura (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nuovo post) |
| `Super + Shift + Y`           | YouTube |

Modifica/aggiungi combinazioni in `~/.config/hypr/bindings.lua`.

## Appunti universali

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + A`           | Seleziona tutto nelle app che supportano `Ctrl + A`    |
| `Super + C`           | Copia    |
| `Super + X`           | Taglia (non nel terminale)    |
| `Super + V`           | Incolla    |
| `Super + Ctrl + V`           | Gestore degli appunti    |

Di solito su Linux, ti serve `Ctrl + Shift + C/V` per copiare e incollare nel terminale e `Ctrl + C/V` per farlo ovunque altro. Queste scorciatoie unificate per gli appunti di Omarchy funzionano ovunque.

## Cattura

| Hotkey              | Function                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (stessa cattura, per tastiere senza tasto Print Screen) |
| `Super + Ctrl + C` | Menu di cattura |
| `Alt + Print Screen`            | Registrazione schermo                     |
| `Super + Shift + Ctrl + Alt + C` | Registrazione schermo senza audio, saltando il menu (premi di nuovo per interromperla) |
| `Super + Print Screen` | Selettore colore |
| `Super + Ctrl + Print Screen` | Estrazione testo negli appunti |
| `Super + Alt + [` | Riduci la sovrapposizione webcam durante la registrazione |
| `Super + Alt + ]` | Ingrandisci la sovrapposizione webcam durante la registrazione |
| `Alt + Shift + L` | Copia l'URL corrente da webapp o browser |
| `Alt + Shift + D` | Scarica il video sulla pagina corrente in `~/Videos` |
| `Alt + Space` | Avvia/interrompi dettatura (richiede _Setup > Defaults > Dictation_) |
| `Right Alt` | Tieni premuto per dettare (richiede _Setup > Defaults > Dictation_) |

Con le registrazioni schermo, la scorciatoia chiede prima quale audio vuoi, poi avvia la registrazione. Premila di nuovo per interromperla. Vedi [screenshot e registrazione](12-screenshots-recording.md) per i dettagli.

Tutte le opzioni di cattura sono accessibili anche in _Trigger > Capture_ nel menu Omarchy (`Super + Space`).

## Notifiche

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + ,` | Agisci sull'ultima notifica: aprila o premi il suo unico pulsante, scegli tra le sue opzioni, o ignorala quando non ne ha  |
| `Super + Shift + ,` | Ignora tutte le notifiche |
| `Super + Ctrl + ,` | Controlla le notifiche con la tastiera  |
| `Super + Alt + ,` | Ignora l'ultima notifica  |
| `Super + Shift + Alt + ,` | Apri la cronologia delle notifiche  |
| `Super + Ctrl + Alt + ,` | Attiva/disattiva il silenziamento delle notifiche  |

## Stile

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Scegli un nuovo tema (anche `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Scegli lo sfondo del tema (anche `Super + Ctrl + Space`) |
| `Super + Backspace` | Attiva/disattiva la trasparenza su una finestra |
| `Super + Ctrl + Backspace` | Attiva/disattiva l'aspetto quadrato a finestra singola |

Le immagini di sfondo extra si trovano in `~/.config/omarchy/backgrounds/<theme name>`. Disponibile anche tramite _Install > Style > Background_ nel menu Omarchy.

Tutte le opzioni di stile sono accessibili anche in _Appearance_ nel menu Omarchy (`Super + Space`).

## Attivazioni

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Attiva/disattiva il blocco in inattività |
| `Super + Ctrl + Delete` | Attiva/disattiva lo schermo del laptop |
| `Super + Ctrl + Alt + Delete` | Attiva/disattiva la duplicazione dello schermo del laptop |
| `Super + Shift + Space` | Attiva/disattiva la barra superiore  |
| `Shift + Mute` | Passa alla prossima uscita audio |
| `Shift + Play` | Passa alla prossima sorgente multimediale |
| `Super + Shift + Backspace` | Attiva/disattiva gli spazi tra le finestre |
| `Super + Ctrl + Alt + F` | Attiva/disattiva il desktop a schermo intero (barra superiore + spazi tra le finestre) |

## Promemoria

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Imposta un promemoria  |
| `Super + Ctrl + Alt + R` | Vedi tutti i promemoria  |
| `Super + Ctrl + Shift + R` | Cancella tutti i promemoria  |

## Avvisi

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Mostra l'ora come notifica  |
| `Super + Ctrl + Alt + B` | Mostra la batteria come notifica  |
| `Super + Ctrl + Alt + W` | Attiva/disattiva il meteo come notifica  |

## Tmux

Il tasto prefisso è `Ctrl + Space` (`Ctrl + B` funziona anche). Puoi modificare queste combinazioni in `~/.config/tmux/tmux.conf`.

### Riquadri

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dividi il riquadro a fianco (verticale) |
| `Prefix + h` | Dividi il riquadro sotto (orizzontale) |
| `Prefix + x` | Termina riquadro |
| `Prefix + z` | Attiva/disattiva zoom riquadro (schermo intero) |
| `Alt + Enter` | Dividi il riquadro sotto (senza prefisso) |
| `Alt + Shift + Enter` | Dividi il riquadro a fianco (senza prefisso) |
| `Alt + Escape` | Termina riquadro (senza prefisso) |
| `Ctrl + Alt + Arrows` | Spostati tra i riquadri |
| `Ctrl + Alt + Shift + Arrows` | Ridimensiona i riquadri |

### Finestre

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nuova finestra |
| `Prefix + k` | Termina finestra |
| `Prefix + r` | Rinomina finestra |
| `Alt + 1-9` | Vai alla finestra specifica |
| `Alt + Arrow Left/Right` | Spostati tra le finestre |
| `Alt + Shift + Arrow Left/Right` | Sposta la finestra a sinistra/destra |

### Sessioni

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nuova sessione |
| `Prefix + K` | Termina sessione |
| `Prefix + R` | Rinomina sessione |
| `Prefix + N` | Sessione successiva |
| `Prefix + P` | Sessione precedente |
| `Alt + Arrow Up/Down` | Spostati tra le sessioni |
| `Prefix + s` | Elenca sessioni |
| `Prefix + d` | Scollegati dalla sessione |

### Modalità copia (stile vi)

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entra in modalità copia |
| `v` | Inizia selezione (in modalità copia) |
| `y` | Copia selezione (in modalità copia) |

### Generale

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + q` | Ricarica configurazione |
| `Prefix + ?` | Mostra combinazioni Tmux |
| `Prefix + :` | Prompt dei comandi |

### Funzioni layout Tmux

Queste funzioni devono essere eseguite dentro una sessione Tmux.

| Command | Function |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Crea layout di sviluppo con editor, AI e terminale |
| `tdlm <ai> [<second_ai>]` | Crea layout di sviluppo per sottodirectory |
| `tsl <count> <command>` | Crea layout swarm multi-riquadro |

## Terminale Ghostty

Il terminale Ghostty si installa usando _Install > Terminal_ tramite il menu Omarchy.

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nuova divisione sotto |
| `Ctrl + Shift + O` | Nuova divisione a fianco |
| `Ctrl + Alt + Arrows` | Spostati tra le divisioni |
| `Super + Ctrl + Shift + Arrows` | Ridimensiona divisione di 10 righe |
| `Super + Ctrl + Shift + Alt + Arrows` | Ridimensiona divisione di 100 righe |
| `Ctrl + Shift + T` | Nuova scheda  |
| `Ctrl + Shift + Arrows` | Spostati tra le schede |
| `Alt + Numbers` | Vai alla scheda specifica |
| `Shift + Pg Up/Down` | Scorri la cronologia |
| `Ctrl + Left mouse` | Apri link nel browser |

## Gestore di file

| Hotkey              | Function                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Vai al percorso                     |
| `Space`               | Anteprima file (le frecce navigano) |
| `Alt + Up`       | Vai su alla cartella superiore        |

## Neovim (w/ lazyvim)

### Navigazione

| Hotkey                   | Function                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostra opzioni comando            |
| `Space Space`              | Apri file tramite ricerca fuzzy      |
| `Space E`                  | Attiva/disattiva barra laterale                  |
| `Space G G`                | Mostra controlli git               |
| `Space S G`                | Cerca contenuto file             |
| `Ctrl + W W`               | Salta tra barra laterale ed editor |
| `Ctrl + Left/right arrow`  | Modifica dimensione barra laterale          |
| `Shift + H`                      | Vai alla scheda file a sinistra             |
| `Shift + L`                      | Vai alla scheda file a destra            |
| `Space B D`                | Chiudi scheda file                  |

### Nella barra laterale

| Hotkey                   | Function                        |
| ------------------------ | ------------------------------- |
| `A`                        | Aggiungi nuovo file nella directory superiore      |
| `Shift + A`                | Aggiungi nuova sottodirectory nella directory superiore    |
| `D`                        | Elimina file/dir evidenziato     |
| `M`                        | Sposta file/dir evidenziato       |
| `R`                        | Rinomina file/dir evidenziato     |
| `?`                        | Mostra aiuto per tutti i comandi      |

[Vedi tutte le scorciatoie Neovim configurate da LazyVim](https://www.lazyvim.org/keymaps).

## Emoji rapide

Puoi usare `Super + Ctrl + E` per mostrare un selettore emoji completo che metterà la selezione negli appunti oppure puoi usare queste opzioni di accesso rapido.

| Hotkey       | EM | Clue       |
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
| `Shift + CapsLock M E` | 🙄 | alzare gli occhi    |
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
| `Shift + CapsLock M B` |🤯 | esplosione |

## Completamenti rapidi

| Hotkey       | Completion       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (trattino lungo)   |
| `Shift + CapsLock Space N` | Il tuo nome (come inserito durante la configurazione)  |
| `Shift + CapsLock Space E` | La tua email (come inserita durante la configurazione)  |

Puoi aggiungerne altri di tuoi modificando `~/.XCompose`, poi eseguendo `omarchy restart xcompose` nel terminale per far rilevare le modifiche.
