# Utvecklingsverktyg

## Alternativa editorer

Omarchy levereras med Plain som standardeditor på nya installationer och [Neovim](https://neovim.io/) förinstallerat, men om du vill ha något lite mer mainstream och bekant kan du öppna Omarchy-menyn (`Super + Space`) och se alternativen under _Installera > Editor_. Vi har VSCode, Grok Build (tidigare Cursor), Zed, Sublime Text, Helix, Vim och Emacs listade där. Om du inte hittar det du letar efter, kolla _Installera > Paket_, och se om det inte finns i ett Arch-paket (och om inte, prova _Installera > AUR_ för att kolla i AUR).

Den ursprungliga `vi`-editorn finns också tillgänglig direkt från start. Kör `vi filename` för att redigera en fil i terminalen.

Temamatchning erbjuds för `VSCode`, `Grok Build`, `VSCodium` och `Helix`.

Du kan ange systemets standardeditor under `Setup > Defaults > Editor`.

## Miljö

Omarchy har stöd för att sätta upp en hel uppsättning utvecklingsmiljöer via avsnittet _Installera > Utveckling_ i Omarchy-menyn (`Super + Space`). Där hittar du förstås _Ruby on Rails_, men också alla tre stora körtidsmiljöerna för JavaScript (Node.js, Bun, Deno), liksom populära PHP-ramverk som Laravel och Symfony. Åh, och det finns Go, Rust, Python, Java, Elixir (med Phoenix), .NET, OCaml, Zig, Clojure och Scala också. Det är ett mycket brett urval!

De flesta av dessa miljöer hanteras av [Mise](https://mise.jdx.dev/). Det är ett verktyg som låter dig installera och köra flera versioner av ett programmeringsspråk på samma maskin. Det är som rbenv eller rvm för Ruby eller virtualenv för Python, men det fungerar för en mängd olika miljöer.

För att installera till exempel Ruby kör du `mise use -g ruby`, vilket både installerar Ruby och anger den som globalt standardval. Eller, om ditt projekt har en .ruby-version-fil, kan du bara köra `mise i` i roten av det projektet.

## Förinstallerade CLI-verktyg

`uv`, Node.js och `playwright-cli` (för att agenter ska kunna styra en webbläsare, med den installerade Chrome) kommer installerade som paket, och `omarchy update` håller dem aktuella tillsammans med resten av systemet. [Hunk](https://github.com/modem-dev/hunk) och CLI:erna för GitHub, Basecamp, Cloudflare och HEY finns ett val bort under _Installera > CLI_, och [kodningsagenter](17-ai.md) under _Installera > AI > CLI_.

mise hanterar bara de körtidsmiljöer du sätter upp från _Installera > Utveckling_; Omarchy installerar ingenting genom den på egen hand. Kör `omarchy update` för att uppdatera dem tillsammans med resten av Omarchy; aliaset `mup` uppdaterar bara mise-hanterade verktyg. För att lägga till ett annat verktyg i din egen konfiguration använder du `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) behöver knappast någon introduktion. Det låter dig köra isolerade containrar, och Omarchy installerar allt som behövs för att köra det bra, inklusive Docker självt och [Docker Compose](https://docs.docker.com/compose/).

Som standard är din användare *inte* i gruppen `docker`. Den gruppen är i praktiken root utan lösenord — allt i den kan köra `docker run -v /:/host` och ta över maskinen — så ett enda skurkaktigt skript eller beroende som körs som du skulle annars bara vara ett kommando från root. Så på kommandoraden kör du Docker med `sudo` (`sudo docker ps`, `sudo docker compose up`), och de grafiska verktygen som pratar med daemonen — Windows VM:en — ber om auktorisering när de behöver det. Om du vill ha tillbaka bekvämligheten med en grupplös uppsättning och förstår avvägningen, aktivera den från **Inställningar > Säkerhet > Sudoless Docker** (eller kör `omarchy-setup-security-sudoless-docker`), vilket lägger till dig i gruppen `docker` efter en varning; då fungerar vanlig `docker` och aliaset `d` utan `sudo` igen.

Du kan sätta upp de vanliga databaserna för lokal utveckling i Docker med _Installera > Utveckling > Docker DB_ i Omarchy-menyn.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) är `gh`, för att arbeta med repositorier, issues och pull requests från terminalen. _Inställningar > Git_ installerar det när du väljer att logga in på GitHub där: det öppnar GitHubs sida för nya tokens med din dators namn och rätt scopes redan ifyllda, så du bara behöver generera din token och klistra in den igen. Eller installera det för sig från _Installera > CLI > GitHub_. Sedan klonar `gh repo clone org/repo` ett repositorium; kör `gh --help` för att utforska dess kommandon.

[Lazygit](https://github.com/jesseduffield/lazygit) är förinstallerat för att arbeta med själva Git.
