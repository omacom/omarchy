# Creare il tuo tema

Puoi aggiungere i tuoi temi in `~/.config/omarchy/themes`. Copia semplicemente uno di quelli esistenti come base (guarda in `/usr/share/omarchy/themes`), quindi modificalo come preferisci. Finché il tuo tema si trova in quella cartella, verrà incluso nel menu di selezione dei temi.

Il file principale da modificare è `colors.toml`. Definisce la palette di colori che viene poi usata per generare le configurazioni per il terminale (Foot/Alacritty/Ghostty/Kitty), btop, Chrome e altri browser Chromium, Hyprland, Neovim, Helix, VSCode, Obsidian, le app Qt, la retroilluminazione della tastiera, il metodo di input, il selettore per la condivisione dello schermo, le icone delle app, diversi strumenti AI (Claude, Pi, Hermes, T3 Code, Herdr) e l'intera shell Omarchy (barra superiore, menu, notifiche, OSD e schermata di blocco).

Puoi anche usare l'applicazione inclusa Aether per creare un nuovo tema usando una piacevole interfaccia GUI per giocare con i colori e cercare sfondi. Avviala semplicemente dalla griglia delle app con `Super + Alt + Space`.

### Cosa può contenere un tema installato

Un tema che scrivi tu in `~/.config/omarchy/themes` può contenere quello che vuoi — è la tua macchina e il tuo file, e Omarchy applica tutto.

Un tema che installi dal repo di qualcun altro con `omarchy theme install` conserva tutto ciò che riguarda i colori e perde quella manciata di file che eseguirebbero codice sulla tua macchina: qualsiasi file `.lua`, le configurazioni del terminale (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) e `vscode.json`. L'`hyprland.lua` di un tema è Lua che il tuo compositor esegue all'accesso, una configurazione del terminale indica il programma che il tuo terminale avvia e `vscode.json` indica un'estensione VSCode da installare. Installare il tema di qualcun altro dovrebbe cambiare l'aspetto del tuo desktop, mai ciò che esegue.

Tutto il resto continua a funzionare esattamente come l'ha scritto l'autore del tema — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, gli sfondi e le anteprime vengono tutti conservati. Solo ciò che è stato rimosso viene rigenerato da `colors.toml` sulla tua macchina.

Omarchy distingue i due casi in base alla presenza o meno, all'interno del tema, del suo repo git, che è ciò che `omarchy theme install` lascia dietro di sé quando esegue la clonazione. Così un tema che hai scritto resta tuo, e uno che hai scaricato da internet resta solo colori.

### Modalità chiara

Se stai creando un tema in modalità chiara, imposta `mode = "light"` all'inizio del tuo `colors.toml`. Verrà quindi abbinato automaticamente alla modalità chiara per tutte le app. (Funziona ancora anche il vecchio metodo che consiste nel lasciare un file vuoto chiamato `light.mode` nella radice del tuo tema.)

### Schermate di avvio e di accesso

La schermata che chiede la password del disco all'avvio e la schermata di accesso disegnano il logo Omarchy nel colore `accent` del tuo tema sul suo `background`, con il campo della password nel suo `foreground` e `red` per una password errata. Non c'è nulla di extra da includere per esse: Omarchy non usa più gli `unlock.png` o `preview-unlock.png` di un tema. Sui Mac Apple Silicon, la schermata per la password del disco mantiene l'aspetto predefinito di Omarchy qualunque sia il tema.

### Applicare il tema alle app non coperte da Omarchy

Se usi un'app che non è presente in quell'elenco, puoi insegnare tu stesso a Omarchy ad applicarle il tema con un template. Lascia un file in `~/.config/omarchy/themed/` con il nome della configurazione che genera più un'estensione `.tpl`, e scrivi la configurazione usando `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, da `{{ color0 }}` a `{{ color15 }}` e il resto della palette come segnaposto. Ogni volta che cambi tema, il file viene rigenerato con i colori di quel tema.

In quella cartella c'è un `alacritty.toml.tpl.sample` completamente commentato da cui copiare — elenca ogni variabile che puoi usare, oltre ai modificatori `_strip` e `_rgb` per le app che vogliono i colori senza il `#` o come RGB decimale. I tuoi template hanno la priorità su quelli di Omarchy, quindi puoi usare questo metodo anche per sovrascrivere il modo in cui viene applicato il tema a un'app integrata.

### Distribuire il tuo tema

Se vuoi distribuire il tuo tema in modo che altri possano usarlo, devi metterlo su un server git pubblico, come GitHub. Quindi le persone potranno installarlo usando _Install > Style > Theme_ nel menu Omarchy utilizzando quell'URL. È consigliabile seguire la convenzione di denominazione `omarchy-[themename]-theme`, poiché dopo l'installazione il tema verrà mostrato correttamente semplicemente come `[themename]` nel menu di selezione dei temi.

Quel `[themename]` rimanente diventa il nome della directory del tema, quindi deve essere uno che Omarchy può gestire in sicurezza: deve iniziare con una lettera, una cifra o un underscore, e il resto può contenere lettere, cifre, `.`, `_`, `+` e `-`. Le maiuscole vengono convertite in minuscole per te, ma qualsiasi altra cosa — uno spazio, una virgoletta, un carattere non inglese — viene rifiutata al momento dell'installazione invece di essere trasformata in un nome di directory. Quindi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` si installano tutti senza problemi.

Ricorda che, una volta installato da un repo, qualsiasi `.lua`, configurazione del terminale o `vscode.json` incluso viene rimosso, quindi non costruire il tema attorno a quelli.

Puoi far aggiungere il tuo tema alla [pagina dei temi extra](https://omarchy.org/themes/) inviando una pull request al [repo omarchy-site](https://github.com/omacom-io/omarchy-site).
