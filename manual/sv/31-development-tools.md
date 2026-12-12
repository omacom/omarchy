# Utvecklingsverktyg

Omarchy är skapat för programmering. Det här kapitlet går igenom redigerarna, språkmiljöerna, Docker och Git-verktygen som antingen redan är installerade eller bara är ett val bort i Omarchy-menyn.

## Alternativa redigerare

Omarchy levereras med [Plain](20-guis.md#plain) som standardredigerare på nya installationer och [Neovim](30-neovim.md) förinstallerat, men om du vill ha något lite mer mainstream och bekant öppnar du Omarchy-menyn (`Super + Space`) och tittar på alternativen under _Install > Editor_: VSCode, Grok Build (tidigare Cursor), Zed, Sublime Text, Helix, Vim och Emacs.

Om du inte hittar det du letar efter kan du kolla under _Install > Package_ för att se om det finns ett Arch-paket för det, och om inte, prova _Install > AUR_ för att söka i AUR, Arch User Repository med paket skapade av communityn. Se [andra paket](17-other-packages.md).

Den ursprungliga `vi`-redigeraren finns också tillgänglig direkt från start. Kör `vi filename` för att redigera en fil i terminalen.

Temamatchning erbjuds för `VSCode`, `Grok Build`, `VSCodium` och `Helix`.

Du kan ställa in systemets standardredigerare under _Setup > Defaults > Editor_.

## Miljö

Omarchy har stöd för att sätta upp en hel uppsjö utvecklingsmiljöer via avsnittet _Install > Development_ i Omarchy-menyn (`Super + Space`). Där hittar du såklart _Ruby on Rails_, men också alla tre stora runtime-miljöerna för JavaScript (Node.js, Bun, Deno), liksom populära PHP-ramverk som Laravel och Symfony. Åh, och det finns Go, Rust, Python, Java, Elixir (med Phoenix), .NET, OCaml, Zig, Clojure och Scala också. Det är ett väldigt brett urval!

Majoriteten av dessa miljöer hanteras av [Mise](https://mise.jdx.dev/). Det är ett verktyg som låter dig installera och köra flera versioner av ett programmeringsspråk på samma maskin. Det är som rbenv eller rvm för Ruby eller virtualenv för Python, fast det fungerar för en mängd olika miljöer.

För att installera till exempel Ruby själv kör du `mise use -g ruby`, vilket både installerar Ruby och sätter den som globalt standardval. Eller, om ditt projekt har en `.ruby-version`-fil, kan du bara köra `mise i` i projektets rot.

Mise hanterar bara de runtime-miljöer du sätter upp från _Install > Development_ eller själv med `mise use`; Omarchy installerar ingenting via det på egen hand. `omarchy update` uppdaterar dem tillsammans med resten av Omarchy, och aliaset `mup` uppdaterar bara Mise-hanterade verktyg.

## Förinstallerade CLI-verktyg

`uv`, Node.js och `playwright-cli` (för att agenter ska kunna styra en webbläsare, med den installerade Chrome) kommer installerade som paket, och `omarchy update` håller dem uppdaterade tillsammans med resten av systemet. [Hunk](https://github.com/modem-dev/hunk) och CLI:erna för GitHub, Basecamp, Cloudflare och HEY finns ett val bort under _Install > CLI_, och [kodningsagenter](32-ai.md) under _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) behöver knappast någon introduktion. Det låter dig köra isolerade containers, och Omarchy installerar allt som behövs för att köra det bra, inklusive själva Docker och [Docker Compose](https://docs.docker.com/compose/).

På kommandoraden kör du Docker med `sudo`: `sudo docker ps`, `sudo docker compose up`. De grafiska verktygen som pratar med Docker, som [Windows VM](24-windows-vm.md), ber om auktorisering när de behöver det.

Det beror på att din användare som standard *inte* ingår i gruppen `docker`. Den gruppen är i praktiken root utan lösenord: allt i den kan köra `docker run -v /:/host` och ta över maskinen, så ett enda skurkaktigt skript eller beroende som körs som du skulle annars vara ett enda kommando från root.

Om du vill ha bekvämligheten att köra Docker utan `sudo` och förstår avvägningen kan du aktivera det från _Setup > Security > Sudoless Docker_ (eller köra `omarchy security sudoless docker`), vilket lägger till dig i gruppen `docker` efter en varning. Då fungerar vanlig `docker` och aliaset `d` utan `sudo`.

Du kan sätta upp de vanliga databaserna för lokal utveckling i Docker med _Install > Development > Docker DB_ i Omarchy-menyn.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) är `gh`, för att arbeta med repositories, issues och pull requests från terminalen. _Setup > Git_ installerar det när du väljer att logga in på GitHub där: det öppnar GitHubs sida för ny token med din dators namn och rätt scopes ifyllda, så du bara behöver generera token och klistra in den tillbaka. Eller installera det för sig från _Install > CLI > GitHub_. Sedan klonar `gh repo clone org/repo` ett repository; kör `gh --help` för att utforska dess kommandon.

[Lazygit](29-tuis.md#lazygit) är förinstallerat för att arbeta med själva Git.
