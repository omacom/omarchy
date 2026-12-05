# Gaming

Omarchy er ikke kun til _pRoDUcTiVItY_, det er også til at have det sjovt, og hvad er sjovere end gaming? Omarchy leveres med en hel pakke af gaming-muligheder — Steam og RetroArch til native og retro spil, Epic Games Launcher, Battle.net, Lutris og Heroic til butikker uden for Steam, Moonlight til PC-streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW til cloud, plus den eviggrønne Minecraft.

Takket være Valves utrolige arbejde med [proton-kompatibilitetslaget](https://en.wikipedia.org/wiki/Proton_(software)) findes der nu titusindvis af spilbare moderne spil på Linux. Åh, og vidste du, at [Steam Deck](https://store.steampowered.com/steamdeck/) faktisk kører Arch!

Alle gaming-installationsprogrammer ligger under _Install > Gaming_ i Omarchy-menuen (`Super + Space`). Hvis du nogensinde vil fortryde et, så brug _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris og Heroic tilbydes kun på x86-maskiner.

Mens et spil har fokus, flytter musemarkøren sig af vejen: den skjuler sig efter et par sekunders stilstand og kommer tilbage, når du bevæger musen. Praktisk, når du spiller med en controller.

## Steam

Installer [Steam](https://store.steampowered.com/) ved at vælge _Install > Gaming > Steam_ i Omarchy-menuen (`Super + Space`).

Når du har installeret det, kan du starte Steam med `Super + Space`.

Bemærk, at Steam kan tage 10-20 sekunder om at starte, og at det ikke giver nogen visuel feedback om, at det indlæses.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installer [Epic Games Launcher](https://launcher.epicgames.com/) ved at vælge _Install > Gaming > Epic Games_ i Omarchy-menuen (`Super + Space`).

### Fortnite

Fortnite kører på Omarchy i Epics Linux-beta på Intel- og AMD-pc'er med Secure Boot sat op:

1. Sæt [Secure Boot](48-security.md#secure-boot) op.
2. Installer Epic Games Launcher, log ind, og installer Fortnite.
3. Start Fortnite, og følg eventuelle Easy Anti-Cheat-anvisninger.

Turneringer er endnu ikke tilgængelige i Linux-betaen. Se [Epics FAQ om Linux-betaen](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installer [RetroArch](https://www.retroarch.com/) ved at vælge _Install > Gaming > RetroArch_ i Omarchy-menuen (`Super + Space`). Det leveres med det fulde sæt af libretro-kerner, så alle de klassiske systemer er dækket.

RetroArch er fuldt forudkonfigureret med den smukke CRT Royale-shader til det perfekte retro-look. Dens menu er en pixel-art-solnedgang over et neongitter, tegnet i farverne fra dit nuværende tema, med box art ved siden af hvert spil, når du har scannet dine ROMs. Skift tema, og menuen følger med, næste gang du starter RetroArch.

Sådan kommer du i gang:

1. Smid dine BIOS-filer i `~/Games/bios` og dine ROMs i `~/Games/roms`.
2. Start RetroArch med `Super + Space`, og skriv `retro`.
3. Scan `~/Games/roms`-mappen, og du er klar til at spille.

Du kan også give et yndlingsspil sin egen post i app-launcheren med _Install > Gaming > RetroArch Game Launcher_, som lader dig vælge en kerne og en ROM og hoppe direkte ind i spillet fra `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installer Xbox Cloud Gaming-webappen ved at vælge _Install > Gaming > Xbox Cloud Gaming_ i Omarchy-menuen (`Super + Space`). Det er "bare" en webapp til tjenesten, men den starter hurtigt og kører godt i 1080p.

Hvor tjenesten er tilgængelig, streamer Fortnite gratis med en Microsoft-konto, og Game Pass-planer med cloud-spil åbner resten af kataloget.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installer cloud-gaming-tjenesten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ved at vælge _Install > Gaming > NVIDIA GeForce NOW_ i Omarchy-menuen (`Super + Space`). Endnu en god måde at spille titler på, som ikke er tilgængelige native på Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installer Minecraft ved at vælge _Install > Gaming > Minecraft_ i Omarchy-menuen (`Super + Space`).

Ligesom med Steam skal du bemærke, at der kan gå et stykke tid efter login eller opstart, før den næste skærm vises, og at du ikke får nogen feedback, mens du venter.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox-controllere virker bare. Tilslut en med et USB-kabel, eller par den via Bluetooth (`Super + Ctrl + B`).

Hvis en trådløs controller bliver ved med at blinke efter parring, så kør _Install > Gaming > Xbox Controllers_ i Omarchy-menuen (`Super + Space`), hvis den er der, glem derefter controlleren, og par den igen. Andre Bluetooth-enheder skal muligvis også parres igen.

Hvis du har installeret en anden kerne eller holdt Omarchys kerne tilbage fra opdateringer, tilføjer _Install > Gaming > Xbox Controllers_ Bluetooth-understøttelse til brug med Secure Boot slået fra. For at skifte til den signerede driver skal du gå tilbage til kun Omarchys kerne, lade den opdatere og derefter køre `omarchy install gaming xbox-controllers`.

## Gaming Tools

Installer MangoHud, Gamescope og GameMode på én gang ved at vælge _Install > Gaming > Gaming Tools_ i Omarchy-menuen (`Super + Space`). Brug dem fra et spils startindstillinger i Steam eller en anden launcher: `MANGOHUD=1 %command%` viser et overlay med FPS og frame times, `gamemoderun %command%` giver spillet CPU-prioritet, og `gamescope -f -- %command%` kører det i sin egen micro-compositor. Log ud og ind igen efter installationen, så GameMode kan anvende sine prioritetsboosts.

## Moonlight (Game streaming from a PC)

Installer [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) ved at vælge _Install > Gaming > Moonlight_ i Omarchy-menuen (`Super + Space`), og du kan streame spil fra en Windows-PC, der kører [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Hvis begge maskiner er kablede, føles streamen lokal. Indstil native opløsning, 120Hz og maksimal bitrate, og du kan spille spil, der kun findes til Windows, som Valorant eller Call of Duty, fra dit Omarchy-skrivebord.

Du kan også gøre en Omarchy-maskine til vært ved at køre `omarchy install service sunshine`, som installerer Sunshine og åbner Moonlights streaming-porte til dit LAN og Tailscale.

## Battle.net

Installer [Battle.net](https://eu.shop.battle.net/en-us) ved at vælge _Install > Gaming > Battle.net_ i Omarchy-menuen (`Super + Space`). Det giver dig titler som Diablo, Starcraft og World of Warcraft som en selvstændig installation, der kører under GE-Proton — ingen Steam, Lutris eller Heroic nødvendig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Installer [Lutris](https://lutris.net/) ved at vælge _Install > Gaming > Lutris_ i Omarchy-menuen (`Super + Space`). Lutris er måden at spille Windows-spil fra butikker som EA og Ubisoft Connect, der ikke har deres eget installationsprogram ovenfor.

Installationen er lidt kluntet og ser ud, som om der til tider ikke sker noget — vær bare tålmodig, den arbejder i baggrunden.

## Heroic Launcher

Installer [Heroic Launcher](https://heroicgameslauncher.com/) ved at vælge _Install > Gaming > Heroic Launcher_ i Omarchy-menuen (`Super + Space`). Heroic er en open source-launcher til spil fra GOG og Amazon Prime Gaming, og den kan også køre dit Epic Games-bibliotek.

Ligesom Lutris kan den føles langsom og kluntet, mens den installerer spil. Giv den tid.
