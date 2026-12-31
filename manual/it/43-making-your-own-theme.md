# Creare il tuo tema

Un tema è una cartella in `~/.config/omarchy/themes`. Il suo cuore è un file di colori, `colors.toml`, che Omarchy trasforma in configurazioni abbinate per ogni app a cui applica un tema. Finché il tuo tema si trova in quella cartella, è incluso nel menu di selezione dei temi.

Ci sono tre modi per crearne uno:

- **Con un agente.** Scegli _Vibe Studios > Theme_ nel pannello degli agenti, apri Theme Studio dal launcher delle app, oppure esegui `omarchy studio theme`, e descrivi un aspetto, un'atmosfera o un luogo. Theme Studio disegna il tema come un desktop mentre il tuo agente ci lavora. Fai clic sul desktop per vedere il menu e i pannelli, e di nuovo per vedere solo lo sfondo, modifica tu stesso qualsiasi colore o sfondo, e premi _Apply theme_ quando ti piace. Spunta _A full theme_ per ottenere un tema con tutto ciò che un tema può contenere: chiaro e scuro, angoli delle finestre, spazi e bordi, animazioni, terminali trasparenti, menu, cursori e loghi. _In this theme_ mostra cosa contiene un tema e aggiunge ciò che manca, così un tema semplice può crescere in seguito.
- **A mano.** Copia uno dei temi esistenti come base (guarda in `/usr/share/omarchy/themes`), poi personalizzalo come preferisci.
- **Con Aether.** L'applicazione Aether inclusa ti permette di creare un nuovo tema usando una splendida GUI per giocare con i colori e cercare sfondi. Avviala dalla griglia delle app con `Super + Alt + Space`.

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

Se stai creando un tema in modalità chiara, imposta `mode = "light"` in cima al tuo `colors.toml`. Così verrà abbinato automaticamente alla modalità chiara per tutte le app. (Funziona anche inserire un file vuoto chiamato `light.mode` nella radice del tuo tema.)

### Schermate di avvio e di accesso

La schermata che chiede la password del disco all'avvio, e la schermata di accesso, disegnano il logo di Omarchy nel colore `accent` del tuo tema sul suo `background`, con il campo della password nel suo `foreground` e `red` per una password sbagliata. Non c'è nulla di extra da includere per loro, ma un tema può farlo: un `splash/unlock.png` prende il posto del logo, e un `splash/shutdown.png` quello dell'icona della schermata di spegnimento. Le immagini piccole, fino a 320 per 200 pixel, sono trattate come pixel art e ingrandite a passi interi; le immagini più grandi vengono renderizzate in modo fluido a piena risoluzione (fino a 1920 per 1200 per lo sblocco e 960 per 540 per lo spegnimento). Per farne muovere una, aggiungi i suoi fotogrammi successivi accanto a essa come `unlock-2.png`, `unlock-3.png` e così via (oppure `shutdown-2.png`), fino a 16 della stessa dimensione: l'immagine di sblocco viene riprodotta mentre il disco si sblocca, e quella di spegnimento finché la macchina non è spenta. Un `unlock.png` o un `preview-unlock.png` accanto a `colors.toml` non viene usato. Sui Mac Apple Silicon, la schermata della password del disco mantiene l'aspetto predefinito di Omarchy qualunque sia il tema.

### Suono di avvio

Un tema può accoglierti con un suono quando accedi. Aggiungi un `startup.mp3`, `startup.ogg` o `startup.wav` di circa due secondi alla radice del tuo tema; tutto ciò che va oltre i due secondi e mezzo viene tagliato. I suoni di avvio sono disattivati finché non li attivi in _Appearance > Sounds > Startup_, che riproduce anche il suono del tema corrente così puoi sentirlo. Per sentirlo di nuovo, esegui `omarchy theme startup sound play`.

### Icone, cursori, un salvaschermo e font

Un tema può andare oltre i colori e portare con sé i propri per ciascuno di questi elementi. Vengono mostrati mentre il tuo tema è attivo, e ciò che le persone avevano scelto da sé torna con il tema successivo:

- `icons/` contiene le icone delle app, disposte come [un set di icone](39-themes.md). Per usare un set che Omarchy ha già, indicalo invece in `theme.toml`: `name = "Cutout"` sotto `[icons]`.
- `cursors/` contiene i cursori del mouse, disposti come un set di cursori.
- `screensaver/` contiene un `screensaver.mp4` che si ripete in loop, oppure uno shader `screensaver.frag` da far disegnare alla scheda grafica.
- `fonts/` contiene i font per la barra, i menu e le notifiche. `family`, il nome del font, e `file`, il suo file nella cartella, ne scelgono uno: sotto `[font]` in `shell.toml` per un tema con un `colors.toml`, oppure sotto `[shell.font]` per uno con un `theme.toml`, che contiene l'intero tema e prende il posto di `colors.toml`. Il terminale mantiene il font che le persone hanno scelto, a meno che un `theme.toml` non abbia un `font` sotto `[terminal]`.

