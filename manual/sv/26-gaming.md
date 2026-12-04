# Spelande

Omarchy är inte bara för _pRoDUcTiVItY_, det är också till för att ha kul, och vad är roligare än att spela? Omarchy levereras med en hel svit av spelalternativ — Steam och RetroArch för native- och retrospel, Epic Games Launcher, Battle.net, Lutris och Heroic för butiker utanför Steam, Moonlight för PC-streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW för molnet, plus det tidlösa Minecraft.

Tack vare Valves otroliga arbete med [Proton-kompatibilitetslagret](https://en.wikipedia.org/wiki/Proton_(software)) finns det nu tiotusentals spelbara moderna spel på Linux. Åh, och visste du att [Steam Deck](https://store.steampowered.com/steamdeck/) faktiskt kör Arch!

Alla spelinstallatörer finns under _Install > Gaming_ i Omarchy-menyn (`Super + Space`). Om du någonsin vill ångra en använder du _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris och Heroic erbjuds endast på x86-maskiner.

Medan ett spel har fokus håller sig muspekaren ur vägen: den döljs efter ett par sekunder om den står stilla, och kommer tillbaka när du rör musen. Smidigt när du spelar med en handkontroll.

## Steam

Installera [Steam](https://store.steampowered.com/) genom att välja _Install > Gaming > Steam_ i Omarchy-menyn (`Super + Space`).

När du har installerat det kan du starta Steam med `Super + Space`.

Observera att Steam kan ta 10-20 sekunder att starta, och att det inte ger någon visuell återkoppling om att det laddar.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installera [Epic Games Launcher](https://launcher.epicgames.com/) genom att välja _Install > Gaming > Epic Games_ i Omarchy-menyn (`Super + Space`). Det här är Epics egen native-startare för Linux, fortfarande i förhandsversion, och den ställer in Proton på egen hand första gången ett Windows-spel behöver det. Spel som förlitar sig på anti-cheat, som Fortnite, körs inte på Linux ännu.

## RetroArch

Installera [RetroArch](https://www.retroarch.com/) genom att välja _Install > Gaming > RetroArch_ i Omarchy-menyn (`Super + Space`). Det levereras med hela uppsättningen libretro-cores, så alla klassiska system täcks.

RetroArch är helt förkonfigurerat med den vackra CRT Royale-shadern för den perfekta retrolooken. Menyn är en solnedgång i pixelgrafik över ett neonrutnät, ritad i färgerna från ditt nuvarande tema, med omslagsgrafik bredvid varje spel när du har skannat dina ROMs. Byt tema så följer menyn med nästa gång du startar RetroArch.

För att komma igång:

1. Lägg dina BIOS-filer i `~/Games/bios` och dina ROMs i `~/Games/roms`.
2. Starta RetroArch med `Super + Space` och skriv `retro`.
3. Skanna katalogen `~/Games/roms`, så är du redo att spela.

Du kan också ge ett favoritspel en egen post i appstartaren med _Install > Gaming > RetroArch Game Launcher_, där du kan välja en core och en ROM och hoppa rakt in i spelet från `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installera webbappen för Xbox Cloud Gaming genom att välja _Install > Gaming > Xbox Cloud Gaming_ i Omarchy-menyn (`Super + Space`). Den är "bara" en webbapp för tjänsten, men den startar snabbt och körs utmärkt i 1080p.

Om du redan har Xbox Game Pass är det här ett gediget sätt att spela Fortnite och andra titlar som du inte kan köra native på Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installera molnspelstjänsten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) genom att välja _Install > Gaming > NVIDIA GeForce NOW_ i Omarchy-menyn (`Super + Space`). Ännu ett bra sätt att spela titlar som inte finns tillgängliga native på Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installera Minecraft genom att välja _Install > Gaming > Minecraft_ i Omarchy-menyn (`Super + Space`).

Precis som med Steam bör du observera att det kan ta ett tag efter inloggning eller uppstart innan nästa skärm visas, och att du inte får någon återkoppling medan du väntar.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Installera stöd för Xbox-kontroller via Bluetooth genom att välja _Install > Gaming > Xbox Controllers_ i Omarchy-menyn (`Super + Space`). Para ihop kontrollerna via Bluetooth (`Super + Ctrl + B`), så fungerar de i alla dina spel. Du behöver inte detta om du bara kopplar in kontrollen med en USB-C-kabel.

## Moonlight (Game streaming from a PC)

Installera [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) genom att välja _Install > Gaming > Moonlight_ i Omarchy-menyn (`Super + Space`), så kan du streama spel från en Windows-PC som kör [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Om både din Omarchy-maskin och den fjärranslutna speldatorn är trådanslutna går upplevelsen inte att skilja från att spela lokalt. Skruva upp upplösningen till native, ställ uppdateringsfrekvensen på 120Hz och maxa bitraten — det här är det bästa sättet att spela tävlingsinriktade shooters som Fortnite på Linux.

Du kan också göra en Omarchy-maskin till värd genom att köra `omarchy install service sunshine`, vilket installerar Sunshine och öppnar Moonlights streamingportar för ditt LAN och Tailscale.

## Battle.net

Installera [Battle.net](https://eu.shop.battle.net/en-us) genom att välja _Install > Gaming > Battle.net_ i Omarchy-menyn (`Super + Space`). Det här ger dig titlar som Diablo, Starcraft och World of Warcraft som en fristående installation som körs under GE-Proton — ingen Steam, Lutris eller Heroic behövs.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Installera [Lutris](https://lutris.net/) genom att välja _Install > Gaming > Lutris_ i Omarchy-menyn (`Super + Space`). Lutris är sättet att spela Windows-spel från butiker som EA och Ubisoft Connect som inte har någon egen installatör ovan.

Installationen är lite janky och ser ibland ut som att ingenting händer — ha bara tålamod, den arbetar i bakgrunden.

## Heroic Launcher

Installera [Heroic Launcher](https://heroicgameslauncher.com/) genom att välja _Install > Gaming > Heroic Launcher_ i Omarchy-menyn (`Super + Space`). Heroic är en startare med öppen källkod för spel från GOG och Amazon Prime Gaming, och den kan också köra ditt Epic Games-bibliotek.

Precis som Lutris kan den kännas långsam och janky när den installerar spel. Ge den tid.
