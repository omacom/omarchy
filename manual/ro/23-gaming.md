# Jocuri

Omarchy nu este doar pentru _pRoDUcTiVItY_, este și pentru distracție, iar ce este mai distractiv decât jocurile? Datorită muncii incredibile depuse de Valve la [stratul de compatibilitate Proton](https://en.wikipedia.org/wiki/Proton_(software)), care permite jocurilor de Windows să ruleze pe Linux, acum există zeci de mii de jocuri moderne care pot fi jucate aici. Ah, și știai că [Steam Deck](https://store.steampowered.com/steamdeck/) rulează de fapt Arch!

Fiecare program de instalare pentru jocuri se află sub _Install > Gaming_ în meniul Omarchy (`Super + Space`), iar _Remove > Gaming_ anulează oricare dintre ele. După instalare, pornești fiecare dintre ele tastându-i numele acolo, ca pe orice altă aplicație.

| Program de instalare | La ce folosește | Mașini |
| --- | --- | --- |
| [Steam](#steam) | Biblioteca ta Steam, cu jocuri de Windows care rulează prin Proton | Toate |
| [Epic Games](#epic-games) | Epic Games Launcher, inclusiv Fortnite | doar x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | doar x86 |
| [Lutris](#lutris-windows-games) | Jocuri de Windows de la magazine precum EA și Ubisoft Connect | doar x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming și biblioteca ta Epic | doar x86 |
| [RetroArch](#retroarch) | Emularea sistemelor clasice | Toate |
| [Minecraft](#minecraft) | Minecraft | doar x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streaming în cloud de la Microsoft | Toate |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streaming în cloud de la NVIDIA | doar x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming de pe propriul tău PC de gaming | Toate |
| [Xbox Controllers](#xbox-controllers) | O remediere pentru controllerele wireless care nu se asociază | Toate |

În timp ce un joc este în prim-plan, cursorul mouse-ului se dă la o parte: se ascunde după câteva secunde în care rămâne nemișcat și revine atunci când miști mouse-ul. Util atunci când te joci cu un controller.

## Steam

Instalează [Steam](https://store.steampowered.com/) cu _Install > Gaming > Steam_.

Reține că Steam poate avea nevoie de 10-20 de secunde pentru a porni și nu îți va oferi niciun feedback vizual că se încarcă.

![Magazinul Steam rulând pe Omarchy](images/gaming-steam.webp)

## Epic Games

Instalează [Epic Games Launcher](https://launcher.epicgames.com/) cu _Install > Gaming > Epic Games_.

### Fortnite

Fortnite rulează pe Omarchy în versiunea beta Linux a Epic, pe PC-uri Intel și AMD cu Secure Boot configurat:

1. Configurează [Secure Boot](49-security.md#secure-boot).
2. Instalează Epic Games Launcher, autentifică-te și instalează Fortnite.
3. Pornește Fortnite și urmează orice solicitări Easy Anti-Cheat.

Turneele nu sunt încă disponibile în versiunea beta Linux. Consultă [întrebările frecvente despre versiunea beta Linux de la Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instalează [Battle.net](https://eu.shop.battle.net/en-us) cu _Install > Gaming > Battle.net_. Astfel primești titluri precum Diablo, Starcraft și World of Warcraft ca instalare de sine stătătoare care rulează sub GE-Proton (o versiune a Proton creată de comunitate), așadar nu este nevoie de Steam, Lutris sau Heroic.

![StarCraft rulând prin Battle.net](images/gaming-starcraft.webp)

## Lutris (jocuri de Windows)

Instalează [Lutris](https://lutris.net/) cu _Install > Gaming > Lutris_. Lutris este modalitatea de a juca jocuri de Windows de la magazine precum EA și Ubisoft Connect care nu au aici propriul program de instalare.

Instalarea este puțin neșlefuită și, pe alocuri, pare că nu se întâmplă nimic. Ai răbdare, funcționează în fundal.

## Heroic Launcher

Instalează [Heroic Launcher](https://heroicgameslauncher.com/) cu _Install > Gaming > Heroic Launcher_. Heroic este un launcher open-source pentru jocuri de pe GOG și Amazon Prime Gaming și îți poate rula și biblioteca Epic Games.

La fel ca Lutris, poate părea lent și neșlefuit în timp ce instalează jocuri. Acordă-i timp.

## RetroArch

Instalează [RetroArch](https://www.retroarch.com/) cu _Install > Gaming > RetroArch_. Vine cu setul complet de nuclee libretro (emulatoarele propriu-zise), așadar toate sistemele clasice sunt acoperite.

RetroArch este complet preconfigurat cu frumosul shader CRT Royale pentru acel aspect retro perfect. Meniul său este un apus de soare în pixel-art peste o grilă neon, desenat în culorile temei tale actuale, cu ilustrația copertei alături de fiecare joc după ce ți-ai scanat ROM-urile. Schimbi tema, iar meniul o urmează la următoarea pornire a RetroArch.

Pentru a începe:

1. Pune fișierele BIOS în `~/Games/bios` și ROM-urile în `~/Games/roms`.
2. Lansează RetroArch apăsând `Super + Space` și tastând `retro`.
3. Scanează directorul `~/Games/roms` și ești gata de joacă.

De asemenea, poți oferi unui joc favorit o intrare proprie în meniul Omarchy cu _Install > Gaming > RetroArch Game Launcher_, care îți permite să alegi un nucleu și un ROM și să intri direct în joc din `Super + Space`.

![Un joc arcade rulând în RetroArch cu un filtru CRT](images/gaming-retroarch.webp)

## Minecraft

Instalează Minecraft cu _Install > Gaming > Minecraft_.

La fel ca Steam, poate dura ceva timp după autentificare sau pornire până când apare următorul ecran și nu vei primi niciun feedback în timp ce aștepți.

![Launcherul Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instalează aplicația web Xbox Cloud Gaming cu _Install > Gaming > Xbox Cloud Gaming_. Este „doar” o aplicație web pentru acest serviciu, dar pornește rapid și rulează excelent la 1080p.

Acolo unde serviciul este disponibil, Fortnite se transmite gratuit cu un cont Microsoft, iar abonamentele Game Pass cu joc în cloud deschid restul catalogului.

![Biblioteca Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instalează serviciul de cloud-gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) cu _Install > Gaming > NVIDIA GeForce NOW_. O altă modalitate excelentă de a juca titluri care nu sunt disponibile nativ pe Linux.

![Biblioteca de jocuri NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (streaming de jocuri de pe un PC)

Instalează [clientul Moonlight](https://github.com/moonlight-stream/moonlight-qt) cu _Install > Gaming > Moonlight_ și poți transmite jocuri de pe un PC cu Windows care rulează [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Dacă ambele mașini sunt conectate prin cablu, transmisia pare locală. Setează rezoluția nativă, 120Hz și bitrate-ul maxim și poți juca jocuri disponibile doar pe Windows, precum Valorant sau Call of Duty, de pe desktopul tău Omarchy.

Poți transforma, de asemenea, o mașină Omarchy în gazdă rulând `omarchy install service sunshine`, care instalează Sunshine și deschide porturile de streaming Moonlight pentru LAN și Tailscale.

## Laptopuri cu două GPU-uri

Unele laptopuri de gaming, precum ASUS ROG Zephyrus G14, au atât un GPU integrat, care consumă puțină energie, cât și unul dedicat pentru jocuri. Pe acestea, meniul Omarchy are un comutator sub _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ folosește doar GPU-ul integrat și îl menține oprit pe cel dedicat. Aceasta este alegerea pentru autonomia bateriei.
- _Switch to dGPU_ revine la modul hibrid, în care GPU-ul dedicat este disponibil pentru jocuri.

Este afișată doar opțiunea în care nu te afli în prezent. Alegerea ei îți cere să confirmi, apoi sistemul repornește, deoarece modificarea intră în vigoare doar la o pornire proaspătă. Prima dată, instalează și instrumentul `supergfxctl`, care efectuează comutarea.

Dintr-un terminal, `omarchy device gpu hybrid` face același lucru. Pe o mașină cu un singur GPU, intrarea nu apare deloc în meniu.

## Xbox Controllers

Controllerele Xbox pur și simplu funcționează. Conectează unul cu un cablu USB sau asociază-l prin Bluetooth (`Super + Ctrl + B`).

Dacă un controller wireless continuă să clipească după asociere, rulează _Install > Gaming > Xbox Controllers_, dacă este prezent, apoi elimină asocierea controllerului și asociază-l din nou. Este posibil ca și alte dispozitive Bluetooth să trebuiască asociate din nou.

Dacă ai instalat un alt kernel sau ai împiedicat actualizarea kernelului Omarchy, _Install > Gaming > Xbox Controllers_ adaugă suport Bluetooth care funcționează doar cu [Secure Boot](49-security.md#secure-boot) dezactivat. Pentru a trece la driverul semnat, revino exclusiv la kernelul Omarchy, permite-i să se actualizeze, apoi rulează `omarchy install gaming xbox-controllers`.
