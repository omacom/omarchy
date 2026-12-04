# Gaming

Omarchy er ikke kun til _pRoDUkTiViTeT_, det er også til at have det sjovt, og hvad er sjovere end gaming? Omarchy leveres med en hel række gaming-muligheder — Steam og RetroArch til native og retro spil, Epic Games Launcher, Battle.net, Lutris og Heroic til butikker uden for Steam, Moonlight til PC-streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW til cloud, plus den eviggrønne Minecraft.

Takket være Valves utrolige arbejde med [proton-kompatibilitetslaget](https://en.wikipedia.org/wiki/Proton_(software)) findes der nu titusindvis af moderne spil, der kan spilles på Linux. Åh, og vidste du, at [Steam Deck](https://store.steampowered.com/steamdeck/) faktisk kører Arch!

Alle gaming-installationsprogrammer ligger under _Install > Gaming_ i Omarchy-menuen (`Super + Space`). Hvis du nogensinde vil fortryde en af dem, skal du bruge _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris og Heroic tilbydes kun på x86-maskiner.

Mens et spil har fokus, flytter musemarkøren sig af vejen: Den skjuler sig efter et par sekunder, hvor den har stået stille, og kommer tilbage, når du bevæger musen. Praktisk, når du spiller med en controller.

## Steam

Installer [Steam](https://store.steampowered.com/) ved at vælge _Install > Gaming > Steam_ i Omarchy-menuen (`Super + Space`).

Når du har installeret det, kan du starte Steam med `Super + Space`.

Bemærk, at Steam kan tage 10-20 sekunder om at starte, og den giver ingen visuel feedback om, at den er ved at indlæse.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installer [Epic Games Launcher](https://launcher.epicgames.com/) ved at vælge _Install > Gaming > Epic Games_ i Omarchy-menuen (`Super + Space`). Det er Epics egen native Linux-launcher, stadig i preview, og den sætter selv Proton op første gang, et Windows-spil har brug for det. Spil, der er afhængige af anti-cheat, som Fortnite, kører endnu ikke på Linux.

## RetroArch

Installer [RetroArch](https://www.retroarch.com/) ved at vælge _Install > Gaming > RetroArch_ i Omarchy-menuen (`Super + Space`). Den leveres med det fulde sæt af libretro-kerner, så alle de klassiske systemer er dækket.

RetroArch er fuldt forudkonfigureret med den smukke CRT Royale-shader for det perfekte retro-look. Menuen er en pixel-art-solnedgang over et neon-gitter, tegnet i farverne fra dit aktuelle tema, med box art ved siden af hvert spil, når du først har scannet dine ROM'er. Skift tema, og menuen følger med, næste gang du starter RetroArch.

Sådan kommer du i gang:

1. Læg dine BIOS-filer i `~/Games/bios` og dine ROM'er i `~/Games/roms`.
2. Start RetroArch med `Super + Space`, og skriv `retro`.
3. Scan mappen `~/Games/roms`, og så er du klar til at spille.

Du kan også give et favoritspil sin egen indgang i app-starteren med _Install > Gaming > RetroArch Game Launcher_, så du kan vælge en kerne og en ROM og hoppe direkte ind i spillet fra `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installer Xbox Cloud Gaming-webappen ved at vælge _Install > Gaming > Xbox Cloud Gaming_ i Omarchy-menuen (`Super + Space`). Det er "bare" en webapp til tjenesten, men den starter hurtigt og kører flot i 1080p.

Hvis du allerede har Xbox Game Pass, er det en solid måde at spille Fortnite og andre titler på, som du ikke kan køre nativt på Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installer cloud-gaming-tjenesten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ved at vælge _Install > Gaming > NVIDIA GeForce NOW_ i Omarchy-menuen (`Super + Space`). Endnu en god måde at spille titler på, som ikke er tilgængelige nativt på Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installer Minecraft ved at vælge _Install > Gaming > Minecraft_ i Omarchy-menuen (`Super + Space`).

Ligesom med Steam skal du bemærke, at det kan tage et stykke tid, efter du har logget ind eller startet det, før den næste skærm vises, og du får ingen feedback, mens du venter.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Installer understøttelse af Bluetooth Xbox-controllere ved at vælge _Install > Gaming > Xbox Controllers_ i Omarchy-menuen (`Super + Space`). Par controllerne via Bluetooth (`Super + Ctrl + B`), så virker de i alle dine spil. Du har ikke brug for det her, hvis du bare forbinder din controller med et USB-C-kabel.

## Moonlight (Game streaming from a PC)

Installer [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) ved at vælge _Install > Gaming > Moonlight_ i Omarchy-menuen (`Super + Space`), så kan du streame spil fra en Windows-PC, der kører [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Hvis både din Omarchy-maskine og den eksterne gaming-PC er forbundet med kabel, kan oplevelsen ikke skelnes fra at spille lokalt. Skru opløsningen op til native, sæt opdateringen til 120Hz, og skru bitraten helt op — det er den bedste måde at spille konkurrenceprægede skydespil som Fortnite på Linux.

Du kan også gøre en Omarchy-maskine til vært ved at køre `omarchy install service sunshine`, som installerer Sunshine og åbner Moonlight-streaming-portene for dit LAN og Tailscale.

## Battle.net

Installer [Battle.net](https://eu.shop.battle.net/en-us) ved at vælge _Install > Gaming > Battle.net_ i Omarchy-menuen (`Super + Space`). Det giver dig titler som Diablo, Starcraft og World of Warcraft som en selvstændig installation, der kører under GE-Proton — uden behov for Steam, Lutris eller Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Installer [Lutris](https://lutris.net/) ved at vælge _Install > Gaming > Lutris_ i Omarchy-menuen (`Super + Space`). Lutris er måden at spille Windows-spil fra butikker som EA og Ubisoft Connect, der ikke har deres eget installationsprogram ovenfor.

Installationen er lidt kluntet og ser til tider ud, som om der ikke sker noget — vær bare tålmodig, den arbejder i baggrunden.

## Heroic Launcher

Installer [Heroic Launcher](https://heroicgameslauncher.com/) ved at vælge _Install > Gaming > Heroic Launcher_ i Omarchy-menuen (`Super + Space`). Heroic er en open-source launcher til spil fra GOG og Amazon Prime Gaming, og den kan også køre dit Epic Games-bibliotek.

Ligesom Lutris kan den føles langsom og kluntet, mens den installerer spil. Giv den tid.
