# Jocuri

Omarchy nu e doar pentru _pRoDUcTiVItY_, e și pentru distracție, și ce e mai distractiv decât jocurile? Datorită muncii incredibile a celor de la Valve la [stratul de compatibilitate Proton](https://en.wikipedia.org/wiki/Proton_(software)), care permite jocurilor de Windows să ruleze pe Linux, acum există aici zeci de mii de jocuri moderne care pot fi jucate. Oh, și știai că [Steam Deck](https://store.steampowered.com/steamdeck/) rulează de fapt Arch!

Fiecare program de instalare pentru jocuri se află sub _Install > Gaming_ în meniul Omarchy (`Super + Space`), iar _Remove > Gaming_ anulează oricare dintre ele. După instalare, pornești fiecare dintre ele tastându-i numele acolo, ca pe orice altă aplicație.

| Program de instalare | La ce folosește | Mașini |
| --- | --- | --- |
| [Steam](#steam) | Biblioteca ta Steam, cu jocuri de Windows care rulează prin Proton | Toate |
| [Epic Games](#epic-games) | Epic Games Launcher, inclusiv Fortnite | Doar x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Doar x86 |
| [Lutris](#lutris-windows-games) | Jocuri de Windows din magazine precum EA și Ubisoft Connect | Doar x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming și biblioteca ta Epic | Doar x86 |
| [RetroArch](#retroarch) | Emularea sistemelor clasice | Toate |
| [Minecraft](#minecraft) | Minecraft | Doar x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streaming în cloud de la Microsoft | Toate |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streaming în cloud de la NVIDIA | Doar x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming de pe propriul tău PC de gaming | Toate |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope și GameMode | Toate |
| [Xbox Controllers](#xbox-controllers) | O remediere pentru controlerele wireless care nu se împerechează | Toate |

Cât timp un joc este în prim-plan, cursorul mouse-ului se dă la o parte: se ascunde după câteva secunde în care stă nemișcat și reapare când miști mouse-ul. Util când te joci cu un controler.

## Steam

Instalează [Steam](https://store.steampowered.com/) cu _Install > Gaming > Steam_.

Reține că Steam poate avea nevoie de 10-20 de secunde ca să pornească și nu îți va oferi niciun feedback vizual că se încarcă.

![Magazinul Steam rulând pe Omarchy](images/gaming-steam.webp)

## Epic Games

Instalează [Epic Games Launcher](https://launcher.epicgames.com/) cu _Install > Gaming > Epic Games_.

### Fortnite

Fortnite rulează pe Omarchy în versiunea beta pentru Linux de la Epic, pe PC-uri Intel și AMD cu Secure Boot configurat:

1. Configurează [Secure Boot](49-security.md#secure-boot).
2. Instalează Epic Games Launcher, autentifică-te și instalează Fortnite.
3. Pornește Fortnite și urmează orice solicitări Easy Anti-Cheat.

Turneele nu sunt încă disponibile în versiunea beta pentru Linux. Vezi [întrebările frecvente despre versiunea beta pentru Linux de la Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instalează [Battle.net](https://eu.shop.battle.net/en-us) cu _Install > Gaming > Battle.net_. Asta îți oferă titluri precum Diablo, Starcraft și World of Warcraft ca instalare independentă care rulează sub GE-Proton (o versiune comunitară a Proton), deci nu e nevoie de Steam, Lutris sau Heroic.

![StarCraft rulând prin Battle.net](images/gaming-starcraft.webp)

## Lutris (jocuri Windows)

Instalează [Lutris](https://lutris.net/) cu _Install > Gaming > Lutris_. Lutris este modul de a juca jocuri de Windows din magazine precum EA și Ubisoft Connect care nu au aici propriul program de instalare.

Instalarea este puțin anevoioasă și pare că nu se întâmplă nimic în unele momente. Ai doar răbdare, lucrează în fundal.

## Heroic Launcher

Instalează [Heroic Launcher](https://heroicgameslauncher.com/) cu _Install > Gaming > Heroic Launcher_. Heroic este un lansator open-source pentru jocuri de la GOG și Amazon Prime Gaming și poate rula și biblioteca ta Epic Games.

Ca și Lutris, poate părea lent și anevoios în timp ce instalează jocuri. Dă-i timp.

## RetroArch

Instalează [RetroArch](https://www.retroarch.com/) cu _Install > Gaming > RetroArch_. Vine cu setul complet de nuclee libretro (emulatoarele propriu-zise), deci toate sistemele clasice sunt acoperite.

RetroArch este complet preconfigurat cu frumosul shader CRT Royale pentru acel aspect retro perfect. Meniul său este un apus pixel-art peste o grilă neon, desenat în culorile temei tale curente, cu box art lângă fiecare joc după ce ți-ai scanat ROM-urile. Schimbă tema și meniul o urmează la următoarea pornire a RetroArch.

Ca să începi:

1. Pune fișierele tale BIOS în `~/Games/bios` și ROM-urile în `~/Games/roms`.
2. Lansează RetroArch apăsând `Super + Space` și tastând `retro`.
3. Scanează directorul `~/Games/roms` și ești gata de joc.

Poți, de asemenea, să dai unui joc favorit propria intrare în meniul Omarchy cu _Install > Gaming > RetroArch Game Launcher_, care îți permite să alegi un nucleu și un ROM și să sari direct în joc din `Super + Space`.

![Un joc arcade rulând în RetroArch cu un filtru CRT](images/gaming-retroarch.webp)

## Minecraft

Instalează Minecraft cu _Install > Gaming > Minecraft_.

Ca și Steam, poate dura ceva timp după autentificare sau pornire până apare următorul ecran și nu vei primi niciun feedback cât timp aștepți.

![Lansatorul Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instalează aplicația web Xbox Cloud Gaming cu _Install > Gaming > Xbox Cloud Gaming_. Este „doar” o aplicație web pentru serviciu, dar pornește rapid și rulează excelent la 1080p.

Acolo unde serviciul este disponibil, Fortnite se transmite gratuit cu un cont Microsoft, iar planurile Game Pass cu joc în cloud deschid restul catalogului.

![Biblioteca Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instalează serviciul de cloud-gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) cu _Install > Gaming > NVIDIA GeForce NOW_. O altă modalitate excelentă de a juca titluri care nu sunt disponibile nativ pe Linux.

![Biblioteca de jocuri NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Streaming de jocuri de pe un PC)

Instalează [clientul Moonlight](https://github.com/moonlight-stream/moonlight-qt) cu _Install > Gaming > Moonlight_ și poți transmite jocuri de pe un PC cu Windows care rulează [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Dacă ambele mașini sunt conectate prin cablu, fluxul se simte ca și cum ar fi local. Setează rezoluția nativă, 120Hz și bitrate-ul maxim și poți juca de pe desktopul tău Omarchy jocuri doar pentru Windows, precum Valorant sau Call of Duty.

Poți transforma, de asemenea, o mașină Omarchy în gazdă rulând `omarchy install service sunshine`, care instalează Sunshine și deschide porturile de streaming Moonlight pentru LAN-ul și Tailscale-ul tău.

## Gaming Tools

Instalează MangoHud, Gamescope și GameMode dintr-o singură mișcare cu _Install > Gaming > Gaming Tools_. Le folosești din opțiunile de lansare ale unui joc în Steam sau în alt lansator:

| Opțiune de lansare | Ce face |
| --- | --- |
| `MANGOHUD=1 %command%` | Afișează o suprapunere cu FPS și timpii de cadru |
| `gamemoderun %command%` | Oferă jocului prioritate la CPU |
| `gamescope -f -- %command%` | Rulează jocul pe tot ecranul în propriul său compositor mic, izolat de desktop |

Ieși din sesiune și intră din nou după instalare, ca GameMode să își poată aplica creșterile de prioritate.

## Laptopuri cu două GPU

Unele laptopuri de gaming, precum ASUS ROG Zephyrus G14, au atât un GPU integrat care consumă puțină energie, cât și unul dedicat pentru jocuri. Pe acestea, meniul Omarchy are un comutator sub _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ folosește doar GPU-ul integrat și îl ține oprit pe cel dedicat. Acela este pentru autonomia bateriei.
- _Switch to dGPU_ revine la modul hibrid, în care GPU-ul dedicat este disponibil pentru jocuri.

Este afișat doar cel în care nu te afli. Alegerea lui îți cere confirmarea, apoi repornește, deoarece schimbarea intră în vigoare doar la o pornire proaspătă. Prima dată, instalează și instrumentul `supergfxctl` care face comutarea.

Dintr-un terminal, `omarchy device gpu hybrid` face același lucru. Pe o mașină cu un singur GPU, intrarea nu se află deloc în meniu.

## Controlere Xbox

Controlerele Xbox pur și simplu funcționează. Conectează unul cu un cablu USB sau împerechează-l prin Bluetooth (`Super + Ctrl + B`).

Dacă un controler wireless continuă să clipească după împerechere, rulează _Install > Gaming > Xbox Controllers_ dacă este acolo, apoi uită controlerul și împerechează-l din nou. Și alte dispozitive Bluetooth ar putea avea nevoie de o nouă împerechere.

Dacă ai instalat alt kernel sau ai împiedicat kernelul Omarchy să primească actualizări, _Install > Gaming > Xbox Controllers_ adaugă suport Bluetooth care funcționează doar cu [Secure Boot](49-security.md#secure-boot) dezactivat. Ca să treci la driverul semnat, revino doar la kernelul Omarchy, lasă-l să se actualizeze, apoi rulează `omarchy install gaming xbox-controllers`.
