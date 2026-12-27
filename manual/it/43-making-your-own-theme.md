# Creare il tuo tema

Un tema è una cartella in `~/.config/omarchy/themes`. Il suo cuore è un unico file di colori, `colors.toml`, che Omarchy trasforma in configurazioni abbinate per ogni app a cui applica il tema. Finché il tuo tema si trova in quella cartella, è incluso nel menu di selezione dei temi.

Ci sono tre modi per crearne uno:

- **Con un agente.** Scegli _Vibe Studios > Theme_ nel pannello degli agenti, apri Theme Studio dal launcher delle app, oppure esegui `omarchy studio theme`, e descrivi un aspetto, un'atmosfera o un luogo. Theme Studio disegna il tema come un desktop mentre il tuo agente ci lavora. Fai clic sul desktop per vedere il menu e i pannelli, e di nuovo per vedere solo lo sfondo, modifica tu stesso qualsiasi colore o sfondo, e premi _Apply theme_ quando ti piace. Seleziona _A full theme_ per ottenerne uno con tutto ciò che un tema può contenere: chiaro e scuro, angoli delle finestre, spazi e bordi, animazioni, terminali trasparenti, menu, cursori e loghi. _In this theme_ mostra cosa contiene un tema e aggiunge ciò che gli manca, così uno semplice può crescere in seguito.
- **A mano.** Copia uno dei temi esistenti come base (guarda in `/usr/share/omarchy/themes`), poi personalizzalo a tuo piacimento.
- **Con Aether.** L'applicazione Aether inclusa ti permette di creare un nuovo tema usando una bella GUI per giocare con i colori e cercare sfondi. Avviala dalla griglia delle app con `Super + Alt + Space`.

### A cosa applica il tema colors.toml

Il file principale che devi modificare è `colors.toml`. Definisce la palette di colori usata per generare le configurazioni per:

- L'intera shell di Omarchy (barra superiore, menu, notifiche, OSD e schermata di blocco) e Hyprland
- Il terminale (Foot/Alacritty/Ghostty/Kitty) e btop
- Chrome e altri browser Chromium
- Neovim, Helix, VSCode e Obsidian
- Le app Qt, le icone delle app, il metodo di input e il selettore per la condivisione dello schermo
- La retroilluminazione della tastiera
- Diversi strumenti AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modalità chiara

Se stai creando un tema in modalità chiara, imposta `mode = "light"` all'inizio del tuo `colors.toml`. Poi verrà abbinato automaticamente alla modalità chiara per tutte le app. (Funziona anche inserire un file vuoto chiamato `light.mode` nella radice del tuo tema.)

### Schermate di avvio e di login

La schermata che chiede la password del disco all'avvio, e la schermata di login, disegnano il logo di Omarchy nel colore `accent` del tuo tema sul suo `background`, con il campo password nel suo `foreground` e `red` per una password sbagliata. Non c'è nulla di extra da includere per loro, e `unlock.png` o `preview-unlock.png` di un tema non vengono usati. Sui Mac Apple Silicon, la schermata della password del disco mantiene l'aspetto predefinito di Omarchy qualunque sia il tema.

### Suono di avvio

Un tema può accoglierti con un suono quando effettui il login. Aggiungi un `startup.mp3`, `startup.ogg` o `startup.wav` di circa due secondi alla radice del tuo tema; tutto ciò che supera i due secondi e mezzo viene tagliato. I suoni di avvio sono disattivati finché non li attivi in _Appearance > Sounds > Startup_, che riproduce anche il suono del tema corrente così puoi ascoltarlo. Per ascoltarlo di nuovo, esegui `omarchy theme startup sound play`.

### Applicare il tema ad app che Omarchy non copre

