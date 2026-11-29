# Scorciatoie da tastiera

Puoi vedere tutte le principali associazioni di tasti con `Super + K` (associazioni Tmux con `Super + Alt + K` e associazioni Herdr con `Super + Ctrl + K`).

## Come sono organizzate le scorciatoie

Ogni scorciatoia si trova su un piano, definito dai suoi modificatori, e ogni piano ha un solo compito. È questo che impedisce alle scorciatoie di confondersi tra loro, e significa che di solito puoi indovinare dove si trova qualcosa.

| Piano | Cosa ci vive | Esempi |
| --- | --- | --- |
| `Super + key` | Il sistema: finestre, spazi di lavoro, layout e menu principali | `Super + Space` menu Omarchy, `Super + W` chiudi finestra, `Super + F` schermo intero |
| `Super + Shift + key` | App | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Pannelli e menu di sistema | `Super + Ctrl + A` audio, `Super + Ctrl + N` rete, `Super + Ctrl + C` menu cattura |
| `Super + Ctrl + Alt + key` | Azioni rapide e avvisi | `Super + Ctrl + Alt + T` mostra ora, `Super + Ctrl + Alt + B` batteria, `Super + Ctrl + Alt + C` screenshot |

Aggiungere `Alt` a una scorciatoia ti dà una variante della stessa cosa, mai qualcosa di non correlato:

- `Super + Shift + B` apre il browser; `Super + Shift + Alt + B` apre una finestra privata
- `Super + Shift + E` apre l'email; `Super + Shift + Alt + E` ne inizia una nuova
- `Super + F` passa a schermo intero; `Super + Alt + F` passa a larghezza intera
- `Super + Ctrl + C` apre il menu cattura; `Super + Ctrl + Alt + C` salta il menu e fa uno screenshot

Quando aggiungi una scorciatoia:

1. Scegli il piano in base a cosa fa, poi scegli il tasto.
2. Non spostare una scorciatoia esistente per fare spazio. Trova un tasto libero sul piano giusto.
3. Usa `Alt` solo per una variante della scorciatoia senza di esso.

Alcune scorciatoie infrangono queste regole perché sono comode. `Shift` con una freccia o `Tab` sposta o inverte invece di aprire un'app, e `Print`, i tasti multimediali, `Alt + Tab` e `Ctrl + Alt + Del` funzionano come ovunque. Sono eccezioni, non modelli da copiare.

Se un'impostazione predefinita non ti va bene (diciamo che vuoi `Super + Shift + S` per gli screenshot come su Windows), riassegnala in `~/.config/hypr/bindings.lua`.

