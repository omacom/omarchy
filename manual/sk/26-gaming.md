# Hranie hier

Omarchy nie je len o _pRoDUkTiViTe_, je aj o zábave, a čo je zábavnejšie než hranie hier? Omarchy sa dodáva s celou sadou herných možností — Steam a RetroArch na natívne a retro hranie, Epic Games Launcher, Battle.net, Lutris a Heroic na obchody mimo Steamu, Moonlight na streamovanie z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW na cloud a k tomu nestarnúci Minecraft.

Vďaka neuveriteľnej práci spoločnosti Valve na [kompatibilnej vrstve Proton](https://en.wikipedia.org/wiki/Proton_(software)) je dnes na Linuxe hrateľných desaťtisíce moderných hier. Aha, a vedeli ste, že [Steam Deck](https://store.steampowered.com/steamdeck/) v skutočnosti beží na Archu!

Všetky herné inštalátory nájdete v ponuke Omarchy v časti _Install > Gaming_ (`Super + Space`). Ak chcete niektorý neskôr odinštalovať, použite _Remove > Gaming_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic sa ponúkajú len na počítačoch s architektúrou x86.

## Steam

Nainštalujte [Steam](https://store.steampowered.com/) výberom možnosti _Install > Gaming > Steam_ v ponuke Omarchy (`Super + Space`).

Po nainštalovaní budete môcť Steam spustiť pomocou `Super + Space`.

Upozorňujeme, že spustenie Steamu môže trvať 10-20 sekúnd a počas načítavania nezobrazí žiadnu vizuálnu odozvu.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainštalujte [Epic Games Launcher](https://launcher.epicgames.com/) výberom možnosti _Install > Gaming > Epic Games Launcher_ v ponuke Omarchy (`Super + Space`). Ide o vlastný natívny linuxový launcher od Epicu, stále vo verzii preview, ktorý si sám nastaví Proton pri prvom spustení hry pre Windows, ktorá ho potrebuje. Hry závislé od anti-cheatu, ako Fortnite, na Linuxe zatiaľ nefungujú.

## RetroArch

Nainštalujte [RetroArch](https://www.retroarch.com/) výberom možnosti _Install > Gaming > RetroArch_ v ponuke Omarchy (`Super + Space`). Dodáva sa s kompletnou sadou jadier libretro, takže sú pokryté všetky klasické systémy.

RetroArch je plne predkonfigurovaný s krásnym shaderom CRT Royale pre dokonalý retro vzhľad.

Ako začať:

1. Vložte súbory BIOS do `~/Games/bios` a ROM do `~/Games/roms`.
2. Spustite RetroArch pomocou `Super + Space` a napísaním `retro`.
3. Naskenujte priečinok `~/Games/roms` a môžete hrať.

Obľúbenej hre môžete dať aj vlastnú položku v spúšťači aplikácií pomocou _Install > Gaming > RetroArch Game Launcher_, kde si vyberiete jadro a ROM a skočíte rovno do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Nainštalujte webovú aplikáciu Xbox Cloud Gaming výberom možnosti _Install > Gaming > Xbox Cloud Gaming_ v ponuke Omarchy (`Super + Space`). Je to „len“ webová aplikácia pre túto službu, ale rýchlo sa spúšťa a skvele funguje v rozlíšení 1080p.

Ak už máte Xbox Game Pass, je to solídny spôsob, ako hrať Fortnite a ďalšie tituly, ktoré na Linuxe natívne nespustíte.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Nainštalujte cloudovú hernú službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) výberom možnosti _Install > Gaming > NVIDIA GeForce NOW_ v ponuke Omarchy (`Super + Space`). Ďalší skvelý spôsob, ako hrať tituly, ktoré nie sú natívne dostupné na Linuxe.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Nainštalujte Minecraft výberom možnosti _Install > Gaming > Minecraft_ v ponuke Omarchy (`Super + Space`).

Rovnako ako pri Steame upozorňujeme, že po prihlásení alebo spustení môže chvíľu trvať, kým sa zobrazí ďalšia obrazovka, a počas čakania nebudete mať žiadnu odozvu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Nainštalujte podporu pre Bluetooth ovládače Xbox výberom možnosti _Install > Gaming > Xbox Controllers_ v ponuke Omarchy (`Super + Space`). Ovládače spárujte cez Bluetooth (`Super + Ctrl + B`) a budú fungovať vo všetkých vašich hrách. Toto nepotrebujete, ak ovládač pripájate len napevno káblom USB-C.

## Moonlight (streamovanie hier z PC)

Nainštalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výberom možnosti _Install > Gaming > Moonlight_ v ponuke Omarchy (`Super + Space`) a môžete streamovať hry z PC so systémom Windows, na ktorom beží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ak sú počítač s Omarchy aj vzdialený herný počítač pripojené káblom, zážitok je na nerozoznanie od lokálneho hrania. Zvýšte rozlíšenie na natívne, nastavte obnovovaciu frekvenciu na 120Hz a bitrate na maximum — toto je najlepší spôsob, ako hrať na Linuxe kompetitívne strieľačky ako Fortnite.

Počítač s Omarchy môžete premeniť aj na hostiteľa spustením príkazu `omarchy install service sunshine`, ktorý nainštaluje Sunshine a otvorí streamovacie porty Moonlight pre vašu LAN a Tailscale.

## Battle.net

Nainštalujte [Battle.net](https://eu.shop.battle.net/en-us) výberom možnosti _Install > Gaming > Battle.net_ v ponuke Omarchy (`Super + Space`). Získate tak tituly ako Diablo, Starcraft a World of Warcraft ako samostatnú inštaláciu bežiacu pod GE-Proton — bez potreby Steamu, Lutris alebo Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (hry pre Windows)

Nainštalujte [Lutris](https://lutris.net/) výberom možnosti _Install > Gaming > Lutris_ v ponuke Omarchy (`Super + Space`). Lutris je spôsob, ako hrať hry pre Windows z obchodov ako EA a Ubisoft Connect, ktoré vyššie nemajú vlastný inštalátor.

Inštalácia je trochu kostrbatá a občas to vyzerá, že sa nič nedeje — len buďte trpezliví, na pozadí sa pracuje.

## Heroic Launcher

Nainštalujte [Heroic Launcher](https://heroicgameslauncher.com/) výberom možnosti _Install > Gaming > Heroic Launcher_ v ponuke Omarchy (`Super + Space`). Heroic je open-source launcher pre hry z GOG a Amazon Prime Gaming a dokáže spustiť aj vašu knižnicu z Epic Games.

Rovnako ako Lutris môže pri inštalácii hier pôsobiť pomaly a kostrbato. Dajte mu čas.
