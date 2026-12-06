# Ontwikkeltools

Omarchy is gemaakt om te programmeren. Dit hoofdstuk behandelt de editors, taalomgevingen, Docker en Git-tools die al geïnstalleerd zijn of met één keuze te installeren zijn in het Omarchy-menu.

## Alternatieve editors

Omarchy wordt geleverd met [Plain](20-guis.md#plain) als de standaardeditor op nieuwe installaties en met [Neovim](30-neovim.md) vooraf geïnstalleerd, maar als je liever iets gangbaarders en vertrouwders wilt, open dan het Omarchy-menu (`Super + Space`) en bekijk de opties onder _Install > Editor_: VSCode, Grok Build (voorheen Cursor), Zed, Sublime Text, Helix, Vim en Emacs.

Als je niet vindt wat je zoekt, kijk dan onder _Install > Package_ of er een Arch-pakket voor bestaat, en zo niet, probeer dan _Install > AUR_ om de AUR te raadplegen, de Arch User Repository met door de community gemaakte pakketten. Zie [andere pakketten](17-other-packages.md).

De originele `vi`-editor is ook direct beschikbaar. Voer `vi filename` uit om een bestand in de terminal te bewerken.

Thema-afstemming wordt aangeboden voor `VSCode`, `Grok Build`, `VSCodium` en `Helix`.

Je kunt de systeembrede standaardeditor instellen onder _Setup > Defaults > Editor_.

## Omgeving

Omarchy ondersteunt het instellen van een hele reeks ontwikkelomgevingen via het onderdeel _Install > Development_ van het Omarchy-menu (`Super + Space`). Je vindt er natuurlijk _Ruby on Rails_, maar ook alle drie de grote runtimes voor JavaScript (Node.js, Bun, Deno), evenals populaire PHP-frameworks zoals Laravel en Symfony. Oh, en er is ook Go, Rust, Python, Java, Elixir (met Phoenix), .NET, OCaml, Zig, Clojure en Scala. Het is een zeer brede selectie!

De meeste van deze omgevingen worden beheerd door [Mise](https://mise.jdx.dev/). Het is een tool waarmee je meerdere versies van een programmeertaal op dezelfde machine kunt installeren en draaien. Het is net als rbenv of rvm voor Ruby of virtualenv voor Python, maar het werkt voor een heleboel verschillende omgevingen.

Om bijvoorbeeld Ruby zelf te installeren, voer je `mise use -g ruby` uit, waarmee Ruby zowel wordt geïnstalleerd als de globale standaard wordt. Of, als je project een `.ruby-version`-bestand heeft, kun je gewoon `mise i` uitvoeren in de hoofdmap van dat project.

Mise beheert alleen de runtimes die je zelf instelt via _Install > Development_ of met `mise use`; Omarchy installeert er uit zichzelf niets mee. `omarchy update` werkt ze bij samen met de rest van Omarchy, en de `mup`-alias werkt alleen door Mise beheerde tools bij.

## Vooraf geïnstalleerde CLI-tools

`uv`, Node.js en `playwright-cli` (zodat agents een browser kunnen aansturen, met de geïnstalleerde Chrome) worden geïnstalleerd als pakketten, en `omarchy update` houdt ze up-to-date met de rest van het systeem. [Hunk](https://github.com/modem-dev/hunk) en de CLI's van GitHub, Basecamp, Cloudflare en HEY zijn met één keuze te installeren onder _Install > CLI_, en [coding agents](32-ai.md) onder _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) behoeft nauwelijks introductie. Hiermee kun je geïsoleerde containers draaien, en Omarchy installeert alles wat nodig is om het goed te laten draaien, inclusief Docker zelf en [Docker Compose](https://docs.docker.com/compose/).

Op de commandoregel draai je Docker met `sudo`: `sudo docker ps`, `sudo docker compose up`. De grafische tools die met Docker praten, zoals de [Windows VM](24-windows-vm.md), vragen om autorisatie wanneer ze die nodig hebben.

Dat komt doordat je gebruiker standaard *niet* in de `docker`-groep zit. Die groep is in feite root zonder wachtwoord: alles wat erin zit, kan `docker run -v /:/host` uitvoeren en de machine overnemen, dus één enkel malafide script of dependency dat als jou draait, zou anders maar één commando verwijderd zijn van root.

Als je het gemak wilt van Docker draaien zonder `sudo` en de keerzijde begrijpt, schakel het dan in via _Setup > Security > Sudoless Docker_ (of voer `omarchy setup security sudoless docker` uit), waarmee je na een waarschuwing aan de `docker`-groep wordt toegevoegd. Daarna werken gewoon `docker` en de `d`-alias zonder `sudo`.

Je kunt de gangbare databases voor lokale ontwikkeling in Docker instellen via _Install > Development > Docker DB_ in het Omarchy-menu.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) is `gh`, om vanuit de terminal met repositories, issues en pull requests te werken. _Setup > Git_ installeert het wanneer je ervoor kiest om je daar bij GitHub aan te melden: het opent de pagina van GitHub voor een nieuw token met de naam van je computer en de juiste scopes al ingevuld, zodat je alleen het token hoeft te genereren en terug te plakken. Of installeer het los via _Install > CLI > GitHub_. Daarna kloont `gh repo clone org/repo` een repository; voer `gh --help` uit om de commando's te verkennen.

[Lazygit](29-tuis.md#lazygit) is vooraf geïnstalleerd om met Git zelf te werken.