## Navigazione

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Space`           | Menu Omarchy (app e tutto il resto)    |
| `Super + Alt + Space` | Griglia app |
| `Super + Escape` | Menu di sistema (sospensione, riavvio, ecc.)  |
| `Super + Ctrl + L` | Blocca computer |
| `Super + W` or `Super + Q` | Chiudi finestra             |
| `Ctrl + Alt + Del` | Chiudi tutte le finestre |
| `Super + K` | Mostra tutte le scorciatoie |
| `Super + Alt + K` | Mostra scorciatoie tmux |
| `Super + Ctrl + K` | Mostra scorciatoie herdr |
| `Super + M` | Minimizza finestra nel dock |
| `Super + T`               | Alterna finestra tra tiling/floating             |
| `Super + J` | Alterna posizione finestra (orizzontale/verticale) |
| `Super + O`               | Alterna finestra in sticky'n'floating |
| `Super + L`               | Scorri tra i layout dwindle, floating e scrolling |
| `Super + Alt + L`         | Scorri tra i layout al contrario |
| `Super + P`               | Alterna stile finestra pseudo (naturale v allungato) |
| `Super + F`                 | Passa a schermo intero              |
| `Super + Alt + F`                 | Passa a larghezza intera              |
| `Super + Ctrl + F`                 | Passa a schermo intero dentro la finestra              |
| `Super + 1…9/0`         | Vai allo spazio di lavoro specifico (0 è 10) sul monitor attivo |
| `Super + Tab` | Vai allo spazio di lavoro successivo sul monitor attivo |
| `Super + Shift + Tab` | Vai allo spazio di lavoro precedente sul monitor attivo |
| `Super + Ctrl + Tab` | Vai allo spazio di lavoro precedente sul monitor attivo |
| `Super + Shift + 1…9/0` | Sposta finestra nello spazio di lavoro sul monitor attivo |
| `Super + Shift + Alt + 1…9/0` | Sposta finestra nello spazio di lavoro sul monitor attivo senza seguirla |
| `Super + S` | Alterna scratchpad a schermo intero |
| `Super + Alt + S` | Sposta finestra nello scratchpad a schermo intero |
| `Super + the key above Tab` (grave on US layouts) | Alterna console Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Sposta finestra nella console Quake |
| `Super + Shift + Ctrl + Arrows` | Sposta finestra sul monitor in quella direzione |
| `Super + Shift + Alt + Arrows` | Sposta spazio di lavoro sul monitor in quella direzione |
| `Super + Arrow`  | Sposta il focus sulla finestra nella direzione della freccia, passando al monitor su quel lato al bordo dello schermo |
| `Super + Shift + Arrow`  | Scambia finestra con un'altra nella direzione della freccia, inclusa una sul monitor su quel lato |
| `Super + Minus` | Espandi finestra a sinistra |
| `Super + Equal` | Riduci finestra a sinistra |
| `Super + Shift + Minus` | Riduci finestra in alto |
| `Super + Shift + Equal` | Espandi finestra in basso |
| `Super + Alt + Minus/Equal` | Stesso ridimensionamento in passi più piccoli |
| `Super + Ctrl + Minus/Equal` | Stesso ridimensionamento in passi più grandi |
| `Super + Alt + Home` | Salva larghezza finestra |
| `Super + Home` | Ripristina larghezza finestra salvata |
| `Super + Left Mouse` | Trascina finestra in giro |
| `Super + Right Mouse` | Ridimensiona finestra |
| `Super + Scroll Wheel` | Scorri tra gli spazi di lavoro sul monitor attivo |
| `Super + G`               | Alterna raggruppamento finestre      |
| `Super + Alt + G`               | Sposta finestra fuori dal raggruppamento      |
| `Super + Alt + Tab`               | Scorri tra le finestre nel raggruppamento      |
| `Super + Alt + Shift + Tab`               | Scorri all'indietro tra le finestre nel raggruppamento      |
| `Super + Alt + Scroll Wheel` | Scorri tra le finestre nel raggruppamento |
| `Super + Alt + 1/2/3/4/5`               | Vai alla finestra specifica nel raggruppamento      |
| `Super + Alt + Arrow`  | Sposta finestra nel raggruppamento nella direzione della freccia, inclusa una sul monitor su quel lato |
| `Super + Ctrl + Left/Right`  | Spostati tra le finestre dentro un gruppo tiling |
| `Super + Ctrl + Z` | Ingrandisci sullo schermo (ripeti per ingrandire di più) |
| `Super + Ctrl + Alt + Z` | Riduci completamente dallo schermo |
| `Super + /` | Avanza tra le opzioni di ridimensionamento del monitor |
| `Super + Alt + /` | Torna indietro tra le opzioni di ridimensionamento del monitor |
| `Alt + Tab` | Scorri in avanti tra le finestre sullo spazio di lavoro attivo |
| `Alt + Shift + Tab` | Scorri all'indietro tra le finestre sullo spazio di lavoro attivo |
| `Ctrl + Alt + Tab`| Scorri il focus in avanti tra i monitor |
| `Ctrl + Alt + Shift + Tab`| Scorri il focus all'indietro tra i monitor |
| `Super + I` | Cambia lingua di input (con più di un layout o metodo di input) |
| `Super + Shift + I` | Torna alla lingua di input precedente |

Su un touchpad, gli scorrimenti con tre e quattro dita cambiano spazio di lavoro, spostano finestre e aprono il menu e la console Quake; vedi [tastiera, mouse e trackpad](34-keyboard-mouse-trackpad.md) per i gesti.

Il ridimensionamento usa i due tasti a destra dello 0, qualunque cosa la tua tastiera vi stampi sopra: `-` e `=` sulle tastiere US, `+` e `´` su quelle danesi e svedesi, `+` e `\` su quella norvegese, `ß` e `´` su quella tedesca, `'` e `¡` su quella spagnola e `-` e `^` su quella giapponese (JIS). `Super + K` li elenca come li stampa la tua tastiera. Su JIS, `Super + ^` è `Super + Equal`, mentre `Super + Shift + -` (che digita `=`) è `Super + Shift + Minus`. Il ridimensionamento del monitor e il gestore password usano `/`; sui layout che digitano `/` solo con Shift, come la maggior parte di quelli europei, usano invece il tasto a sinistra di Shift destro (`-` su danese e tedesco).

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
| `Super + Ctrl + 1-9`           | Alterna pannello barra per posizione    |
| `Super + Ctrl + S` | Menu condivisione (tramite LocalSend) |
| `Super + Ctrl + C` | Controlli cattura (screenshot/registrazione/selettore) |
| `Super + Ctrl + O` | Menu attiva/disattiva |
| `Super + Ctrl + H` | Menu hardware |
| `Super + Ctrl + E` | Selettore emoji |
| `Super + Ctrl + .` | Transcodifica media |
| `Super + Shift + Ctrl + A` | Avvia il tuo agente predefinito |
| `Power` key | Menu di sistema |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Regolazioni

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Luminosità schermo massima |
| `Shift + Brightness Down` | Luminosità schermo minima |
| `Alt + Brightness Up/Down` | Variazioni di luminosità precise dell'1% |
| `Alt + Volume Up/Down` | Variazioni di volume precise dell'1% |
| `Keyboard Brightness Up/Down` | Retroilluminazione tastiera più luminosa/più tenue |
| `Keyboard Backlight` | Scorri i livelli di retroilluminazione della tastiera |
| `Ctrl + Brightness Up/Down` | Retroilluminazione tastiera più luminosa/più tenue, su tastiere senza tasti dedicati |
| `Mic Mute` | Silenzia il microfono |
| `Shift + Mute` | Cambia uscita audio |
| `Touchpad Toggle` | Accendi o spegni il touchpad |
| `Display` key | Scorri il layout dello spazio di lavoro |
| `Alt + Play` | Traccia successiva |
| `Alt + Shift + Play` | Traccia precedente |