### Applicare il tema ad app che Omarchy non copre

Se usi un'app che non è nell'elenco qui sopra, puoi insegnare tu stesso a Omarchy ad applicarle un tema con un template. Inserisci un file in `~/.config/omarchy/themed/` chiamato come la configurazione che genera più un'estensione `.tpl`, e scrivi la configurazione con `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` fino a `{{ color15 }}`, e il resto della palette come segnaposto. Ogni volta che cambi tema, il file viene rigenerato con i colori di quel tema.

In quella cartella c'è un `alacritty.toml.tpl.sample` completamente commentato da cui copiare. Elenca ogni variabile che puoi usare, più i modificatori `_strip` e `_rgb` per le app che vogliono i loro colori senza il `#` o come RGB decimale. I tuoi template hanno la priorità su quelli di Omarchy, quindi puoi usarli anche per sovrascrivere il modo in cui un'app integrata riceve il tema.

### Distribuire il tuo tema

Per condividere il tuo tema, mettilo su un server git pubblico, come GitHub. Poi le persone possono installarlo usando _Appearance > Theme > Install_ nel menu di Omarchy (`Super + Space`) con quell'URL.

Dai al repo il nome `omarchy-[themename]-theme`, e il tema verrà mostrato correttamente come solo `[themename]` nel menu di selezione dei temi dopo l'installazione. Quel `[themename]` diventa il nome della directory del tema, quindi ci sono delle regole per esso:

- Deve iniziare con una lettera, una cifra o un trattino basso.
- Il resto può contenere lettere, cifre, `.`, `_`, `+` e `-`.
- Le maiuscole vengono convertite in minuscole per te.
- Qualsiasi altra cosa, come uno spazio, una virgoletta o un carattere non inglese, viene rifiutata al momento dell'installazione.

Quindi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` si installano tutti senza problemi.

Puoi far aggiungere il tuo tema alla [pagina dei temi extra](https://omarchy.org/themes/) inviando una pull request al [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cosa può contenere un tema installato

Installare il tema di qualcun altro dovrebbe cambiare l'aspetto del tuo desktop, mai ciò che esegue. Quindi Omarchy tratta i due tipi di tema in modo diverso:

- **Un tema che scrivi tu stesso** in `~/.config/omarchy/themes` può contenere tutto ciò che vuoi. È la tua macchina e il tuo file, e Omarchy applica tutto.
- **Un tema installato dal repo di qualcun altro** con `omarchy theme install` mantiene tutto ciò che è colore, e perde quella manciata di file che eseguirebbe codice sulla tua macchina.

Cosa viene scartato da un tema installato, e perché:

| File | Perché viene scartato |
| --- | --- |
| Qualsiasi file `.lua` | Un `hyprland.lua` di un tema è Lua che il tuo compositor esegue all'accesso |
| Le configurazioni del terminale (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configurazione del terminale indica il programma che il tuo terminale avvia |
| `vscode.json` | Indica un'estensione VSCode da installare |

A meno che il tema non abbia un `theme.toml`, tutto il resto funziona ancora esattamente come l'ha scritto l'autore del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, gli sfondi, le anteprime e qualsiasi icona, cursore, salvaschermo e font vengono tutti mantenuti. Solo ciò che è stato scartato viene rigenerato da `colors.toml` sulla tua macchina. Quindi, se stai distribuendo un tema, non costruirlo attorno a quei file. Metti invece lo stesso aspetto in un `theme.toml`, e funzionerà per tutti quelli che lo installano.

Omarchy distingue i due tipi dal fatto che il tema abbia o meno un suo repo git al suo interno, che è ciò che `omarchy theme install` si lascia dietro quando clona.

## Un solo file per l'intero tema

Un `theme.toml` può contenere tutto: i colori, quanto sono trasparenti i terminali, il layout delle finestre, gli spazi, gli angoli, le ombre, le animazioni, le barre del titolo e le cornici delle immagini, la barra, il menu e i pannelli, i cursori del mouse e il logo in About. Può anche disporre la barra, il dock e le icone sul desktop, e i tuoi tornano quando passi a un altro tema. Poi solo le immagini si trovano accanto a esso, e i file più vecchi vengono ignorati. Può contenere anche una versione chiara e una scura del tema:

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

Passa dall'una all'altra con `omarchy theme mode light` e `omarchy theme mode dark`. [Tutte le impostazioni sono elencate qui](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