Se usi un'app che non è nell'elenco sopra, puoi insegnare tu stesso a Omarchy ad applicarle il tema con un template. Inserisci un file in `~/.config/omarchy/themed/` con il nome della configurazione che genera più l'estensione `.tpl`, e scrivi la configurazione usando `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` fino a `{{ color15 }}` e il resto della palette come segnaposto. Ogni volta che cambi tema, il file viene rigenerato con i colori di quel tema.

In quella cartella c'è un `alacritty.toml.tpl.sample` completamente commentato da cui copiare. Elenca ogni variabile che puoi usare, oltre ai modificatori `_strip` e `_rgb` per le app che vogliono i colori senza il `#` o come RGB decimale. I tuoi template hanno la priorità su quelli di Omarchy, quindi puoi usarli anche per sostituire il modo in cui viene applicato il tema a un'app integrata.

### Distribuire il tuo tema

Per condividere il tuo tema, mettilo su un server git pubblico, come GitHub. Poi le persone possono installarlo usando _Appearance > Theme > Install_ nel menu di Omarchy (`Super + Space`) con quell'URL.

Dai al repo il nome `omarchy-[themename]-theme`, e il tema apparirà correttamente come solo `[themename]` nel menu di selezione dei temi dopo l'installazione. Quel `[themename]` diventa il nome della directory del tema, quindi ci sono regole per esso:

- Deve iniziare con una lettera, una cifra o un trattino basso.
- Il resto può contenere lettere, cifre, `.`, `_`, `+` e `-`.
- Le maiuscole vengono convertite in minuscole per te.
- Qualsiasi altra cosa, come uno spazio, una virgoletta o un carattere non inglese, viene rifiutata al momento dell'installazione.

Quindi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` si installano tutti senza problemi.

Puoi far aggiungere il tuo tema alla [pagina dei temi extra](https://omarchy.org/themes/) inviando una pull request al [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cosa può contenere un tema installato

Installare il tema di qualcun altro dovrebbe cambiare l'aspetto del tuo desktop, mai ciò che esegue. Quindi Omarchy tratta i due tipi di tema in modo diverso:

- **Un tema che scrivi tu stesso** in `~/.config/omarchy/themes` può contenere tutto ciò che vuoi. È la tua macchina e il tuo file, e Omarchy applica tutto.
- **Un tema installato dal repo di qualcun altro** con `omarchy theme install` conserva tutto ciò che è colore, e perde quella manciata di file che eseguirebbe codice sulla tua macchina.

Cosa viene scartato da un tema installato, e perché:

| File | Perché viene scartato |
| --- | --- |
| Qualsiasi file `.lua` | `hyprland.lua` di un tema è Lua che il tuo compositor esegue al login |
| Le configurazioni del terminale (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configurazione del terminale indica il programma che il tuo terminale avvia |
| `vscode.json` | Indica un'estensione VSCode da installare |

A meno che il tema non abbia un `theme.toml`, tutto il resto funziona ancora esattamente come l'ha scritto l'autore del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, gli sfondi e le anteprime vengono tutti conservati. Solo ciò che è stato scartato viene rigenerato da `colors.toml` sulla tua macchina. Quindi, se stai distribuendo un tema, non costruirlo attorno a quei file. Metti invece lo stesso aspetto in un `theme.toml`, e funzionerà per tutti coloro che lo installano.

Omarchy distingue i due tipi in base al fatto che il tema abbia o meno un proprio repo git al suo interno, che è ciò che `omarchy theme install` lascia dietro di sé quando clona.

## Un unico file per l'intero tema

Un `theme.toml` può contenere tutto: i colori, quanto sono trasparenti i terminali, il layout delle finestre, spazi, angoli, ombre e animazioni, la barra, il menu e i pannelli, i cursori del mouse e il logo in About. Poi solo le immagini gli stanno accanto, e i file più vecchi vengono ignorati. Può contenere anche una versione chiara e una scura del tema:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Passa dall'una all'altra con `omarchy theme mode light` e `omarchy theme mode dark`. [Ogni impostazione è elencata qui](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
