# Jocuri

Omarchy nu este doar pentru _pRoDUcTiVItY_, ci și pentru distracție, și ce e mai distractiv decât jocurile? Omarchy vine cu o întreagă suită de opțiuni pentru jocuri — Steam și RetroArch pentru jocuri native și retro, Epic Games Launcher, Battle.net, Lutris și Heroic pentru magazinele din afara Steam, Moonlight pentru streaming de pe PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pentru cloud, plus mereu actualul Minecraft.

Datorită muncii incredibile depuse de Valve la [stratul de compatibilitate Proton](https://en.wikipedia.org/wiki/Proton_(software)), acum există zeci de mii de jocuri moderne care pot fi jucate pe Linux. Oh, și știai că [Steam Deck](https://store.steampowered.com/steamdeck/) rulează de fapt Arch!

Toate programele de instalare pentru jocuri se află sub _Instalare > Jocuri_ în meniul Omarchy (`Super + Space`). Dacă vrei vreodată să anulezi una dintre ele, folosește _Eliminare > Jocuri_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris și Heroic sunt oferite doar pe mașinile x86.

Cât timp un joc este în prim-plan, cursorul mouse-ului se dă la o parte: se ascunde după câteva secunde în care stă nemișcat și revine când miști mouse-ul. Util când te joci cu un controller.

## Steam

Instalează [Steam](https://store.steampowered.com/) selectând _Instalare > Jocuri > Steam_ din meniul Omarchy (`Super + Space`).

După ce l-ai instalat, vei putea lansa Steam cu `Super + Space`.

Reține că Steam poate avea nevoie de 10-20 de secunde ca să pornească și nu îți va oferi niciun feedback vizual că se încarcă.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalează [Epic Games Launcher](https://launcher.epicgames.com/) selectând _Instalare > Jocuri > Epic Games_ din meniul Omarchy (`Super + Space`). Acesta este launcherul nativ pentru Linux al Epic, încă în preview, și configurează singur Proton prima dată când un joc de Windows are nevoie de el. Jocurile care se bazează pe anti-cheat, cum ar fi Fortnite, nu rulează încă pe Linux.

## RetroArch

Instalează [RetroArch](https://www.retroarch.com/) selectând _Instalare > Jocuri > RetroArch_ din meniul Omarchy (`Super + Space`). Vine cu setul complet de nuclee libretro, așa că toate sistemele clasice sunt acoperite.

RetroArch este complet preconfigurat cu frumosul shader CRT Royale pentru acel aspect retro perfect.

Ca să începi:

1. Pune fișierele BIOS în `~/Games/bios` și ROM-urile în `~/Games/roms`.
2. Lansează RetroArch cu `Super + Space` și tastând `retro`.
3. Scanează directorul `~/Games/roms` și ești gata de joacă.

Poți, de asemenea, să îi dai unui joc favorit propria intrare în lansatorul de aplicații cu _Instalare > Jocuri > RetroArch Game Launcher_, care îți permite să alegi un nucleu și un ROM și să sari direct în joc din `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalează aplicația web Xbox Cloud Gaming selectând _Instalare > Jocuri > Xbox Cloud Gaming_ din meniul Omarchy (`Super + Space`). Este "doar" o aplicație web pentru serviciu, dar pornește rapid și rulează excelent la 1080p.

Dacă ai deja Xbox Game Pass, acesta este un mod solid de a juca Fortnite și alte titluri pe care nu le poți rula nativ pe Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalează serviciul de cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selectând _Instalare > Jocuri > NVIDIA GeForce NOW_ din meniul Omarchy (`Super + Space`). Un alt mod excelent de a juca titluri care nu sunt disponibile nativ pe Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalează Minecraft selectând _Instalare > Jocuri > Minecraft_ din meniul Omarchy (`Super + Space`).

Ca și Steam, reține că poate dura ceva timp după autentificare sau pornire până apare următorul ecran și nu vei primi niciun feedback în timp ce aștepți.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controllere Xbox

Instalează suportul pentru controllere Xbox Bluetooth selectând _Instalare > Jocuri > Xbox Controllers_ din meniul Omarchy (`Super + Space`). Asociază controllerele prin Bluetooth (`Super + Ctrl + B`) și vor funcționa în toate jocurile tale. Nu ai nevoie de asta dacă îți conectezi controllerul direct cu un cablu USB-C.

## Moonlight (Streaming de jocuri de pe un PC)

Instalează [clientul Moonlight](https://github.com/moonlight-stream/moonlight-qt) selectând _Instalare > Jocuri > Moonlight_ din meniul Omarchy (`Super + Space`) și poți reda în streaming jocuri de pe un PC cu Windows care rulează [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Dacă atât mașina ta Omarchy, cât și PC-ul de gaming la distanță sunt conectate prin cablu, experiența nu se deosebește de jocul local. Ridică rezoluția la cea nativă, setează rata de reîmprospătare la 120Hz și maximizează bitrate-ul — acesta este cel mai bun mod de a juca shootere competitive precum Fortnite pe Linux.

Poți transforma, de asemenea, o mașină Omarchy în gazdă rulând `omarchy install service sunshine`, care instalează Sunshine și deschide porturile de streaming Moonlight pentru LAN-ul și Tailscale-ul tău.

## Battle.net

Instalează [Battle.net](https://eu.shop.battle.net/en-us) selectând _Instalare > Jocuri > Battle.net_ din meniul Omarchy (`Super + Space`). Acesta îți oferă titluri precum Diablo, Starcraft și World of Warcraft ca instalare independentă care rulează sub GE-Proton — fără să ai nevoie de Steam, Lutris sau Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Jocuri Windows)

Instalează [Lutris](https://lutris.net/) selectând _Instalare > Jocuri > Lutris_ din meniul Omarchy (`Super + Space`). Lutris este modul de a juca jocuri Windows din magazine precum EA și Ubisoft Connect care nu au propriul program de instalare mai sus.

Instalarea este puțin nefinisată și uneori pare că nu se întâmplă nimic — ai răbdare, lucrează în fundal.

## Heroic Launcher

Instalează [Heroic Launcher](https://heroicgameslauncher.com/) selectând _Instalare > Jocuri > Heroic Launcher_ din meniul Omarchy (`Super + Space`). Heroic este un launcher open-source pentru jocuri de la GOG și Amazon Prime Gaming și îți poate rula și biblioteca Epic Games.

La fel ca Lutris, poate părea lent și nefinisat în timp ce instalează jocuri. Acordă-i timp.
