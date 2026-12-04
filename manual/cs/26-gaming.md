# Hraní

Omarchy není jen na _pRoDUkTiViTu_, je taky na zábavu, a co je zábavnější než hraní? Omarchy v základu obsahuje celou sadu herních možností — Steam a RetroArch pro nativní a retro hraní, Epic Games Launcher, Battle.net, Lutris a Heroic pro obchody mimo Steam, Moonlight pro streamování z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pro cloud a k tomu nestárnoucí Minecraft.

Díky neuvěřitelné práci Valve na [kompatibilitní vrstvě Proton](https://en.wikipedia.org/wiki/Proton_(software)) jsou dnes na Linuxu hratelné desítky tisíc moderních her. Jo, a věděli jste, že [Steam Deck](https://store.steampowered.com/steamdeck/) ve skutečnosti běží na Archu!

Všechny herní instalátory najdete pod _Install > Gaming_ v nabídce Omarchy (`Super + Space`). Pokud budete chtít některý z nich někdy zrušit, použijte _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic jsou nabízeny jen na počítačích s architekturou x86.

Když je v popředí hra, kurzor myši se klidí z cesty: po pár sekundách nečinnosti zmizí a vrátí se, jakmile myší pohnete. Hodí se to, když hrajete s ovladačem.

## Steam

Nainstalujte [Steam](https://store.steampowered.com/) výběrem _Install > Gaming > Steam_ z nabídky Omarchy (`Super + Space`).

Po instalaci budete moct Steam spouštět pomocí `Super + Space`.

Pamatujte, že spuštění Steamu může trvat 10-20 sekund a nebude poskytovat žádnou vizuální odezvu, že se načítá.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainstalujte [Epic Games Launcher](https://launcher.epicgames.com/) výběrem _Install > Gaming > Epic Games_ z nabídky Omarchy (`Super + Space`). Je to vlastní nativní linuxový launcher Epicu, stále ve verzi preview, a Proton nastaví sám, když ho hra pro Windows poprvé potřebuje. Hry, které spoléhají na anti-cheat, jako Fortnite, na Linuxu zatím neběží.

## RetroArch

Nainstalujte [RetroArch](https://www.retroarch.com/) výběrem _Install > Gaming > RetroArch_ z nabídky Omarchy (`Super + Space`). Dodává se s kompletní sadou jader libretro, takže jsou pokryté všechny klasické systémy.

RetroArch je plně přednastavený s krásným shaderem CRT Royale pro dokonalý retro vzhled. Jeho nabídka je pixel-artový západ slunce nad neonovou mřížkou, vykreslená v barvách vašeho aktuálního tématu, s box artem vedle každé hry, jakmile naskenujete své ROM. Přepněte téma a nabídka se při příštím spuštění RetroArchu přizpůsobí.

Jak začít:

1. Vložte soubory BIOS do `~/Games/bios` a své ROM do `~/Games/roms`.
2. Spusťte RetroArch pomocí `Super + Space` a napsáním `retro`.
3. Naskenujte adresář `~/Games/roms` a můžete hrát.

Oblíbené hře můžete taky dát vlastní položku ve spouštěči aplikací pomocí _Install > Gaming > RetroArch Game Launcher_, kde si vyberete jádro a ROM a skočíte rovnou do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Nainstalujte webovou aplikaci Xbox Cloud Gaming výběrem _Install > Gaming > Xbox Cloud Gaming_ z nabídky Omarchy (`Super + Space`). Je to „jen“ webová aplikace pro tuto službu, ale rychle se spouští a běží skvěle v 1080p.

Pokud už máte Xbox Game Pass, je to spolehlivý způsob, jak hrát Fortnite a další tituly, které na Linuxu nativně nespustíte.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Nainstalujte cloudovou herní službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) výběrem _Install > Gaming > NVIDIA GeForce NOW_ z nabídky Omarchy (`Super + Space`). Další skvělý způsob, jak hrát tituly, které na Linuxu nejsou nativně dostupné.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Nainstalujte Minecraft výběrem _Install > Gaming > Minecraft_ z nabídky Omarchy (`Super + Space`).

Stejně jako u Steamu pamatujte, že po přihlášení nebo spuštění může chvíli trvat, než se objeví další obrazovka, a během čekání nedostanete žádnou odezvu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Ovladače Xbox

Nainstalujte podporu pro Bluetooth ovladače Xbox výběrem _Install > Gaming > Xbox Controllers_ z nabídky Omarchy (`Super + Space`). Spárujte ovladače přes Bluetooth (`Super + Ctrl + B`) a budou fungovat ve všech vašich hrách. Tohle nepotřebujete, pokud ovladač připojujete natvrdo kabelem USB-C.

## Moonlight (streamování her z PC)

Nainstalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výběrem _Install > Gaming > Moonlight_ z nabídky Omarchy (`Super + Space`) a můžete streamovat hry z počítače s Windows, na kterém běží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Pokud jsou jak váš počítač s Omarchy, tak vzdálený herní počítač připojené kabelem, je zážitek k nerozeznání od lokálního hraní. Zvyšte rozlišení na nativní, nastavte obnovovací frekvenci na 120Hz a vytočte bitrate na maximum — tohle je nejlepší způsob, jak na Linuxu hrát kompetitivní střílečky jako Fortnite.

Počítač s Omarchy můžete taky proměnit v hostitele spuštěním `omarchy install service sunshine`, což nainstaluje Sunshine a otevře streamovací porty Moonlightu pro vaši LAN a Tailscale.

## Battle.net

Nainstalujte [Battle.net](https://eu.shop.battle.net/en-us) výběrem _Install > Gaming > Battle.net_ z nabídky Omarchy (`Super + Space`). Získáte tak tituly jako Diablo, Starcraft a World of Warcraft jako samostatnou instalaci běžící pod GE-Proton — bez potřeby Steamu, Lutrisu nebo Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (hry pro Windows)

Nainstalujte [Lutris](https://lutris.net/) výběrem _Install > Gaming > Lutris_ z nabídky Omarchy (`Super + Space`). Lutris je způsob, jak hrát hry pro Windows z obchodů jako EA a Ubisoft Connect, které výše nemají vlastní instalátor.

Instalace je trochu krkolomná a chvílemi to vypadá, že se nic neděje — buďte prostě trpěliví, na pozadí to pracuje.

## Heroic Launcher

Nainstalujte [Heroic Launcher](https://heroicgameslauncher.com/) výběrem _Install > Gaming > Heroic Launcher_ z nabídky Omarchy (`Super + Space`). Heroic je open-source launcher pro hry z GOG a Amazon Prime Gaming a zvládne spustit i vaši knihovnu z Epic Games.

Stejně jako Lutris může při instalaci her působit pomale a krkolomně. Dejte mu čas.
