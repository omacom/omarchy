# Hranie hier

Omarchy nie je len na _pRoDUkTiViTu_, je aj na zábavu, a čo je zábavnejšie než hranie hier? Omarchy dodáva celú sadu herných možností — Steam a RetroArch na natívne a retro hranie, Epic Games Launcher, Battle.net, Lutris a Heroic pre obchody mimo Steamu, Moonlight na streamovanie z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pre cloud, a k tomu ešte večný Minecraft.

Vďaka neuveriteľnej práci Valve na [vrstve kompatibility Proton](https://en.wikipedia.org/wiki/Proton_(software)) je teraz na Linuxe hrateľných desaťtisíce moderných hier. Aha, a vedeli ste, že [Steam Deck](https://store.steampowered.com/steamdeck/) v skutočnosti beží na Arch!

Všetky herné inštalátory nájdete pod _Install > Gaming_ v menu Omarchy (`Super + Space`). Ak budete chcieť niektorý niekedy odstrániť, použite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic sa ponúkajú len na počítačoch x86.

Kým je hra v popredí, kurzor myši ustúpi z cesty: po pár sekundách nečinnosti sa skryje a vráti sa, keď pohnete myšou. Praktické, keď hráte s ovládačom.

## Steam

Nainštalujte [Steam](https://store.steampowered.com/) výberom _Install > Gaming > Steam_ z menu Omarchy (`Super + Space`).

Po nainštalovaní budete môcť spustiť Steam pomocou `Super + Space`.

Upozorňujeme, že spustenie Steamu môže trvať 10-20 sekúnd a nebude poskytovať žiadnu vizuálnu spätnú väzbu, že sa načítava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainštalujte [Epic Games Launcher](https://launcher.epicgames.com/) výberom _Install > Gaming > Epic Games_ z menu Omarchy (`Super + Space`).

### Fortnite

Fortnite beží na Omarchy v Linuxovej beta verzii od Epicu na počítačoch Intel a AMD s nastaveným Secure Boot:

1. Nastavte si [Secure Boot](48-security.md#secure-boot).
2. Nainštalujte Epic Games Launcher, prihláste sa a nainštalujte Fortnite.
3. Spustite Fortnite a postupujte podľa všetkých výziev Easy Anti-Cheat.

Turnaje zatiaľ v Linuxovej beta verzii nie sú k dispozícii. Pozrite si [Časté otázky k Linuxovej beta verzii od Epicu](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Nainštalujte [RetroArch](https://www.retroarch.com/) výberom _Install > Gaming > RetroArch_ z menu Omarchy (`Super + Space`). Dodáva sa s kompletnou sadou jadier libretro, takže sú pokryté všetky klasické systémy.

RetroArch je kompletne predkonfigurovaný s krásnym shaderom CRT Royale pre ten dokonalý retro vzhľad. Jeho menu je pixel-art západ slnka nad neónovou mriežkou, nakreslený vo farbách vašej aktuálnej témy, s box artom vedľa každej hry, keď naskenujete svoje ROM. Keď zmeníte tému, menu sa pri ďalšom spustení RetroArch prispôsobí.

Ako začať:

1. Vložte svoje súbory BIOS do `~/Games/bios` a svoje ROM do `~/Games/roms`.
2. Spustite RetroArch pomocou `Super + Space` a napísaním `retro`.
3. Naskenujte priečinok `~/Games/roms` a môžete hrať.

Obľúbenej hre môžete dať aj vlastnú položku v spúšťači aplikácií pomocou _Install > Gaming > RetroArch Game Launcher_, čo vám umožní vybrať jadro a ROM a skočiť rovno do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Nainštalujte webovú aplikáciu Xbox Cloud Gaming výberom _Install > Gaming > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). Je to „len“ webová aplikácia pre túto službu, ale rýchlo sa spúšťa a skvele beží pri 1080p.

Tam, kde je služba dostupná, sa Fortnite streamuje zadarmo s účtom Microsoft a plány Game Pass s cloudovým hraním sprístupnia zvyšok katalógu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Nainštalujte cloudovú hernú službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) výberom _Install > Gaming > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). Ďalší skvelý spôsob, ako hrať tituly, ktoré nie sú natívne dostupné na Linuxe.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Nainštalujte Minecraft výberom _Install > Gaming > Minecraft_ z menu Omarchy (`Super + Space`).

Podobne ako pri Steame, upozorňujeme, že po prihlásení alebo spustení môže chvíľu trvať, kým sa zobrazí ďalšia obrazovka, a počas čakania nebudete mať žiadnu spätnú väzbu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Ovládače Xbox

Ovládače Xbox jednoducho fungujú. Pripojte jeden káblom USB alebo ho spárujte cez Bluetooth (`Super + Ctrl + B`).

Ak bezdrôtový ovládač po spárovaní stále bliká, spustite _Install > Gaming > Xbox Controllers_ z menu Omarchy (`Super + Space`), ak tam je, potom ovládač zabudnite a spárujte ho znova. Ostatné zariadenia Bluetooth možno bude tiež potrebné znova spárovať.

Ak ste nainštalovali iný kernel alebo ste kernel Omarchy zadržali pred aktualizáciami, _Install > Gaming > Xbox Controllers_ pridá podporu Bluetooth na použitie s vypnutým Secure Boot. Ak chcete prejsť na podpísaný ovládač, vráťte sa len na kernel Omarchy, nechajte ho aktualizovať a potom spustite `omarchy install gaming xbox-controllers`.

## Moonlight (streamovanie hier z PC)

Nainštalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výberom _Install > Gaming > Moonlight_ z menu Omarchy (`Super + Space`) a môžete streamovať hry z PC so systémom Windows, na ktorom beží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ak sú oba počítače pripojené káblom, stream pôsobí ako lokálny. Nastavte natívne rozlíšenie, 120Hz a maximálny bitrate a môžete hrať hry len pre Windows, ako Valorant alebo Call of Duty, zo svojej pracovnej plochy Omarchy.

Počítač s Omarchy môžete premeniť aj na hostiteľa spustením `omarchy install service sunshine`, čo nainštaluje Sunshine a otvorí porty na streamovanie cez Moonlight pre vašu LAN a Tailscale.

## Battle.net

Nainštalujte [Battle.net](https://eu.shop.battle.net/en-us) výberom _Install > Gaming > Battle.net_ z menu Omarchy (`Super + Space`). Získate tak tituly ako Diablo, Starcraft a World of Warcraft ako samostatnú inštaláciu bežiacu pod GE-Proton — bez potreby Steamu, Lutrisu alebo Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (hry pre Windows)

Nainštalujte [Lutris](https://lutris.net/) výberom _Install > Gaming > Lutris_ z menu Omarchy (`Super + Space`). Lutris je spôsob, ako hrať hry pre Windows z obchodov ako EA a Ubisoft Connect, ktoré vyššie nemajú vlastný inštalátor.

Inštalácia je trochu kostrbatá a občas to vyzerá, že sa nič nedeje — len buďte trpezliví, pracuje to na pozadí.

## Heroic Launcher

Nainštalujte [Heroic Launcher](https://heroicgameslauncher.com/) výberom _Install > Gaming > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic je open-source spúšťač hier z GOG a Amazon Prime Gaming a dokáže spustiť aj vašu knižnicu Epic Games.

Podobne ako Lutris, aj on môže pri inštalácii hier pôsobiť pomaly a kostrbato. Dajte mu čas.
