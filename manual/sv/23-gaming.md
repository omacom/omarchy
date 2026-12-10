# Spelande

Omarchy är inte bara till för _pRoDUkTiViTeT_, det är också till för att ha kul, och vad är roligare än att spela spel? Tack vare Valves otroliga arbete med [kompatibilitetslagret Proton](https://en.wikipedia.org/wiki/Proton_(software)), som låter Windows-spel köra på Linux, finns det nu tiotusentals spelbara moderna spel här. Åh, och visste du att [Steam Deck](https://store.steampowered.com/steamdeck/) faktiskt kör Arch!

Varje spelinstallationsprogram finns under _Install > Gaming_ i Omarchy-menyn (`Super + Space`), och _Remove > Gaming_ ångrar vilket som helst av dem. När det väl är installerat startar du vart och ett genom att skriva dess namn där, precis som med alla andra appar.

| Installationsprogram | Vad det är till för | Maskiner |
| --- | --- | --- |
| [Steam](#steam) | Ditt Steam-bibliotek, med Windows-spel som körs via Proton | Alla |
| [Epic Games](#epic-games) | Epic Games Launcher, inklusive Fortnite | Endast x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Endast x86 |
| [Lutris](#lutris-windows-games) | Windows-spel från butiker som EA och Ubisoft Connect | Endast x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming och ditt Epic-bibliotek | Endast x86 |
| [RetroArch](#retroarch) | Emulering av de klassiska systemen | Alla |
| [Minecraft](#minecraft) | Minecraft | Endast x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Molnstreaming från Microsoft | Alla |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Molnstreaming från NVIDIA | Endast x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming från din egen speldator | Alla |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope och GameMode | Alla |
| [Xbox Controllers](#xbox-controllers) | En lösning för trådlösa handkontroller som inte vill parkopplas | Alla |

När ett spel har fokus håller sig muspekaren undan: den döljs efter ett par sekunders stillastående och kommer tillbaka när du rör musen. Praktiskt när du spelar med handkontroll.

## Steam

Installera [Steam](https://store.steampowered.com/) med _Install > Gaming > Steam_.

Observera att Steam kan ta 10-20 sekunder att starta, och det kommer inte att ge någon visuell feedback på att det laddar.

![Steam-butiken som körs på Omarchy](images/gaming-steam.webp)

## Epic Games

Installera [Epic Games Launcher](https://launcher.epicgames.com/) med _Install > Gaming > Epic Games_.

### Fortnite

Fortnite körs på Omarchy i Epics Linux-beta, på Intel- och AMD-datorer med Secure Boot konfigurerat:

1. Konfigurera [Secure Boot](49-security.md#secure-boot).
2. Installera Epic Games Launcher, logga in och installera Fortnite.
3. Starta Fortnite och följ eventuella instruktioner från Easy Anti-Cheat.

Turneringar är ännu inte tillgängliga i Linux-betan. Se [Epics FAQ om Linux-betan](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Installera [Battle.net](https://eu.shop.battle.net/en-us) med _Install > Gaming > Battle.net_. Det ger dig titlar som Diablo, Starcraft och World of Warcraft som en fristående installation som körs under GE-Proton (en community-version av Proton), så varken Steam, Lutris eller Heroic behövs.

![StarCraft som körs via Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows-spel)

Installera [Lutris](https://lutris.net/) med _Install > Gaming > Lutris_. Lutris är sättet att spela Windows-spel från butiker som EA och Ubisoft Connect som inte har något eget installationsprogram här.

Installationen är lite bökig och ser ibland ut som om ingenting händer. Ha bara tålamod, den arbetar i bakgrunden.

## Heroic Launcher

Installera [Heroic Launcher](https://heroicgameslauncher.com/) med _Install > Gaming > Heroic Launcher_. Heroic är en launcher med öppen källkod för spel från GOG och Amazon Prime Gaming, och den kan köra ditt Epic Games-bibliotek också.

Precis som Lutris kan den kännas långsam och bökig medan spel installeras. Ge den tid.

## RetroArch

Installera [RetroArch](https://www.retroarch.com/) med _Install > Gaming > RetroArch_. Den levereras med hela uppsättningen libretro-kärnor (själva emulatorerna), så alla klassiska system täcks.

RetroArch är helt förkonfigurerat med den vackra CRT Royale-shadern för den perfekta retrolooken. Dess meny är en pixelkonst-solnedgång över ett neonrutnät, ritad i ditt aktuella temas färger, med omslagsbilder bredvid varje spel när du väl har skannat dina ROM-filer. Byt tema så följer menyn efter nästa gång du startar RetroArch.

Så här kommer du igång:

1. Lägg dina BIOS-filer i `~/Games/bios` och dina ROM-filer i `~/Games/roms`.
2. Starta RetroArch genom att trycka på `Super + Space` och skriva `retro`.
3. Skanna katalogen `~/Games/roms` så är du redo att spela.

Du kan också ge ett favoritspel en egen post i Omarchy-menyn med _Install > Gaming > RetroArch Game Launcher_, där du kan välja en kärna och en ROM-fil och hoppa direkt in i spelet från `Super + Space`.

![Ett arkadspel som körs i RetroArch med ett CRT-filter](images/gaming-retroarch.webp)

## Minecraft

Installera Minecraft med _Install > Gaming > Minecraft_.

Precis som Steam kan det ta en stund efter inloggning eller start innan nästa skärm visas, och du får ingen feedback medan du väntar.

![Minecraft-launchern](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Installera webbappen Xbox Cloud Gaming med _Install > Gaming > Xbox Cloud Gaming_. Den är "bara" en webbapp för tjänsten, men den startar snabbt och körs utmärkt i 1080p.

Där tjänsten är tillgänglig streamas Fortnite gratis med ett Microsoft-konto, och Game Pass-abonnemang med molnspel låser upp resten av katalogen.

![Biblioteket i Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Installera molnspeltjänsten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) med _Install > Gaming > NVIDIA GeForce NOW_. Ännu ett utmärkt sätt att spela titlar som inte finns i native-version för Linux.

![Spelbiblioteket i NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Spelstreaming från en PC)

Installera [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) med _Install > Gaming > Moonlight_, så kan du streama spel från en Windows-dator som kör [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Om båda maskinerna är anslutna med kabel känns streamen lokal. Ställ in originalupplösning, 120Hz och maximal bitrate, så kan du spela Windows-exklusiva spel som Valorant eller Call of Duty från ditt Omarchy-skrivbord.

Du kan också göra en Omarchy-maskin till värd genom att köra `omarchy install service sunshine`, som installerar Sunshine och öppnar Moonlight-streamingportarna för ditt LAN och Tailscale.

## Gaming Tools

Installera MangoHud, Gamescope och GameMode i ett svep med _Install > Gaming > Gaming Tools_. Du använder dem från ett spels startalternativ i Steam eller en annan launcher:

| Startalternativ | Vad det gör |
| --- | --- |
| `MANGOHUD=1 %command%` | Visar ett överlägg med FPS och bildtider |
| `gamemoderun %command%` | Ger spelet CPU-prioritet |
| `gamescope -f -- %command%` | Kör spelet i helskärm i sin egen lilla compositor, isolerat från skrivbordet |

Logga ut och in igen efter installationen så att GameMode kan tillämpa sina prioritetsökningar.

## Bärbara datorer med två GPU:er

Vissa bärbara speldatorer, som ASUS ROG Zephyrus G14, har både en strömsnål integrerad GPU och en dedikerad för spel. På sådana har Omarchy-menyn en omkopplare under _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ använder bara den integrerade GPU:n och håller den dedikerade avstängd. Det är det läget du vill ha för batteritid.
- _Switch to dGPU_ går tillbaka till hybridläget, där den dedikerade GPU:n är tillgänglig för spel.

Bara det läge du inte befinner dig i visas. När du väljer det ombeds du bekräfta, och sedan startar datorn om, eftersom ändringen bara träder i kraft vid en ny start. Första gången installeras också verktyget `supergfxctl` som utför växlingen.

Från en terminal gör `omarchy device gpu hybrid` samma sak. På en maskin med en enda GPU finns posten inte alls i menyn.

## Xbox-handkontroller

Xbox-handkontroller fungerar direkt. Anslut en med en USB-kabel eller parkoppla den via Bluetooth (`Super + Ctrl + B`).

Om en trådlös handkontroll fortsätter blinka efter parkoppling kör du _Install > Gaming > Xbox Controllers_ om det finns där, glömmer sedan handkontrollen och parkopplar den igen. Andra Bluetooth-enheter kan också behöva parkopplas igen.

Om du har installerat en annan kärna eller hållit tillbaka Omarchys kärna från uppdateringar lägger _Install > Gaming > Xbox Controllers_ till Bluetooth-stöd som bara fungerar med [Secure Boot](49-security.md#secure-boot) avstängt. För att byta till den signerade drivrutinen går du tillbaka till bara Omarchys kärna, låter den uppdateras och kör sedan `omarchy install gaming xbox-controllers`.
