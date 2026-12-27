# App del terminale

Una TUI (terminal user interface) è un'app a schermo intero che gira dentro il terminale e si comanda da tastiera. Omarchy le usa moltissimo perché sono veloci, seguono il tuo tema e funzionano allo stesso modo anche via SSH. Queste sono quelle già installate.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) è una deliziosa alternativa a qualcosa come l'applicazione GitHub Desktop, e gira dentro il terminale.

Puoi eseguirlo direttamente, andando in una qualsiasi directory gestita da Git ed eseguendo `lazygit`. Oppure puoi eseguirlo dentro [Neovim](30-neovim.md), dove si può avviare con `Space G G`.

Passi da un riquadro all'altro usando `Tab`. Nel riquadro Files, selezioni i file da mettere in staging usando `Space`, e poi puoi creare un nuovo commit usando `c`. Puoi vedere tutti i comandi disponibili usando `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) è un bellissimo gestore di risorse che mostra l'uso di memoria, CPU, disco e rete. Elenca anche tutti i processi attivi e ti permette di gestirli.

Omarchy lo chiama Activity Monitor (il Task Manager, se vieni da Windows), e lo avvii dal launcher delle app o premendo `Super + Shift + T`. Si apre come finestra flottante, che puoi affiancare con `Super + T`.

## Herdr

[Herdr](https://herdr.dev) è un gestore di spazi di lavoro da terminale pensato per eseguire [agenti](32-ai.md) di programmazione. Ti dà spazi di lavoro, schede e riquadri, e li tiene tutti in esecuzione in una sessione persistente da cui puoi staccarti e a cui puoi tornare più tardi, proprio come [Tmux](25-terminal.md#tmux).

Lo avvii (o ti ricolleghi alla tua sessione esistente) dal launcher delle app o con `Super + Ctrl + Return`. Omarchy include una configurazione di Herdr che rispecchia la sua configurazione di Tmux, quindi anche qui il tasto prefisso è `Ctrl + Space`. Puoi consultare tutti i tasti di scelta rapida con `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) mostra le informazioni di sistema, come la versione del kernel, l'uptime, il tema, la CPU, la memoria e altro ancora. È il successore del popolare strumento neofetch.

Omarchy lo ha inserito come _System > About_ nel menu Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) è un lettore musicale da terminale in stile retrò ispirato a Winamp 2.x, completo di stazioni radio integrate per ritmi lo-fi. Avvialo con `Super + Shift + Alt + M`, o dal menu Omarchy sotto _Apps_. Premi `?` per l'elenco completo dei tasti.

## E per quanto riguarda Wi-Fi e Bluetooth?

Non troverai TUI per Wi-Fi e Bluetooth. Quei compiti spettano ai pannelli nella [barra superiore](09-the-top-bar.md#the-panels). Fai clic sull'icona Wi-Fi nella barra superiore (o premi `Super + Ctrl + N`) per vedere le reti e connetterti, e fai clic sull'icona Bluetooth (o premi `Super + Ctrl + B`) per abbinare e connettere i dispositivi. Vedi [rete](36-networking.md) per saperne di più.

## Aggiungere le tue

Qualsiasi programma da terminale può ricevere il trattamento completo da app. Vai su _Install > TUI_ nel menu Omarchy (`Super + Space`), dagli un nome, un comando di avvio, uno stile di finestra e un'icona, e apparirà nel launcher delle app come qualsiasi altra applicazione. Puoi rimuoverlo di nuovo sotto _Remove > TUI_.
