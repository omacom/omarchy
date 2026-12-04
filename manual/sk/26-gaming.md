# Hranie hier

Omarchy nie je len na _pRoDUkTiViTu_, je aj na zábavu, a čo je zábavnejšie než hranie hier? Omarchy sa dodáva s celou sadou herných možností — Steam a RetroArch na natívne a retro hranie, Epic Games Launcher, Battle.net, Lutris a Heroic pre obchody mimo Steamu, Moonlight na streamovanie z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW na cloud, plus nesmrteľný Minecraft.

Vďaka neuveriteľnej práci spoločnosti Valve na [kompatibilnej vrstve Proton](https://en.wikipedia.org/wiki/Proton_(software)) je teraz na Linuxe hrateľných desaťtisíce moderných hier. Aha, a vedeli ste, že [Steam Deck](https://store.steampowered.com/steamdeck/) v skutočnosti beží na Archu!

Všetky inštalátory hier nájdete v ponuke Omarchy (`Super + Space`) pod _Inštalovať > Hranie hier_. Ak budete chcieť niektorý z nich niekedy odobrať, použite _Odstrániť > Hranie hier_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic sa ponúkajú len na počítačoch s architektúrou x86.

Keď je hra aktívna, kurzor myši sa uhne z cesty: po pár sekundách nečinnosti sa skryje a vráti sa, keď pohnete myšou. Šikovné, keď hráte s ovládačom.

## Steam

[Steam](https://store.steampowered.com/) nainštalujete výberom _Inštalovať > Hranie hier > Steam_ v ponuke Omarchy (`Super + Space`).

Po nainštalovaní budete môcť Steam spustiť pomocou `Super + Space`.

Upozorňujeme, že spustenie Steamu môže trvať 10-20 sekúnd a neposkytne vám žiadnu vizuálnu spätnú väzbu o tom, že sa načítava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) nainštalujete výberom _Inštalovať > Hranie hier > Epic Games_ v ponuke Omarchy (`Super + Space`). Je to vlastný natívny launcher Epicu pre Linux, stále vo verzii preview, a pri prvom spustení hry pre Windows, ktorá ho potrebuje, si sám nastaví Proton. Hry, ktoré sa spoliehajú na anti-cheat, ako napríklad Fortnite, na Linuxe zatiaľ nefungujú.

## RetroArch

[RetroArch](https://www.retroarch.com/) nainštalujete výberom _Inštalovať > Hranie hier > RetroArch_ v ponuke Omarchy (`Super + Space`). Dodáva sa s kompletnou sadou jadier libretro, takže sú pokryté všetky klasické systémy.

RetroArch je plne predkonfigurovaný s nádherným shaderom CRT Royale pre ten dokonalý retro vzhľad. Jeho ponuka je pixel-art západ slnka nad neónovou mriežkou, vykreslená vo farbách vašej aktuálnej témy, s obalmi hier vedľa každej hry, keď naskenujete svoje ROM. Prepnite tému a ponuka sa prispôsobí pri ďalšom spustení RetroArchu.

Ako začať:

1. Vložte svoje súbory BIOS do `~/Games/bios` a ROM do `~/Games/roms`.
2. Spustite RetroArch pomocou `Super + Space` a napísaním `retro`.
3. Naskenujte adresár `~/Games/roms` a môžete hrať.

Obľúbenej hre môžete dať aj vlastnú položku v spúštači aplikácií pomocou _Inštalovať > Hranie hier > RetroArch Game Launcher_, čo vám umožní vybrať jadro a ROM a skočiť rovno do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Webovú aplikáciu Xbox Cloud Gaming nainštalujete výberom _Inštalovať > Hranie hier > Xbox Cloud Gaming_ v ponuke Omarchy (`Super + Space`). Je to „len“ webová aplikácia pre túto službu, ale rýchlo sa spúšťa a skvele beží v rozlíšení 1080p.

Ak už máte Xbox Game Pass, je to solídny spôsob, ako hrať Fortnite a ďalšie tituly, ktoré na Linuxe natívne nespustíte.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Cloudovú hernú službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) nainštalujete výberom _Inštalovať > Hranie hier > NVIDIA GeForce NOW_ v ponuke Omarchy (`Super + Space`). Ďalší skvelý spôsob, ako hrať tituly, ktoré nie sú na Linuxe dostupné natívne.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraft nainštalujete výberom _Inštalovať > Hranie hier > Minecraft_ v ponuke Omarchy (`Super + Space`).

Podobne ako pri Steame upozorňujeme, že po prihlásení alebo spustení môže chvíľu trvať, kým sa zobrazí ďalšia obrazovka, a počas čakania nedostanete žiadnu spätnú väzbu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Podporu pre Bluetooth ovládače Xbox nainštalujete výberom _Inštalovať > Hranie hier > Xbox Controllers_ v ponuke Omarchy (`Super + Space`). Ovládače spárujte cez Bluetooth (`Super + Ctrl + B`) a budú fungovať vo všetkých vašich hrách. Toto nepotrebujete, ak ovládač jednoducho pripájate káblom USB-C.

## Moonlight (Streamovanie hier z PC)

[Klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) nainštalujete výberom _Inštalovať > Hranie hier > Moonlight_ v ponuke Omarchy (`Super + Space`) a môžete streamovať hry z PC so systémom Windows, na ktorom beží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ak sú počítač s Omarchy aj vzdialený herný počítač pripojené káblom, zážitok je na nerozoznanie od lokálneho hrania. Zvýšte rozlíšenie na natívne, nastavte obnovovaciu frekvenciu na 120Hz a maximálny bitrate — toto je najlepší spôsob, ako hrať na Linuxe súťažné strieľačky ako Fortnite.

Počítač s Omarchy môžete premeniť aj na hostiteľa spustením príkazu `omarchy install service sunshine`, ktorý nainštaluje Sunshine a otvorí streamovacie porty Moonlightu pre vašu LAN a Tailscale.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) nainštalujete výberom _Inštalovať > Hranie hier > Battle.net_ v ponuke Omarchy (`Super + Space`). Získate tak tituly ako Diablo, Starcraft a World of Warcraft ako samostatnú inštaláciu bežiacu pod GE-Proton — nepotrebujete Steam, Lutris ani Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Hry pre Windows)

[Lutris](https://lutris.net/) nainštalujete výberom _Inštalovať > Hranie hier > Lutris_ v ponuke Omarchy (`Super + Space`). Lutris je spôsob, ako hrať hry pre Windows z obchodov ako EA a Ubisoft Connect, ktoré vyššie nemajú vlastný inštalátor.

Inštalácia je trochu kostrbatá a občas to vyzerá, že sa nič nedeje — buďte len trpezliví, pracuje na pozadí.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) nainštalujete výberom _Inštalovať > Hranie hier > Heroic Launcher_ v ponuke Omarchy (`Super + Space`). Heroic je open-source spúštač hier z GOG a Amazon Prime Gaming a dokáže spustiť aj vašu knižnicu Epic Games.

Podobne ako Lutris môže pri inštalácii hier pôsobiť pomaly a kostrbato. Dajte mu čas.
