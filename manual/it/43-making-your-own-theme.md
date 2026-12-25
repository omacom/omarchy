# Creare il tuo tema

Un tema è una cartella in `~/.config/omarchy/themes`. Il suo cuore è un file di colori, `colors.toml`, che Omarchy trasforma in configurazioni abbinate per ogni app che tematizza. Finché il tuo tema si trova in quella cartella, è incluso nel menu di selezione del tema.

Ci sono tre modi per crearne uno:

- **Con un agente.** Scegli _Crea qualcosa di fantastico > Tema_ nel pannello degli agenti, apri Theme Studio dal launcher delle app oppure esegui `omarchy studio theme`, e descrivi un aspetto, un'atmosfera o un luogo. Theme Studio disegna il tema come un desktop mentre il tuo agente ci lavora. Fai clic sul desktop per vedere lo sfondo senza finestre, cambia tu stesso qualsiasi colore o sfondo e premi _Applica tema_ quando ti piace.
- **A mano.** Copia uno dei temi esistenti come base (cerca in `/usr/share/omarchy/themes`), poi personalizzalo a tuo piacimento.
- **Con Aether.** L'applicazione Aether inclusa ti permette di creare un nuovo tema usando un'incantevole GUI per giocare con i colori e cercare sfondi. Avviala dalla griglia delle app con `Super + Alt + Space`.

### Cosa tematizza colors.toml

Il file principale che devi modificare è `colors.toml`. Definisce il set di colori usato per generare le configurazioni per:

- L'intera shell di Omarchy (barra superiore, menu, notifiche, OSD e schermata di blocco) e Hyprland
- Il terminale (Foot/Alacritty/Ghostty/Kitty) e btop
- Chrome e altri browser Chromium
- Neovim, Helix, VSCode e Obsidian
- Le app Qt, le icone delle app, il metodo di input e il selettore per la condivisione dello schermo
- La retroilluminazione della tastiera
- Diversi strumenti AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modalità chiara

Se stai creando un tema in modalità chiara, imposta `mode = "light"` all'inizio del tuo `colors.toml`. Verrà quindi abbinato automaticamente alla modalità chiara per tutte le app. (Funziona anche inserire un file vuoto chiamato `light.mode` nella radice del tema.)

### Schermate di avvio e di accesso

La schermata che chiede la password del disco all'avvio e la schermata di accesso disegnano il logo di Omarchy nel colore `accent` del tuo tema sul suo `background`, con il campo della password nel suo `foreground` e `red` per una password errata. Non c'è nulla di extra da fornire per esse, e `unlock.png` o `preview-unlock.png` di un tema non vengono usati. Sui Mac con Apple Silicon, la schermata della password del disco mantiene l'aspetto predefinito di Omarchy qualunque sia il tema.

### Tematizzare app non coperte da Omarchy

Se usi un'app che non è nell'elenco sopra, puoi insegnare tu stesso a Omarchy a tematizzarla con un modello. Inserisci un file in `~/.config/omarchy/themed/` con il nome della configurazione che genera più un'estensione `.tpl`, e scrivi la configurazione con `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` fino a `{{ color15 }}` e il resto della palette come segnaposto. Ogni volta che cambi tema, il file viene rigenerato con i colori di quel tema.

In quella cartella c'è un `alacritty.toml.tpl.sample` completamente commentato da cui partire per copiare. Elenca ogni variabile che puoi usare, più i modificatori `_strip` e `_rgb` per le app che vogliono i colori senza il `#` o come RGB decimali. I tuoi modelli hanno la priorità su quelli di Omarchy, quindi puoi usare questo sistema anche per sovrascrivere il modo in cui un'app integrata viene tematizzata.

### Distribuire il tuo tema

Per condividere il tuo tema, pubblicalo su un server git pubblico, come GitHub. Poi le persone potranno installarlo usando _Aspetto > Tema > Installa_ nel menu di Omarchy (`Super + Space`) con quell'URL.

Nomina il repository `omarchy-[themename]-theme`, e il tema verrà mostrato correttamente come solo `[themename]` nel menu di selezione del tema dopo l'installazione. Quel `[themename]` diventa il nome della directory del tema, quindi ci sono regole per esso:

- Deve iniziare con una lettera, una cifra o un trattino basso.
- Il resto può contenere lettere, cifre, `.`, `_`, `+` e `-`.
- Le maiuscole vengono convertite in minuscole per te.
- Qualsiasi altra cosa, come uno spazio, un apice o un carattere non inglese, viene rifiutata al momento dell'installazione.

Così `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` si installano tutti senza problemi.

Puoi far aggiungere il tuo tema alla [pagina dei temi extra](https://omarchy.org/themes/) inviando una pull request al [repository omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cosa può contenere un tema installato

Installare il tema di qualcun altro dovrebbe cambiare l'aspetto del tuo desktop, mai ciò che esegue. Per questo Omarchy tratta i due tipi di tema in modo diverso:

- **Un tema che scrivi tu stesso** in `~/.config/omarchy/themes` può contenere tutto ciò che vuoi. È la tua macchina e il tuo file, e Omarchy applica tutto.
- **Un tema installato dal repository di qualcun altro** con `omarchy theme install` mantiene tutto ciò che è colore e perde quella manciata di file che eseguirebbero codice sulla tua macchina.

Cosa viene eliminato da un tema installato, e perché:

| File | Perché viene eliminato |
| --- | --- |
| Qualsiasi file `.lua` | `hyprland.lua` di un tema è Lua che il tuo compositor esegue all'accesso |
| Le configurazioni del terminale (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Una configurazione del terminale indica il programma che il tuo terminale avvia |
| `vscode.json` | Indica un'estensione di VSCode da installare |

Tutto il resto continua a funzionare esattamente come l'ha scritto l'autore del tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, gli sfondi e le anteprime vengono tutti mantenuti. Solo ciò che è stato eliminato viene rigenerato da `colors.toml` sulla tua macchina. Quindi, se stai distribuendo un tema, non costruirlo attorno a quei file.

Omarchy distingue i due tipi in base al fatto che il tema abbia o meno un proprio repository git al suo interno, che è ciò che `omarchy theme install` lascia dietro di sé quando lo clona.
