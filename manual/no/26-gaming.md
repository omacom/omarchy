# Spilling

Omarchy er ikke bare til _pRoDUcTiVItY_, det er også til å ha det gøy, og hva er vel morsommere enn spilling? Omarchy leveres med en hel samling spillmuligheter — Steam og RetroArch for spill som kjører nativt og for retrospill, Epic Games Launcher, Battle.net, Lutris og Heroic for butikker utenfor Steam, Moonlight for PC-strømming, Xbox Cloud Gaming + NVIDIA GeForce NOW for skyen, pluss den eviggrønne Minecraft.

Takket være Valves utrolige arbeid med [proton-kompatibilitetslaget](https://en.wikipedia.org/wiki/Proton_(software)) finnes det nå titusenvis av moderne spill som kan spilles på Linux. Å, og visste du at [Steam Deck](https://store.steampowered.com/steamdeck/) faktisk kjører Arch!

Alle spillinstallasjoner ligger under _Install > Gaming_ i Omarchy-menyen (`Super + Space`). Hvis du noen gang vil angre en av dem, bruker du _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris og Heroic tilbys kun på x86-maskiner.

Mens et spill har fokus, holder musepekeren seg unna: den skjuler seg etter et par sekunder uten bevegelse, og kommer tilbake når du beveger musen. Praktisk når du spiller med en kontroller.

## Steam

Installer [Steam](https://store.steampowered.com/) ved å velge _Install > Gaming > Steam_ fra Omarchy-menyen (`Super + Space`).

Etter at du har installert det, kan du starte Steam med `Super + Space`.

Merk at Steam kan bruke 10-20 sekunder på å starte, og det gir ingen visuell tilbakemelding på at det lastes inn.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installer [Epic Games Launcher](https://launcher.epicgames.com/) ved å velge _Install > Gaming > Epic Games_ fra Omarchy-menyen (`Super + Space`).

### Fortnite

Fortnite kjører på Omarchy i Epics Linux-beta, på Intel- og AMD-PC-er med Secure Boot satt opp:

1. Sett opp [Secure Boot](48-security.md#secure-boot).
2. Installer Epic Games Launcher, logg inn og installer Fortnite.
3. Start Fortnite og følg eventuelle instruksjoner fra Easy Anti-Cheat.

Turneringer er ikke tilgjengelige i Linux-betaen ennå. Se [Epics FAQ om Linux-betaen](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installer [RetroArch](https://www.retroarch.com/) ved å velge _Install > Gaming > RetroArch_ fra Omarchy-menyen (`Super + Space`). Den leveres med hele settet med libretro-kjerner, så alle de klassiske systemene er dekket.

RetroArch er ferdig konfigurert med den vakre CRT Royale-shaderen for det perfekte retroutseendet. Menyen er en pikselkunst-solnedgang over et neongitter, tegnet i fargene til det gjeldende temaet ditt, med omslagsbilde ved siden av hvert spill når du har skannet ROM-ene dine. Bytter du tema, følger menyen etter neste gang du starter RetroArch.

Slik kommer du i gang:

1. Legg BIOS-filene dine i `~/Games/bios` og ROM-ene dine i `~/Games/roms`.
2. Start RetroArch med `Super + Space` og skriv `retro`.
3. Skann `~/Games/roms`-mappen, så er du klar til å spille.

Du kan også gi et favorittspill en egen oppføring i appstarteren med _Install > Gaming > RetroArch Game Launcher_, som lar deg velge en kjerne og en ROM, og hoppe rett inn i spillet fra `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installer Xbox Cloud Gaming-webappen ved å velge _Install > Gaming > Xbox Cloud Gaming_ fra Omarchy-menyen (`Super + Space`). Det er «bare» en webapp for tjenesten, men den starter raskt og kjører flott i 1080p.

Der tjenesten er tilgjengelig, strømmes Fortnite gratis med en Microsoft-konto, og Game Pass-abonnementer med skyspilling åpner resten av katalogen.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installer skyspilltjenesten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ved å velge _Install > Gaming > NVIDIA GeForce NOW_ fra Omarchy-menyen (`Super + Space`). Enda en flott måte å spille titler som ikke er tilgjengelige nativt på Linux, på.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installer Minecraft ved å velge _Install > Gaming > Minecraft_ fra Omarchy-menyen (`Super + Space`).

Som med Steam må du merke deg at det kan ta en stund etter innlogging eller oppstart før neste skjerm vises, og du får ingen tilbakemelding mens du venter.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-kontrollere

Xbox-kontrollere fungerer bare. Koble til en med en USB-kabel, eller par den via Bluetooth (`Super + Ctrl + B`).

Hvis en trådløs kontroller fortsetter å blinke etter paring, kjører du _Install > Gaming > Xbox Controllers_ fra Omarchy-menyen (`Super + Space`) hvis den er der, og deretter glemmer du kontrolleren og parer den igjen. Andre Bluetooth-enheter kan også måtte pares på nytt.

Hvis du har installert en annen kjerne eller holdt Omarchy-kjernen tilbake fra oppdateringer, legger _Install > Gaming > Xbox Controllers_ til Bluetooth-støtte for bruk med Secure Boot av. For å bytte til den signerte driveren går du tilbake til kun Omarchy-kjernen, lar den oppdatere, og kjører deretter `omarchy install gaming xbox-controllers`.

## Spillverktøy

Installer MangoHud, Gamescope og GameMode i én omgang ved å velge _Install > Gaming > Gaming Tools_ fra Omarchy-menyen (`Super + Space`). Bruk dem fra startalternativene til et spill i Steam eller en annen starter: `MANGOHUD=1 %command%` viser et overlegg med FPS og bildetider, `gamemoderun %command%` gir spillet CPU-prioritet, og `gamescope -f -- %command%` kjører det i sin egen mikro-kompositor. Logg ut og inn igjen etter installasjonen, slik at GameMode kan ta i bruk prioritetsløftene sine.

## Moonlight (Spillstrømming fra en PC)

Installer [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) ved å velge _Install > Gaming > Moonlight_ fra Omarchy-menyen (`Super + Space`), så kan du strømme spill fra en Windows-PC som kjører [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Hvis begge maskinene er kablet, føles strømmen lokal. Angi nativ oppløsning, 120Hz og maksimal bitrate, så kan du spille spill som bare finnes for Windows, som Valorant eller Call of Duty, fra Omarchy-skrivebordet ditt.

Du kan også gjøre en Omarchy-maskin om til vert ved å kjøre `omarchy install service sunshine`, som installerer Sunshine og åpner Moonlight-strømmeportene for LAN og Tailscale.

## Battle.net

Installer [Battle.net](https://eu.shop.battle.net/en-us) ved å velge _Install > Gaming > Battle.net_ fra Omarchy-menyen (`Super + Space`). Dette gir deg titler som Diablo, Starcraft og World of Warcraft som en frittstående installasjon som kjører under GE-Proton — ingen Steam, Lutris eller Heroic nødvendig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-spill)

Installer [Lutris](https://lutris.net/) ved å velge _Install > Gaming > Lutris_ fra Omarchy-menyen (`Super + Space`). Lutris er måten å spille Windows-spill fra butikker som EA og Ubisoft Connect som ikke har sin egen installasjon ovenfor, på.

Installasjonen er litt kronglete og ser til tider ut som om ingenting skjer — bare vær tålmodig, den jobber i bakgrunnen.

## Heroic Launcher

Installer [Heroic Launcher](https://heroicgameslauncher.com/) ved å velge _Install > Gaming > Heroic Launcher_ fra Omarchy-menyen (`Super + Space`). Heroic er en starter med åpen kildekode for spill fra GOG og Amazon Prime Gaming, og den kan også kjøre Epic Games-biblioteket ditt.

Som med Lutris kan den føles treg og kronglete mens den installerer spill. Gi den tid.
