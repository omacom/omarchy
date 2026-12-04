# Hraní

Omarchy není jen pro _pRoDUcTiVItY_, je tu i pro zábavu, a co je zábavnější než hraní her? Omarchy dodává celou sadu herních možností — Steam a RetroArch pro nativní a retro hraní, Epic Games Launcher, Battle.net, Lutris a Heroic pro obchody mimo Steam, Moonlight pro streamování z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pro cloud a taky nestárnoucí Minecraft.

Díky neuvěřitelné práci Valve na [vrstvě kompatibility Proton](https://en.wikipedia.org/wiki/Proton_(software)) jsou dnes na Linuxu hratelné desítky tisíc moderních her. Jo, a věděli jste, že [Steam Deck](https://store.steampowered.com/steamdeck/) ve skutečnosti běží na Archu!

Všechny instalační programy pro hry najdete v nabídce Omarchy (`Super + Space`) pod _Instalace > Hraní_. Pokud budete chtít některý z nich někdy odinstalovat, použijte _Odebrání > Hraní_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic jsou nabízeny pouze na počítačích x86.

Když je hra aktivní, kurzor myši ustoupí z cesty: po pár sekundách nečinnosti se skryje a vrátí se, jakmile myší pohnete. Šikovné, když hrajete s ovladačem.

## Steam

Nainstalujte [Steam](https://store.steampowered.com/) výběrem _Instalace > Hraní > Steam_ z nabídky Omarchy (`Super + Space`).

Po instalaci budete moct Steam spustit pomocí `Super + Space`.

Pamatujte, že spuštění Steamu může trvat 10-20 sekund a nedá vám žádnou vizuální zpětnou vazbu, že se načítá.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainstalujte [Epic Games Launcher](https://launcher.epicgames.com/) výběrem _Instalace > Hraní > Epic Games_ z nabídky Omarchy (`Super + Space`). Je to vlastní nativní linuxový launcher Epicu, zatím ve verzi preview, a při první potřebě windowsové hry si Proton nastaví sám. Hry, které spoléhají na anti-cheat, jako Fortnite, na Linuxu zatím nefungují.

## RetroArch

Nainstalujte [RetroArch](https://www.retroarch.com/) výběrem _Instalace > Hraní > RetroArch_ z nabídky Omarchy (`Super + Space`). Dodává se s kompletní sadou jader libretro, takže jsou pokryty všechny klasické systémy.

RetroArch je plně přednastavený s krásným shaderem CRT Royale pro dokonalý retro vzhled.

Jak začít:

1. Vložte soubory BIOS do `~/Games/bios` a ROMky do `~/Games/roms`.
2. Spusťte RetroArch pomocí `Super + Space` a zadáním `retro`.
3. Naskenujte adresář `~/Games/roms` a můžete hrát.

Oblíbené hře můžete také dát vlastní položku ve spouštěči aplikací pomocí _Instalace > Hraní > Spouštěč her RetroArch_, který vám umožní vybrat jádro a ROM a skočit rovnou do hry z `Super + Space`.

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

Stejně jako u Steamu pamatujte, že po přihlášení nebo spuštění může chvíli trvat, než se objeví další obrazovka, a během čekání nedostanete žádnou zpětnou vazbu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Ovladače pro Xbox

Nainstalujte podporu pro Bluetooth ovladače pro Xbox výběrem _Instalace > Hraní > Ovladače pro Xbox_ z nabídky Omarchy (`Super + Space`). Spárujte ovladače přes Bluetooth (`Super + Ctrl + B`) a budou fungovat ve všech vašich hrách. Toto nepotřebujete, pokud ovladač připojujete natvrdo kabelem USB-C.

## Moonlight (Streamování her z PC)

Nainstalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výběrem _Instalace > Hraní > Moonlight_ z nabídky Omarchy (`Super + Space`) a můžete streamovat hry z PC s Windows, na kterém běží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Pokud jsou váš počítač s Omarchy i vzdálené herní PC připojeny kabelem, je zážitek k nerozeznání od lokálního hraní. Zvyšte rozlišení na nativní, nastavte obnovovací frekvenci na 120Hz a bitrate na maximum — tohle je nejlepší způsob, jak na Linuxu hrát kompetitivní střílečky jako Fortnite.

Z počítače s Omarchy můžete také udělat hostitele spuštěním `omarchy install service sunshine`, čímž se nainstaluje Sunshine a otevřou se streamovací porty Moonlightu pro vaši LAN a Tailscale.

## Battle.net

Nainstalujte [Battle.net](https://eu.shop.battle.net/en-us) výběrem _Instalace > Hraní > Battle.net_ z nabídky Omarchy (`Super + Space`). Získáte tak tituly jako Diablo, Starcraft a World of Warcraft jako samostatnou instalaci běžící pod GE-Proton — není potřeba Steam, Lutris ani Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Hry pro Windows)

Nainstalujte [Lutris](https://lutris.net/) výběrem _Instalace > Hraní > Lutris_ z nabídky Omarchy (`Super + Space`). Lutris je způsob, jak hrát hry pro Windows z obchodů jako EA a Ubisoft Connect, které výše nemají vlastní instalační program.

Instalace je trochu kostrbatá a chvílemi to vypadá, že se nic neděje — buďte prostě trpěliví, na pozadí to pracuje.

## Heroic Launcher

Nainstalujte [Heroic Launcher](https://heroicgameslauncher.com/) výběrem _Instalace > Hraní > Heroic Launcher_ z nabídky Omarchy (`Super + Space`). Heroic je open-source spouštěč her z GOG a Amazon Prime Gaming a dokáže spustit i vaši knihovnu Epic Games.

Stejně jako Lutris může při instalaci her působit pomale a kostrbatě. Dejte mu čas.
