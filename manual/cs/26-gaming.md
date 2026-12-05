# Hraní her

Omarchy není jen na _pRoDUcTiVItU_, je i na zábavu, a co je zábavnější než hraní her? Omarchy se dodává s celou sadou herních možností — Steam a RetroArch pro nativní a retro hraní, Epic Games Launcher, Battle.net, Lutris a Heroic pro obchody mimo Steam, Moonlight pro streamování z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pro cloud a navíc nestárnoucí Minecraft.

Díky neuvěřitelné práci Valve na [vrstvě kompatibility Proton](https://en.wikipedia.org/wiki/Proton_(software)) jsou teď na Linuxu hratelné desítky tisíc moderních her. Jo, a věděli jste, že [Steam Deck](https://store.steampowered.com/steamdeck/) ve skutečnosti běží na Archu!

Všechny instalátory her najdete v nabídce Omarchy pod _Install > Gaming_ (`Super + Space`). Pokud budete chtít některý někdy odebrat, použijte _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic jsou nabízeny pouze na strojích x86.

Když je hra aktivní, kurzor myši nepřekáží: po pár sekundách nečinnosti se skryje a vrátí se, když myší pohnete. Hodí se, když hrajete s ovladačem.

## Steam

Nainstalujte [Steam](https://store.steampowered.com/) výběrem _Install > Gaming > Steam_ z nabídky Omarchy (`Super + Space`).

Po instalaci budete moci Steam spouštět pomocí `Super + Space`.

Mějte na paměti, že spuštění Steamu může trvat 10-20 sekund a nedá vám žádnou vizuální zpětnou vazbu, že se načítá.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainstalujte [Epic Games Launcher](https://launcher.epicgames.com/) výběrem _Install > Gaming > Epic Games_ z nabídky Omarchy (`Super + Space`).

### Fortnite

Fortnite běží na Omarchy v linuxové betě od Epicu na PC s procesory Intel a AMD a s nastaveným Secure Bootem:

1. Nastavte [Secure Boot](48-security.md#secure-boot).
2. Nainstalujte Epic Games Launcher, přihlaste se a nainstalujte Fortnite.
3. Spusťte Fortnite a řiďte se případnými výzvami Easy Anti-Cheat.

Turnaje v linuxové betě zatím nejsou dostupné. Viz [FAQ linuxové bety od Epicu](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Nainstalujte [RetroArch](https://www.retroarch.com/) výběrem _Install > Gaming > RetroArch_ z nabídky Omarchy (`Super + Space`). Dodává se s kompletní sadou jader libretro, takže jsou pokryty všechny klasické systémy.

RetroArch je plně přednastavený s krásným shaderem CRT Royale pro dokonalý retro vzhled. Jeho nabídka je pixel-artový západ slunce nad neonovou mřížkou, kreslený v barvách vašeho aktuálního tématu, s obrázky krabic vedle každé hry, jakmile naskenujete své ROM. Přepnete téma a nabídka se při příštím spuštění RetroArch přizpůsobí.

Jak začít:

1. Vložte své soubory BIOS do `~/Games/bios` a ROM do `~/Games/roms`.
2. Spusťte RetroArch pomocí `Super + Space` a napsáním `retro`.
3. Naskenujte adresář `~/Games/roms` a můžete hrát.

Oblíbené hře můžete také dát vlastní položku ve spouštěči aplikací pomocí _Install > Gaming > RetroArch Game Launcher_, kde si vyberete jádro a ROM a skočíte rovnou do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Nainstalujte webovou aplikaci Xbox Cloud Gaming výběrem _Install > Gaming > Xbox Cloud Gaming_ z nabídky Omarchy (`Super + Space`). Je to „jen“ webová aplikace pro tuto službu, ale rychle se spouští a skvěle běží v 1080p.

Kde je služba dostupná, Fortnite se streamuje zdarma s účtem Microsoft a tarify Game Pass s cloudovým hraním zpřístupňují zbytek katalogu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Nainstalujte cloudovou herní službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) výběrem _Install > Gaming > NVIDIA GeForce NOW_ z nabídky Omarchy (`Super + Space`). Další skvělý způsob, jak hrát tituly, které nejsou nativně dostupné na Linuxu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Nainstalujte Minecraft výběrem _Install > Gaming > Minecraft_ z nabídky Omarchy (`Super + Space`).

Stejně jako u Steamu mějte na paměti, že po přihlášení nebo spuštění může chvíli trvat, než se objeví další obrazovka, a během čekání nedostanete žádnou zpětnou vazbu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Ovladače Xbox

Ovladače Xbox prostě fungují. Připojte jeden kabelem USB, nebo ho spárujte přes Bluetooth (`Super + Ctrl + B`).

Pokud bezdrátový ovladač po spárování dál bliká, spusťte z nabídky Omarchy _Install > Gaming > Xbox Controllers_, pokud tam je, pak ovladač zapomeňte a spárujte ho znovu. Ostatní zařízení Bluetooth možná bude potřeba spárovat znovu taky.

Pokud jste nainstalovali jiné jádro nebo jste jádro Omarchy vynechali z aktualizací, _Install > Gaming > Xbox Controllers_ přidá podporu Bluetooth pro použití s vypnutým Secure Bootem. Chcete-li přejít na podepsaný ovladač, vraťte se jen k jádru Omarchy, nechte ho aktualizovat a pak spusťte `omarchy install gaming xbox-controllers`.

## Herní nástroje

Nainstalujte MangoHud, Gamescope a GameMode najednou výběrem _Install > Gaming > Gaming Tools_ z nabídky Omarchy (`Super + Space`). Používejte je z možností spuštění hry ve Steamu nebo jiném launcheru: `MANGOHUD=1 %command%` zobrazí překryvnou vrstvu s FPS a časy snímků, `gamemoderun %command%` dá hře prioritu CPU a `gamescope -f -- %command%` ji spustí ve vlastním mikrokompozitoru. Po instalaci se odhlaste a znovu přihlaste, aby GameMode mohl uplatnit svá zvýšení priority.

## Moonlight (streamování her z PC)

Nainstalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výběrem _Install > Gaming > Moonlight_ z nabídky Omarchy (`Super + Space`) a můžete streamovat hry z PC s Windows, na kterém běží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Pokud jsou oba stroje připojené kabelem, stream působí jako lokální hraní. Nastavte nativní rozlišení, 120Hz a maximální datový tok a ze svého desktopu Omarchy můžete hrát hry jen pro Windows jako Valorant nebo Call of Duty.

Ze stroje s Omarchy můžete také udělat hostitele spuštěním `omarchy install service sunshine`, což nainstaluje Sunshine a otevře porty pro streamování Moonlight pro vaši LAN a Tailscale.

## Battle.net

Nainstalujte [Battle.net](https://eu.shop.battle.net/en-us) výběrem _Install > Gaming > Battle.net_ z nabídky Omarchy (`Super + Space`). Díky tomu získáte tituly jako Diablo, Starcraft a World of Warcraft jako samostatnou instalaci běžící pod GE-Proton — bez potřeby Steamu, Lutrisu nebo Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (hry pro Windows)

Nainstalujte [Lutris](https://lutris.net/) výběrem _Install > Gaming > Lutris_ z nabídky Omarchy (`Super + Space`). Lutris je způsob, jak hrát hry pro Windows z obchodů jako EA a Ubisoft Connect, které výše nemají vlastní instalátor.

Instalace je trochu kostrbatá a občas to vypadá, že se nic neděje — buďte prostě trpěliví, pracuje to na pozadí.

## Heroic Launcher

Nainstalujte [Heroic Launcher](https://heroicgameslauncher.com/) výběrem _Install > Gaming > Heroic Launcher_ z nabídky Omarchy (`Super + Space`). Heroic je open-source launcher pro hry z GOG a Amazon Prime Gaming a dokáže spustit i vaši knihovnu Epic Games.

Stejně jako Lutris může při instalaci her působit pomale a kostrbatě. Dejte mu čas.
