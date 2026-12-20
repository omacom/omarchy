# Spilling

Omarchy er ikke bare for _pRoDuKtIvItEt_, det er også for å ha det gøy, og hva er morsommere enn spilling? Takket være Valves utrolige arbeid med [Proton-kompatibilitetslaget](https://en.wikipedia.org/wiki/Proton_(software)), som lar Windows-spill kjøre på Linux, finnes det nå titusenvis av spillbare moderne spill her. Å, og visste du at [Steam Deck](https://store.steampowered.com/steamdeck/) faktisk kjører Arch!

Hvert spillinstallasjonsprogram ligger under _Installer > Spill_ i Omarchy-menyen (`Super + Space`), og _Fjern > Spill_ angrer alle sammen. Når det er installert, starter du hvert av dem ved å skrive navnet der, som med alle andre apper.

| Installasjonsprogram | Hva det brukes til | Maskiner |
| --- | --- | --- |
| [Steam](#steam) | Steam-biblioteket ditt, med Windows-spill som kjører gjennom Proton | Alle |
| [Epic Games](#epic-games) | Epic Games Launcher, inkludert Fortnite | bare x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | bare x86 |
| [Lutris](#lutris-windows-games) | Windows-spill fra butikker som EA og Ubisoft Connect | bare x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming og Epic-biblioteket ditt | bare x86 |
| [RetroArch](#retroarch) | Emulering av de klassiske systemene | Alle |
| [Minecraft](#minecraft) | Minecraft | bare x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Skystrømming fra Microsoft | Alle |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Skystrømming fra NVIDIA | bare x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Strømming fra din egen spill-PC | Alle |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope og GameMode | Alle |
| [Xbox Controllers](#xbox-controllers) | En reparasjon for trådløse kontrollere som ikke vil pare seg | Alle |

Mens et spill har fokus, holder musepekeren seg unna: den skjuler seg etter et par sekunder uten bevegelse, og kommer tilbake når du beveger musen. Kjekt når du spiller med en kontroller.

## Steam

Installer [Steam](https://store.steampowered.com/) med _Installer > Spill > Steam_.

Legg merke til at Steam kan bruke 10-20 sekunder på å starte, og at det ikke gir noen visuell tilbakemelding på at det laster.

![Steam-butikken som kjører på Omarchy](images/gaming-steam.webp)

## Epic Games

Installer [Epic Games Launcher](https://launcher.epicgames.com/) med _Installer > Spill > Epic Games_.

### Fortnite

Fortnite kjører på Omarchy i Epics Linux-beta, på Intel- og AMD-PC-er med Secure Boot satt opp:

1. Sett opp [Secure Boot](49-security.md#secure-boot).
2. Installer Epic Games Launcher, logg inn og installer Fortnite.
3. Start Fortnite og følg eventuelle Easy Anti-Cheat-meldinger.

Turneringer er ikke tilgjengelige i Linux-betaen ennå. Se [Epics FAQ om Linux-betaen](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Installer [Battle.net](https://eu.shop.battle.net/en-us) med _Installer > Spill > Battle.net_. Dette gir deg titler som Diablo, Starcraft og World of Warcraft som en frittstående installasjon som kjører under GE-Proton (en fellesskapsbygget versjon av Proton), så ingen Steam, Lutris eller Heroic er nødvendig.

![StarCraft som kjører gjennom Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows-spill)

Installer [Lutris](https://lutris.net/) med _Installer > Spill > Lutris_. Lutris er måten å spille Windows-spill fra butikker som EA og Ubisoft Connect som ikke har sitt eget installasjonsprogram her.

Installasjonen er litt klønete og ser ut som om ingenting skjer til tider. Bare vær tålmodig, den jobber i bakgrunnen.

## Heroic Launcher

Installer [Heroic Launcher](https://heroicgameslauncher.com/) med _Installer > Spill > Heroic Launcher_. Heroic er en åpen kildekode-starter for spill fra GOG og Amazon Prime Gaming, og den kan kjøre Epic Games-biblioteket ditt også.

Som Lutris kan den føles treg og klønete mens den installerer spill. Gi den tid.

## RetroArch

Installer [RetroArch](https://www.retroarch.com/) med _Installer > Spill > RetroArch_. Den leveres med hele settet av libretro-kjerner (selve emulatorene), så alle de klassiske systemene er dekket.

RetroArch er ferdig konfigurert med den vakre CRT Royale-shaderen for det perfekte retro-utseendet. Menyen er en pikselkunst-solnedgang over et neongitter, tegnet i fargene til det gjeldende temaet ditt, med boksbilder ved siden av hvert spill når du har skannet ROM-ene dine. Bytt tema, og menyen følger etter neste gang du starter RetroArch.

For å komme i gang:

1. Legg BIOS-filene dine i `~/Games/bios` og ROM-ene dine i `~/Games/roms`.
2. Start RetroArch ved å trykke `Super + Space` og skrive `retro`.
3. Skann `~/Games/roms`-mappen, så er du klar til å spille.

Du kan også gi et favorittspill sin egen oppføring i Omarchy-menyen med _Installer > Spill > RetroArch Game Launcher_, som lar deg velge en kjerne og en ROM, og hoppe rett inn i spillet fra `Super + Space`.

![Et arkadespill som kjører i RetroArch med et CRT-filter](images/gaming-retroarch.webp)

## Minecraft

Installer Minecraft med _Installer > Spill > Minecraft_.

Som Steam kan det ta en stund etter at du har logget inn eller startet, før neste skjerm vises, og du får ingen tilbakemelding mens du venter.

![Minecraft-starteren](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Installer Xbox Cloud Gaming-nettappen med _Installer > Spill > Xbox Cloud Gaming_. Det er «bare» en nettapp for tjenesten, men den starter raskt og kjører flott i 1080p.

Der tjenesten er tilgjengelig, strømmes Fortnite gratis med en Microsoft-konto, og Game Pass-abonnementer med skyspilling åpner resten av katalogen.

![Xbox Cloud Gaming-biblioteket](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Installer skyspilltjenesten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) med _Installer > Spill > NVIDIA GeForce NOW_. Nok en flott måte å spille titler som ikke er tilgjengelige direkte på Linux.

![Spillbiblioteket i NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Spillstrømming fra en PC)

Installer [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) med _Installer > Spill > Moonlight_, så kan du strømme spill fra en Windows-PC som kjører [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Hvis begge maskinene er kablet, føles strømmen lokal. Sett opprinnelig oppløsning, 120Hz og maksimal bitrate, så kan du spille spill som bare finnes på Windows, som Valorant eller Call of Duty, fra Omarchy-skrivebordet ditt.

Du kan også gjøre en Omarchy-maskin til vert ved å kjøre `omarchy install service sunshine`, som installerer Sunshine og åpner Moonlight-strømmeportene for LAN-et og Tailscale ditt.

## Gaming Tools

Installer MangoHud, Gamescope og GameMode i én omgang med _Installer > Spill > Gaming Tools_. Du bruker dem fra et spills startalternativer i Steam eller en annen starter:

| Startalternativ | Hva det gjør |
| --- | --- |
| `MANGOHUD=1 %command%` | Viser et overlegg med FPS og bildetider |
| `gamemoderun %command%` | Gir spillet CPU-prioritet |
| `gamescope -f -- %command%` | Kjører spillet i fullskjerm i sin egen lille kompositor, isolert fra skrivebordet |

Logg ut og inn igjen etter installasjonen, så GameMode kan bruke prioritetsløftene sine.

## Bærbare datamaskiner med to GPU-er

Noen spillbærbare, som ASUS ROG Zephyrus G14, har både en strømsparende integrert GPU og en dedikert en for spill. På de maskinene har Omarchy-menyen en bryter under _Utløser > Maskinvare_ (`Super + Ctrl + H`):

- _Bytt til iGPU_ bruker bare den integrerte GPU-en, og holder den dedikerte av. Det er den du vil ha for batterilevetid.
- _Bytt til dGPU_ går tilbake til hybridmodus, der den dedikerte GPU-en er tilgjengelig for spill.

Bare den du ikke er i, vises. Når du velger den, blir du bedt om å bekrefte, og deretter starter maskinen på nytt, siden endringen først trer i kraft ved en ny oppstart. Første gang installerer den også `supergfxctl`-verktøyet som gjør byttingen.

Fra en terminal gjør `omarchy device gpu hybrid` det samme. På en maskin med én GPU er oppføringen ikke i menyen i det hele tatt.

## Xbox Controllers

Xbox-kontrollere virker bare. Koble en til med en USB-kabel, eller par den over Bluetooth (`Super + Ctrl + B`).

Hvis en trådløs kontroller fortsetter å blinke etter paring, kjør _Installer > Spill > Xbox Controllers_ hvis den er der, glem deretter kontrolleren og par den igjen. Andre Bluetooth-enheter kan også måtte pares på nytt.

Hvis du har installert en annen kjerne eller holdt Omarchy-kjernen tilbake fra oppdateringer, legger _Installer > Spill > Xbox Controllers_ til Bluetooth-støtte som bare virker med [Secure Boot](49-security.md#secure-boot) av. For å bytte til den signerte driveren, gå tilbake til bare Omarchy-kjernen, la den oppdatere, og kjør deretter `omarchy install gaming xbox-controllers`.
