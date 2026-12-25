# Ontwikkeltools

Omarchy is gemaakt om te programmeren. Dit hoofdstuk behandelt de editors, taalomgevingen, Docker en Git-tools die al zijn geïnstalleerd of één keuze verwijderd zijn in het Omarchy-menu.

## Alternatieve editors

Omarchy wordt geleverd met [Plain](20-guis.md#plain) als de standaardeditor op nieuwe installaties en [Neovim](30-neovim.md) vooraf geïnstalleerd, maar als je iets gangbaarders en vertrouwders wilt, open dan het Omarchy-menu (`Super + Space`) en bekijk de opties onder _Install > Editor_: VSCode, Grok Build (voorheen Cursor), Zed, Sublime Text, Helix, Vim en Emacs.

Als je niet vindt wat je zoekt, kijk dan bij _Install > Package_ om te zien of er een Arch-pakket voor is, en zo niet, probeer dan _Install > AUR_ om de AUR te controleren, de Arch User Repository met door de community gemaakte pakketten. Zie [andere pakketten](17-other-packages.md).

De originele `vi`-editor is ook direct uit de doos beschikbaar. Voer `vi filename` uit om een bestand in de terminal te bewerken.

Thema-afstemming wordt aangeboden voor `VSCode`, `Grok Build`, `VSCodium` en `Helix`.

Je kunt de systeembrede standaardeditor instellen onder _Setup > Defaults > Editor_.

## Omgeving

Omarchy ondersteunt het opzetten van een hele reeks ontwikkelomgevingen via het gedeelte _Install > Development_ van het Omarchy-menu (`Super + Space`). Je vindt er natuurlijk _Ruby on Rails_, maar ook alle drie de grote runtimes voor JavaScript (Node.js, Bun, Deno), evenals populaire PHP-frameworks zoals Laravel en Symfony. Oh, en er is ook Go, Rust, Python, Java, Elixir (met Phoenix), .NET, OCaml, Zig, Clojure en Scala. Het is een zeer brede selectie!

Het merendeel van deze omgevingen wordt beheerd door [Mise](https://mise.jdx.dev/). Het is een tool waarmee je meerdere versies van een programmeertaal op dezelfde machine kunt installeren en uitvoeren. Het is net als rbenv of rvm voor Ruby of virtualenv voor Python, maar het werkt voor een heleboel verschillende omgevingen.

Om bijvoorbeeld Ruby zelf te installeren, voer je `mise use -g ruby` uit, waarmee Ruby zowel wordt geïnstalleerd als wordt ingesteld als de globale standaard. Of, als je project een `.ruby-version`-bestand heeft, kun je gewoon `mise i` uitvoeren in de hoofdmap van dat project.

Mise beheert alleen de runtimes die je opzet vanuit _Install > Development_ of zelf met `mise use`; Omarchy installeert er uit zichzelf niets via. `omarchy update` werkt ze bij samen met de rest van Omarchy, en de `mup`-alias werkt alleen door Mise beheerde tools bij.

## Vooraf geïnstalleerde CLI-tools

`uv`, Node.js en `playwright-cli` (zodat agents een browser kunnen aansturen, met de geïnstalleerde Chrome) worden als pakketten geïnstalleerd geleverd, en `omarchy update` houdt ze up-to-date samen met de rest van het systeem. [Hunk](https://github.com/modem-dev/hunk) en de GitHub-, Basecamp-, Cloudflare- en HEY-CLI's zijn één keuze verwijderd onder _Install > CLI_, en [coderingsagents](32-ai.md) onder _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) behoeft nauwelijks introductie. Hiermee kun je geïsoleerde containers uitvoeren, en Omarchy installeert alles wat nodig is om het goed te laten werken, inclusief Docker zelf en [Docker Compose](https://docs.docker.com/compose/).

Op de commandline voer je Docker uit met `sudo`: `sudo docker ps`, `sudo docker compose up`. De grafische tools die met Docker praten, zoals de [Windows VM](24-windows-vm.md), vragen om autorisatie wanneer ze die nodig hebben.

Dat komt doordat je gebruiker standaard *niet* in de `docker`-groep zit. Die groep is in feite root zonder wachtwoord: alles wat erin zit kan `docker run -v /:/host` uitvoeren en de machine overnemen, dus een enkel kwaadaardig script of een dependency die als jou draait, zou anders maar één commando van root verwijderd zijn.

Als je het gemak wilt van Docker uitvoeren zonder `sudo` en de afweging begrijpt, schakel het dan in via _Setup > Security > Sudoless Docker_ (of voer `omarchy security sudoless docker` uit), waarmee je na een waarschuwing wordt toegevoegd aan de `docker`-groep. Daarna werken gewone `docker` en de `d`-alias zonder `sudo`.

Je kunt de gangbare databases voor lokale ontwikkeling in Docker opzetten met _Install > Development > Docker DB_ in het Omarchy-menu.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) is `gh`, om vanuit de terminal met repositories, issues en pull requests te werken. _Setup > Git_ installeert het wanneer je ervoor kiest om je daar bij GitHub aan te melden: het opent de nieuwe tokenpagina van GitHub met de naam van je computer en de juiste scopes al ingevuld, dus je hoeft alleen de token te genereren en terug te plakken. Of installeer het afzonderlijk via _Install > CLI > GitHub_. Daarna kloont `gh repo clone org/repo` een repository; voer `gh --help` uit om de commando's ervan te verkennen.

[Lazygit](29-tuis.md#lazygit) is vooraf geïnstalleerd om met Git zelf te werken.
