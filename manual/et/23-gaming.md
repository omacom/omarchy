# Mängimine

Omarchy pole mõeldud ainult _pRoDUcTiVItY_ jaoks, sellega saab ka lõbutseda, ja mis oleks lõbusam kui mängimine? Tänu Valve'i uskumatule tööle [Proton ühilduvuskihiga](https://en.wikipedia.org/wiki/Proton_(software)), mis laseb Windowsi mängudel Linuxis töötada, on siin nüüd kümneid tuhandeid mängitavaid tänapäevaseid mänge. Ah jaa, kas teadsid, et [Steam Deck](https://store.steampowered.com/steamdeck/) töötab tegelikult Archil!

Iga mängude paigaldaja asub Omarchy menüüs (`Super + Space`) jaotuses _Install > Gaming_ ja _Remove > Gaming_ võtab need kõik tagasi. Pärast paigaldamist käivitad igaühe, sisestades seal selle nime, nagu iga teise rakenduse puhul.

| Paigaldaja | Milleks see on | Masinad |
| --- | --- | --- |
| [Steam](#steam) | Sinu Steami teek, kus Windowsi mängud töötavad Protoni kaudu | Kõik |
| [Epic Games](#epic-games) | Epic Games Launcher koos Fortnite'iga | ainult x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | ainult x86 |
| [Lutris](#lutris-windows-games) | Windowsi mängud poodidest nagu EA ja Ubisoft Connect | ainult x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming ja sinu Epicu teek | ainult x86 |
| [RetroArch](#retroarch) | Klassikaliste süsteemide emuleerimine | Kõik |
| [Minecraft](#minecraft) | Minecraft | ainult x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Pilvevoogedastus Microsoftilt | Kõik |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Pilvevoogedastus NVIDIA-lt | ainult x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Voogedastus sinu enda mänguarvutist | Kõik |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope ja GameMode | Kõik |
| [Xbox Controllers](#xbox-controllers) | Parandus juhtmevabadele kontrolleritele, mis ei taha siduda | Kõik |

Kuni mäng on fookuses, astub hiirekursor eest ära: see peitub pärast paarisekundilist paigal püsimist ja tuleb tagasi, kui hiirt liigutad. Mugav, kui mängid kontrolleriga.

## Steam

Paigalda [Steam](https://store.steampowered.com/) jaotuse _Install > Gaming > Steam_ kaudu.

Pane tähele, et Steami käivitumine võib võtta 10-20 sekundit ja see ei anna mingit visuaalset märku, et see laeb.

![Steami pood Omarchyl töötamas](images/gaming-steam.webp)

## Epic Games

Paigalda [Epic Games Launcher](https://launcher.epicgames.com/) jaotuse _Install > Gaming > Epic Games_ kaudu.

### Fortnite

Fortnite töötab Omarchyl Epicu Linuxi beetaversioonis Inteli ja AMD arvutitel, millel on Secure Boot seadistatud:

1. Seadista [Secure Boot](49-security.md#secure-boot).
2. Paigalda Epic Games Launcher, logi sisse ja paigalda Fortnite.
3. Käivita Fortnite ja järgi kõiki Easy Anti-Cheat viipasid.

Turniirid pole Linuxi beetaversioonis veel saadaval. Vaata [Epicu Linuxi beeta KKK-d](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Paigalda [Battle.net](https://eu.shop.battle.net/en-us) jaotuse _Install > Gaming > Battle.net_ kaudu. See annab sulle sellised mängud nagu Diablo, Starcraft ja World of Warcraft eraldiseisva paigaldusena, mis töötab GE-Protoni (Protoni kogukonna versioon) all, nii et Steami, Lutrist ega Heroicut pole vaja.

![StarCraft Battle.neti kaudu töötamas](images/gaming-starcraft.webp)

## Lutris (Windowsi mängud)

Paigalda [Lutris](https://lutris.net/) jaotuse _Install > Gaming > Lutris_ kaudu. Lutris on viis mängida Windowsi mänge poodidest nagu EA ja Ubisoft Connect, millel pole siin oma paigaldajat.

Paigaldamine on veidi kohmakas ja vahel tundub, et midagi ei toimu. Ole lihtsalt kannatlik, see töötab taustal.

## Heroic Launcher

Paigalda [Heroic Launcher](https://heroicgameslauncher.com/) jaotuse _Install > Gaming > Heroic Launcher_ kaudu. Heroic on avatud lähtekoodiga käivitaja GOGi ja Amazon Prime Gamingu mängude jaoks ning sellega saab käitada ka sinu Epic Gamesi teeki.

Nagu Lutris, võib ka see mängude paigaldamisel tunduda aeglane ja kohmakas. Anna sellele aega.

## RetroArch

Paigalda [RetroArch](https://www.retroarch.com/) jaotuse _Install > Gaming > RetroArch_ kaudu. Sellel on kaasas täielik libretro tuumade komplekt (emulaatorid ise), nii et kõik klassikalised süsteemid on kaetud.

RetroArch on täielikult eelkonfigureeritud kauni CRT Royale varjutajaga selle täiusliku retro välimuse jaoks. Selle menüü on pikselkunstis päikeseloojang neoonvõrgustiku kohal, joonistatud sinu praeguse teema värvides, iga mängu kõrval karbipildiga, kui oled oma ROMid skanninud. Vaheta teemat ja menüü järgneb sellele järgmisel RetroArchi käivitamisel.

Alustamiseks:

1. Pane oma BIOS-failid kausta `~/Games/bios` ja ROMid kausta `~/Games/roms`.
2. Käivita RetroArch, vajutades `Super + Space` ja sisestades `retro`.
3. Skanni `~/Games/roms` kataloogi ja oledki mängimiseks valmis.

Saad ka lemmikmängule Omarchy menüüs oma kirje anda jaotuse _Install > Gaming > RetroArch Game Launcher_ kaudu, mis laseb sul valida tuuma ja ROMi ning hüpata otse mängu sealt `Super + Space` kaudu.

![Arkaadimäng RetroArchis CRT-filtriga töötamas](images/gaming-retroarch.webp)

## Minecraft

Paigalda Minecraft jaotuse _Install > Gaming > Minecraft_ kaudu.

Nagu Steami puhul, võib pärast sisselogimist või käivitamist järgmise ekraani ilmumine aega võtta ja sa ei saa ootamise ajal mingit tagasisidet.

![Minecrafti käivitaja](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Paigalda Xbox Cloud Gamingu veebirakendus jaotuse _Install > Gaming > Xbox Cloud Gaming_ kaudu. See on „lihtsalt“ teenuse veebirakendus, kuid see käivitub kiiresti ja töötab suurepäraselt 1080p juures.

Kus teenus on saadaval, voogedastab Fortnite tasuta Microsofti kontoga ja pilvemänguga Game Passi paketid avavad ülejäänud kataloogi.

![Xbox Cloud Gamingu teek](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Paigalda pilvemänguteenus [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) jaotuse _Install > Gaming > NVIDIA GeForce NOW_ kaudu. Veel üks suurepärane viis mängida mänge, mis pole Linuxis natiivselt saadaval.

![NVIDIA GeForce NOW mänguteek](images/gaming-geforce-now.webp)

## Moonlight (mängude voogedastus arvutist)

Paigalda [Moonlighti klient](https://github.com/moonlight-stream/moonlight-qt) jaotuse _Install > Gaming > Moonlight_ kaudu ja saad voogedastada mänge Windowsi arvutist, millel töötab [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kui mõlemad masinad on juhtmega ühendatud, tundub voog kohalikuna. Määra natiivne eraldusvõime, 120Hz ja maksimaalne bitikiirus ning saad mängida ainult Windowsile mõeldud mänge nagu Valorant või Call of Duty oma Omarchy töölaualt.

Saad ka Omarchy masina hostiks muuta, käivitades käsu `omarchy install service sunshine`, mis paigaldab Sunshine'i ja avab Moonlighti voogedastuspordid sinu LANi ja Tailscale'i jaoks.

## Mängutööriistad

Paigalda MangoHud, Gamescope ja GameMode ühe korraga jaotuse _Install > Gaming > Gaming Tools_ kaudu. Sa kasutad neid mängu käivitusvalikute kaudu Steamis või mõnes muus käivitajas:

| Käivitusvalik | Mida see teeb |
| --- | --- |
| `MANGOHUD=1 %command%` | Näitab FPSi ja kaadriaegadega ülekatet |
| `gamemoderun %command%` | Annab mängule CPU prioriteedi |
| `gamescope -f -- %command%` | Käivitab mängu täisekraanil oma väikeses komposiitoris, töölauast eraldatuna |

Logi pärast paigaldamist välja ja tagasi sisse, et GameMode saaks oma prioriteeditõste rakendada.

## Kahe GPUga sülearvutid

Mõnel mängusülearvutil, näiteks ASUS ROG Zephyrus G14, on nii energiasäästlik integreeritud GPU kui ka mängude jaoks mõeldud spetsiaalne GPU. Neil on Omarchy menüüs jaotuses _Trigger > Hardware_ (`Super + Ctrl + H`) lüliti:

- _Switch to iGPU_ kasutab ainult integreeritud GPUd ja hoiab spetsiaalse väljas. See on aku kestvuse jaoks.
- _Switch to dGPU_ läheb tagasi hübriidrežiimi, kus spetsiaalne GPU on mängude jaoks saadaval.

Näidatakse ainult seda, milles sa parajasti ei ole. Selle valimine palub sul kinnitada ja seejärel taaskäivitub, kuna muudatus jõustub ainult värske käivituse korral. Esimesel korral paigaldab see ka `supergfxctl` tööriista, mis vahetamise teeb.

Terminalist teeb sama `omarchy device gpu hybrid`. Ühe GPUga masinal pole seda kirjet menüüs üldse.

## Xboxi kontrollerid

Xboxi kontrollerid lihtsalt töötavad. Ühenda üks USB-kaabliga või seo see Bluetoothi kaudu (`Super + Ctrl + B`).

Kui juhtmevaba kontroller vilgub pärast sidumist edasi, käivita _Install > Gaming > Xbox Controllers_, kui see seal on, seejärel unusta kontroller ja seo see uuesti. Ka teised Bluetoothi seadmed võivad vajada uuesti sidumist.

Kui oled paigaldanud mõne muu tuuma või hoidnud Omarchy tuuma värskendustest tagasi, lisab _Install > Gaming > Xbox Controllers_ Bluetoothi toe, mis töötab ainult siis, kui [Secure Boot](49-security.md#secure-boot) on välja lülitatud. Allkirjastatud draiverile lülitumiseks mine tagasi ainult Omarchy tuumale, lase sellel värskendada ja seejärel käivita `omarchy install gaming xbox-controllers`.