## Avvio app

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminale    |
| `Super + Alt + Return` | Terminale Tmux |
| `Super + Ctrl + Return` | Herdr (gestore agenti) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (privato/in incognito)    |
| `Super + Shift + F`           | File manager    |
| `Super + Shift + Alt + F`           | File manager nella cwd del terminale    |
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
| `Super + Shift + A`           | IA (ChatGPT)  |
| `Super + Shift + Alt + A`           | IA (Grok)  |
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

Cambia/aggiungi associazioni in `~/.config/hypr/bindings.lua`.

## Appunti universali

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + A`           | Seleziona tutto nelle app che supportano `Ctrl + A`    |
| `Super + C`           | Copia    |
| `Super + X`           | Taglia (non nel terminale)    |
| `Super + V`           | Incolla    |
| `Super + Ctrl + V`           | Gestore appunti    |

Di solito su Linux serve `Ctrl + Shift + C/V` per copy'n'paste nel terminale e `Ctrl + C/V` per farlo ovunque. Queste scorciatoie unificate per gli appunti di Omarchy funzionano ovunque.

## Cattura

| Scorciatoia              | Funzione                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (lo stesso scatto, per tastiere senza tasto Print Screen) |
| `Super + Ctrl + C` | Menu cattura |
| `Alt + Print Screen`            | Registrazione schermo                     |
| `Super + Shift + Ctrl + Alt + C` | Registrazione schermo senza audio, saltando il menu (premi di nuovo per fermarla) |
| `Super + Print Screen` | Selettore colore |
| `Super + Ctrl + Print Screen` | Estrazione testo negli appunti |
| `Super + Alt + [` | Rendi più piccolo l'overlay webcam durante la registrazione |
| `Super + Alt + ]` | Rendi più grande l'overlay webcam durante la registrazione |
| `Alt + Shift + L` | Copia l'URL corrente da webapp o browser |
| `Alt + Shift + D` | Scarica il video sulla pagina corrente in `~/Videos` |
| `Alt + Space` | Avvia/interrompi dettatura (richiede _Setup > Defaults > Dictation_) |
| `Right Alt` | Tieni premuto per dettare (richiede _Setup > Defaults > Dictation_) |

Con le registrazioni schermo, la scorciatoia chiede prima quale audio vuoi, poi inizia a registrare. Premila di nuovo per fermare. Vedi [screenshot e registrazione](12-screenshots-recording.md) per i dettagli.

Tutte le opzioni di cattura sono accessibili anche sotto _Trigger > Capture_ nel menu Omarchy (`Super + Space`).

## Notifiche

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + ,` | Agisci sull'ultima notifica: aprila o premi il suo unico pulsante, scegli tra le sue opzioni, o scartala quando non ne ha  |
| `Super + Shift + ,` | Scarta tutte le notifiche |
| `Super + Ctrl + ,` | Controlla le notifiche con la tastiera  |
| `Super + Alt + ,` | Scarta l'ultima notifica  |
| `Super + Shift + Alt + ,` | Apri cronologia notifiche  |
| `Super + Ctrl + Alt + ,` | Alterna silenziamento notifiche  |

