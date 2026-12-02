# Spil

Omarchy er ikke kun til _pRoDUkTiViTeT_, det er også til at have det sjovt, og hvad er sjovere end gaming? Omarchy leveres med en hel pakke af spilmuligheder — Steam og RetroArch til native spil og retrospil, Epic Games Launcher, Battle.net, Lutris og Heroic til butikker, der ikke er Steam, Moonlight til streaming fra PC, Xbox Cloud Gaming + NVIDIA GeForce NOW til cloudgaming, plus det eviggrønne Minecraft.

Takket være Valves utrolige arbejde med [Proton-kompatibilitetslaget](https://en.wikipedia.org/wiki/Proton_(software)) findes der nu titusindvis af moderne spil, der kan spilles på Linux. Åh, og vidste du, at [Steam Deck](https://store.steampowered.com/steamdeck/) faktisk kører Arch!

Alle spilinstallationsprogrammer ligger under _Installer > Spil_ i Omarchy-menuen (`Super + Space`). Hvis du nogensinde vil fortryde et af dem, skal du bruge _Fjern > Spil_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris og Heroic tilbydes kun på x86-maskiner.

## Steam

Installer [Steam](https://store.steampowered.com/) ved at vælge _Installer > Spil > Steam_ i Omarchy-menuen (`Super + Space`).

Når du har installeret det, kan du starte Steam med `Super + Space`.

Bemærk, at Steam kan tage 10-20 sekunder om at starte, og den giver ingen visuel feedback om, at den indlæses.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installer [Epic Games Launcher](https://launcher.epicgames.com/) ved at vælge _Installer > Spil > Epic Games_ i Omarchy-menuen (`Super + Space`). Det er Epics egen native Linux-launcher, stadig i preview, og den opsætter selv Proton, første gang et Windows-spil har brug for det. Spil, der er afhængige af anti-cheat, som Fortnite, kører endnu ikke på Linux.

## RetroArch

Installer [RetroArch](https://www.retroarch.com/) ved at vælge _Installer > Spil > RetroArch_ i Omarchy-menuen (`Super + Space`). Den leveres med det fulde sæt af libretro-kerner, så alle de klassiske systemer er dækket.

RetroArch er fuldt forudkonfigureret med den smukke CRT Royale-shader for det perfekte retrolook.

Sådan kommer du i gang:

1. Læg dine BIOS-filer i `~/Games/bios` og dine ROM'er i `~/Games/roms`.
2. Start RetroArch med `Super + Space` og skriv `retro`.
3. Scan mappen `~/Games/roms`, så er du klar til at spille.

Du kan også give et yndlingsspil sin egen post i app-launcheren med _Installer > Spil > RetroArch Game Launcher_, som lader dig vælge en kerne og en ROM og hoppe direkte ind i spillet fra `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installer Xbox Cloud Gaming-webappen ved at vælge _Installer > Spil > Xbox Cloud Gaming_ i Omarchy-menuen (`Super + Space`). Det er "bare" en webapp til tjenesten, men den starter hurtigt og kører fremragende i 1080p.

Hvis du allerede har Xbox Game Pass, er det en solid måde at spille Fortnite og andre titler på, som du ikke kan køre som native spil på Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installer cloudgaming-tjenesten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ved at vælge _Installer > Spil > NVIDIA GeForce NOW_ i Omarchy-menuen (`Super + Space`). Endnu en fremragende måde at spille titler på, der ikke er tilgængelige som native spil på Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installer Minecraft ved at vælge _Installer > Spil > Minecraft_ i Omarchy-menuen (`Super + Space`).

Ligesom med Steam skal du bemærke, at der kan gå et stykke tid efter login eller opstart, før den næste skærm vises, og du får ingen feedback, mens du venter.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-controllere

Installer understøttelse af Bluetooth Xbox-controllere ved at vælge _Installer > Spil > Xbox Controllers_ i Omarchy-menuen (`Super + Space`). Par controllerne via Bluetooth (`Super + Ctrl + B`), så virker de i alle dine spil. Du behøver ikke dette, hvis du bare tilslutter din controller med et USB-C-kabel.

## Moonlight (spilstreaming fra en PC)

Installer [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) ved at vælge _Installer > Spil > Moonlight_ i Omarchy-menuen (`Super + Space`), så kan du streame spil fra en Windows-PC, der kører [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Hvis både din Omarchy-maskine og den eksterne gaming-PC er kablet, kan oplevelsen ikke skelnes fra at spille lokalt. Skru opløsningen op til native, sæt opdateringshastigheden til 120Hz, og maksimér bitraten — det er den bedste måde at spille konkurrenceprægede skydespil som Fortnite på Linux.

Du kan også gøre en Omarchy-maskine til vært ved at køre `omarchy install service sunshine`, som installerer Sunshine og åbner Moonlight-streamingportene for dit LAN og Tailscale.

## Battle.net

Installer [Battle.net](https://eu.shop.battle.net/en-us) ved at vælge _Installer > Spil > Battle.net_ i Omarchy-menuen (`Super + Space`). Det giver dig titler som Diablo, Starcraft og World of Warcraft som en selvstændig installation, der kører under GE-Proton — ingen Steam, Lutris eller Heroic nødvendig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-spil)

Installer [Lutris](https://lutris.net/) ved at vælge _Installer > Spil > Lutris_ i Omarchy-menuen (`Super + Space`). Lutris er måden at spille Windows-spil fra butikker som EA og Ubisoft Connect, der ikke har deres eget installationsprogram ovenfor.

Installationen er lidt kluntet og ser til tider ud, som om der ikke sker noget — vær bare tålmodig, den arbejder i baggrunden.

## Heroic Launcher

Installer [Heroic Launcher](https://heroicgameslauncher.com/) ved at vælge _Installer > Spil > Heroic Launcher_ i Omarchy-menuen (`Super + Space`). Heroic er en open source-launcher til spil fra GOG og Amazon Prime Gaming, og den kan også køre dit Epic Games-bibliotek.

Ligesom Lutris kan den føles langsom og kluntet, mens den installerer spil. Giv den tid.
