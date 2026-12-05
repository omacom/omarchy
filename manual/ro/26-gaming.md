# Jocuri

Omarchy nu este doar pentru _pRoDUcTiVItY_, ci și pentru distracție, și ce e mai distractiv decât jocurile? Omarchy vine cu o întreagă suită de opțiuni pentru jocuri — Steam și RetroArch pentru jocuri native și retro, Epic Games Launcher, Battle.net, Lutris și Heroic pentru magazinele din afara Steam, Moonlight pentru streaming de pe PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pentru cloud, plus veșnicul Minecraft.

Datorită muncii incredibile a celor de la Valve la [stratul de compatibilitate Proton](https://en.wikipedia.org/wiki/Proton_(software)), acum există zeci de mii de jocuri moderne care pot fi jucate pe Linux. Oh, și știai că [Steam Deck](https://store.steampowered.com/steamdeck/) rulează de fapt Arch?

Toate programele de instalare pentru jocuri se află sub _Instalare > Jocuri_ în meniul Omarchy (`Super + Space`). Dacă vrei vreodată să anulezi una dintre ele, folosește _Eliminare > Jocuri_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris și Heroic sunt oferite doar pe mașinile x86.

Cât timp un joc este în prim-plan, cursorul mouse-ului se dă la o parte: se ascunde după câteva secunde în care stă nemișcat și reapare când miști mouse-ul. Util când te joci cu un controller.

## Steam

Instalează [Steam](https://store.steampowered.com/) selectând _Instalare > Jocuri > Steam_ din meniul Omarchy (`Super + Space`).

După ce îl instalezi, vei putea lansa Steam cu `Super + Space`.

Reține că Steam poate avea nevoie de 10-20 de secunde ca să pornească și nu îți va oferi niciun feedback vizual că se încarcă.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalează [Epic Games Launcher](https://launcher.epicgames.com/) selectând _Instalare > Jocuri > Epic Games_ din meniul Omarchy (`Super + Space`).

### Fortnite

Fortnite rulează pe Omarchy în versiunea beta Linux de la Epic, pe PC-uri Intel și AMD cu Secure Boot configurat:

1. Configurează [Secure Boot](48-security.md#secure-boot).
2. Instalează Epic Games Launcher, autentifică-te și instalează Fortnite.
3. Pornește Fortnite și urmează orice solicitări Easy Anti-Cheat.

Turneele nu sunt încă disponibile în versiunea beta Linux. Vezi [întrebările frecvente despre versiunea beta Linux de la Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instalează [RetroArch](https://www.retroarch.com/) selectând _Instalare > Jocuri > RetroArch_ din meniul Omarchy (`Super + Space`). Vine cu setul complet de nuclee libretro, așa că toate sistemele clasice sunt acoperite.

RetroArch este complet preconfigurat cu frumosul shader CRT Royale pentru acel aspect retro perfect. Meniul său este un apus pixel-art peste o grilă neon, desenat în culorile temei tale curente, cu coperta jocului lângă fiecare joc odată ce ți-ai scanat ROM-urile. Schimbă tema și meniul o urmează data viitoare când pornești RetroArch.

Ca să începi:

1. Pune fișierele BIOS în `~/Games/bios` și ROM-urile în `~/Games/roms`.
2. Lansează RetroArch cu `Super + Space` și tastând `retro`.
3. Scanează directorul `~/Games/roms` și ești gata de joacă.

Poți, de asemenea, să îi dai unui joc favorit propria intrare în lansatorul de aplicații cu _Instalare > Jocuri > Lansator de jocuri RetroArch_, care îți permite să alegi un nucleu și un ROM și să sari direct în joc din `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalează aplicația web Xbox Cloud Gaming selectând _Instalare > Jocuri > Xbox Cloud Gaming_ din meniul Omarchy (`Super + Space`). Este „doar” o aplicație web pentru serviciu, dar pornește rapid și rulează excelent la 1080p.

Acolo unde serviciul este disponibil, Fortnite se poate juca în streaming gratuit cu un cont Microsoft, iar abonamentele Game Pass cu redare în cloud deschid restul catalogului.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalează serviciul de jocuri în cloud [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selectând _Instalare > Jocuri > NVIDIA GeForce NOW_ din meniul Omarchy (`Super + Space`). Alt mod excelent de a juca titluri care nu sunt disponibile nativ pe Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalează Minecraft selectând _Instalare > Jocuri > Minecraft_ din meniul Omarchy (`Super + Space`).

La fel ca la Steam, reține că poate dura ceva timp după autentificare sau pornire până apare următorul ecran și nu vei primi niciun feedback cât timp aștepți.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controlere Xbox

Controlerele Xbox pur și simplu funcționează. Conectează unul cu un cablu USB sau asociază-l prin Bluetooth (`Super + Ctrl + B`).

Dacă un controler wireless continuă să clipească după asociere, rulează _Instalare > Jocuri > Controlere Xbox_ din meniul Omarchy (`Super + Space`) dacă este acolo, apoi uită controlerul și asociază-l din nou. Este posibil ca și alte dispozitive Bluetooth să trebuiască asociate din nou.

Dacă ai instalat alt kernel sau ai împiedicat actualizarea kernelului Omarchy, _Instalare > Jocuri > Controlere Xbox_ adaugă suport Bluetooth pentru utilizare cu Secure Boot dezactivat. Ca să treci la driverul semnat, revino doar la kernelul Omarchy, lasă-l să se actualizeze, apoi rulează `omarchy install gaming xbox-controllers`.

## Instrumente pentru jocuri

Instalează MangoHud, Gamescope și GameMode dintr-o singură mișcare selectând _Instalare > Jocuri > Instrumente pentru jocuri_ din meniul Omarchy (`Super + Space`). Folosește-le din opțiunile de lansare ale unui joc în Steam sau în alt lansator: `MANGOHUD=1 %command%` afișează o suprapunere cu FPS și timpi de cadru, `gamemoderun %command%` îi dă jocului prioritate CPU, iar `gamescope -f -- %command%` îl rulează în propriul său micro-compozitor. Deconectează-te și conectează-te din nou după instalare, ca GameMode să își poată aplica creșterile de prioritate.

## Moonlight (Streaming de jocuri de pe un PC)

Instalează [clientul Moonlight](https://github.com/moonlight-stream/moonlight-qt) selectând _Instalare > Jocuri > Moonlight_ din meniul Omarchy (`Super + Space`) și poți reda în streaming jocuri de pe un PC Windows care rulează [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Dacă ambele mașini sunt conectate prin cablu, streamul se simte ca și cum ar fi local. Setează rezoluția nativă, 120Hz și rata de biți maximă și poți juca de pe desktopul tău Omarchy jocuri doar pentru Windows, precum Valorant sau Call of Duty.

Poți, de asemenea, să transformi o mașină Omarchy în gazdă rulând `omarchy install service sunshine`, care instalează Sunshine și deschide porturile de streaming Moonlight pentru LAN-ul și Tailscale-ul tău.

## Battle.net

Instalează [Battle.net](https://eu.shop.battle.net/en-us) selectând _Instalare > Jocuri > Battle.net_ din meniul Omarchy (`Super + Space`). Asta îți oferă titluri precum Diablo, Starcraft și World of Warcraft ca instalare de sine stătătoare, care rulează sub GE-Proton — fără să fie nevoie de Steam, Lutris sau Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jocuri Windows)

Instalează [Lutris](https://lutris.net/) selectând _Instalare > Jocuri > Lutris_ din meniul Omarchy (`Super + Space`). Lutris este modul de a juca jocuri Windows din magazine precum EA și Ubisoft Connect care nu au propriul program de instalare mai sus.

Instalarea este puțin șubredă și uneori pare că nu se întâmplă nimic — ai doar răbdare, lucrează în fundal.

## Heroic Launcher

Instalează [Heroic Launcher](https://heroicgameslauncher.com/) selectând _Instalare > Jocuri > Heroic Launcher_ din meniul Omarchy (`Super + Space`). Heroic este un lansator open-source pentru jocuri de la GOG și Amazon Prime Gaming și îți poate rula și biblioteca Epic Games.

La fel ca Lutris, poate părea lent și șubred în timp ce instalează jocuri. Dă-i timp.
