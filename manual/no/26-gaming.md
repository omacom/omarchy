# Spilling

Omarchy er ikke bare for _pRoDuKtIvItEt_, det er også for å ha det gøy, og hva er vel morsommere enn spilling? Omarchy leveres med en hel pakke med spillmuligheter — Steam og RetroArch for opprinnelig og retro spilling, Epic Games Launcher, Battle.net, Lutris og Heroic for butikker utenom Steam, Moonlight for PC-strømming, Xbox Cloud Gaming + NVIDIA GeForce NOW for skyen, pluss den eviggrønne Minecraft.

Takket være Valves utrolige arbeid med [Proton-kompatibilitetslaget](https://en.wikipedia.org/wiki/Proton_(software)) finnes det nå titusenvis av moderne spill som kan spilles på Linux. Å, og visste du at [Steam Deck](https://store.steampowered.com/steamdeck/) faktisk kjører Arch!

Alle installasjonsprogrammene for spill ligger under _Installer > Spilling_ i Omarchy-menyen (`Super + Space`). Hvis du noen gang vil angre en av dem, bruker du _Fjern > Spilling_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris og Heroic tilbys bare på x86-maskiner.

Mens et spill har fokus, holder musepekeren seg unna: den skjuler seg etter et par sekunder i ro, og kommer tilbake når du beveger musen. Praktisk når du spiller med en kontroller.

## Steam

Installer [Steam](https://store.steampowered.com/) ved å velge _Installer > Spilling > Steam_ fra Omarchy-menyen (`Super + Space`).

Etter at du har installert det, kan du starte Steam med `Super + Space`.

Merk at Steam kan bruke 10-20 sekunder på å starte opp, og at det ikke kommer til å gi noen visuell tilbakemelding på at det laster inn.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installer [Epic Games Launcher](https://launcher.epicgames.com/) ved å velge _Installer > Spilling > Epic Games_ fra Omarchy-menyen (`Super + Space`). Dette er Epics eget opprinnelige startprogram for Linux, fortsatt i forhåndsvisning, og det setter opp Proton på egen hånd første gang et Windows-spill trenger det. Spill som er avhengige av anti-cheat, som Fortnite, kjører ikke på Linux ennå.

## RetroArch

Installer [RetroArch](https://www.retroarch.com/) ved å velge _Installer > Spilling > RetroArch_ fra Omarchy-menyen (`Super + Space`). Det leveres med hele settet med libretro-kjerner, så alle de klassiske systemene er dekket.

RetroArch er fullt ferdigkonfigurert med den vakre CRT Royale-shaderen for det perfekte retroutseendet. Menyen er en pikselkunst-solnedgang over et neongitter, tegnet i fargene til det gjeldende temaet ditt, med omslagskunst ved siden av hvert spill når du har skannet ROM-ene dine. Bytter du tema, følger menyen etter neste gang du starter RetroArch.

For å komme i gang:

1. Legg BIOS-filene dine i `~/Games/bios` og ROM-ene dine i `~/Games/roms`.
2. Start RetroArch med `Super + Space` og skriv `retro`.
3. Skann `~/Games/roms`-mappen, så er du klar til å spille.

Du kan også gi et favorittspill en egen oppføring i appstarteren med _Installer > Spilling > RetroArch Game Launcher_, som lar deg velge en kjerne og en ROM, og hoppe rett inn i spillet fra `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installer nettappen Xbox Cloud Gaming ved å velge _Installer > Spilling > Xbox Cloud Gaming_ fra Omarchy-menyen (`Super + Space`). Den er «bare» en nettapp for tjenesten, men den er rask å starte og kjører flott i 1080p.

Hvis du allerede har Xbox Game Pass, er dette en solid måte å spille Fortnite og andre titler du ikke kan kjøre opprinnelig på Linux, på.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installer skyspilltjenesten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ved å velge _Installer > Spilling > NVIDIA GeForce NOW_ fra Omarchy-menyen (`Super + Space`). Enda en flott måte å spille titler som ikke er tilgjengelige opprinnelig på Linux, på.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installer Minecraft ved å velge _Installer > Spilling > Minecraft_ fra Omarchy-menyen (`Super + Space`).

Som med Steam må du merke deg at det kan ta en stund etter innlogging eller oppstart før neste skjerm vises, og at du ikke får noen tilbakemelding mens du venter.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-kontrollere

Installer støtte for Bluetooth Xbox-kontrollere ved å velge _Installer > Spilling > Xbox Controllers_ fra Omarchy-menyen (`Super + Space`). Koble kontrollerne sammen via Bluetooth (`Super + Ctrl + B`), så fungerer de i alle spillene dine. Du trenger ikke dette hvis du bare kobler kontrolleren til med en USB-C-kabel.

## Moonlight (spillstrømming fra en PC)

Installer [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) ved å velge _Installer > Spilling > Moonlight_ fra Omarchy-menyen (`Super + Space`), så kan du strømme spill fra en Windows-PC som kjører [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Hvis både Omarchy-maskinen din og den eksterne spill-PC-en er kablet, er opplevelsen umulig å skille fra å spille lokalt. Skru oppløsningen opp til opprinnelig, sett oppdateringen til 120Hz, og maks ut bithastigheten — dette er den beste måten å spille konkurranseskytespill som Fortnite på Linux på.

Du kan også gjøre en Omarchy-maskin om til vert ved å kjøre `omarchy install service sunshine`, som installerer Sunshine og åpner Moonlight-strømmeportene for LAN og Tailscale.

## Battle.net

Installer [Battle.net](https://eu.shop.battle.net/en-us) ved å velge _Installer > Spilling > Battle.net_ fra Omarchy-menyen (`Super + Space`). Dette gir deg titler som Diablo, Starcraft og World of Warcraft som en frittstående installasjon som kjører under GE-Proton — ingen Steam, Lutris eller Heroic trengs.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-spill)

Installer [Lutris](https://lutris.net/) ved å velge _Installer > Spilling > Lutris_ fra Omarchy-menyen (`Super + Space`). Lutris er måten å spille Windows-spill fra butikker som EA og Ubisoft Connect som ikke har sitt eget installasjonsprogram ovenfor, på.

Installasjonen er litt kronglete og ser til tider ut som om ingenting skjer — bare vær tålmodig, den jobber i bakgrunnen.

## Heroic Launcher

Installer [Heroic Launcher](https://heroicgameslauncher.com/) ved å velge _Installer > Spilling > Heroic Launcher_ fra Omarchy-menyen (`Super + Space`). Heroic er et startprogram med åpen kildekode for spill fra GOG og Amazon Prime Gaming, og det kan kjøre Epic Games-biblioteket ditt også.

Som med Lutris kan det føles tregt og kronglete mens det installerer spill. Gi det tid.
