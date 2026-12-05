# Hranie hier

Omarchy nie je len na _pRoDUkTiViTu_, je aj na zábavu, a čo je zábavnejšie než hranie hier? Omarchy dodáva celú sadu herných možností — Steam a RetroArch na natívne a retro hranie, Epic Games Launcher, Battle.net, Lutris a Heroic na obchody mimo Steamu, Moonlight na streamovanie z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW na cloud, plus nestarnúci Minecraft.

Vďaka neuveriteľnej práci Valve na [kompatibilnej vrstve Proton](https://en.wikipedia.org/wiki/Proton_(software)) sú teraz na Linuxe desaťtisíce hrateľných moderných hier. Aha, a vedeli ste, že [Steam Deck](https://store.steampowered.com/steamdeck/) v skutočnosti beží na Archu!

Všetky herné inštalátory nájdete v menu Omarchy (`Super + Space`) pod _Inštalovať > Hranie hier_. Ak budete chcieť niektorý niekedy odvolať, použite _Odstrániť > Hranie hier_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic sa ponúkajú len na počítačoch x86.

Kým je hra v popredí, kurzor myši sa odpratá z cesty: po pár sekundách nečinnosti sa skryje a vráti sa, keď pohnete myšou. Šikovné, keď hráte s ovládačom.

## Steam

Nainštalujte [Steam](https://store.steampowered.com/) výberom _Inštalovať > Hranie hier > Steam_ z menu Omarchy (`Super + Space`).

Po nainštalovaní budete môcť Steam spustiť pomocou `Super + Space`.

Upozorňujeme, že spustenie Steamu môže trvať 10-20 sekúnd a nebude poskytovať žiadnu vizuálnu spätnú väzbu, že sa načítava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainštalujte [Epic Games Launcher](https://launcher.epicgames.com/) výberom _Inštalovať > Hranie hier > Epic Games_ z menu Omarchy (`Super + Space`).

### Fortnite

Fortnite beží na Omarchy v linuxovej bete od Epicu, na PC s Intel a AMD s nastaveným Secure Boot:

1. Nastavte [Secure Boot](48-security.md#secure-boot).
2. Nainštalujte Epic Games Launcher, prihláste sa a nainštalujte Fortnite.
3. Spustite Fortnite a riaďte sa všetkými výzvami Easy Anti-Cheat.

Turnaje zatiaľ v linuxovej bete nie sú dostupné. Pozrite si [časté otázky o linuxovej bete od Epicu](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Nainštalujte [RetroArch](https://www.retroarch.com/) výberom _Inštalovať > Hranie hier > RetroArch_ z menu Omarchy (`Super + Space`). Dodáva sa s kompletnou sadou jadier libretro, takže sú pokryté všetky klasické systémy.

RetroArch je kompletne prednastavený s krásnym shaderom CRT Royale pre ten dokonalý retro vzhľad. Jeho menu je pixel-art západ slnka nad neónovou mriežkou, nakreslený vo farbách vašej aktuálnej témy, s box artom vedľa každej hry, keď už máte naskenované svoje ROM. Prepnite tému a menu sa pri ďalšom spustení RetroArch prispôsobí.

Ako začať:

1. Vložte svoje súbory BIOS do `~/Games/bios` a svoje ROM do `~/Games/roms`.
2. Spustite RetroArch pomocou `Super + Space` a napísaním `retro`.
3. Naskenujte adresár `~/Games/roms` a môžete hrať.

Obľúbenej hre môžete dať aj vlastnú položku v spúštači aplikácií cez _Inštalovať > Hranie hier > RetroArch Game Launcher_, kde si vyberiete jadro a ROM a skočíte rovno do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Nainštalujte webovú aplikáciu Xbox Cloud Gaming výberom _Inštalovať > Hranie hier > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). Je to „len“ webová aplikácia pre túto službu, ale rýchlo sa spúšťa a beží skvele v 1080p.

Tam, kde je služba dostupná, Fortnite streamujete zadarmo s účtom Microsoft a predplatné Game Pass s cloudovým hraním sprístupní zvyšok katalógu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Nainštalujte cloudovú hernú službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) výberom _Inštalovať > Hranie hier > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). Ďalší skvelý spôsob, ako hrať tituly, ktoré nie sú natívne dostupné na Linuxe.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Nainštalujte Minecraft výberom _Inštalovať > Hranie hier > Minecraft_ z menu Omarchy (`Super + Space`).

Rovnako ako pri Steame upozorňujeme, že po prihlásení alebo spustení môže chvíľu trvať, kým sa zobrazí ďalšia obrazovka, a počas čakania nedostanete žiadnu spätnú väzbu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Ovládače Xbox

Ovládače Xbox jednoducho fungujú. Pripojte jeden káblom USB alebo ho spárujte cez Bluetooth (`Super + Ctrl + B`).

Ak bezdrôtový ovládač po spárovaní stále bliká, spustite _Inštalovať > Hranie hier > Ovládače Xbox_ z menu Omarchy (`Super + Space`), ak tam je, potom ovládač zabudnite a spárujte ho znova. Ostatné zariadenia Bluetooth možno bude treba spárovať znova tiež.

Ak ste nainštalovali iný kernel alebo ste kernel Omarchy pozdržali pred aktualizáciami, _Inštalovať > Hranie hier > Ovládače Xbox_ pridá podporu Bluetooth na používanie s vypnutým Secure Boot. Ak chcete prejsť na podpísaný ovládač, vráťte sa len ku kernelu Omarchy, nechajte ho aktualizovať a potom spustite `omarchy install gaming xbox-controllers`.

## Herné nástroje

Nainštalujte MangoHud, Gamescope a GameMode naraz výberom _Inštalovať > Hranie hier > Herné nástroje_ z menu Omarchy (`Super + Space`). Použite ich z možností spustenia hry v Steame alebo inom spúštači: `MANGOHUD=1 %command%` zobrazí overlay s FPS a časmi snímok, `gamemoderun %command%` dá hre prioritu CPU a `gamescope -f -- %command%` ju spustí vo vlastnom mikro-kompozitore. Po inštalácii sa odhláste a znova prihláste, aby GameMode mohol uplatniť zvýšenie priority.

## Moonlight (Streamovanie hier z PC)

Nainštalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výberom _Inštalovať > Hranie hier > Moonlight_ z menu Omarchy (`Super + Space`) a môžete streamovať hry z PC s Windows, na ktorom beží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ak sú oba počítače pripojené káblom, stream pôsobí ako lokálny. Nastavte natívne rozlíšenie, 120Hz a maximálny bitrate a môžete hrať hry len pre Windows ako Valorant alebo Call of Duty zo svojho desktopu Omarchy.

Z počítača s Omarchy môžete urobiť aj hostiteľa spustením `omarchy install service sunshine`, čo nainštaluje Sunshine a otvorí porty streamovania Moonlight pre vašu LAN a Tailscale.

## Battle.net

Nainštalujte [Battle.net](https://eu.shop.battle.net/en-us) výberom _Inštalovať > Hranie hier > Battle.net_ z menu Omarchy (`Super + Space`). Získate tak tituly ako Diablo, Starcraft a World of Warcraft ako samostatnú inštaláciu bežiacu pod GE-Proton — bez potreby Steamu, Lutrisu alebo Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Hry pre Windows)

Nainštalujte [Lutris](https://lutris.net/) výberom _Inštalovať > Hranie hier > Lutris_ z menu Omarchy (`Super + Space`). Lutris je spôsob, ako hrať hry pre Windows z obchodov ako EA a Ubisoft Connect, ktoré nemajú vlastný inštalátor vyššie.

Inštalácia je trochu kostrbatá a občas to vyzerá, že sa nič nedeje — buďte len trpezliví, na pozadí to pracuje.

## Heroic Launcher

Nainštalujte [Heroic Launcher](https://heroicgameslauncher.com/) výberom _Inštalovať > Hranie hier > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic je open-source spúštač pre hry z GOG a Amazon Prime Gaming a dokáže spustiť aj vašu knižnicu Epic Games.

Rovnako ako Lutris môže pri inštalácii hier pôsobiť pomaly a kostrbato. Dajte mu čas.
