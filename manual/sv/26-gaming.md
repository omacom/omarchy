# Spel

Omarchy är inte bara till för _pRoDUkTiViTeT_, det är också till för att ha kul, och vad är roligare än att spela? Omarchy levereras med en hel svit av spelalternativ — Steam och RetroArch för spel som körs inbyggt och retrospel, Epic Games Launcher, Battle.net, Lutris och Heroic för butiker utanför Steam, Moonlight för PC-streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW för molnet, plus tidlösa Minecraft.

Tack vare Valves otroliga arbete med [proton-kompatibilitetslagret](https://en.wikipedia.org/wiki/Proton_(software)) finns det nu tiotusentals spelbara moderna spel på Linux. Åh, och visste du att [Steam Deck](https://store.steampowered.com/steamdeck/) faktiskt kör Arch!

Alla spelinstallationsprogram finns under _Installera > Spel_ i Omarchy-menyn (`Super + Space`). Om du någonsin vill ångra en, använd _Ta bort > Spel_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris och Heroic erbjuds endast på x86-datorer.

Medan ett spel har fokus håller sig muspekaren undan: den döljs efter ett par sekunders stillastående och kommer tillbaka när du rör musen. Praktiskt när du spelar med en handkontroll.

## Steam

Installera [Steam](https://store.steampowered.com/) genom att välja _Installera > Spel > Steam_ från Omarchy-menyn (`Super + Space`).

Efter att du har installerat det kan du starta Steam med `Super + Space`.

Observera att Steam kan ta 10-20 sekunder att starta, och det kommer inte att ge någon visuell feedback på att det laddar.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installera [Epic Games Launcher](https://launcher.epicgames.com/) genom att välja _Installera > Spel > Epic Games_ från Omarchy-menyn (`Super + Space`).

### Fortnite

Fortnite körs på Omarchy i Epics Linux-beta, på Intel- och AMD-datorer med Secure Boot konfigurerat:

1. Konfigurera [Secure Boot](48-security.md#secure-boot).
2. Installera Epic Games Launcher, logga in och installera Fortnite.
3. Starta Fortnite och följ eventuella instruktioner från Easy Anti-Cheat.

Turneringar är ännu inte tillgängliga i Linux-betan. Se [Epics FAQ om Linux-betan](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installera [RetroArch](https://www.retroarch.com/) genom att välja _Installera > Spel > RetroArch_ från Omarchy-menyn (`Super + Space`). Det levereras med hela uppsättningen libretro-kärnor, så alla klassiska system täcks.

RetroArch är helt förkonfigurerat med den vackra CRT Royale-shadern för den perfekta retrolooken. Dess meny är en pixelkonst-solnedgång över ett neonrutnät, ritad i färgerna från ditt aktuella tema, med omslagsbilder bredvid varje spel när du har skannat dina ROM-filer. Byt tema så följer menyn efter nästa gång du startar RetroArch.

För att komma igång:

1. Lägg dina BIOS-filer i `~/Games/bios` och dina ROM-filer i `~/Games/roms`.
2. Starta RetroArch med `Super + Space` och skriv `retro`.
3. Skanna katalogen `~/Games/roms` så är du redo att spela.

Du kan också ge ett favoritspel en egen post i appstartaren med _Installera > Spel > RetroArch Game Launcher_, som låter dig välja en kärna och en ROM, och hoppa rakt in i spelet från `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installera webbappen Xbox Cloud Gaming genom att välja _Installera > Spel > Xbox Cloud Gaming_ från Omarchy-menyn (`Super + Space`). Den är "bara" en webbapp för tjänsten, men den startar snabbt och körs utmärkt i 1080p.

Där tjänsten är tillgänglig streamar Fortnite gratis med ett Microsoft-konto, och Game Pass-planer med molnspel låser upp resten av katalogen.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installera molnspeltjänsten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) genom att välja _Installera > Spel > NVIDIA GeForce NOW_ från Omarchy-menyn (`Super + Space`). Ännu ett utmärkt sätt att spela titlar som inte finns tillgängliga som inbyggda Linux-versioner.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installera Minecraft genom att välja _Installera > Spel > Minecraft_ från Omarchy-menyn (`Super + Space`).

Liksom Steam, observera att det kan ta en stund efter inloggning eller start innan nästa skärm visas, och du får ingen feedback medan du väntar.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox-handkontroller fungerar direkt. Anslut en med en USB-kabel, eller parkoppla den via Bluetooth (`Super + Ctrl + B`).

Om en trådlös handkontroll fortsätter blinka efter parkoppling, kör _Installera > Spel > Xbox Controllers_ från Omarchy-menyn (`Super + Space`) om den finns där, glöm sedan handkontrollen och parkoppla den igen. Andra Bluetooth-enheter kan också behöva parkopplas igen.

Om du har installerat en annan kärna eller hållit tillbaka Omarchys kärna från uppdateringar, lägger _Installera > Spel > Xbox Controllers_ till Bluetooth-stöd för användning med Secure Boot avstängt. För att byta till den signerade drivrutinen, gå tillbaka till bara Omarchys kärna, låt den uppdatera, kör sedan `omarchy install gaming xbox-controllers`.

## Spelverktyg

Installera MangoHud, Gamescope och GameMode i ett svep genom att välja _Installera > Spel > Gaming Tools_ från Omarchy-menyn (`Super + Space`). Använd dem från ett spels startalternativ i Steam eller en annan startare: `MANGOHUD=1 %command%` visar ett överlägg med FPS och bildtider, `gamemoderun %command%` ger spelet CPU-prioritet, och `gamescope -f -- %command%` kör det i sin egen mikrokompositor. Logga ut och in igen efter installationen så att GameMode kan tillämpa sina prioritetsökningar.

## Moonlight (Spelstreaming från en PC)

Installera [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) genom att välja _Installera > Spel > Moonlight_ från Omarchy-menyn (`Super + Space`), så kan du streama spel från en Windows-PC som kör [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Om båda maskinerna är trådbundna känns streamen lokal. Ställ in nativ upplösning, 120Hz och maximal bitrate, så kan du spela Windows-exklusiva spel som Valorant eller Call of Duty från ditt Omarchy-skrivbord.

Du kan också förvandla en Omarchy-maskin till värd genom att köra `omarchy install service sunshine`, som installerar Sunshine och öppnar Moonlight-streamingportarna för ditt LAN och Tailscale.

## Battle.net

Installera [Battle.net](https://eu.shop.battle.net/en-us) genom att välja _Installera > Spel > Battle.net_ från Omarchy-menyn (`Super + Space`). Det ger dig titlar som Diablo, Starcraft och World of Warcraft som en fristående installation som körs under GE-Proton — ingen Steam, Lutris eller Heroic behövs.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-spel)

Installera [Lutris](https://lutris.net/) genom att välja _Installera > Spel > Lutris_ från Omarchy-menyn (`Super + Space`). Lutris är sättet att spela Windows-spel från butiker som EA och Ubisoft Connect som inte har en egen installerare ovan.

Installationen är lite strulig och ser ibland ut som att ingenting händer — ha bara tålamod, den arbetar i bakgrunden.

## Heroic Launcher

Installera [Heroic Launcher](https://heroicgameslauncher.com/) genom att välja _Installera > Spel > Heroic Launcher_ från Omarchy-menyn (`Super + Space`). Heroic är en startare med öppen källkod för spel från GOG och Amazon Prime Gaming, och den kan också köra ditt Epic Games-bibliotek.

Liksom Lutris kan den kännas långsam och strulig medan spel installeras. Ge den tid.