## Stile

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Scegli un nuovo tema (anche `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Scegli sfondo del tema (anche `Super + Ctrl + Space`) |
| `Super + Backspace` | Alterna trasparenza su una finestra |
| `Super + Ctrl + Backspace` | Alterna proporzioni quadrate a finestra singola |

Le immagini di sfondo extra vivono in `~/.config/omarchy/backgrounds/<theme name>`. Disponibile anche tramite _Install > Style > Background_ nel menu Omarchy.

Tutte le opzioni di stile sono accessibili anche sotto _Appearance_ nel menu Omarchy (`Super + Space`).

## Attiva/disattiva

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Alterna blocco in caso di inattività |
| `Super + Ctrl + Delete` | Alterna display laptop acceso/spento |
| `Super + Ctrl + Alt + Delete` | Alterna mirroring display laptop |
| `Super + Shift + Space` | Alterna la barra superiore  |
| `Shift + Mute` | Passa alla prossima uscita audio |
| `Shift + Play` | Passa alla prossima sorgente multimediale |
| `Super + Shift + Backspace` | Alterna spazi tra finestre |
| `Super + Ctrl + Alt + F` | Alterna desktop a schermo intero (barra superiore + spazi tra finestre) |

## Promemoria

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Imposta un promemoria  |
| `Super + Ctrl + Alt + R` | Vedi tutti i promemoria  |
| `Super + Ctrl + Shift + R` | Cancella tutti i promemoria  |

## Avvisi

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Mostra ora come notifica  |
| `Super + Ctrl + Alt + B` | Mostra batteria come notifica  |
| `Super + Ctrl + Alt + W` | Alterna meteo come notifica  |

## Tmux

Il tasto prefisso è `Ctrl + Space` (anche `Ctrl + B` funziona). Puoi cambiare queste associazioni in `~/.config/tmux/tmux.conf`.

### Riquadri

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dividi riquadro a fianco (verticale) |
| `Prefix + h` | Dividi riquadro sotto (orizzontale) |
| `Prefix + x` | Chiudi riquadro |
| `Prefix + z` | Alterna zoom riquadro (schermo intero) |
| `Alt + Enter` | Dividi riquadro sotto (senza prefisso) |
| `Alt + Shift + Enter` | Dividi riquadro a fianco (senza prefisso) |
| `Alt + Escape` | Chiudi riquadro (senza prefisso) |
| `Ctrl + Alt + Arrows` | Spostati tra i riquadri |
| `Ctrl + Alt + Shift + Arrows` | Ridimensiona riquadri |

### Finestre

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nuova finestra |
| `Prefix + k` | Chiudi finestra |
| `Prefix + r` | Rinomina finestra |
| `Alt + 1-9` | Vai alla finestra specifica |
| `Alt + Arrow Left/Right` | Spostati tra le finestre |
| `Alt + Shift + Arrow Left/Right` | Sposta finestra a sinistra/destra |

### Sessioni

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nuova sessione |
| `Prefix + K` | Chiudi sessione |
| `Prefix + R` | Rinomina sessione |
| `Prefix + N` | Sessione successiva |
| `Prefix + P` | Sessione precedente |
| `Alt + Arrow Up/Down` | Spostati tra le sessioni |
| `Prefix + s` | Elenca sessioni |
| `Prefix + d` | Staccati dalla sessione |

### Modalità copia (stile vi)

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entra in modalità copia |
| `v` | Inizia selezione (in modalità copia) |
| `y` | Copia selezione (in modalità copia) |

### Generale

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Prefix + q` | Ricarica config |
| `Prefix + ?` | Mostra associazioni tasti Tmux |
| `Prefix + :` | Prompt comandi |

### Funzioni di layout Tmux

Queste funzioni devono essere eseguite dentro una sessione Tmux.

| Comando | Funzione |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Crea layout di sviluppo con editor, IA e terminale |
| `tdlm <ai> [<second_ai>]` | Crea layout di sviluppo per sottodirectory |
| `tsl <count> <command>` | Crea layout swarm multi-riquadro |

## Terminale Ghostty

Il terminale Ghostty si installa usando _Install > Terminal_ tramite il menu Omarchy.

| Scorciatoia                  | Funzione              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nuova divisione sotto |
| `Ctrl + Shift + O` | Nuova divisione a fianco |
| `Ctrl + Alt + Arrows` | Spostati tra le divisioni |
| `Super + Ctrl + Shift + Arrows` | Ridimensiona divisione di 10 righe |
| `Super + Ctrl + Shift + Alt + Arrows` | Ridimensiona divisione di 100 righe |
| `Ctrl + Shift + T` | Nuova tab  |
| `Ctrl + Shift + Arrows` | Spostati tra le tab |
| `Alt + Numbers` | Vai alla tab specifica |
| `Shift + Pg Up/Down` | Scorri la cronologia |
| `Ctrl + Left mouse` | Apri link nel browser |

## File Manager

| Scorciatoia              | Funzione                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Vai al percorso                     |
| `Space`               | Anteprima file (le frecce navigano) |
| `Alt + Up`       | Vai alla cartella superiore        |

## Neovim (con lazyvim)

### Navigazione

| Scorciatoia                   | Funzione                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Mostra opzioni comandi            |
| `Space Space`              | Apri file tramite ricerca fuzzy      |
| `Space E`                  | Alterna barra laterale                  |
| `Space G G`                | Mostra controlli git               |
| `Space S G`                | Cerca contenuto file             |
| `Ctrl + W W`               | Salta tra barra laterale ed editor |
| `Ctrl + Left/right arrow`  | Cambia dimensione barra laterale          |
| `Shift + H`                      | Vai alla tab file a sinistra             |
| `Shift + L`                      | Vai alla tab file a destra            |
| `Space B D`                | Chiudi tab file                  |

### Mentre sei nella barra laterale

| Scorciatoia                   | Funzione                        |
| ------------------------ | ------------------------------- |
| `A`                        | Aggiungi nuovo file nella directory superiore      |
| `Shift + A`                | Aggiungi nuova sottodirectory nella directory superiore    |
| `D`                        | Elimina file/dir evidenziato     |
| `M`                        | Sposta file/dir evidenziato       |
| `R`                        | Rinomina file/dir evidenziato     |
| `?`                        | Mostra aiuto per tutti i comandi      |

[Vedi tutte le scorciatoie di Neovim configurate da LazyVim](https://www.lazyvim.org/keymaps).

## Emoji rapide

Puoi usare `Super + Ctrl + E` per mostrare un selettore emoji completo che metterà la selezione negli appunti oppure puoi usare queste opzioni di accesso rapido.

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
| `Shift + CapsLock M W` | 🤞 | augurio       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | bacio       |
| `Shift + CapsLock M E` | 🙄 | occhi al cielo    |
| `Shift + CapsLock M I` | 😉 | occhiolino       |
| `Shift + CapsLock M P` | 🙏 | preghiera |
| `Shift + CapsLock M D` | 🤤 | sbavatura      |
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
