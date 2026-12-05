# Strumenti della shell

Oltre ai normali strumenti Linux, Omarchy include anche un mucchio di strumenti della shell migliorati. Ecco quelli principali.

## fzf

[fzf](https://junegunn.github.io/fzf/) ti offre la ricerca fuzzy dei file tramite l'alias `ff`. Vai in una directory qualsiasi, digita `ff`, e potrai arrivare con la ricerca fuzzy a qualsiasi file in quell'albero, vedendo al contempo un'anteprima dei file che stai restringendo sul lato destro.

Puoi usare `Ctrl + R` per usare fzf per cercare in modo fuzzy nella cronologia dei tuoi comandi.

Neovim ha lo stesso tipo di finder fuzzy di file integrato su `Space Space`.

Il manuale completo si trova tramite `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) è un sostituto di cd. Ricorda le directory in cui sei stato, così puoi saltarci più facilmente la prossima volta. Supponiamo che tu faccia `cd ~/.config/omarchy` una volta. La prossima volta, puoi semplicemente fare `cd omarchy` (o anche solo `cd oma`), e Zoxide ti porterà direttamente lì.

Il manuale completo si trova tramite `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) cerca nei contenuti dei file usando `rg <pattern> <path>`, come `rg Controller app/` per trovare tutte le menzioni di `Controller` nella directory app.

Questo strumento è usato anche da Neovim quando digiti `Space S G`.

Il manuale completo si trova tramite `man rg`.

## eza

[eza](https://eza.rocks/) è un sostituto di ls. Ti offre elenchi di directory con più informazioni, colori e icone. Per impostazione predefinita, eza è stato aliasato come ls. Puoi anche usare `lt` per ottenere un elenco di due livelli di annidamento. `lsa` ti offre un elenco che include i file nascosti. E `lta` un elenco annidato con i file nascosti.

Il manuale completo si trova tramite `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) è un sostituto di `find` più facile da usare. Usa `fd person.rb` per trovare un file chiamato `person.rb` all'interno dell'albero corrente. `fd person.rb /` cercherà in tutto il file system. `fd person.rb / -H` cerca in tutto il file system, incluse le directory nascoste.

Il manuale completo si trova tramite `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) è `cat` con evidenziazione della sintassi, numeri di riga e impaginazione. Esegui `bat somefile.rb` e capirai perché è difficile tornare indietro. Sta anche lavorando silenziosamente per te altrove: è ciò che colora le tue pagine man, e ciò che renderizza le anteprime in `ff`.

Il manuale completo si trova tramite `man bat`.

## tldr

[tldr](https://tldr.sh/) è l'antidoto alle pagine man che si aprono con tre schermate di storia prima di mostrarti un singolo esempio. `tldr tar` ti offre quella manciata di invocazioni che volevi davvero.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) scarica video da YouTube e centinaia di altri siti. `yt-dlp <url>` scarica la migliore qualità disponibile nella directory corrente.

Il manuale completo si trova tramite `man yt-dlp`.

## try

[try](https://github.com/tobi/try) rende facile gestire esperimenti di programmazione con directory con data nel nome. Tutti gli esperimenti vivono in `~/Work/tries` e puoi accedervi tramite `try`.

Omarchy non aggiunge automaticamente la directory `bin/` di un progetto a `PATH`. Esegui gli strumenti locali di progetto fidati con un percorso relativo esplicito, come `bin/rails` o `./bin/dev`.
