# Hraní her

Omarchy není jen na _pRoDUkTiViTu_, je taky na zábavu, a co je zábavnější než hraní her? Omarchy dodává celou sadu herních možností — Steam a RetroArch pro nativní a retro hraní, Epic Games Launcher, Battle.net, Lutris a Heroic pro obchody mimo Steam, Moonlight pro streamování z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pro cloud a k tomu nestárnoucí Minecraft.

Díky neuvěřitelné práci Valve na [kompatibilní vrstvě Proton](https://en.wikipedia.org/wiki/Proton_(software)) jsou dnes na Linuxu hratelné desítky tisíc moderních her. A věděli jste, že [Steam Deck](https://store.steampowered.com/steamdeck/) ve skutečnosti běží na Archu!

Všechny herní instalátory najdete v nabídce Omarchy (`Super + Space`) pod _Instalace > Hraní_. Pokud budete chtít některý z nich někdy zrušit, použijte _Odebrat > Hraní_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic se nabízejí pouze na počítačích s architekturou x86.

## Steam

Nainstalujte [Steam](https://store.steampowered.com/) výběrem _Instalace > Hraní > Steam_ z nabídky Omarchy (`Super + Space`).

Po instalaci budete moci Steam spouštět pomocí `Super + Space`.

Počítejte s tím, že spuštění Steamu může trvat 10-20 sekund a nedá vám žádnou vizuální zpětnou vazbu, že se načítá.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainstalujte [Epic Games Launcher](https://launcher.epicgames.com/) výběrem _Instalace > Hraní > Epic Games_ z nabídky Omarchy (`Super + Space`). Jedná se o vlastní nativní linuxový launcher od Epicu, zatím ve verzi preview, a při prvním spuštění hry pro Windows si sám nastaví Proton. Hry, které spoléhají na anti-cheat, jako Fortnite, na Linuxu zatím neběží.

## RetroArch

Nainstalujte [RetroArch](https://www.retroarch.com/) výběrem _Instalace > Hraní > RetroArch_ z nabídky Omarchy (`Super + Space`). Dodává se s kompletní sadou jader libretro, takže jsou pokryté všechny klasické systémy.

RetroArch je plně předkonfigurovaný s krásným shaderem CRT Royale pro dokonalý retro vzhled.

Jak začít:

1. Vložte soubory BIOS do `~/Games/bios` a ROM do `~/Games/roms`.
2. Spusťte RetroArch pomocí `Super + Space` a napsáním `retro`.
3. Naskenujte adresář `~/Games/roms` a můžete hrát.

Oblíbené hře můžete také dát vlastní položku ve spouštěči aplikací pomocí _Instalace > Hraní > RetroArch Game Launcher_, kde si vyberete jádro a ROM a skočíte rovnou do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Nainstalujte webovou aplikaci Xbox Cloud Gaming výběrem _Instalace > Hraní > Xbox Cloud Gaming_ z nabídky Omarchy (`Super + Space`). Je to „jen“ webová aplikace pro tuto službu, ale rychle se spouští a skvěle běží v 1080p.

Pokud už máte Xbox Game Pass, je to solidní způsob, jak hrát Fortnite a další tituly, které na Linuxu nativně nespustíte.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Nainstalujte cloudovou herní službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) výběrem _Instalace > Hraní > NVIDIA GeForce NOW_ z nabídky Omarchy (`Super + Space`). Další skvělý způsob, jak hrát tituly, které nejsou na Linuxu nativně dostupné.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Nainstalujte Minecraft výběrem _Instalace > Hraní > Minecraft_ z nabídky Omarchy (`Super + Space`).

Podobně jako u Steamu počítejte s tím, že po přihlášení nebo spuštění může chvíli trvat, než se objeví další obrazovka, a během čekání nedostanete žádnou zpětnou vazbu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Ovladače Xbox

Nainstalujte podporu pro Bluetooth ovladače Xbox výběrem _Instalace > Hraní > Xbox Controllers_ z nabídky Omarchy (`Super + Space`). Spárujte ovladače přes Bluetooth (`Super + Ctrl + B`) a budou fungovat ve všech vašich hrách. Toto nepotřebujete, pokud ovladač připojujete jen kabelem USB-C.

## Moonlight (Streamování her z PC)

Nainstalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výběrem _Instalace > Hraní > Moonlight_ z nabídky Omarchy (`Super + Space`) a můžete streamovat hry z PC s Windows, na kterém běží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Pokud jsou váš počítač s Omarchy i vzdálený herní PC připojené kabelem, zážitek je k nerozeznání od místního hraní. Nabušte rozlišení na nativní, nastavte obnovovací frekvenci na 120Hz a bitrate na maximum — tohle je nejlepší způsob, jak na Linuxu hrát kompetitivní střílečky jako Fortnite.

Z počítače s Omarchy můžete udělat i hostitele spuštěním `omarchy install service sunshine`, čímž se nainstaluje Sunshine a otevřou se porty pro streamování přes Moonlight pro vaši LAN a Tailscale.

## Battle.net

Nainstalujte [Battle.net](https://eu.shop.battle.net/en-us) výběrem _Instalace > Hraní > Battle.net_ z nabídky Omarchy (`Super + Space`). Získáte tak tituly jako Diablo, Starcraft a World of Warcraft jako samostatnou instalaci běžící pod GE-Proton — nepotřebujete Steam, Lutris ani Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (hry pro Windows)

Nainstalujte [Lutris](https://lutris.net/) výběrem _Instalace > Hraní > Lutris_ z nabídky Omarchy (`Super + Space`). Lutris je způsob, jak hrát hry pro Windows z obchodů jako EA a Ubisoft Connect, které výše nemají vlastní instalátor.

Instalace je trochu kostrbatá a občas to vypadá, že se nic neděje — buďte prostě trpěliví, na pozadí to pracuje.

## Heroic Launcher

Nainstalujte [Heroic Launcher](https://heroicgameslauncher.com/) výběrem _Instalace > Hraní > Heroic Launcher_ z nabídky Omarchy (`Super + Space`). Heroic je open-source launcher pro hry z GOG a Amazon Prime Gaming a zvládne i vaši knihovnu z Epic Games.

Podobně jako Lutris může při instalaci her působit pomale a kostrbatě. Dejte mu čas.
