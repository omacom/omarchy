# Hraní her

Omarchy není jen na _pRoDUkTiVItU_, je i na zábavu – a co je zábavnější než hraní her? Omarchy obsahuje celou sadu herních možností — Steam a RetroArch pro nativní a retro hraní, Epic Games Launcher, Battle.net, Lutris a Heroic pro obchody mimo Steam, Moonlight pro streamování z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pro cloud a navrch nestárnoucí Minecraft.

Díky neuvěřitelné práci Valve na [kompatibilní vrstvě Proton](https://en.wikipedia.org/wiki/Proton_(software)) jsou dnes na Linuxu hratelné desítky tisíc moderních her. Jo, a věděli jste, že [Steam Deck](https://store.steampowered.com/steamdeck/) ve skutečnosti běží na Archu!

Všechny herní instalátory najdete v menu Omarchy (`Super + Space`) pod _Instalovat > Gaming_. Pokud budete chtít některý někdy zrušit, použijte _Odebrat > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic jsou nabízeny pouze na počítačích s x86.

## Steam

Nainstalujte [Steam](https://store.steampowered.com/) výběrem _Instalovat > Gaming > Steam_ z menu Omarchy (`Super + Space`).

Po instalaci budete moci Steam spouštět pomocí `Super + Space`.

Počítejte s tím, že spuštění Steamu může trvat 10-20 sekund a nijak vizuálně nedá najevo, že se načítá.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainstalujte [Epic Games Launcher](https://launcher.epicgames.com/) výběrem _Instalovat > Gaming > Epic Games_ z menu Omarchy (`Super + Space`). Jde o vlastní nativní linuxový launcher Epicu, zatím ve verzi preview, který při prvním spuštění hry pro Windows sám nastaví Proton. Hry závislé na anti-cheatu, jako Fortnite, na Linuxu zatím nefungují.

## RetroArch

Nainstalujte [RetroArch](https://www.retroarch.com/) výběrem _Instalovat > Gaming > RetroArch_ z menu Omarchy (`Super + Space`). Dodává se s kompletní sadou jader libretro, takže jsou pokryté všechny klasické systémy.

RetroArch je plně přednastavený s nádherným shaderem CRT Royale pro dokonalý retro vzhled.

Jak začít:

1. Vložte soubory BIOS do `~/Games/bios` a ROM do `~/Games/roms`.
2. Spusťte RetroArch pomocí `Super + Space` a napsáním `retro`.
3. Prohledejte adresář `~/Games/roms` a můžete hrát.

Oblíbené hře můžete také přidat vlastní položku ve spouštěči aplikací pomocí _Instalovat > Gaming > RetroArch Game Launcher_, kde si vyberete jádro a ROM a skočíte rovnou do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Nainstalujte webovou aplikaci Xbox Cloud Gaming výběrem _Instalovat > Gaming > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). Je to „jen“ webová aplikace pro tuto službu, ale spouští se rychle a skvěle běží v 1080p.

Pokud už máte Xbox Game Pass, je to spolehlivý způsob, jak hrát Fortnite a další tituly, které na Linuxu nativně nespustíte.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Nainstalujte cloudovou herní službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) výběrem _Instalovat > Gaming > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). Další skvělý způsob, jak hrát tituly, které nejsou nativně dostupné na Linuxu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Nainstalujte Minecraft výběrem _Instalovat > Gaming > Minecraft_ z menu Omarchy (`Super + Space`).

Stejně jako u Steamu počítejte s tím, že po přihlášení nebo spuštění může chvíli trvat, než se objeví další obrazovka, a během čekání nedostanete žádnou zpětnou vazbu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox ovladače

Nainstalujte podporu pro Bluetooth ovladače Xbox výběrem _Instalovat > Gaming > Xbox Controllers_ z menu Omarchy (`Super + Space`). Spárujte ovladače přes Bluetooth (`Super + Ctrl + B`) a budou fungovat ve všech vašich hrách. Toto nepotřebujete, pokud ovladač připojujete natvrdo kabelem USB-C.

## Moonlight (Streamování her z PC)

Nainstalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výběrem _Instalovat > Gaming > Moonlight_ z menu Omarchy (`Super + Space`) a můžete streamovat hry z PC s Windows, na kterém běží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Pokud jsou váš počítač s Omarchy i vzdálený herní počítač připojené kabelem, je zážitek k nerozeznání od hraní lokálně. Zvyšte rozlišení na nativní, nastavte obnovovací frekvenci na 120Hz a bitrate na maximum — tohle je nejlepší způsob, jak na Linuxu hrát kompetitivní střílečky jako Fortnite.

Počítač s Omarchy můžete také proměnit v hostitele spuštěním `omarchy install service sunshine`, které nainstaluje Sunshine a otevře streamovací porty Moonlightu pro vaši LAN a Tailscale.

## Battle.net

Nainstalujte [Battle.net](https://eu.shop.battle.net/en-us) výběrem _Instalovat > Gaming > Battle.net_ z menu Omarchy (`Super + Space`). Získáte tak tituly jako Diablo, Starcraft a World of Warcraft jako samostatnou instalaci běžící pod GE-Proton — bez potřeby Steamu, Lutrisu nebo Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Hry pro Windows)

Nainstalujte [Lutris](https://lutris.net/) výběrem _Instalovat > Gaming > Lutris_ z menu Omarchy (`Super + Space`). Lutris je způsob, jak hrát hry pro Windows z obchodů jako EA a Ubisoft Connect, které výše nemají vlastní instalátor.

Instalace je trochu kostrbatá a chvílemi to vypadá, že se nic neděje — buďte prostě trpěliví, na pozadí to pracuje.

## Heroic Launcher

Nainstalujte [Heroic Launcher](https://heroicgameslauncher.com/) výběrem _Instalovat > Gaming > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic je open-source launcher pro hry z GOG a Amazon Prime Gaming a umí spustit i vaši knihovnu z Epic Games.

Stejně jako Lutris může při instalaci her působit pomale a kostrbatě. Dejte mu čas.
