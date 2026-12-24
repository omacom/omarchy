# Spel

Omarchy är inte bara till för _pRoDUcTiVItY_, det är också till för att ha kul, och vad är roligare än att spela? Tack vare Valves otroliga arbete med [Proton-kompatibilitetslagret](https://en.wikipedia.org/wiki/Proton_(software)), som låter Windows-spel köras på Linux, finns det nu tiotusentals spelbara moderna spel här. Åh, och visste du att [Steam Deck](https://store.steampowered.com/steamdeck/) faktiskt kör Arch!

Varje spelinstallationsprogram finns under _Installera > Spel_ i Omarchy-menyn (`Super + Space`), och _Ta bort > Spel_ ångrar vilket som helst av dem. När det är installerat startar du vart och ett genom att skriva dess namn där, precis som med vilken annan app som helst.

| Installationsprogram | Vad det är till för | Maskiner |
| --- | --- | --- |
| [Steam](#steam) | Ditt Steam-bibliotek, med Windows-spel som körs via Proton | Alla |
| [Epic Games](#epic-games) | Epic Games Launcher, inklusive Fortnite | Endast x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Endast x86 |
| [Lutris](#lutris-windows-games) | Windows-spel från butiker som EA och Ubisoft Connect | Endast x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming och ditt Epic-bibliotek | Endast x86 |
| [RetroArch](#retroarch) | Emulering av de klassiska systemen | Alla |
| [Minecraft](#minecraft) | Minecraft | Endast x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Molnströmning från Microsoft | Alla |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Molnströmning från NVIDIA | Endast x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Strömning från din egen speldator | Alla |
| [Xbox Controllers](#xbox-controllers) | En lösning för trådlösa handkontroller som inte vill paras ihop | Alla |

Medan ett spel har fokus håller sig muspekaren undan: den döljs efter ett par sekunder av stillhet och kommer tillbaka när du rör musen. Praktiskt när du spelar med en handkontroll.

## Steam

Installera [Steam](https://store.steampowered.com/) med _Installera > Spel > Steam_.

Observera att Steam kan ta 10-20 sekunder att starta, och att det inte kommer att ge någon visuell återkoppling på att det laddar.

![Steam-butiken som körs på Omarchy](images/gaming-steam.webp)

## Epic Games

Installera [Epic Games Launcher](https://launcher.epicgames.com/) med _Installera > Spel > Epic Games_.

### Fortnite

Fortnite körs på Omarchy i Epics Linux-beta, på Intel- och AMD-datorer med Secure Boot konfigurerat:

1. Konfigurera [Secure Boot](49-security.md#secure-boot).
2. Installera Epic Games Launcher, logga in och installera Fortnite.
3. Starta Fortnite och följ eventuella uppmaningar från Easy Anti-Cheat.

Turneringar finns inte tillgängliga i Linux-betan ännu. Se [Epics FAQ om Linux-betan](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Installera [Battle.net](https://eu.shop.battle.net/en-us) med _Installera > Spel > Battle.net_. Det ger dig titlar som Diablo, Starcraft och World of Warcraft som en fristående installation som körs under GE-Proton (en community-version av Proton), så du behöver varken Steam, Lutris eller Heroic.

![StarCraft som körs via Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows-spel)

Installera [Lutris](https://lutris.net/) med _Installera > Spel > Lutris_. Lutris är sättet att spela Windows-spel från butiker som EA och Ubisoft Connect som inte har något eget installationsprogram här.

Installationen är lite knölig och ser ibland ut som om ingenting händer. Ha bara tålamod, det arbetar i bakgrunden.

## Heroic Launcher

Installera [Heroic Launcher](https://heroicgameslauncher.com/) med _Installera > Spel > Heroic Launcher_. Heroic är en startprogramvara med öppen källkod för spel från GOG och Amazon Prime Gaming, och den kan också köra ditt Epic Games-bibliotek.

Precis som Lutris kan den kännas långsam och knölig medan du installerar spel. Ge den tid.

## RetroArch

Installera [RetroArch](https://www.retroarch.com/) med _Installera > Spel > RetroArch_. Den levereras med hela uppsättningen libretro-kärnor (själva emulatorerna), så alla klassiska system täcks.

RetroArch är helt förkonfigurerat med den vackra CRT Royale-shadern för den perfekta retrolooken. Menyn är en solnedgång i pixelgrafik över ett neonrutnät, ritad i färgerna från ditt aktuella tema, med omslagsbilder bredvid varje spel när du väl har skannat dina ROM-filer. Byt tema så följer menyn efter nästa gång du startar RetroArch.

För att komma igång:

1. Lägg dina BIOS-filer i `~/Games/bios` och dina ROM-filer i `~/Games/roms`.
2. Starta RetroArch genom att trycka på `Super + Space` och skriva `retro`.
3. Skanna katalogen `~/Games/roms` så är du redo att spela.

Du kan också ge ett favoritspel en egen post i Omarchy-menyn med _Installera > Spel > RetroArch Game Launcher_, där du kan välja en kärna och en ROM-fil och hoppa direkt in i spelet från `Super + Space`.

![Ett arkadspel som körs i RetroArch med ett CRT-filter](images/gaming-retroarch.webp)

## Minecraft

Installera Minecraft med _Installera > Spel > Minecraft_.

Precis som Steam kan det ta en stund efter inloggning eller uppstart innan nästa skärm visas, och du får ingen återkoppling medan du väntar.

![Minecraft-startprogrammet](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Installera webbappen Xbox Cloud Gaming med _Installera > Spel > Xbox Cloud Gaming_. Det är "bara" en webbapp för tjänsten, men den startar snabbt och körs utmärkt i 1080p.

Där tjänsten är tillgänglig strömmas Fortnite gratis med ett Microsoft-konto, och Game Pass-planer med molnspel öppnar upp resten av katalogen.

![Biblioteket i Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Installera molnspeltjänsten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) med _Installera > Spel > NVIDIA GeForce NOW_. Ännu ett utmärkt sätt att spela titlar som inte finns tillgängliga direkt för Linux.

![Spelbiblioteket i NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Spelströmning från en PC)

Installera [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) med _Installera > Spel > Moonlight_, så kan du strömma spel från en Windows-PC som kör [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Om båda maskinerna är trådbundna känns strömmen lokal. Ställ in ursprunglig upplösning, 120Hz och maximal bithastighet, så kan du spela spel som bara finns för Windows, som Valorant eller Call of Duty, från ditt Omarchy-skrivbord.

Du kan också förvandla en Omarchy-maskin till värd genom att köra `omarchy install service sunshine`, som installerar Sunshine och öppnar Moonlight-strömningsportarna för ditt LAN och Tailscale.

## Bärbara datorer med två GPU:er

Vissa spelbärbara datorer, som ASUS ROG Zephyrus G14, har både en strömsnål integrerad GPU och en dedikerad för spel. På sådana datorer har Omarchy-menyn en växling under _Utlösare > Hårdvara_ (`Super + Ctrl + H`):

- _Växla till iGPU_ använder bara den integrerade GPU:n och håller den dedikerade avstängd. Det är det valet du vill ha för batteritid.
- _Växla till dGPU_ går tillbaka till hybridläge, där den dedikerade GPU:n är tillgänglig för spel.

Bara det alternativ du inte redan använder visas. När du väljer det ombeds du bekräfta och sedan starta om, eftersom ändringen bara träder i kraft vid en ny start. Första gången installerar det också verktyget `supergfxctl` som utför växlingen.

Från en terminal gör `omarchy device gpu hybrid` samma sak. På en maskin med en enda GPU finns posten inte alls i menyn.

## Xbox-handkontroller

Xbox-handkontroller fungerar bara som de ska. Anslut en med en USB-kabel eller para ihop den via Bluetooth (`Super + Ctrl + B`).

Om en trådlös handkontroll fortsätter att blinka efter hopparningen kör du _Installera > Spel > Xbox Controllers_ om den finns där, glömmer sedan handkontrollen och parar ihop den igen. Andra Bluetooth-enheter kan också behöva paras ihop igen.

Om du har installerat en annan kärna eller hindrat Omarchy-kärnan från att uppdateras lägger _Installera > Spel > Xbox Controllers_ till Bluetooth-stöd som bara fungerar med [Secure Boot](49-security.md#secure-boot) avstängt. För att växla till den signerade drivrutinen går du tillbaka till bara Omarchy-kärnan, låter den uppdatera och kör sedan `omarchy install gaming xbox-controllers`.
