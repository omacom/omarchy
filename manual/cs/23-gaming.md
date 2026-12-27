# Hraní

Omarchy není jen pro _pRoDUcTiVItY_, je taky na zábavu, a co je zábavnější než hraní? Díky neuvěřitelné práci Valve na [kompatibilní vrstvě Proton](https://en.wikipedia.org/wiki/Proton_(software)), díky které můžou windowsové hry běžet na Linuxu, jsou teď tady přístupné desítky tisíc hratelných moderních her. Jo, a věděli jste, že [Steam Deck](https://store.steampowered.com/steamdeck/) ve skutečnosti běží na Archu!

Každý instalátor her najdete v nabídce Omarchy v části _Install > Gaming_ (`Super + Space`) a část _Remove > Gaming_ kterýkoli z nich zase odinstaluje. Po instalaci každý z nich spustíte tak, že tam napíšete jeho název, stejně jako u jakékoli jiné aplikace.

| Instalátor | K čemu slouží | Zařízení |
| --- | --- | --- |
| [Steam](#steam) | Vaše knihovna Steam, ve které windowsové hry běží přes Proton | Všechna |
| [Epic Games](#epic-games) | Epic Games Launcher, včetně Fortnite | Jen x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Jen x86 |
| [Lutris](#lutris-windows-games) | Windowsové hry z obchodů jako EA a Ubisoft Connect | Jen x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming a vaše knihovna Epic | Jen x86 |
| [RetroArch](#retroarch) | Emulace klasických systémů | Všechna |
| [Minecraft](#minecraft) | Minecraft | Jen x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Cloudové streamování od Microsoftu | Všechna |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Cloudové streamování od NVIDIA | Jen x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streamování z vašeho vlastního herního PC | Všechna |
| [Xbox Controllers](#xbox-controllers) | Oprava pro bezdrátové ovladače, které se nechtějí spárovat | Všechna |

Když má hru v popředí, kurzor myši se drží stranou: po několika sekundách nečinnosti se skryje a vrátí se, jakmile myš pohněte. Hodí se to, když hrajete s ovladačem.

## Steam

[Steam](https://store.steampowered.com/) nainstalujete přes _Install > Gaming > Steam_.

Upozorňujeme, že start Steam může trvat 10-20 sekund a nebude při tom poskytovat žádnou vizuální zpětnou vazbu, že se načítá.

![Obchod Steam běžící na Omarchy](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) nainstalujete přes _Install > Gaming > Epic Games_.

### Fortnite

Fortnite běží na Omarchy v linuxové betě od Epicu, na PC s procesory Intel a AMD a s nastavením Secure Boot:

1. Nastavte [Secure Boot](49-security.md#secure-boot).
2. Nainstalujte Epic Games Launcher, přihlaste se a nainstalujte Fortnite.
3. Spusťte Fortnite a podle pokynů projděte výzvy Easy Anti-Cheat.

Turnaje zatím nejsou v linuxové betě dostupné. Viz [FAQ k linuxové betě od Epicu](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) nainstalujete přes _Install > Gaming > Battle.net_. Získáte tak tituly jako Diablo, Starcraft a World of Warcraft jako samostatnou instalaci běžící pod GE-Proton (komunitní sestavení Protonu), takže nepotřebujete Steam, Lutris ani Heroic.

![StarCraft běžící přes Battle.net](images/gaming-starcraft.webp)

## Lutris (windowsové hry)

[Lutris](https://lutris.net/) nainstalujete přes _Install > Gaming > Lutris_. Lutris je cesta, jak hrát windowsové hry z obchodů jako EA a Ubisoft Connect, které zde nemají vlastní instalátor.

Instalace je trochu roztřesená a občas vypadá, jako že se nic neděje. Buďte prostě trpěliví, běží to na pozadí.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) nainstalujete přes _Install > Gaming > Heroic Launcher_. Heroic je open-source launcher pro hry z GOG a Amazon Prime Gaming a dokáže spouštět i vaši knihovnu z Epic Games.

Stejně jako Lutris může při instalaci her působit pomale a roztřeseně. Dejte tomu čas.

## RetroArch

[RetroArch](https://www.retroarch.com/) nainstalujete přes _Install > Gaming > RetroArch_. Dodává se s kompletní sadou jader libretro (což jsou samotné emulátory), takže jsou pokryty všechny klasické systémy.

RetroArch je plně předkonfigurován s krásným shaderem CRT Royale pro ten dokonalý retro vzhled. Jeho nabídka je pixel-artový západ slunce nad neonovou mřížkou vykreslená v barvách vašeho aktuálního tématu, s obrázky obalů vedle každé hry, jakmile naskenujete své ROM. Když přepnete téma, nabídka se mu při dalším spuštění RetroArch přizpůsobí.

Jak začít:

1. Zkopírujte své soubory BIOS do `~/Games/bios` a své ROM do `~/Games/roms`.
2. Spusťte RetroArch stisknutím `Super + Space` a napsáním `retro`.
3. Naskenujte adresář `~/Games/roms` a můžete hrát.

Oblíbené hře můžete taky dát vlastní položku v nabídce Omarchy přes _Install > Gaming > RetroArch Game Launcher_, kde si můžete vybrat jádro a ROM a skočit rovnou do hry z `Super + Space`.

![Arkádová hra běžící v RetroArch s CRT filtrem](images/gaming-retroarch.webp)

## Minecraft

Minecraft nainstalujete přes _Install > Gaming > Minecraft_.

Podobně jako u Steam může chvíli trvat, než se po přihlášení nebo spuštění objeví další obrazovka, a během čekání nebudete dostávat žádnou zpětnou vazbu.

![Launcher Minecraftu](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Webovou aplikaci Xbox Cloud Gaming nainstalujete přes _Install > Gaming > Xbox Cloud Gaming_. Je to „jen“ webová aplikace pro tuto službu, ale rychle se spouští a skvěle běží v 1080p.

Tam, kde je služba dostupná, se Fortnite streamuje zdarma s účtem Microsoft a předplatné Game Pass s cloudovým hraním zpřístupňuje zbytek katalogu.

![Knihovna Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Cloudovou herní službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) nainstalujete přes _Install > Gaming > NVIDIA GeForce NOW_. Další skvělý způsob, jak hrát tituly, které na Linuxu nativně nejsou dostupné.

![Knihovna her NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (streamování her z PC)

S [klientem Moonlight](https://github.com/moonlight-stream/moonlight-qt), který nainstalujete přes _Install > Gaming > Moonlight_, můžete streamovat hry z windowsového PC, na kterém běží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Když jsou obě zařízení připojená kabelem, máte pocit, jako by stream běžel lokálně. Nastavte nativní rozlišení, 120Hz a maximální datový tok a můžete z plochy s Omarchy hrát hry jen pro Windows, jako je Valorant nebo Call of Duty.

Ze zařízení s Omarchy můžete hostitele udělat taky tím, že spustíte `omarchy install service sunshine`, což nainstaluje Sunshine a otevře porty pro streamování Moonlight pro vaši LAN a Tailscale.

## Notebooky se dvěma GPU

Některé herní notebooky, jako ASUS ROG Zephyrus G14, mají jak úspornou integrovanou GPU, tak vyhrazenou GPU pro hry. U těch je v nabídce Omarchy přepínač v části _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ používá jen integrovanou GPU a vyhrazenou nechává vypnutou. To je ta pravá volba pro výdrž baterie.
- _Switch to dGPU_ se vrací do hybridního režimu, kde je vyhrazená GPU dostupná pro hry.

Zobrazí se jen ta, ve které právě nejste. Když ji vyberete, požádá vás o potvrzení a pak se restartuje, protože změna se projeví až při novém spuštění. Napoprvé se taky nainstaluje nástroj `supergfxctl`, který přepínání provádí.

Z terminálu udělá totéž `omarchy device gpu hybrid`. Na zařízení s jednou GPU tato položka v nabídce vůbec není.

## Xbox Controllers

Ovladače Xbox prostě fungují. Připojte jeden kabelem USB, nebo ho spárujte přes Bluetooth (`Super + Ctrl + B`).

Když bezdrátový ovladač po spárování stále bliká, spusťte _Install > Gaming > Xbox Controllers_, pokud tam je, a pak ovladač zapomeňte a spárujte ho znovu. Je možné, že znovu budete muset spárovat i jiná zařízení Bluetooth.

Pokud jste si nainstalovali jiné jádro nebo jste jádro Omarchy vyloučili z aktualizací, položka _Install > Gaming > Xbox Controllers_ přidává podporu Bluetooth, která funguje jen při vypnutém [Secure Boot](49-security.md#secure-boot). Pro přechod na podepsaný ovladač se vraťte pouze k jádru Omarchy, nechte ho aktualizovat a pak spusťte `omarchy install gaming xbox-controllers`.
