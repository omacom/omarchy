# Strumenti di sviluppo

Omarchy è fatto per programmare. Questo capitolo tratta gli editor, gli ambienti per i linguaggi, Docker e gli strumenti Git già installati o a una sola scelta di distanza nel menu di Omarchy.

## Editor alternativi

Omarchy include [Plain](20-guis.md#plain) come editor predefinito nelle nuove installazioni e [Neovim](30-neovim.md) preinstallato, ma se vuoi qualcosa di un po' più mainstream e familiare, apri il menu di Omarchy (`Super + Space`) e guarda le opzioni sotto _Install > Editor_: VSCode, Grok Build (precedentemente Cursor), Zed, Sublime Text, Helix, Vim ed Emacs.

Se non trovi quello che cerchi, controlla _Install > Package_ per vedere se esiste un pacchetto Arch per esso, e in caso contrario prova _Install > AUR_ per controllare AUR, l'Arch User Repository dei pacchetti creati dalla community. Vedi [altri pacchetti](17-other-packages.md).

L'editor originale `vi` è anche disponibile fin da subito. Esegui `vi filename` per modificare un file nel terminale.

L'abbinamento del tema è offerto per `VSCode`, `Grok Build`, `VSCodium` ed `Helix`.

Puoi impostare l'editor predefinito a livello di sistema sotto _Setup > Defaults > Editor_.

## Ambiente

Omarchy supporta la configurazione di un'intera schiera di ambienti di sviluppo tramite la sezione _Install > Development_ del menu di Omarchy (`Super + Space`). Troverai ovviamente _Ruby on Rails_, ma anche tutti e tre i principali runtime per JavaScript (Node.js, Bun, Deno), oltre a famosi framework PHP come Laravel e Symfony. Oh, e ci sono anche Go, Rust, Python, Java, Elixir (con Phoenix), .NET, OCaml, Zig, Clojure e Scala. È una selezione davvero ampia!

La maggior parte di questi ambienti è gestita da [Mise](https://mise.jdx.dev/). È uno strumento che ti permette di installare ed eseguire più versioni di un linguaggio di programmazione sulla stessa macchina. È come rbenv o rvm per Ruby o virtualenv per Python, ma funziona per un sacco di ambienti diversi.

Per installare, ad esempio, Ruby da solo, eseguiresti `mise use -g ruby`, che installerà Ruby e lo imposterà come predefinito globale. Oppure, se il tuo progetto ha un file `.ruby-version`, puoi semplicemente eseguire `mise i` nella radice di quel progetto.

Mise gestisce solo i runtime che configuri da _Install > Development_ o con `mise use` da solo; Omarchy non installa nulla tramite esso per conto proprio. `omarchy update` li aggiorna con il resto di Omarchy, e l'alias `mup` aggiorna solo gli strumenti gestiti da Mise.

## Strumenti CLI preinstallati

`uv`, Node.js e `playwright-cli` (per consentire agli agenti di controllare un browser, usando Chrome installato) sono installati come pacchetti, e `omarchy update` li mantiene aggiornati con il resto del sistema. [Hunk](https://github.com/modem-dev/hunk) e le CLI di GitHub, Basecamp, Cloudflare e HEY sono a una scelta di distanza sotto _Install > CLI_, e gli [agenti di coding](32-ai.md) sotto _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) non ha certo bisogno di presentazioni. Ti permette di eseguire container isolati, e Omarchy installa tutto il necessario per farlo funzionare al meglio, inclusi Docker stesso e [Docker Compose](https://docs.docker.com/compose/).

Da riga di comando esegui Docker con `sudo`: `sudo docker ps`, `sudo docker compose up`. Gli strumenti grafici che comunicano con Docker, come la [Windows VM](24-windows-vm.md), chiedono l'autorizzazione quando ne hanno bisogno.

Questo perché, per impostazione predefinita, il tuo utente *non* è nel gruppo `docker`. Quel gruppo è di fatto root senza password: chiunque ne faccia parte può eseguire `docker run -v /:/host` e prendere il controllo della macchina, quindi un singolo script o una dipendenza malevola in esecuzione con il tuo utente sarebbe altrimenti a un solo comando dal diventare root.

Se vuoi la comodità di eseguire Docker senza `sudo` e capisci il compromesso, abilitala da _Setup > Security > Sudoless Docker_ (o esegui `omarchy security sudoless docker`), che ti aggiunge al gruppo `docker` dopo un avviso. A quel punto `docker` semplice e l'alias `d` funzionano senza `sudo`.

Puoi configurare i database più comuni per lo sviluppo locale in Docker usando _Install > Development > Docker DB_ nel menu di Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) è `gh`, per lavorare con repository, issue e pull request dal terminale. _Setup > Git_ la installa quando scegli di accedere a GitHub da lì: apre la pagina per il nuovo token di GitHub con il nome del tuo computer e gli scope corretti già compilati, così devi solo generare il token e incollarlo di nuovo. Oppure installala separatamente da _Install > CLI > GitHub_. Poi `gh repo clone org/repo` clona un repository; esegui `gh --help` per esplorarne i comandi.

[Lazygit](29-tuis.md#lazygit) è preinstallato per lavorare con Git stesso.
