# Hraní

Omarchy není jen pro _pRoDUkTiViTu_, je taky na zábavu, a co je zábavnější než hraní her? Díky neuvěřitelné práci Valve na [kompatibilní vrstvě Proton](https://en.wikipedia.org/wiki/Proton_(software)), která umožňuje spouštět hry pro Windows na Linuxu, je tu teď desítky tisíc hratelných moderních her. Jo, a věděli jste, že [Steam Deck](https://store.steampowered.com/steamdeck/) ve skutečnosti běží na Archu!

Všechny instalační programy pro hraní najdete v menu Omarchy (`Super + Space`) pod _Instalovat > Hraní_ a _Odebrat > Hraní_ kterýkoli z nich zase odinstaluje. Po instalaci každý z nich spustíte tak, že tam napíšete jeho název, stejně jako u jakékoli jiné aplikace.

| Instalační program | K čemu slouží | Počítače |
| --- | --- | --- |
| [Steam](#steam) | Vaše knihovna Steam, s hrami pro Windows běžícími přes Proton | Všechny |
| [Epic Games](#epic-games) | Spouštěč Epic Games Launcher, včetně Fortnite | pouze x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | pouze x86 |
| [Lutris](#lutris-windows-games) | Hry pro Windows z obchodů jako EA a Ubisoft Connect | pouze x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming a vaše knihovna Epic | pouze x86 |
| [RetroArch](#retroarch) | Emulace klasických systémů | Všechny |
| [Minecraft](#minecraft) | Minecraft | pouze x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Cloudové streamování od Microsoftu | Všechny |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Cloudové streamování od NVIDIA | pouze x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streamování z vašeho vlastního herního PC | Všechny |
| [Herní nástroje](#gaming-tools) | MangoHud, Gamescope a GameMode | Všechny |
| [Ovladače Xbox](#xbox-controllers) | Oprava bezdrátových ovladačů, které se nechtějí spárovat | Všechny |

Když je hra aktivní, kurzor myši ustoupí z cesty: po pár sekundách nečinnosti se skryje a vrátí se, jakmile myší pohnete. Šikovné, když hrajete s ovladačem.

## Steam

Nainstalujte [Steam](https://store.steampowered.com/) přes _Instalovat > Hraní > Steam_.

Počítejte s tím, že spuštění Steamu může trvat 10-20 sekund a nebude vám dávat žádnou vizuální zpětnou vazbu, že se načítá.

![Obchod Steam běžící v Omarchy](images/gaming-steam.webp)

## Epic Games

Nainstalujte [Epic Games Launcher](https://launcher.epicgames.com/) přes _Instalovat > Hraní > Epic Games_.

### Fortnite

Fortnite běží v Omarchy v linuxové betě od Epicu na počítačích Intel a AMD s nastaveným Secure Boot:

1. Nastavte [Secure Boot](49-security.md#secure-boot).
2. Nainstalujte Epic Games Launcher, přihlaste se a nainstalujte Fortnite.
3. Spusťte Fortnite a řiďte se případnými výzvami Easy Anti-Cheat.

Turnaje zatím v linuxové betě nejsou k dispozici. Viz [Časté dotazy k linuxové betě od Epicu](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Nainstalujte [Battle.net](https://eu.shop.battle.net/en-us) přes _Instalovat > Hraní > Battle.net_. Získáte tak tituly jako Diablo, Starcraft a World of Warcraft jako samostatnou instalaci běžící pod GE-Proton (komunitní sestavení Protonu), takže není potřeba Steam, Lutris ani Heroic.

![StarCraft běžící přes Battle.net](images/gaming-starcraft.webp)

## Lutris (hry pro Windows)

Nainstalujte [Lutris](https://lutris.net/) přes _Instalovat > Hraní > Lutris_. Lutris je způsob, jak hrát hry pro Windows z obchodů jako EA a Ubisoft Connect, které tu nemají vlastní instalační program.

Instalace je trochu kostrbatá a občas to vypadá, že se nic neděje. Buďte prostě trpěliví, na pozadí to pracuje.

## Heroic Launcher

Nainstalujte [Heroic Launcher](https://heroicgameslauncher.com/) přes _Instalovat > Hraní > Heroic Launcher_. Heroic je open-source spouštěč pro hry z GOG a Amazon Prime Gaming a zvládne spustit i vaši knihovnu Epic Games.

Stejně jako Lutris může při instalaci her působit pomale a kostrbatě. Dejte mu čas.

## RetroArch

Nainstalujte [RetroArch](https://www.retroarch.com/) přes _Instalovat > Hraní > RetroArch_. Dodává se s kompletní sadou jader libretro (samotnými emulátory), takže jsou pokryty všechny klasické systémy.

RetroArch je plně předkonfigurovaný s krásným shaderem CRT Royale pro dokonalý retro vzhled. Jeho menu je pixel-artový západ slunce nad neonovou mřížkou, vykreslené v barvách vašeho aktuálního tématu, s obrázky obalů vedle každé hry, jakmile naskenujete své ROM. Přepněte téma a menu se při příštím spuštění RetroArch přizpůsobí.

Jak začít:

1. Vložte soubory BIOS do `~/Games/bios` a své ROM do `~/Games/roms`.
2. Spusťte RetroArch stisknutím `Super + Space` a napsáním `retro`.
3. Naskenujte adresář `~/Games/roms` a můžete hrát.

Oblíbené hře můžete také dát vlastní položku v menu Omarchy pomocí _Instalovat > Hraní > RetroArch Game Launcher_, která vám umožní vybrat jádro a ROM a skočit rovnou do hry z `Super + Space`.

![Arkádová hra běžící v RetroArch s CRT filtrem](images/gaming-retroarch.webp)

## Minecraft

Nainstalujte Minecraft přes _Instalovat > Hraní > Minecraft_.

Stejně jako u Steamu může po přihlášení nebo spuštění chvíli trvat, než se objeví další obrazovka, a během čekání nedostanete žádnou zpětnou vazbu.

![Spouštěč Minecraftu](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Nainstalujte webovou aplikaci Xbox Cloud Gaming přes _Instalovat > Hraní > Xbox Cloud Gaming_. Je to „jen“ webová aplikace pro tuto službu, ale rychle se spouští a skvěle běží v 1080p.

Tam, kde je služba dostupná, se Fortnite streamuje zdarma s účtem Microsoft a předplatná Game Pass s cloudovým hraním zpřístupňují zbytek katalogu.

![Knihovna Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Nainstalujte cloudovou herní službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) přes _Instalovat > Hraní > NVIDIA GeForce NOW_. Další skvělý způsob, jak hrát tituly, které nejsou na Linuxu k dispozici nativně.

![Knihovna her NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (streamování her z PC)

Nainstalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) přes _Instalovat > Hraní > Moonlight_ a můžete streamovat hry z PC s Windows, na kterém běží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Pokud jsou oba počítače připojené kabelem, stream působí jako místní hraní. Nastavte nativní rozlišení, 120Hz a maximální datový tok a můžete z plochy Omarchy hrát hry jen pro Windows jako Valorant nebo Call of Duty.

Z počítače s Omarchy můžete také udělat hostitele spuštěním `omarchy install service sunshine`, což nainstaluje Sunshine a otevře porty pro streamování Moonlight pro vaši LAN a Tailscale.

## Herní nástroje

Nainstalujte MangoHud, Gamescope a GameMode najednou přes _Instalovat > Hraní > Herní nástroje_. Použijete je z možností spuštění hry ve Steamu nebo jiném spouštěči:

| Možnost spuštění | Co dělá |
| --- | --- |
| `MANGOHUD=1 %command%` | Zobrazuje overlay s FPS a časy snímků |
| `gamemoderun %command%` | Dává hře prioritu CPU |
| `gamescope -f -- %command%` | Spouští hru na celé obrazovce ve vlastním malém kompozitoru, izolovaně od plochy |

Po instalaci se odhlaste a znovu přihlaste, aby GameMode mohl uplatnit svá zvýšení priority.

## Notebooky se dvěma GPU

Některé herní notebooky, jako ASUS ROG Zephyrus G14, mají jak úspornou integrovanou GPU, tak dedikovanou pro hry. Na těch má menu Omarchy přepínač pod _Akce > Hardware_ (`Super + Ctrl + H`):

- _Přepnout na iGPU_ používá pouze integrovanou GPU a dedikovanou nechává vypnutou. To je volba pro výdrž baterie.
- _Přepnout na dGPU_ se vrací do hybridního režimu, kde je dedikovaná GPU k dispozici pro hry.

Zobrazuje se pouze ta možnost, ve které právě nejste. Její výběr vás požádá o potvrzení a pak se restartuje, protože změna se projeví až po čerstvém startu. Poprvé se také nainstaluje nástroj `supergfxctl`, který přepínání provádí.

Z terminálu udělá totéž `omarchy device gpu hybrid`. Na počítači s jednou GPU tato položka v menu vůbec není.

## Ovladače Xbox

Ovladače Xbox prostě fungují. Připojte jeden kabelem USB, nebo ho spárujte přes Bluetooth (`Super + Ctrl + B`).

Pokud bezdrátový ovladač po spárování stále bliká, spusťte _Instalovat > Hraní > Ovladače Xbox_, pokud tam je, pak ovladač zapomeňte a spárujte ho znovu. Ostatní zařízení Bluetooth možná bude potřeba spárovat znovu taky.

Pokud jste nainstalovali jiné jádro nebo jste jádro Omarchy pozdrželi před aktualizacemi, _Instalovat > Hraní > Ovladače Xbox_ přidá podporu Bluetooth, která funguje pouze s vypnutým [Secure Boot](49-security.md#secure-boot). Chcete-li přejít na podepsaný ovladač, vraťte se pouze k jádru Omarchy, nechte ho aktualizovat a pak spusťte `omarchy install gaming xbox-controllers`.
