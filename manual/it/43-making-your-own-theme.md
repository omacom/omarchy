# Creare il tuo tema

Un tema è una cartella in `~/.config/omarchy/themes`. Il suo cuore è un file di colori, `colors.toml`, che Omarchy trasforma in configurazioni abbinate per ogni app a cui applica il tema. Finché il tuo tema si trova in quella cartella, viene incluso nel menu di selezione del tema.

Ci sono due modi per crearne uno:

- **A mano.** Copia uno dei temi esistenti come base (guarda in `/usr/share/omarchy/themes`), poi modificalo a tuo piacimento.
- **Con Aether.** L'applicazione Aether inclusa ti permette di creare un nuovo tema usando un'elegante GUI per giocare con i colori e cercare sfondi. Avviala dalla griglia delle app con `Super + Alt + Space`.

### A cosa applica il tema colors.toml

Il file principale che devi modificare è `colors.toml`. Definisce il set di colori usato per generare le configurazioni per:

- L'intera shell di Omarchy (barra superiore, menu, notifiche, OSD e schermata di blocco) e Hyprland
- Il terminale (Foot/Alacritty/Ghostty/Kitty) e btop
- Chrome e altri browser Chromium
- Neovim, Helix, VSCode e Obsidian
- Le app Qt, le icone delle app, il metodo di input e il selettore per la condivisione dello schermo
- La retroilluminazione della tastiera
- Diversi strumenti AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modalità chiara

Se stai creando un tema in modalità chiara, imposta `mode = "light"` in cima al tuo `colors.toml`. Verrà quindi abbinato automaticamente alla modalità chiara per tutte le app. (Funziona anche inserendo un file vuoto chiamato `light.mode` nella radice del tuo tema.)

### Schermate di avvio e di accesso

La schermata che chiede la password del disco all'avvio e la schermata di accesso disegnano il logo di Omarchy nel colore `accent` del tuo tema sul suo `background`, con il campo della password nel suo `foreground` e `red` per una password sbagliata. Non c'è nulla di extra da fornire per esse, e l'`unlock.png` o il `preview-unlock.png` di un tema non vengono utilizzati. Sui Mac con Apple Silicon, la schermata della password del disco mantiene l'aspetto predefinito di Omarchy qualunque sia il tema.

### Applicare il tema ad app che Omarchy non copre

Se usi un'app che non è nell'elenco sopra, puoi insegnare a Omarchy ad applicarle il tema da solo con un template. Inserisci un file in `~/.config/omarchy/themed/` con il nome della configurazione che genera più un'estensione `.tpl`, e scrivi la configurazione con `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` fino a `{{ color15 }}`, e il resto della palette come segnaposto. Ogni volta che cambi tema, il file viene rigenerato con i colori di quel tema.

In quella cartella c'è un `alacritty.toml.tpl.sample` completamente commentato da cui copiare. Elenca ogni variabile che puoi usare, più i modificatori `_strip` e `_rgb` per le app che vogliono i loro colori senza il `#` o come RGB decimale. I tuoi template hanno la priorità su quelli di Omarchy, quindi puoi usare questo anche per sovrascrivere il modo in cui viene applicato il tema a un'app integrata.

### Distribuire il tuo tema

Per condividere il tuo tema, mettilo su un server git pubblico, come GitHub. Poi le persone possono installarlo usando _Install > Style > Theme_ nel menu di Omarchy (`Super + Space`) con quell'URL.

Dai al repo il nome `omarchy-[themename]-theme`, e il tema apparirà correttamente come solo `[themename]` nel menu di selezione del tema dopo l'installazione. Quel `[themename]` diventa il nome della directory del tema, quindi ci sono regole per esso:

- Deve iniziare con una lettera, una cifra o un trattino basso.
- Il resto può contenere lettere, cifre, `.`, `_`, `+` e `-`.
- Le maiuscole vengono convertite in minuscole per te.
- Qualsiasi altra cosa, come uno spazio, un apice o un carattere non inglese, viene rifiutata al momento dell'installazione.

Quindi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` si installano tutti senza problemi.

Puoi far aggiungere il tuo tema alla [pagina dei temi extra](https://omarchy.org/themes/) inviando una pull request al [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cosa può contenere un tema installato

Installare il tema di qualcun altro dovrebbe cambiare l'aspetto del tuo desktop, mai ciò che esegue. Quindi Omarchy tratta i due tipi di tema in modo diverso:

- **Un tema che scrivi tu stesso** in `~/.config/omarchy/themes` può contenere tutto ciò che vuoi. È la tua macchina e il tuo file, e Omarchy applica tutto.
- **Un tema installato dal repo di qualcun altro** con `omarchy theme install` conserva tutto ciò che è colore, e perde quella manciata di file che eseguirebbero codice sulla tua macchina.

Cosa viene scartato da un tema installato, e perché:

| File | Perché viene scartato |
| --- | --- |
| Qualsiasi file `.lua` | L'`hyprland.lua` di un tema è Lua che il tuo compositor esegue all'accesso |
| Le configurazioni del terminale (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configurazione del terminale indica il programma che il tuo terminale avvia |
| `vscode.json` | Indica un'estensione di VSCode da installare |

Tutto il resto funziona ancora esattamente come l'ha scritto l'autore del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, gli sfondi e le anteprime vengono tutti conservati. Solo ciò che è stato scartato viene rigenerato da `colors.toml` sulla tua macchina. Quindi, se stai distribuendo un tema, non costruirlo attorno a quei file.

Omarchy distingue i due tipi in base al fatto che il tema abbia o meno il proprio repo git al suo interno, che è ciò che `omarchy theme install` lascia dietro di sé quando clona.
