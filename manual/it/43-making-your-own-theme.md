# Creare il tuo tema

Un tema è una cartella in `~/.config/omarchy/themes`. Il suo cuore è un unico file di colori, `colors.toml`, che Omarchy trasforma in configurazioni coordinate per ogni app a cui applica il tema. Finché il tuo tema si trova in quella cartella, è incluso nel menu di selezione dei temi.

Ci sono tre modi per crearne uno:

- **Con un agente.** Scegli _Vibe Studios > Tema_ nel pannello degli agenti, apri Theme Studio dall'avviatore delle app oppure esegui `omarchy studio theme`, e descrivi un aspetto, un'atmosfera o un luogo. Theme Studio disegna il tema come un desktop mentre il tuo agente ci lavora sopra. Fai clic sul desktop per vedere lo sfondo senza finestre, modifica tu stesso qualsiasi colore o sfondo e premi _Applica tema_ quando ti piace.
- **A mano.** Copia uno dei temi esistenti come base (cerca in `/usr/share/omarchy/themes`), poi modificalo a tuo piacimento.
- **Con Aether.** L'applicazione Aether inclusa ti permette di creare un nuovo tema usando un'incantevole GUI per giocare con i colori e cercare sfondi. Avviala dalla griglia delle app con `Super + Alt + Space`.

### A quali elementi applica il tema `colors.toml`

Il file principale che devi modificare è `colors.toml`. Definisce la palette di colori usata per generare le configurazioni per:

- L'intera shell di Omarchy (barra superiore, menu, notifiche, OSD e schermata di blocco) e Hyprland
- Il terminale (Foot/Alacritty/Ghostty/Kitty) e btop
- Chrome e altri browser Chromium
- Neovim, Helix, VSCode e Obsidian
- Le app Qt, le icone delle app, il metodo di input e il selettore per la condivisione dello schermo
- La retroilluminazione della tastiera
- Diversi strumenti AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modalità chiara

Se stai creando un tema in modalità chiara, imposta `mode = "light"` nella parte superiore del tuo `colors.toml`. Poi verrà abbinato automaticamente alla modalità chiara per tutte le app. (Funziona anche inserire un file vuoto chiamato `light.mode` nella radice del tuo tema.)

### Schermate di avvio e di accesso

La schermata che richiede la password del disco all'avvio e la schermata di accesso disegnano il logo di Omarchy nel colore `accent` del tuo tema su `background`, con il campo della password in `foreground` e `red` per una password errata. Non c'è nulla di extra da fornire per loro e `unlock.png` o `preview-unlock.png` di un tema non vengono utilizzati. Sui Mac Apple Silicon, la schermata della password del disco mantiene l'aspetto predefinito di Omarchy, qualunque sia il tema.

### Applicare il tema alle app non coperte da Omarchy

Se usi un'app che non è nell'elenco sopra, puoi insegnare a Omarchy ad applicarle il tema tu stesso con un modello. Inserisci un file in `~/.config/omarchy/themed/` con il nome della configurazione che genera più l'estensione `.tpl`, e scrivi la configurazione con `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` fino a `{{ color15 }}` e il resto della palette come segnaposto. Ogni volta che cambi tema, il file viene rigenerato con i colori di quel tema.

In quella cartella c'è un `alacritty.toml.tpl.sample` completamente commentato da cui copiare. Elenca ogni variabile che puoi usare, più i modificatori `_strip` e `_rgb` per le app che vogliono i colori senza `#` o come RGB decimale. I tuoi modelli hanno la priorità su quelli di Omarchy, quindi puoi usarli anche per sostituire il modo in cui viene applicato il tema a un'app integrata.

### Distribuire il tuo tema

Per condividere il tuo tema, mettilo su un server git pubblico, come GitHub. Poi le persone possono installarlo usando _Aspetto > Tema > Installa_ nel menu di Omarchy (`Super + Space`) con quell'URL.

Dai al repository il nome `omarchy-[themename]-theme` e il tema apparirà correttamente semplicemente come `[themename]` nel menu di selezione dei temi dopo l'installazione. Quel `[themename]` diventa il nome della directory del tema, quindi ci sono regole per esso:

- Deve iniziare con una lettera, una cifra o un underscore.
- Il resto può contenere lettere, cifre, `.`, `_`, `+` e `-`.
- Le maiuscole vengono convertite in minuscole per te.
- Qualsiasi altra cosa, come uno spazio, una virgoletta o un carattere non inglese, viene rifiutata al momento dell'installazione.

Quindi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` si installano tutti senza problemi.

Puoi fare aggiungere il tuo tema alla [pagina dei temi aggiuntivi](https://omarchy.org/themes/) inviando una pull request al [repository omarchy-site](https://github.com/omacom-io/omarchy-site).

### Che cosa può contenere un tema installato

Installare il tema di qualcun altro dovrebbe cambiare l'aspetto del tuo desktop, mai ciò che esegue. Quindi Omarchy tratta i due tipi di tema in modo diverso:

- **Un tema che scrivi tu stesso** in `~/.config/omarchy/themes` può contenere tutto ciò che vuoi. È la tua macchina e il tuo file, e Omarchy applica tutto.
- **Un tema installato dal repository di qualcun altro** con `omarchy theme install` conserva tutto ciò che è colore e perde la manciata di file che eseguirebbero codice sulla tua macchina.

Che cosa viene eliminato da un tema installato, e perché:

| File | Perché viene eliminato |
| --- | --- |
| Qualsiasi file `.lua` | `hyprland.lua` di un tema è Lua che il tuo compositor esegue all'accesso |
| Le configurazioni del terminale (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configurazione del terminale indica il programma che il tuo terminale avvia |
| `vscode.json` | Indica un'estensione di VSCode da installare |

Tutto il resto funziona ancora esattamente come l'ha scritto l'autore del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, gli sfondi e le anteprime vengono tutti conservati. Solo ciò che è stato eliminato viene rigenerato da `colors.toml` sulla tua macchina. Quindi, se stai distribuendo un tema, non costruirlo intorno a quei file.

Omarchy distingue i due tipi in base al fatto che il tema abbia o meno un proprio repository git al suo interno, che è ciò che `omarchy theme install` lascia quando clona.
