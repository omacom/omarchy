# Spel

Omarchy är inte bara för _pRoDUcTiVItY_, det är också för att ha kul, och vad är roligare än att spela? Omarchy levereras med en hel svit spelalternativ — Steam och RetroArch för native- och retrospel, Epic Games Launcher, Battle.net, Lutris och Heroic för butiker utanför Steam, Moonlight för PC-streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW för molnet, plus den evigt aktuella Minecraft.

Tack vare Valves otroliga arbete med [proton-kompatibilitetslagret](https://en.wikipedia.org/wiki/Proton_(software)) finns det nu tiotusentals spelbara moderna spel på Linux. Åh, och visste du att [Steam Deck](https://store.steampowered.com/steamdeck/) faktiskt kör Arch!

Alla spelinstallationsprogram finns under _Install > Gaming_ i Omarchy-menyn (`Super + Space`). Om du någon gång vill ångra ett, använd _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris och Heroic erbjuds endast på x86-maskiner.

Medan ett spel har fokus håller sig muspekaren undan: den döljs efter ett par sekunders stillastående och kommer tillbaka när du rör musen. Praktiskt när du spelar med en handkontroll.

## Steam

Installera [Steam](https://store.steampowered.com/) genom att välja _Install > Gaming > Steam_ i Omarchy-menyn (`Super + Space`).

När du har installerat det kan du starta Steam med `Super + Space`.

Observera att Steam kan ta 10-20 sekunder att starta, och det ger ingen visuell feedback på att det laddar.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installera [Epic Games Launcher](https://launcher.epicgames.com/) genom att välja _Install > Gaming > Epic Games_ i Omarchy-menyn (`Super + Space`).

### Fortnite

Fortnite körs på Omarchy i Epics Linux-beta, på Intel- och AMD-datorer med Secure Boot konfigurerat:

1. Konfigurera [Secure Boot](48-security.md#secure-boot).
2. Installera Epic Games Launcher, logga in och installera Fortnite.
3. Starta Fortnite och följ eventuella anvisningar från Easy Anti-Cheat.

Turneringar är ännu inte tillgängliga i Linux-betan. Se [Epics FAQ om Linux-betan](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installera [RetroArch](https://www.retroarch.com/) genom att välja _Install > Gaming > RetroArch_ i Omarchy-menyn (`Super + Space`). Det levereras med den fullständiga uppsättningen libretro-kärnor, så alla klassiska system täcks.

RetroArch är helt förkonfigurerat med den vackra CRT Royale-shadern för den perfekta retrolooken. Dess meny är en solnedgång i pixelgrafik över ett neonrutnät, ritad i ditt aktuella temas färger, med omslagsbilder bredvid varje spel när du har skannat dina ROMs. Byt tema och menyn följer med nästa gång du startar RetroArch.

För att komma igång:

1. Lägg dina BIOS-filer i `~/Games/bios` och dina ROMs i `~/Games/roms`.
2. Starta RetroArch med `Super + Space` och skriv `retro`.
3. Skanna katalogen `~/Games/roms` så är du redo att spela.

Du kan också ge ett favoritspel en egen post i programstartaren med _Install > Gaming > RetroArch Game Launcher_, där du kan välja en kärna och en ROM och hoppa rakt in i spelet från `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installera webbappen Xbox Cloud Gaming genom att välja _Install > Gaming > Xbox Cloud Gaming_ i Omarchy-menyn (`Super + Space`). Det är "bara" en webbapp för tjänsten, men den startar snabbt och körs utmärkt i 1080p.

Där tjänsten är tillgänglig streamas Fortnite gratis med ett Microsoft-konto, och Game Pass-abonnemang med molnspel öppnar upp resten av katalogen.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installera molnspeltjänsten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) genom att välja _Install > Gaming > NVIDIA GeForce NOW_ i Omarchy-menyn (`Super + Space`). Ännu ett utmärkt sätt att spela titlar som inte är tillgängliga native på Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installera Minecraft genom att välja _Install > Gaming > Minecraft_ i Omarchy-menyn (`Super + Space`).

Precis som med Steam: observera att det kan dröja ett tag efter inloggning eller start innan nästa skärm visas, och du får ingen feedback medan du väntar.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-kontroller

Xbox-kontroller bara fungerar. Anslut en med en USB-kabel eller parkoppla den via Bluetooth (`Super + Ctrl + B`).

Om en trådlös kontroll fortsätter blinka efter parkoppling, kör _Install > Gaming > Xbox Controllers_ i Omarchy-menyn (`Super + Space`) om den finns där, glöm sedan kontrollen och parkoppla den igen. Andra Bluetooth-enheter kan också behöva parkopplas igen.

Om du har installerat en annan kernel eller hållit tillbaka Omarchys kernel från uppdateringar lägger _Install > Gaming > Xbox Controllers_ till Bluetooth-stöd för användning med Secure Boot avstängt. För att byta till den signerade drivrutinen, gå tillbaka till bara Omarchys kernel, låt den uppdatera och kör sedan `omarchy install gaming xbox-controllers`.

## Moonlight (Spelstreaming från en PC)

Installera [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) genom att välja _Install > Gaming > Moonlight_ i Omarchy-menyn (`Super + Space`), så kan du streama spel från en Windows-PC som kör [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Om båda maskinerna är trådanslutna känns streamen lokal. Ställ in native-upplösning, 120Hz och maximal bitrate, så kan du spela spel som bara finns för Windows, som Valorant eller Call of Duty, från ditt Omarchy-skrivbord.

Du kan också förvandla en Omarchy-maskin till värd genom att köra `omarchy install service sunshine`, vilket installerar Sunshine och öppnar Moonlights streamingportar för ditt LAN och Tailscale.

## Battle.net

Installera [Battle.net](https://eu.shop.battle.net/en-us) genom att välja _Install > Gaming > Battle.net_ i Omarchy-menyn (`Super + Space`). Det ger dig titlar som Diablo, Starcraft och World of Warcraft som en fristående installation som körs under GE-Proton — ingen Steam, Lutris eller Heroic behövs.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-spel)

Installera [Lutris](https://lutris.net/) genom att välja _Install > Gaming > Lutris_ i Omarchy-menyn (`Super + Space`). Lutris är sättet att spela Windows-spel från butiker som EA och Ubisoft Connect som inte har något eget installationsprogram ovan.

Installationen är lite bökig och ser ibland ut som om ingenting händer — ha bara tålamod, den arbetar i bakgrunden.

## Heroic Launcher

Installera [Heroic Launcher](https://heroicgameslauncher.com/) genom att välja _Install > Gaming > Heroic Launcher_ i Omarchy-menyn (`Super + Space`). Heroic är en launcher med öppen källkod för spel från GOG och Amazon Prime Gaming, och den kan också köra ditt Epic Games-bibliotek.

Precis som Lutris kan den kännas långsam och bökig när den installerar spel. Ge den tid.
