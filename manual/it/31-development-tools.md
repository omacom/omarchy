# Strumenti di sviluppo

Omarchy è fatto per programmare. Questo capitolo tratta gli editor, gli ambienti per i linguaggi, Docker e gli strumenti Git già installati o a una sola scelta di distanza nel menu di Omarchy.

## Editor alternativi

Omarchy include [Plain](20-guis.md#plain) come editor predefinito nelle nuove installazioni e [Neovim](30-neovim.md) preinstallato, ma se vuoi qualcosa di un po' più mainstream e familiare, apri il menu di Omarchy (`Super + Space`) e guarda le opzioni in _Install > Editor_: VSCode, Grok Build (precedentemente Cursor), Zed, Sublime Text, Helix, Vim ed Emacs.

Se non trovi quello che cerchi, controlla in _Install > Package_ se esiste un pacchetto Arch, e in caso contrario prova _Install > AUR_ per cercare nell'AUR, l'Arch User Repository dei pacchetti creati dalla community. Vedi [altri pacchetti](17-other-packages.md).

Anche l'editor `vi` originale è disponibile da subito. Esegui `vi filename` per modificare un file nel terminale.

L'abbinamento del tema è offerto per `VSCode`, `Grok Build`, `VSCodium` e `Helix`.

Puoi impostare l'editor predefinito a livello di sistema in _Setup > Defaults > Editor_.

## Ambiente

Omarchy permette di configurare un'intera serie di ambienti di sviluppo tramite la sezione _Install > Development_ del menu di Omarchy (`Super + Space`). Troverai ovviamente _Ruby on Rails_, ma anche tutti e tre i principali runtime per JavaScript (Node.js, Bun, Deno), oltre a popolari framework PHP come Laravel e Symfony. Ah, e ci sono anche Go, Rust, Python, Java, Elixir (con Phoenix), .NET, OCaml, Zig, Clojure e Scala. È una selezione davvero ampia!

La maggior parte di questi ambienti è gestita da [Mise](https://mise.jdx.dev/). È uno strumento che ti permette di installare ed eseguire più versioni di un linguaggio di programmazione sulla stessa macchina. È come rbenv o rvm per Ruby o virtualenv per Python, ma funziona per un sacco di ambienti diversi.

Per installare, ad esempio, Ruby da solo, esegui `mise use -g ruby`, che installerà Ruby e lo imposterà come predefinito globale. Oppure, se il tuo progetto ha un file `.ruby-version`, puoi semplicemente eseguire `mise i` nella radice del progetto.

Mise gestisce solo i runtime che configuri da _Install > Development_ o con `mise use` da solo; Omarchy non installa nulla tramite Mise per conto proprio. `omarchy update` li aggiorna insieme al resto di Omarchy, e l'alias `mup` aggiorna solo gli strumenti gestiti da Mise.

## Strumenti CLI preinstallati

`uv`, Node.js e `playwright-cli` (per permettere agli agent di controllare un browser, usando Chrome installato) sono installati come pacchetti, e `omarchy update` li mantiene aggiornati insieme al resto del sistema. [Hunk](https://github.com/modem-dev/hunk) e le CLI di GitHub, Basecamp, Cloudflare e HEY sono a una scelta di distanza in _Install > CLI_, e i [coding agent](32-ai.md) in _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) non ha certo bisogno di presentazioni. Ti permette di eseguire container isolati, e Omarchy installa tutto il necessario per farlo funzionare bene, inclusi Docker stesso e [Docker Compose](https://docs.docker.com/compose/).

Da riga di comando esegui Docker con `sudo`: `sudo docker ps`, `sudo docker compose up`. Gli strumenti grafici che comunicano con Docker, come la [Windows VM](24-windows-vm.md), chiedono l'autorizzazione quando ne hanno bisogno.

Questo perché per impostazione predefinita il tuo utente *non* appartiene al gruppo `docker`. Quel gruppo equivale di fatto a root senza password: chiunque ne faccia parte può eseguire `docker run -v /:/host` e prendere il controllo della macchina, quindi un singolo script o una singola dipendenza malevola eseguiti con il tuo utente sarebbero altrimenti a un solo comando da root.

Se vuoi la comodità di eseguire Docker senza `sudo` e ne comprendi il compromesso, abilitalo da _Setup > Security > Sudoless Docker_ (oppure esegui `omarchy setup security sudoless docker`), che ti aggiunge al gruppo `docker` dopo un avviso. A quel punto il semplice `docker` e l'alias `d` funzionano senza `sudo`.

Puoi configurare i database più comuni per lo sviluppo locale in Docker usando _Install > Development > Docker DB_ nel menu di Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) è `gh`, per lavorare con repository, issue e pull request dal terminale. _Setup > Git_ lo installa quando scegli di accedere a GitHub da lì: apre la pagina di GitHub per la creazione di un nuovo token con il nome del tuo computer e gli scope corretti già compilati, così devi solo generare il token e incollarlo. Oppure installalo separatamente da _Install > CLI > GitHub_. Poi `gh repo clone org/repo` clona un repository; esegui `gh --help` per esplorarne i comandi.

[Lazygit](29-tuis.md#lazygit) è preinstallato per lavorare con Git stesso.
