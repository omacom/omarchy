# Jocuri

Omarchy nu este doar pentru _pRoDUcTiVItY_, este și pentru distracție, și ce e mai distractiv decât gamingul? Omarchy vine cu o întreagă suită de opțiuni pentru gaming — Steam și RetroArch pentru jocuri native și retro, Epic Games Launcher, Battle.net, Lutris și Heroic pentru magazinele din afara Steam, Moonlight pentru streaming de pe PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pentru cloud, plus veșnicul Minecraft.

Mulțumită muncii incredibile a celor de la Valve la [stratul de compatibilitate Proton](https://en.wikipedia.org/wiki/Proton_(software)), acum există zeci de mii de jocuri moderne care pot fi jucate pe Linux. Ah, și știai că [Steam Deck](https://store.steampowered.com/steamdeck/) rulează de fapt Arch!

Toate programele de instalare pentru gaming se află sub _Install > Gaming_ în meniul Omarchy (`Super + Space`). Dacă vrei vreodată să anulezi una dintre ele, folosește _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris și Heroic sunt oferite doar pe mașinile x86.

Cât timp un joc are focusul, cursorul mouse-ului nu-ți stă în cale: se ascunde după câteva secunde în care stă nemișcat și reapare când miști mouse-ul. Util când te joci cu un controller.

## Steam

Instalează [Steam](https://store.steampowered.com/) selectând _Install > Gaming > Steam_ din meniul Omarchy (`Super + Space`).

După ce l-ai instalat, vei putea lansa Steam cu `Super + Space`.

Reține că Steam poate avea nevoie de 10-20 de secunde ca să pornească și nu-ți va oferi niciun feedback vizual că se încarcă.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalează [Epic Games Launcher](https://launcher.epicgames.com/) selectând _Install > Gaming > Epic Games_ din meniul Omarchy (`Super + Space`).

### Fortnite

Fortnite rulează pe Omarchy în versiunea beta Epic pentru Linux, pe PC-uri Intel și AMD cu Secure Boot configurat:

1. Configurează [Secure Boot](48-security.md#secure-boot).
2. Instalează Epic Games Launcher, autentifică-te și instalează Fortnite.
3. Pornește Fortnite și urmează orice solicitări Easy Anti-Cheat.

Turneele nu sunt încă disponibile în versiunea beta pentru Linux. Vezi [întrebările frecvente despre versiunea beta Epic pentru Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instalează [RetroArch](https://www.retroarch.com/) selectând _Install > Gaming > RetroArch_ din meniul Omarchy (`Super + Space`). Vine cu setul complet de nuclee libretro, așa că toate sistemele clasice sunt acoperite.

RetroArch este preconfigurat complet cu frumosul shader CRT Royale pentru acel aspect retro perfect. Meniul său este un apus de soare în pixel-art peste o grilă neon, desenat în culorile temei tale actuale, cu coperta fiecărui joc alături odată ce ți-ai scanat ROM-urile. Schimbă tema și meniul o urmează la următoarea pornire a RetroArch.

Ca să începi:

1. Pune fișierele BIOS în `~/Games/bios` și ROM-urile în `~/Games/roms`.
2. Lansează RetroArch cu `Super + Space` și tastând `retro`.
3. Scanează directorul `~/Games/roms` și ești gata de joacă.

Poți, de asemenea, să-i dai unui joc favorit propria intrare în lansatorul de aplicații cu _Install > Gaming > RetroArch Game Launcher_, care îți permite să alegi un nucleu și un ROM și să sari direct în joc din `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalează aplicația web Xbox Cloud Gaming selectând _Install > Gaming > Xbox Cloud Gaming_ din meniul Omarchy (`Super + Space`). Este "doar" o aplicație web pentru serviciu, dar pornește rapid și rulează excelent la 1080p.

Acolo unde serviciul este disponibil, Fortnite se poate juca gratuit în streaming cu un cont Microsoft, iar abonamentele Game Pass cu joc în cloud deschid restul catalogului.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalează serviciul de cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selectând _Install > Gaming > NVIDIA GeForce NOW_ din meniul Omarchy (`Super + Space`). Încă o modalitate excelentă de a juca titluri care nu sunt disponibile nativ pe Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalează Minecraft selectând _Install > Gaming > Minecraft_ din meniul Omarchy (`Super + Space`).

La fel ca Steam, reține că poate dura ceva timp după autentificare sau pornire până apare ecranul următor și nu vei primi niciun feedback cât aștepți.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Controllerele Xbox pur și simplu funcționează. Conectează unul cu un cablu USB sau asociază-l prin Bluetooth (`Super + Ctrl + B`).

Dacă un controller wireless continuă să clipească după asociere, rulează _Install > Gaming > Xbox Controllers_ din meniul Omarchy (`Super + Space`), dacă este acolo, apoi uită controllerul și asociază-l din nou. Este posibil ca și alte dispozitive Bluetooth să trebuiască asociate din nou.

Dacă ai instalat un alt kernel sau ai împiedicat actualizarea kernelului Omarchy, _Install > Gaming > Xbox Controllers_ adaugă compatibilitate Bluetooth pentru utilizare cu Secure Boot dezactivat. Ca să treci la driverul semnat, revino doar la kernelul Omarchy, lasă-l să se actualizeze, apoi rulează `omarchy install gaming xbox-controllers`.

## Moonlight (Streaming de jocuri de pe un PC)

Instalează [clientul Moonlight](https://github.com/moonlight-stream/moonlight-qt) selectând _Install > Gaming > Moonlight_ din meniul Omarchy (`Super + Space`) și poți transmite în streaming jocuri de pe un PC cu Windows care rulează [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Dacă ambele mașini sunt conectate prin cablu, streamul se simte ca și cum ar fi local. Setează rezoluția nativă, 120Hz și bitrate-ul maxim și poți juca jocuri exclusiv pentru Windows, precum Valorant sau Call of Duty, de pe desktopul tău Omarchy.

Poți, de asemenea, să transformi o mașină Omarchy în gazdă rulând `omarchy install service sunshine`, care instalează Sunshine și deschide porturile de streaming Moonlight pentru LAN-ul și Tailscale-ul tău.

## Battle.net

Instalează [Battle.net](https://eu.shop.battle.net/en-us) selectând _Install > Gaming > Battle.net_ din meniul Omarchy (`Super + Space`). Acest lucru îți oferă titluri precum Diablo, Starcraft și World of Warcraft ca instalare independentă care rulează sub GE-Proton — fără să fie nevoie de Steam, Lutris sau Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Jocuri Windows)

Instalează [Lutris](https://lutris.net/) selectând _Install > Gaming > Lutris_ din meniul Omarchy (`Super + Space`). Lutris este modalitatea de a juca jocuri Windows din magazine precum EA și Ubisoft Connect care nu au propriul program de instalare mai sus.

Instalarea este puțin șubredă și uneori pare că nu se întâmplă nimic — ai doar răbdare, lucrează în fundal.

## Heroic Launcher

Instalează [Heroic Launcher](https://heroicgameslauncher.com/) selectând _Install > Gaming > Heroic Launcher_ din meniul Omarchy (`Super + Space`). Heroic este un lansator open-source pentru jocuri de pe GOG și Amazon Prime Gaming și poate rula și biblioteca ta Epic Games.

La fel ca Lutris, poate părea lent și șubred în timp ce instalează jocuri. Acordă-i timp.
