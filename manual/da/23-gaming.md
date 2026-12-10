# Gaming

Omarchy er ikke kun til _pRoDUcTiVItY_, det er også til at have det sjovt, og hvad er sjovere end gaming? Takket være Valves utrolige arbejde med [Proton-kompatibilitetslaget](https://en.wikipedia.org/wiki/Proton_(software)), som lader Windows-spil køre på Linux, er der nu titusindvis af moderne spil, der kan spilles her. Åh, og vidste du, at [Steam Deck](https://store.steampowered.com/steamdeck/) faktisk kører Arch!

Hvert gaming-installationsprogram ligger under _Install > Gaming_ i Omarchy-menuen (`Super + Space`), og _Remove > Gaming_ fortryder enhver af dem. Når de er installeret, starter du hver enkelt ved at skrive dens navn der, ligesom enhver anden app.

| Installationsprogram | Hvad det bruges til | Maskiner |
| --- | --- | --- |
| [Steam](#steam) | Dit Steam-bibliotek, med Windows-spil der kører via Proton | Alle |
| [Epic Games](#epic-games) | Epic Games Launcher, inklusive Fortnite | kun x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | kun x86 |
| [Lutris](#lutris-windows-games) | Windows-spil fra butikker som EA og Ubisoft Connect | kun x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming og dit Epic-bibliotek | kun x86 |
| [RetroArch](#retroarch) | Emulering af de klassiske systemer | Alle |
| [Minecraft](#minecraft) | Minecraft | kun x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Cloud-streaming fra Microsoft | Alle |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Cloud-streaming fra NVIDIA | kun x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming fra din egen gaming-PC | Alle |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope og GameMode | Alle |
| [Xbox Controllers](#xbox-controllers) | En rettelse til trådløse controllere, der ikke vil parre | Alle |

Mens et spil har fokus, holder musemarkøren sig væk: den skjuler sig efter et par sekunders stilstand og kommer tilbage, når du bevæger musen. Praktisk, når du spiller med en controller.

## Steam

Installer [Steam](https://store.steampowered.com/) med _Install > Gaming > Steam_.

Bemærk, at Steam kan tage 10-20 sekunder om at starte, og den giver ingen visuel feedback på, at den indlæser.

![Steam-butikken, der kører på Omarchy](images/gaming-steam.webp)

## Epic Games

Installer [Epic Games Launcher](https://launcher.epicgames.com/) med _Install > Gaming > Epic Games_.

### Fortnite

Fortnite kører på Omarchy i Epics Linux-beta på Intel- og AMD-pc'er med Secure Boot sat op:

1. Sæt [Secure Boot](49-security.md#secure-boot) op.
2. Installer Epic Games Launcher, log ind, og installer Fortnite.
3. Start Fortnite, og følg eventuelle Easy Anti-Cheat-anvisninger.

Turneringer er endnu ikke tilgængelige i Linux-betaen. Se [Epics FAQ om Linux-betaen](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Installer [Battle.net](https://eu.shop.battle.net/en-us) med _Install > Gaming > Battle.net_. Det giver dig titler som Diablo, Starcraft og World of Warcraft som en selvstændig installation, der kører under GE-Proton (en community-udgave af Proton), så der er ikke brug for Steam, Lutris eller Heroic.

![StarCraft, der kører via Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows-spil)

Installer [Lutris](https://lutris.net/) med _Install > Gaming > Lutris_. Lutris er måden at spille Windows-spil fra butikker som EA og Ubisoft Connect på, som ikke har deres eget installationsprogram her.

Installationen er lidt kluntet og ser til tider ud, som om der ingenting sker. Vær bare tålmodig, den arbejder i baggrunden.

## Heroic Launcher

Installer [Heroic Launcher](https://heroicgameslauncher.com/) med _Install > Gaming > Heroic Launcher_. Heroic er en open-source-launcher til spil fra GOG og Amazon Prime Gaming, og den kan også køre dit Epic Games-bibliotek.

Ligesom Lutris kan den føles langsom og kluntet, mens den installerer spil. Giv den tid.

## RetroArch

Installer [RetroArch](https://www.retroarch.com/) med _Install > Gaming > RetroArch_. Den leveres med det fulde sæt af libretro-cores (selve emulatorerne), så alle de klassiske systemer er dækket.

RetroArch er fuldt forudkonfigureret med den smukke CRT Royale-shader for det perfekte retrolook. Dens menu er en pixel-art-solnedgang over et neongitter, tegnet i farverne fra dit aktuelle tema, med box art ved siden af hvert spil, når du har scannet dine ROM'er. Skift tema, og menuen følger med, næste gang du starter RetroArch.

Sådan kommer du i gang:

1. Læg dine BIOS-filer i `~/Games/bios` og dine ROM'er i `~/Games/roms`.
2. Start RetroArch ved at trykke på `Super + Space` og skrive `retro`.
3. Scan mappen `~/Games/roms`, og så er du klar til at spille.

Du kan også give et yndlingsspil sin egen indgang i Omarchy-menuen med _Install > Gaming > RetroArch Game Launcher_, som lader dig vælge en core og en ROM og hoppe direkte ind i spillet fra `Super + Space`.

![Et arkadespil, der kører i RetroArch med et CRT-filter](images/gaming-retroarch.webp)

## Minecraft

Installer Minecraft med _Install > Gaming > Minecraft_.

Ligesom Steam kan der gå et stykke tid efter login eller opstart, før næste skærm vises, og du får ingen feedback, mens du venter.

![Minecraft-launcheren](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Installer Xbox Cloud Gaming-webappen med _Install > Gaming > Xbox Cloud Gaming_. Det er "bare" en webapp til tjenesten, men den starter hurtigt og kører godt i 1080p.

Hvor tjenesten er tilgængelig, streamer Fortnite gratis med en Microsoft-konto, og Game Pass-abonnementer med cloud-gaming åbner resten af kataloget.

![Xbox Cloud Gaming-biblioteket](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Installer cloud-gaming-tjenesten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) med _Install > Gaming > NVIDIA GeForce NOW_. Endnu en fantastisk måde at spille titler på, som ikke fås native til Linux.

![NVIDIA GeForce NOW-spilbiblioteket](images/gaming-geforce-now.webp)

## Moonlight (Spilstreaming fra en PC)

Installer [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) med _Install > Gaming > Moonlight_, og du kan streame spil fra en Windows-PC, der kører [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Hvis begge maskiner er tilsluttet med kabel, føles streamen lokal. Sæt native opløsning, 120Hz og maksimal bitrate, og du kan spille spil, der kun findes til Windows, som Valorant eller Call of Duty, fra dit Omarchy-skrivebord.

Du kan også gøre en Omarchy-maskine til vært ved at køre `omarchy install service sunshine`, som installerer Sunshine og åbner Moonlight-streamingportene for dit LAN og Tailscale.

## Gaming Tools

Installer MangoHud, Gamescope og GameMode på én gang med _Install > Gaming > Gaming Tools_. Du bruger dem fra et spils startindstillinger i Steam eller en anden launcher:

| Startindstilling | Hvad den gør |
| --- | --- |
| `MANGOHUD=1 %command%` | Viser et overlay med FPS og frame times |
| `gamemoderun %command%` | Giver spillet CPU-prioritet |
| `gamescope -f -- %command%` | Kører spillet i fuldskærm i sin egen lille compositor, isoleret fra skrivebordet |

Log ud og ind igen efter installationen, så GameMode kan anvende sine prioritetsboosts.

## Bærbare computere med to GPU'er

Nogle gaming-bærbare, som ASUS ROG Zephyrus G14, har både en strømbesparende integreret GPU og en dedikeret GPU til spil. På dem har Omarchy-menuen en omskifter under _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ bruger kun den integrerede GPU og holder den dedikerede slukket. Det er den til batterilevetid.
- _Switch to dGPU_ går tilbage til hybridtilstand, hvor den dedikerede GPU er tilgængelig til spil.

Kun den, du ikke er i, bliver vist. Når du vælger den, bliver du bedt om at bekræfte, og så genstarter den, fordi ændringen først træder i kraft ved en frisk start. Første gang installerer den også værktøjet `supergfxctl`, som står for skiftet.

Fra en terminal gør `omarchy device gpu hybrid` det samme. På en maskine med én GPU er punktet slet ikke i menuen.

## Xbox Controllers

Xbox-controllere virker bare. Sæt en til med et USB-kabel, eller par den via Bluetooth (`Super + Ctrl + B`).

Hvis en trådløs controller bliver ved med at blinke efter parring, så kør _Install > Gaming > Xbox Controllers_, hvis den er der, glem derefter controlleren, og par den igen. Andre Bluetooth-enheder skal muligvis også parres igen.

Hvis du har installeret en anden kerne eller har holdt Omarchys kerne tilbage fra opdateringer, tilføjer _Install > Gaming > Xbox Controllers_ Bluetooth-understøttelse, som kun virker med [Secure Boot](49-security.md#secure-boot) slået fra. For at skifte til den signerede driver skal du gå tilbage til kun Omarchys kerne, lade den opdatere og derefter køre `omarchy install gaming xbox-controllers`.
