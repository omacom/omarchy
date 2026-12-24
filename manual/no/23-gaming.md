# Spilling

Omarchy er ikke bare for _pRoDUcTiVItY_, det er også for å ha det gøy, og hva er vel morsommere enn spilling? Takket være Valves utrolige arbeid med [Proton-kompatibilitetslaget](https://en.wikipedia.org/wiki/Proton_(software)), som lar Windows-spill kjøre på Linux, finnes det nå titusenvis av spillbare moderne spill her. Å, og visste du at [Steam Deck](https://store.steampowered.com/steamdeck/) faktisk kjører Arch!

Alle spillinstallasjonsprogrammer finnes under _Installer > Spilling_ i Omarchy-menyen (`Super + Space`), og _Fjern > Spilling_ angrer alle sammen. Når de er installert, starter du hvert av dem ved å skrive navnet der, akkurat som med alle andre apper.

| Installasjonsprogram | Hva det er til | Maskiner |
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
| [Xbox Controllers](#xbox-controllers) | En fiks for trådløse kontrollere som ikke vil pares | Alle |

Mens et spill har fokus, flytter musepekeren seg ut av veien: den skjules etter et par sekunder uten bevegelse og kommer tilbake når du beveger musa. Praktisk når du spiller med en kontroller.

## Steam

Installer [Steam](https://store.steampowered.com/) med _Installer > Spilling > Steam_.

Merk at Steam kan bruke 10-20 sekunder på å starte, og den kommer ikke til å gi noen visuell tilbakemelding på at den laster.

![Steam-butikken som kjører på Omarchy](images/gaming-steam.webp)

## Epic Games

Installer [Epic Games Launcher](https://launcher.epicgames.com/) med _Installer > Spilling > Epic Games_.

### Fortnite

Fortnite kjører på Omarchy i Epics Linux-beta, på Intel- og AMD-PC-er med Secure Boot satt opp:

1. Sett opp [Secure Boot](49-security.md#secure-boot).
2. Installer Epic Games Launcher, logg inn og installer Fortnite.
3. Start Fortnite og følg eventuelle instruksjoner fra Easy Anti-Cheat.

Turneringer er ikke tilgjengelige i Linux-betaen ennå. Se [Epics FAQ om Linux-betaen](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Installer [Battle.net](https://eu.shop.battle.net/en-us) med _Installer > Spilling > Battle.net_. Dette gir deg titler som Diablo, Starcraft og World of Warcraft som en frittstående installasjon som kjører under GE-Proton (en fellesskapsbygget versjon av Proton), så du trenger ikke Steam, Lutris eller Heroic.

![StarCraft som kjører gjennom Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows-spill)

Installer [Lutris](https://lutris.net/) med _Installer > Spilling > Lutris_. Lutris er måten å spille Windows-spill fra butikker som EA og Ubisoft Connect som ikke har sitt eget installasjonsprogram her, på.

Installasjonen er litt ustø, og det ser til tider ut som ingenting skjer. Bare vær tålmodig, den jobber i bakgrunnen.

## Heroic Launcher

Installer [Heroic Launcher](https://heroicgameslauncher.com/) med _Installer > Spilling > Heroic Launcher_. Heroic er et startprogram med åpen kildekode for spill fra GOG og Amazon Prime Gaming, og den kan kjøre Epic Games-biblioteket ditt også.

Som Lutris kan den føles treg og ustø mens den installerer spill. Gi den tid.

## RetroArch

Installer [RetroArch](https://www.retroarch.com/) med _Installer > Spilling > RetroArch_. Den leveres med hele settet med libretro-kjerner (selve emulatorene), så alle de klassiske systemene er dekket.

RetroArch er ferdig konfigurert med den vakre CRT Royale-shaderen for det perfekte retroutseendet. Menyen er en solnedgang i pikselkunst over et neongitter, tegnet i fargene til det gjeldende temaet ditt, med omslagskunst ved siden av hvert spill når du har skannet ROM-ene dine. Bytt tema, så følger menyen etter neste gang du starter RetroArch.

Slik kommer du i gang:

1. Slipp BIOS-filene dine i `~/Games/bios` og ROM-ene dine i `~/Games/roms`.
2. Start RetroArch ved å trykke `Super + Space` og skrive `retro`.
3. Skann `~/Games/roms`-mappen, så er du klar til å spille.

Du kan også gi et favorittspill en egen oppføring i Omarchy-menyen med _Installer > Spilling > RetroArch Game Launcher_, der du kan velge en kjerne og en ROM og hoppe rett inn i spillet fra `Super + Space`.

![Et arkadespill som kjører i RetroArch med et CRT-filter](images/gaming-retroarch.webp)

## Minecraft

Installer Minecraft med _Installer > Spilling > Minecraft_.

Som Steam kan det ta en stund etter at du har logget inn eller startet, før neste skjerm vises, og du får ingen tilbakemelding mens du venter.

![Minecraft-startprogrammet](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Installer Xbox Cloud Gaming-nettappen med _Installer > Spilling > Xbox Cloud Gaming_. Den er «bare» en nettapp for tjenesten, men den starter raskt og kjører utmerket i 1080p.

Der tjenesten er tilgjengelig, strømmes Fortnite gratis med en Microsoft-konto, og Game Pass-abonnementer med skyspilling låser opp resten av katalogen.

![Xbox Cloud Gaming-biblioteket](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Installer skyspilltjenesten [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) med _Installer > Spilling > NVIDIA GeForce NOW_. En annen flott måte å spille titler som ikke er tilgjengelige innebygd på Linux, på.

![NVIDIA GeForce NOW-spillbiblioteket](images/gaming-geforce-now.webp)

## Moonlight (Spillstrømming fra en PC)

Installer [Moonlight-klienten](https://github.com/moonlight-stream/moonlight-qt) med _Installer > Spilling > Moonlight_, så kan du strømme spill fra en Windows-PC som kjører [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Hvis begge maskinene er tilkoblet med kabel, føles strømmen lokal. Sett innebygd oppløsning, 120Hz og maksimal bitrate, så kan du spille spill som bare finnes på Windows, som Valorant eller Call of Duty, fra Omarchy-skrivebordet ditt.

Du kan også gjøre en Omarchy-maskin til vert ved å kjøre `omarchy install service sunshine`, som installerer Sunshine og åpner Moonlight-strømmeportene for LAN-et og Tailscale ditt.

## Bærbare PC-er med to GPU-er

Noen spillbærbare, som ASUS ROG Zephyrus G14, har både en strømsparende integrert GPU og en dedikert en til spill. På dem har Omarchy-menyen en bryter under _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ bruker bare den integrerte GPU-en og holder den dedikerte av. Det er valget for batterilevetid.
- _Switch to dGPU_ går tilbake til hybridmodus, der den dedikerte GPU-en er tilgjengelig for spill.

Bare den du ikke er i, vises. Når du velger den, blir du bedt om å bekrefte, og deretter startes maskinen på nytt, siden endringen først trer i kraft ved en ny start. Første gangen installerer den også `supergfxctl`-verktøyet som utfører byttet.

Fra en terminal gjør `omarchy device gpu hybrid` det samme. På en maskin med én GPU finnes ikke oppføringen i menyen i det hele tatt.

## Xbox-kontrollere

Xbox-kontrollere bare fungerer. Koble til en med en USB-kabel, eller par den over Bluetooth (`Super + Ctrl + B`).

Hvis en trådløs kontroller fortsetter å blinke etter paring, kjører du _Installer > Spilling > Xbox-kontrollere_ hvis den er der, og deretter glemmer du kontrolleren og parer den på nytt. Andre Bluetooth-enheter kan også måtte pares på nytt.

Hvis du har installert en annen kjerne eller holdt Omarchy-kjernen tilbake fra oppdateringer, legger _Installer > Spilling > Xbox-kontrollere_ til Bluetooth-støtte som bare fungerer med [Secure Boot](49-security.md#secure-boot) av. For å bytte til den signerte driveren går du tilbake til bare Omarchy-kjernen, lar den oppdateres, og deretter kjører du `omarchy install gaming xbox-controllers`.
