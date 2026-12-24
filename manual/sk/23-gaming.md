# Hranie hier

Omarchy nie je len na _pRoDUcTiVItY_, je aj na zábavu, a čo je zábavnejšie než hranie hier? Vďaka neuveriteľnej práci Valve na [kompatibilizačnej vrstve Proton](https://en.wikipedia.org/wiki/Proton_(software)), ktorá umožňuje spúšťať hry pre Windows na Linuxe, sú tu teraz desiatky tisíc hrateľných moderných hier. Oh, a vedeli ste, že [Steam Deck](https://store.steampowered.com/steamdeck/) v skutočnosti beží na Archu!

Každý herný inštalátor nájdete v ponuke Omarchy v časti _Install > Gaming_ (`Super + Space`) a časť _Remove > Gaming_ ktorýkoľvek z nich zase odstráni. Po nainštalovaní každý z nich spustíte tak, že tam napíšete jeho názov, rovnako ako pri akejkoľvek inej aplikácii.

| Inštalátor | Na čo slúži | Počítače |
| --- | --- | --- |
| [Steam](#steam) | Vaša knižnica na Steame, s hrami pre Windows bežiacimi cez Proton | Všetky |
| [Epic Games](#epic-games) | Epic Games Launcher vrátane Fortnite | Len x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Len x86 |
| [Lutris](#lutris-windows-games) | Hry pre Windows z obchodov ako EA a Ubisoft Connect | Len x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming a vaša knižnica z Epic Games | Len x86 |
| [RetroArch](#retroarch) | Emulácia klasických systémov | Všetky |
| [Minecraft](#minecraft) | Minecraft | Len x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Cloudové streamovanie od Microsoftu | Všetky |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Cloudové streamovanie od NVIDIA | Len x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streamovanie z vášho vlastného herného PC | Všetky |
| [Xbox Controllers](#xbox-controllers) | Oprava pre bezdrôtové ovládače, ktoré sa nechcú spárovať | Všetky |

Keď má hra fokus, kurzor myši ustúpi z cesty: po pár sekundách nečinnosti sa skryje a vráti sa, keď pohnete myšou. Hodí sa to, keď hráte s ovládačom.

## Steam

Nainštalujte [Steam](https://store.steampowered.com/) cez _Install > Gaming > Steam_.

Upozorňujeme, že spustenie Steamu môže trvať 10-20 sekúnd a nebude vám dávať žiadnu vizuálnu spätnú väzbu, že sa načítava.

![Obchod Steam bežiaci na Omarchy](images/gaming-steam.webp)

## Epic Games

Nainštalujte [Epic Games Launcher](https://launcher.epicgames.com/) cez _Install > Gaming > Epic Games_.

### Fortnite

Fortnite beží na Omarchy v Linuxovej bete od Epicu, na počítačoch Intel a AMD s nastaveným Secure Boot:

1. Nastavte [Secure Boot](49-security.md#secure-boot).
2. Nainštalujte Epic Games Launcher, prihláste sa a nainštalujte Fortnite.
3. Spustite Fortnite a postupujte podľa všetkých výziev Easy Anti-Cheat.

Turnaje zatiaľ v Linuxovej bete nie sú k dispozícii. Pozrite si [Časté otázky k Linuxovej bete od Epicu](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Nainštalujte [Battle.net](https://eu.shop.battle.net/en-us) cez _Install > Gaming > Battle.net_. Získate tak tituly ako Diablo, Starcraft a World of Warcraft ako samostatnú inštaláciu bežiacu pod GE-Proton (komunitná verzia Protonu), takže nepotrebujete Steam, Lutris ani Heroic.

![StarCraft bežiaci cez Battle.net](images/gaming-starcraft.webp)

## Lutris (hry pre Windows)

Nainštalujte [Lutris](https://lutris.net/) cez _Install > Gaming > Lutris_. Lutris je spôsob, ako hrať hry pre Windows z obchodov ako EA a Ubisoft Connect, ktoré tu nemajú vlastný inštalátor.

Inštalácia je trochu kostrbatá a občas to vyzerá, akoby sa nič nedialo. Len buďte trpezliví, na pozadí to pracuje.

## Heroic Launcher

Nainštalujte [Heroic Launcher](https://heroicgameslauncher.com/) cez _Install > Gaming > Heroic Launcher_. Heroic je open-source launcher pre hry z GOG a Amazon Prime Gaming a dokáže spustiť aj vašu knižnicu z Epic Games.

Rovnako ako Lutris môže pri inštalácii hier pôsobiť pomaly a kostrbato. Dajte mu čas.

## RetroArch

Nainštalujte [RetroArch](https://www.retroarch.com/) cez _Install > Gaming > RetroArch_. Dodáva sa s kompletnou sadou jadier libretro (samotné emulátory), takže sú pokryté všetky klasické systémy.

RetroArch je kompletne predkonfigurovaný s krásnym shaderom CRT Royale pre ten dokonalý retro vzhľad. Jeho ponuka je pixel-art západ slnka nad neónovou mriežkou, nakreslená vo farbách vašej aktuálnej témy, s box artom vedľa každej hry, keď naskenujete svoje ROM. Prepnite tému a ponuka sa pri ďalšom spustení RetroArchu prispôsobí.

Ako začať:

1. Vložte svoje súbory BIOS do `~/Games/bios` a svoje ROM do `~/Games/roms`.
2. Spustite RetroArch stlačením `Super + Space` a napísaním `retro`.
3. Naskenujte priečinok `~/Games/roms` a môžete hrať.

Obľúbenej hre môžete dať aj vlastnú položku v ponuke Omarchy cez _Install > Gaming > RetroArch Game Launcher_, čo vám umožní vybrať jadro a ROM a skočiť rovno do hry z `Super + Space`.

![Arkádová hra bežiaca v RetroArch s CRT filtrom](images/gaming-retroarch.webp)

## Minecraft

Nainštalujte Minecraft cez _Install > Gaming > Minecraft_.

Rovnako ako pri Steame môže po prihlásení alebo spustení trvať chvíľu, kým sa zobrazí ďalšia obrazovka, a počas čakania nebudete mať žiadnu spätnú väzbu.

![Launcher Minecraftu](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Nainštalujte webovú aplikáciu Xbox Cloud Gaming cez _Install > Gaming > Xbox Cloud Gaming_. Je to „len“ webová aplikácia pre túto službu, ale rýchlo sa spúšťa a skvele beží pri 1080p.

Tam, kde je služba dostupná, sa Fortnite streamuje zadarmo s účtom Microsoft a plány Game Pass s cloudovým hraním odomknú zvyšok katalógu.

![Knižnica Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Nainštalujte cloudovú hernú službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) cez _Install > Gaming > NVIDIA GeForce NOW_. Ďalší skvelý spôsob, ako hrať tituly, ktoré nie sú natívne dostupné na Linuxe.

![Knižnica hier NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Streamovanie hier z PC)

Nainštalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) cez _Install > Gaming > Moonlight_ a môžete streamovať hry z PC s Windows, na ktorom beží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ak sú oba počítače pripojené káblom, stream pôsobí ako lokálny. Nastavte natívne rozlíšenie, 120Hz a maximálny bitrate a môžete zo svojho desktopu Omarchy hrať hry len pre Windows, ako Valorant alebo Call of Duty.

Počítač s Omarchy môžete premeniť aj na hostiteľa spustením `omarchy install service sunshine`, čím sa nainštaluje Sunshine a otvoria sa porty na streamovanie cez Moonlight pre vašu LAN a Tailscale.

## Laptopy s dvoma GPU

Niektoré herné laptopy, ako ASUS ROG Zephyrus G14, majú energeticky úspornú integrovanú GPU aj dedikovanú GPU na hry. Na nich má ponuka Omarchy prepínač v časti _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ používa len integrovanú GPU a dedikovanú necháva vypnutú. Tá je na výdrž batérie.
- _Switch to dGPU_ sa vracia do hybridného režimu, v ktorom je dedikovaná GPU k dispozícii pre hry.

Zobrazuje sa len tá možnosť, v ktorej práve nie ste. Jej výber vás požiada o potvrdenie a potom sa reštartuje, pretože zmena sa prejaví až pri čerstvom štarte. Prvýkrát sa nainštaluje aj nástroj `supergfxctl`, ktorý prepínanie vykonáva.

Z terminálu robí to isté `omarchy device gpu hybrid`. Na počítači s jednou GPU táto položka v ponuke vôbec nie je.

## Xbox Controllers

Ovládače Xbox jednoducho fungujú. Pripojte jeden káblom USB alebo ho spárujte cez Bluetooth (`Super + Ctrl + B`).

Ak bezdrôtový ovládač po spárovaní stále bliká, spustite _Install > Gaming > Xbox Controllers_, ak tam je, potom ovládač zabudnite a spárujte ho znova. Možno bude potrebné znova spárovať aj iné zariadenia Bluetooth.

Ak ste nainštalovali iný kernel alebo ste kernel Omarchy nepustili k aktualizáciám, _Install > Gaming > Xbox Controllers_ pridáva podporu Bluetooth, ktorá funguje len s vypnutým [Secure Boot](49-security.md#secure-boot). Ak chcete prejsť na podpísaný ovládač, vráťte sa len na kernel Omarchy, nechajte ho aktualizovať a potom spustite `omarchy install gaming xbox-controllers`.
