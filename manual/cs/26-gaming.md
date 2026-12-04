# Hraní her

Omarchy není jen pro _pRoDUcTiVItU_, je i na zábavu, a co je zábavnější než hraní her? Omarchy dodává celou sadu herních možností — Steam a RetroArch pro nativní a retro hraní, Epic Games Launcher, Battle.net, Lutris a Heroic pro obchody mimo Steam, Moonlight pro streamování z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pro cloud a samozřejmě nestárnoucí Minecraft.

Díky neuvěřitelné práci Valve na [vrstvě kompatibility Proton](https://en.wikipedia.org/wiki/Proton_(software)) jsou dnes na Linuxu hratelné desítky tisíc moderních her. Jo, a věděli jste, že [Steam Deck](https://store.steampowered.com/steamdeck/) ve skutečnosti běží na Archu!

Všechny herní instalátory najdete v menu Omarchy pod _Instalace > Hraní_ (`Super + Space`). Pokud budete chtít některý někdy odebrat, použijte _Odebrat > Hraní_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic se nabízejí jen na počítačích x86.

Když je hra aktivní, kurzor myši se stáhne z cesty: po pár sekundách nečinnosti se skryje a vrátí se, jakmile myší pohnete. Hodí se, když hrajete s ovladačem.

## Steam

Nainstalujte [Steam](https://store.steampowered.com/) výběrem _Instalace > Hraní > Steam_ z menu Omarchy (`Super + Space`).

Po instalaci budete moct Steam spustit pomocí `Super + Space`.

Počítejte s tím, že spuštění Steamu může trvat 10-20 sekund a nebude dávat žádnou vizuální odezvu, že se načítá.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainstalujte [Epic Games Launcher](https://launcher.epicgames.com/) výběrem _Instalace > Hraní > Epic Games_ z menu Omarchy (`Super + Space`).

### Fortnite

Fortnite na Omarchy běží v linuxové betě od Epicu na PC s procesory Intel a AMD s nastaveným Secure Boot:

1. Nastavte [Secure Boot](48-security.md#secure-boot).
2. Nainstalujte Epic Games Launcher, přihlaste se a nainstalujte Fortnite.
3. Spusťte Fortnite a postupujte podle případných pokynů Easy Anti-Cheat.

Turnaje zatím v linuxové betě dostupné nejsou. Viz [FAQ k linuxové betě od Epicu](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Nainstalujte [RetroArch](https://www.retroarch.com/) výběrem _Instalace > Hraní > RetroArch_ z menu Omarchy (`Super + Space`). Dodává se s kompletní sadou jader libretro, takže jsou pokryté všechny klasické systémy.

RetroArch je plně přednastavený s krásným shaderem CRT Royale pro dokonalý retro vzhled. Jeho menu je pixel-artový západ slunce nad neonovou mřížkou, kreslený v barvách vašeho aktuálního tématu, s obrázky krabic vedle každé hry, jakmile naskenujete své ROM. Přepnete téma a menu se při příštím spuštění RetroArchu přizpůsobí.

Jak začít:

1. Vložte soubory BIOS do `~/Games/bios` a své ROM do `~/Games/roms`.
2. Spusťte RetroArch pomocí `Super + Space` a napsání `retro`.
3. Naskenujte adresář `~/Games/roms` a můžete hrát.

Oblíbené hře můžete také dát vlastní položku ve spouštěči aplikací pomocí _Instalace > Hraní > RetroArch Game Launcher_, kde si vyberete jádro a ROM a skočíte rovnou do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Nainstalujte webovou aplikaci Xbox Cloud Gaming výběrem _Instalace > Hraní > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). Je to „jen“ webová aplikace pro tuto službu, ale rychle se spouští a skvěle běží v 1080p.

Tam, kde je služba dostupná, se Fortnite streamuje zdarma s účtem Microsoft a předplatná Game Pass s cloudovým hraním zpřístupní zbytek katalogu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Nainstalujte cloudovou herní službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) výběrem _Instalace > Hraní > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). Další skvělý způsob, jak hrát tituly, které na Linuxu nativně dostupné nejsou.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Nainstalujte Minecraft výběrem _Instalace > Hraní > Minecraft_ z menu Omarchy (`Super + Space`).

Stejně jako u Steamu počítejte s tím, že po přihlášení nebo spuštění může chvíli trvat, než se objeví další obrazovka, a během čekání nebudete dostávat žádnou odezvu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Ovladače Xbox

Ovladače Xbox prostě fungují. Připojte jeden kabelem USB, nebo ho spárujte přes Bluetooth (`Super + Ctrl + B`).

Pokud bezdrátový ovladač po spárování dál bliká, spusťte z menu Omarchy _Instalace > Hraní > Ovladače Xbox_ (`Super + Space`), pokud tam je, pak ovladač zapomeňte a spárujte ho znovu. Ostatní zařízení Bluetooth možná bude potřeba spárovat znovu také.

Pokud jste nainstalovali jiné jádro nebo jste jádro Omarchy zadrželi před aktualizacemi, přidá _Instalace > Hraní > Ovladače Xbox_ podporu Bluetooth pro použití s vypnutým Secure Boot. Pro přechod na podepsaný ovladač se vraťte jen k jádru Omarchy, nechte ho aktualizovat a pak spusťte `omarchy install gaming xbox-controllers`.

## Moonlight (streamování her z PC)

Nainstalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výběrem _Instalace > Hraní > Moonlight_ z menu Omarchy (`Super + Space`) a můžete streamovat hry z PC s Windows, na kterém běží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Pokud jsou oba počítače připojené kabelem, stream působí jako místní hraní. Nastavte nativní rozlišení, 120Hz a maximální datový tok a z desktopu Omarchy si můžete zahrát hry jen pro Windows jako Valorant nebo Call of Duty.

Počítač s Omarchy můžete také proměnit v hostitele spuštěním `omarchy install service sunshine`, což nainstaluje Sunshine a otevře streamovací porty Moonlight pro vaši LAN a Tailscale.

## Battle.net

Nainstalujte [Battle.net](https://eu.shop.battle.net/en-us) výběrem _Instalace > Hraní > Battle.net_ z menu Omarchy (`Super + Space`). Tím získáte tituly jako Diablo, Starcraft a World of Warcraft jako samostatnou instalaci běžící pod GE-Proton — bez potřeby Steamu, Lutrisu nebo Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (hry pro Windows)

Nainstalujte [Lutris](https://lutris.net/) výběrem _Instalace > Hraní > Lutris_ z menu Omarchy (`Super + Space`). Lutris je způsob, jak hrát hry pro Windows z obchodů jako EA a Ubisoft Connect, které výše nemají vlastní instalátor.

Instalace je trochu krkolomná a občas to vypadá, že se nic neděje — buďte prostě trpěliví, na pozadí to pracuje.

## Heroic Launcher

Nainstalujte [Heroic Launcher](https://heroicgameslauncher.com/) výběrem _Instalace > Hraní > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic je open-source launcher pro hry z GOG a Amazon Prime Gaming a dokáže spustit i vaši knihovnu z Epic Games.

Stejně jako Lutris může při instalaci her působit pomale a krkolomně. Dejte mu čas.
