# Hraní her

Omarchy není jen na _pRoDUkTiViTu_, je taky na zábavu, a co je zábavnější než hraní her? Omarchy dodává celou sadu herních možností — Steam a RetroArch pro nativní a retro hraní, Epic Games Launcher, Battle.net, Lutris a Heroic pro obchody mimo Steam, Moonlight pro streamování z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pro cloud, plus nestárnoucí Minecraft.

Díky neuvěřitelné práci Valve na [kompatibilní vrstvě Proton](https://en.wikipedia.org/wiki/Proton_(software)) jsou nyní na Linuxu hratelné desítky tisíc moderních her. Jo, a věděli jste, že [Steam Deck](https://store.steampowered.com/steamdeck/) ve skutečnosti běží na Archu!

Všechny herní instalátory najdete v nabídce Omarchy (`Super + Space`) pod _Instalovat > Hraní_. Pokud budete chtít některý někdy odebrat, použijte _Odebrat > Hraní_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic jsou nabízeny pouze na strojích s architekturou x86.

## Steam

Nainstalujte [Steam](https://store.steampowered.com/) výběrem _Instalovat > Hraní > Steam_ z nabídky Omarchy (`Super + Space`).

Po instalaci budete moci Steam spustit pomocí `Super + Space`.

Pamatujte, že spuštění Steamu může trvat 10-20 sekund a nebude poskytovat žádnou vizuální zpětnou vazbu, že se načítá.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainstalujte [Epic Games Launcher](https://launcher.epicgames.com/) výběrem _Instalovat > Hraní > Epic Games Launcher_ z nabídky Omarchy (`Super + Space`). Jedná se o vlastní nativní linuxový spouštěč Epicu, zatím v předběžné verzi, a Proton si sám nastaví, když ho hra pro Windows poprvé potřebuje. Hry, které spoléhají na anti-cheat, jako Fortnite, na Linuxu zatím neběží.

## RetroArch

Nainstalujte [RetroArch](https://www.retroarch.com/) výběrem _Instalovat > Hraní > RetroArch_ z nabídky Omarchy (`Super + Space`). Dodává se s kompletní sadou jader libretro, takže jsou pokryty všechny klasické systémy.

RetroArch je plně předkonfigurován s krásným shaderem CRT Royale pro dokonalý retro vzhled.

Jak začít:

1. Vložte soubory BIOS do `~/Games/bios` a ROM do `~/Games/roms`.
2. Spusťte RetroArch pomocí `Super + Space` a napsání `retro`.
3. Naskenujte adresář `~/Games/roms` a jste připraveni hrát.

Oblíbené hře můžete také dát vlastní položku ve spouštěči aplikací pomocí _Instalovat > Hraní > RetroArch Game Launcher_, která vám umožní vybrat jádro a ROM a skočit rovnou do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Nainstalujte webovou aplikaci Xbox Cloud Gaming výběrem _Instalovat > Hraní > Xbox Cloud Gaming_ z nabídky Omarchy (`Super + Space`). Je to „jen“ webová aplikace pro tuto službu, ale rychle se spouští a skvěle běží v 1080p.

Pokud už máte Xbox Game Pass, je to solidní způsob, jak hrát Fortnite a další tituly, které na Linuxu nativně nespustíte.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Nainstalujte cloudovou herní službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) výběrem _Instalovat > Hraní > NVIDIA GeForce NOW_ z nabídky Omarchy (`Super + Space`). Další skvělý způsob, jak hrát tituly, které na Linuxu nejsou dostupné nativně.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Nainstalujte Minecraft výběrem _Instalovat > Hraní > Minecraft_ z nabídky Omarchy (`Super + Space`).

Stejně jako u Steamu pamatujte, že po přihlášení nebo spuštění může chvíli trvat, než se objeví další obrazovka, a během čekání nebudete dostávat žádnou zpětnou vazbu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Ovladače Xbox

Nainstalujte podporu pro Bluetooth ovladače Xbox výběrem _Instalovat > Hraní > Xbox Controllers_ z nabídky Omarchy (`Super + Space`). Spárujte ovladače přes Bluetooth (`Super + Ctrl + B`) a budou fungovat ve všech vašich hrách. Toto nepotřebujete, pokud ovladač připojujete jen kabelem USB-C.

## Moonlight (Streamování her z PC)

Nainstalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výběrem _Instalovat > Hraní > Moonlight_ z nabídky Omarchy (`Super + Space`) a můžete streamovat hry z PC s Windows, na kterém běží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Pokud jsou váš počítač s Omarchy i vzdálený herní počítač připojené kabelem, je zážitek k nerozeznání od hraní lokálně. Zvyšte rozlišení na nativní, nastavte obnovovací frekvenci na 120Hz a bitrate na maximum — tohle je nejlepší způsob, jak na Linuxu hrát kompetitivní střílečky jako Fortnite.

Z počítače s Omarchy můžete také udělat hostitele spuštěním `omarchy install service sunshine`, což nainstaluje Sunshine a otevře streamovací porty Moonlightu pro vaši LAN a Tailscale.

## Battle.net

Nainstalujte [Battle.net](https://eu.shop.battle.net/en-us) výběrem _Instalovat > Hraní > Battle.net_ z nabídky Omarchy (`Super + Space`). Tím získáte tituly jako Diablo, Starcraft a World of Warcraft jako samostatnou instalaci běžící pod GE-Proton — nepotřebujete Steam, Lutris ani Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Hry pro Windows)

Nainstalujte [Lutris](https://lutris.net/) výběrem _Instalovat > Hraní > Lutris_ z nabídky Omarchy (`Super + Space`). Lutris je způsob, jak hrát hry pro Windows z obchodů jako EA a Ubisoft Connect, které výše nemají vlastní instalátor.

Instalace je trochu kostrbatá a občas to vypadá, že se nic neděje — buďte prostě trpěliví, na pozadí to pracuje.

## Heroic Launcher

Nainstalujte [Heroic Launcher](https://heroicgameslauncher.com/) výběrem _Instalovat > Hraní > Heroic Launcher_ z nabídky Omarchy (`Super + Space`). Heroic je open-source spouštěč pro hry z GOG a Amazon Prime Gaming a spustí i vaši knihovnu z Epic Games.

Stejně jako Lutris může při instalaci her působit pomale a kostrbatě. Dejte mu čas.
