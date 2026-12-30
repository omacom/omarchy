# Utviklingsverktøy

Omarchy er laget for programmering. Dette kapittelet dekker redigeringsprogrammene, språkmiljøene, Docker og Git-verktøyene som enten allerede er installert, eller bare er ett valg unna i Omarchy-menyen.

## Alternative redigeringsprogrammer

Omarchy leveres med [Plain](20-guis.md#plain) som standard redigeringsprogram på nye installasjoner og [Neovim](30-neovim.md) forhåndsinstallert, men hvis du vil ha noe litt mer vanlig og velkjent, åpner du Omarchy-menyen (`Super + Space`) og ser alternativene under _Install > Editor_: VSCode, Grok Build (tidligere Cursor), Zed, Sublime Text, Helix, Vim og Emacs.

Hvis du ikke finner det du leter etter, sjekk _Install > Package_ for å se om det finnes en Arch-pakke for det, og hvis ikke, prøv _Install > AUR_ for å sjekke AUR, Arch User Repository med pakker laget av fellesskapet. Se [andre pakker](17-other-packages.md).

Det opprinnelige `vi`-redigeringsprogrammet er også tilgjengelig rett ut av boksen. Kjør `vi filename` for å redigere en fil i terminalen.

Tematilpasning tilbys for `VSCode`, `Grok Build`, `VSCodium` og `Helix`.

Du kan angi standard redigeringsprogram for hele systemet under _Setup > Defaults > Editor_.

## Miljø

Omarchy støtter oppsett av en hel rekke utviklingsmiljøer gjennom _Install > Development_-delen av Omarchy-menyen (`Super + Space`). Der finner du selvsagt _Ruby on Rails_, men også alle de tre store kjøretidsmiljøene for JavaScript (Node.js, Bun, Deno), samt populære PHP-rammeverk som Laravel og Symfony. Å, og Go, Rust, Python, Java, Elixir (med Phoenix), .NET, OCaml, Zig, Clojure og Scala finnes der også. Det er et veldig bredt utvalg!

De fleste av disse miljøene administreres av [Mise](https://mise.jdx.dev/). Det er et verktøy som lar deg installere og kjøre flere versjoner av et programmeringsspråk på samme maskin. Det er som rbenv eller rvm for Ruby eller virtualenv for Python, men det fungerer for en hel haug med forskjellige miljøer.

For å installere for eksempel Ruby selv kjører du `mise use -g ruby`, som både installerer Ruby og angir den som global standard. Eller, hvis prosjektet ditt har en `.ruby-version`-fil, kan du bare kjøre `mise i` i roten av det prosjektet.

Mise administrerer bare kjøretidsmiljøene du setter opp fra _Install > Development_ eller med `mise use` selv; Omarchy installerer ingenting gjennom det på egen hånd. `omarchy update` oppdaterer dem sammen med resten av Omarchy, og `mup`-aliaset oppdaterer bare Mise-administrerte verktøy.

## Forhåndsinstallerte CLI-verktøy

`uv`, Node.js og `playwright-cli` (for at agenter skal kunne styre en nettleser, med den installerte Chrome) leveres installert som pakker, og `omarchy update` holder dem oppdatert sammen med resten av systemet. [Hunk](https://github.com/modem-dev/hunk) og CLI-ene for GitHub, Basecamp, Cloudflare og HEY er bare ett valg unna under _Install > CLI_, og [kodeagenter](32-ai.md) under _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) trenger knapt noen introduksjon. Det lar deg kjøre isolerte containere, og Omarchy installerer alt som trengs for å kjøre det godt, inkludert selve Docker og [Docker Compose](https://docs.docker.com/compose/).

På kommandolinjen kjører du Docker med `sudo`: `sudo docker ps`, `sudo docker compose up`. De grafiske verktøyene som snakker med Docker, som [Windows VM](24-windows-vm.md), ber om autorisasjon når de trenger det.

Det er fordi brukeren din som standard *ikke* er i `docker`-gruppen. Den gruppen er i praksis passordløs root: alt i den kan kjøre `docker run -v /:/host` og ta over maskinen, så ett enkelt ondsinnet skript eller en avhengighet som kjører som deg, ville ellers vært én kommando unna root.

Hvis du vil ha bekvemmeligheten ved å kjøre Docker uten `sudo` og forstår avveiningen, aktiverer du det fra _Setup > Security > Sudoless Docker_ (eller kjører `omarchy security sudoless docker`), som legger deg til i `docker`-gruppen etter en advarsel. Da fungerer vanlig `docker` og `d`-aliaset uten `sudo`.

Du kan sette opp de vanlige databasene for lokal utvikling i Docker med _Install > Development > Docker DB_ i Omarchy-menyen.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) er `gh`, til å jobbe med repoer, issues og pull requests fra terminalen. _Setup > Git_ installerer det når du velger å logge inn på GitHub der: det åpner GitHubs side for nytt token med datamaskinens navn og de riktige tilgangene ferdig utfylt, så du bare trenger å generere tokenet og lime det inn igjen. Eller installer det for seg selv fra _Install > CLI > GitHub_. Da kloner `gh repo clone org/repo` et repo; kjør `gh --help` for å utforske kommandoene.

[Lazygit](29-tuis.md#lazygit) er forhåndsinstallert for å jobbe med selve Git.
