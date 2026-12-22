# Udviklingsværktøjer

Omarchy er lavet til programmering. Dette kapitel dækker editorerne, sprogmiljøerne, Docker og Git-værktøjerne, der enten allerede er installeret eller kun er ét valg væk i Omarchy-menuen.

## Alternative editorer

Omarchy leveres med [Plain](20-guis.md#plain) som standardeditor på nye installationer og [Neovim](30-neovim.md) forudinstalleret, men hvis du gerne vil have noget lidt mere mainstream og velkendt, så åbn Omarchy-menuen (`Super + Space`), og se mulighederne under _Install > Editor_: VSCode, Grok Build (tidligere Cursor), Zed, Sublime Text, Helix, Vim og Emacs.

Hvis du ikke finder det, du leder efter, så tjek _Install > Package_ for at se, om der findes en Arch-pakke til det, og hvis ikke, så prøv _Install > AUR_ for at tjekke AUR, Arch User Repository med pakker lavet af fællesskabet. Se [andre pakker](17-other-packages.md).

Den oprindelige `vi`-editor er også tilgængelig fra start. Kør `vi filename` for at redigere en fil i terminalen.

Tematilpasning tilbydes til `VSCode`, `Grok Build`, `VSCodium` og `Helix`.

Du kan indstille den systemomfattende standardeditor under _Setup > Defaults > Editor_.

## Miljø

Omarchy understøtter opsætning af en hel række udviklingsmiljøer via afsnittet _Install > Development_ i Omarchy-menuen (`Super + Space`). Du finder selvfølgelig _Ruby on Rails_, men også alle tre store runtimes til JavaScript (Node.js, Bun, Deno) samt populære PHP-frameworks som Laravel og Symfony. Åh, og der er også Go, Rust, Python, Java, Elixir (med Phoenix), .NET, OCaml, Zig, Clojure og Scala. Det er et meget bredt udvalg!

Størstedelen af disse miljøer administreres af [Mise](https://mise.jdx.dev/). Det er et værktøj, der lader dig installere og køre flere versioner af et programmeringssprog på samme maskine. Det er ligesom rbenv eller rvm til Ruby eller virtualenv til Python, men det virker til en masse forskellige miljøer.

For selv at installere f.eks. Ruby skal du køre `mise use -g ruby`, som både installerer Ruby og indstiller det som globalt standardvalg. Eller, hvis dit projekt har en `.ruby-version`-fil, kan du bare køre `mise i` i roden af det projekt.

Mise administrerer kun de runtimes, du sætter op fra _Install > Development_ eller selv med `mise use`; Omarchy installerer ikke noget gennem det på egen hånd. `omarchy update` opdaterer dem sammen med resten af Omarchy, og `mup`-aliasset opdaterer kun Mise-administrerede værktøjer.

## Forudinstallerede CLI-værktøjer

`uv`, Node.js og `playwright-cli` (så agenter kan styre en browser ved hjælp af den installerede Chrome) leveres installeret som pakker, og `omarchy update` holder dem opdaterede sammen med resten af systemet. [Hunk](https://github.com/modem-dev/hunk) og CLI'erne til GitHub, Basecamp, Cloudflare og HEY er ét valg væk under _Install > CLI_, og [kodningsagenter](32-ai.md) under _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) behøver næppe nogen introduktion. Det lader dig køre isolerede containere, og Omarchy installerer alt, hvad der skal til for at køre det godt, herunder selve Docker og [Docker Compose](https://docs.docker.com/compose/).

På kommandolinjen kører du Docker med `sudo`: `sudo docker ps`, `sudo docker compose up`. De grafiske værktøjer, der taler med Docker, som f.eks. [Windows VM](24-windows-vm.md), beder om autorisation, når de har brug for det.

Det skyldes, at din bruger som standard *ikke* er i `docker`-gruppen. Den gruppe er reelt root uden adgangskode: alt i den kan køre `docker run -v /:/host` og overtage maskinen, så et enkelt ondsindet script eller en enkelt afhængighed, der kører som dig, ellers ville være én kommando fra root.

Hvis du vil have bekvemmeligheden ved at køre Docker uden `sudo` og forstår kompromiset, så aktivér det fra _Setup > Security > Sudoless Docker_ (eller kør `omarchy security sudoless docker`), som tilføjer dig til `docker`-gruppen efter en advarsel. Derefter virker almindelig `docker` og `d`-aliasset uden `sudo`.

Du kan sætte de almindelige databaser til lokal udvikling op i Docker ved hjælp af _Install > Development > Docker DB_ i Omarchy-menuen.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) er `gh`, til at arbejde med repositories, issues og pull requests fra terminalen. _Setup > Git_ installerer det, når du vælger at logge ind på GitHub der: det åbner GitHubs nye token-side med din computers navn og de rigtige scopes udfyldt, så du kun skal generere tokenet og indsætte det igen. Eller installér det for sig selv fra _Install > CLI > GitHub_. Derefter kloner `gh repo clone org/repo` et repository; kør `gh --help` for at udforske dets kommandoer.

[Lazygit](29-tuis.md#lazygit) er forudinstalleret til at arbejde med selve Git.
