# Hranie hier

Omarchy nie je len na _pRoDUcTiVItU_, je aj na zábavu, a čo je zábavnejšie než hranie hier? Vďaka neuveriteľnej práci Valve na [kompatibilnej vrstve Proton](https://en.wikipedia.org/wiki/Proton_(software)), ktorá umožňuje spúšťať Windows hry na Linuxe, sú tu teraz desaťtisíce hrateľných moderných hier. Aha, a vedeli ste, že [Steam Deck](https://store.steampowered.com/steamdeck/) v skutočnosti beží na Arch!

Každý herný inštalátor nájdete v ponuke Omarchy v časti _Install > Gaming_ (`Super + Space`) a časť _Remove > Gaming_ ktorýkoľvek z nich zas odstráni. Po nainštalovaní každý z nich spustíte tak, že tam napíšete jeho názov, rovnako ako akúkoľvek inú aplikáciu.

| Inštalátor | Na čo slúži | Počítače |
| --- | --- | --- |
| [Steam](#steam) | Vaša knižnica Steam, s Windows hrami bežiacimi cez Proton | Všetky |
| [Epic Games](#epic-games) | Epic Games Launcher vrátane Fortnite | Iba x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Iba x86 |
| [Lutris](#lutris-windows-games) | Windows hry z obchodov ako EA a Ubisoft Connect | Iba x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming a vaša knižnica Epic | Iba x86 |
| [RetroArch](#retroarch) | Emulácia klasických systémov | Všetky |
| [Minecraft](#minecraft) | Minecraft | Iba x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Cloudové streamovanie od Microsoftu | Všetky |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Cloudové streamovanie od NVIDIA | Iba x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streamovanie z vlastného herného počítača | Všetky |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope a GameMode | Všetky |
| [Xbox Controllers](#xbox-controllers) | Oprava pre bezdrôtové ovládače, ktoré sa nedajú spárovať | Všetky |

Kým je hra v popredí, kurzor myši ustúpi z cesty: po pár sekundách nečinnosti sa skryje a vráti sa, keď pohnete myšou. Praktické, keď hráte s ovládačom.

## Steam

Nainštalujte si [Steam](https://store.steampowered.com/) pomocou _Install > Gaming > Steam_.

Upozorňujeme, že spustenie Steamu môže trvať 10-20 sekúnd a nedá vám žiadnu vizuálnu spätnú väzbu, že sa načítava.

![Obchod Steam bežiaci na Omarchy](images/gaming-steam.webp)

## Epic Games

Nainštalujte si [Epic Games Launcher](https://launcher.epicgames.com/) pomocou _Install > Gaming > Epic Games_.

### Fortnite

Fortnite beží na Omarchy v Linux beta verzii od Epicu, na počítačoch Intel a AMD s nastaveným Secure Boot:

1. Nastavte si [Secure Boot](49-security.md#secure-boot).
2. Nainštalujte si Epic Games Launcher, prihláste sa a nainštalujte si Fortnite.
3. Spustite Fortnite a postupujte podľa prípadných výziev Easy Anti-Cheat.

Turnaje zatiaľ v Linux beta verzii nie sú dostupné. Pozrite si [časté otázky k Linux beta verzii od Epicu](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Nainštalujte si [Battle.net](https://eu.shop.battle.net/en-us) pomocou _Install > Gaming > Battle.net_. Získate tak tituly ako Diablo, Starcraft a World of Warcraft ako samostatnú inštaláciu bežiacu pod GE-Proton (komunitná verzia Protonu), takže nepotrebujete Steam, Lutris ani Heroic.

![StarCraft bežiaci cez Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows hry)

Nainštalujte si [Lutris](https://lutris.net/) pomocou _Install > Gaming > Lutris_. Lutris je spôsob, ako hrať Windows hry z obchodov ako EA a Ubisoft Connect, ktoré tu nemajú vlastný inštalátor.

Inštalácia je trochu kostrbatá a občas to vyzerá, že sa nič nedeje. Buďte len trpezliví, na pozadí to pracuje.

## Heroic Launcher

Nainštalujte si [Heroic Launcher](https://heroicgameslauncher.com/) pomocou _Install > Gaming > Heroic Launcher_. Heroic je open-source spúšťač pre hry z GOG a Amazon Prime Gaming a dokáže spustiť aj vašu knižnicu Epic Games.

Podobne ako Lutris môže pri inštalovaní hier pôsobiť pomaly a kostrbato. Dajte mu čas.

## RetroArch

Nainštalujte si [RetroArch](https://www.retroarch.com/) pomocou _Install > Gaming > RetroArch_. Dodáva sa s kompletnou sadou jadier libretro (samotné emulátory), takže sú pokryté všetky klasické systémy.

RetroArch je kompletne predkonfigurovaný s nádherným shaderom CRT Royale pre ten dokonalý retro vzhľad. Jeho ponuka je pixel-artový západ slnka nad neónovou mriežkou, nakreslený vo farbách vašej aktuálnej témy, s obalmi hier vedľa každej hry, keď naskenujete svoje ROM. Prepnite tému a ponuka sa prispôsobí pri ďalšom spustení RetroArch.

Ako začať:

1. Vložte svoje súbory BIOS do `~/Games/bios` a svoje ROM do `~/Games/roms`.
2. Spustite RetroArch stlačením `Super + Space` a napísaním `retro`.
3. Naskenujte adresár `~/Games/roms` a môžete hrať.

Obľúbenej hre môžete dať aj vlastnú položku v ponuke Omarchy pomocou _Install > Gaming > RetroArch Game Launcher_, kde si môžete vybrať jadro a ROM a skočiť rovno do hry z `Super + Space`.

![Arkádová hra bežiaca v RetroArch s CRT filtrom](images/gaming-retroarch.webp)

## Minecraft

Nainštalujte si Minecraft pomocou _Install > Gaming > Minecraft_.

Podobne ako pri Steame môže po prihlásení alebo spustení chvíľu trvať, kým sa zobrazí ďalšia obrazovka, a počas čakania nedostanete žiadnu spätnú väzbu.

![Spúšťač Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Nainštalujte si webovú aplikáciu Xbox Cloud Gaming pomocou _Install > Gaming > Xbox Cloud Gaming_. Je to „len“ webová aplikácia pre túto službu, ale rýchlo sa spúšťa a skvele beží v rozlíšení 1080p.

Tam, kde je služba dostupná, sa Fortnite streamuje zadarmo s účtom Microsoft a plány Game Pass s cloudovým hraním sprístupnia zvyšok katalógu.

![Knižnica Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Nainštalujte si cloudovú hernú službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) pomocou _Install > Gaming > NVIDIA GeForce NOW_. Ďalší skvelý spôsob, ako hrať tituly, ktoré nie sú natívne dostupné na Linuxe.

![Herná knižnica NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Streamovanie hier z počítača)

Nainštalujte si [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) pomocou _Install > Gaming > Moonlight_ a môžete streamovať hry z Windows počítača, na ktorom beží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ak sú oba počítače pripojené káblom, stream pôsobí ako lokálne hranie. Nastavte natívne rozlíšenie, 120Hz a maximálny bitrate a z pracovnej plochy Omarchy môžete hrať hry určené len pre Windows, ako Valorant alebo Call of Duty.

Počítač s Omarchy môžete premeniť aj na hostiteľa spustením `omarchy install service sunshine`, čím sa nainštaluje Sunshine a otvoria sa streamovacie porty Moonlight pre vašu LAN a Tailscale.

## Gaming Tools

Nainštalujte si MangoHud, Gamescope a GameMode naraz pomocou _Install > Gaming > Gaming Tools_. Používate ich z možností spustenia hry v Steame alebo inom spúšťači:

| Možnosť spustenia | Čo robí |
| --- | --- |
| `MANGOHUD=1 %command%` | Zobrazuje prekrytie s FPS a časmi snímok |
| `gamemoderun %command%` | Dáva hre prioritu CPU |
| `gamescope -f -- %command%` | Spúšťa hru na celú obrazovku vo vlastnom malom kompozítore, izolovane od pracovnej plochy |

Po inštalácii sa odhláste a znova prihláste, aby GameMode mohol uplatniť svoje zvýšenie priority.

## Notebooky s dvoma GPU

Niektoré herné notebooky, ako ASUS ROG Zephyrus G14, majú úspornú integrovanú GPU aj dedikovanú GPU na hry. Na takýchto počítačoch má ponuka Omarchy prepínač v časti _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ používa iba integrovanú GPU a dedikovanú necháva vypnutú. Túto možnosť chcete pre výdrž batérie.
- _Switch to dGPU_ sa vracia do hybridného režimu, v ktorom je dedikovaná GPU dostupná pre hry.

Zobrazuje sa iba tá možnosť, v ktorej práve nie ste. Po jej výbere budete musieť potvrdiť a potom sa počítač reštartuje, pretože zmena sa prejaví až pri čerstvom štarte. Pri prvom použití sa nainštaluje aj nástroj `supergfxctl`, ktorý prepínanie vykonáva.

Z terminálu to isté urobí `omarchy device gpu hybrid`. Na počítači s jednou GPU táto položka v ponuke vôbec nie je.

## Xbox Controllers

Ovládače Xbox jednoducho fungujú. Pripojte jeden káblom USB alebo ho spárujte cez Bluetooth (`Super + Ctrl + B`).

Ak bezdrôtový ovládač po spárovaní stále bliká, spustite _Install > Gaming > Xbox Controllers_, ak tam je, potom ovládač zabudnite a spárujte ho znova. Možno bude potrebné znova spárovať aj iné zariadenia Bluetooth.

Ak ste si nainštalovali iný kernel alebo ste kernel Omarchy pozastavili pred aktualizáciami, _Install > Gaming > Xbox Controllers_ pridáva podporu Bluetooth, ktorá funguje iba s vypnutým [Secure Boot](49-security.md#secure-boot). Ak chcete prejsť na podpísaný ovládač, vráťte sa iba ku kernelu Omarchy, nechajte ho aktualizovať a potom spustite `omarchy install gaming xbox-controllers`.
