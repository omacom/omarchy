# Mängimine

Omarchy pole mõeldud ainult _pRoDUcTiVItY_ jaoks, see on mõeldud ka lõbuks, ja mis oleks lõbusam kui mängimine? Tänu Valve'i uskumatule tööle [Protoni ühilduvuskihi](https://en.wikipedia.org/wiki/Proton_(software)) kallal, mis laseb Windowsi mängudel Linuxil töötada, on siin nüüd kümneid tuhandeid mängitavaid kaasaegseid mänge. Ah jaa, kas teadsid, et [Steam Deck](https://store.steampowered.com/steamdeck/) töötab tegelikult Archil!

Iga mängude paigaldaja asub Omarchy menüüs (`Super + Space`) jaotises _Paigalda > Mängimine_ ja _Eemalda > Mängimine_ teeb igaühe neist tagasi. Kui paigaldatud, käivitad igaühe, tippides seal selle nime, nagu iga teist rakendust.

| Paigaldaja | Milleks see on | Masinad |
| --- | --- | --- |
| [Steam](#steam) | Sinu Steami teek, kus Windowsi mängud töötavad Protoni kaudu | Kõik |
| [Epic Games](#epic-games) | Epic Games Launcher, sealhulgas Fortnite | ainult x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | ainult x86 |
| [Lutris](#lutris-windows-games) | Windowsi mängud poodidest nagu EA ja Ubisoft Connect | ainult x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming ja sinu Epicu teek | ainult x86 |
| [RetroArch](#retroarch) | Klassikaliste süsteemide emuleerimine | Kõik |
| [Minecraft](#minecraft) | Minecraft | ainult x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Pilve voogesitus Microsoftilt | Kõik |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Pilve voogesitus NVIDIA-lt | ainult x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Voogesitus sinu enda mänguarvutist | Kõik |
| [Xbox Controllers](#xbox-controllers) | Parandus juhtmevabadele kontrolleritele, mis ei taha siduda | Kõik |

Kui mäng on fookuses, läheb hiirekursor eest ära: see peidab end pärast paar sekundit paigal seismist ja tuleb tagasi, kui hiirt liigutad. Mugav, kui mängid kontrolleriga.

## Steam

Paigalda [Steam](https://store.steampowered.com/) valikuga _Paigalda > Mängimine > Steam_.

Pane tähele, et Steami käivitumine võib võtta 10-20 sekundit ja see ei anna mingit visuaalset tagasisidet, et see laeb.

![Steami pood Omarchyl töötamas](images/gaming-steam.webp)

## Epic Games

Paigalda [Epic Games Launcher](https://launcher.epicgames.com/) valikuga _Paigalda > Mängimine > Epic Games_.

### Fortnite

Fortnite töötab Omarchyl Epicu Linuxi beetaversioonis Inteli ja AMD arvutitel, kus Secure Boot on seadistatud:

1. Sea üles [Secure Boot](49-security.md#secure-boot).
2. Paigalda Epic Games Launcher, logi sisse ja paigalda Fortnite.
3. Käivita Fortnite ja järgi kõiki Easy Anti-Cheat viipasid.

Turniirid pole Linuxi beetaversioonis veel saadaval. Vaata [Epicu Linuxi beeta KKK-d](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Paigalda [Battle.net](https://eu.shop.battle.net/en-us) valikuga _Paigalda > Mängimine > Battle.net_. See annab sulle sellised pealkirjad nagu Diablo, Starcraft ja World of Warcraft eraldiseisva paigaldusena, mis töötab GE-Protoni (Protoni kogukonna versiooni) all, nii et Steami, Lutrist ega Heroicut pole vaja.

![Battle.neti kaudu töötav StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Paigalda [Lutris](https://lutris.net/) valikuga _Paigalda > Mängimine > Lutris_. Lutris on viis, kuidas mängida Windowsi mänge poodidest nagu EA ja Ubisoft Connect, millel siin oma paigaldajat pole.

Paigaldamine on veidi kohmakas ja tundub kohati, et midagi ei toimu. Ole lihtsalt kannatlik, see töötab taustal.

## Heroic Launcher

Paigalda [Heroic Launcher](https://heroicgameslauncher.com/) valikuga _Paigalda > Mängimine > Heroic Launcher_. Heroic on avatud lähtekoodiga käivitaja GOG ja Amazon Prime Gamingu mängude jaoks ning see saab käitada ka sinu Epic Gamesi teeki.

Nagu Lutris, võib see mängude paigaldamisel tunduda aeglane ja kohmakas. Anna sellele aega.

## RetroArch

Paigalda [RetroArch](https://www.retroarch.com/) valikuga _Paigalda > Mängimine > RetroArch_. Sellega on kaasas täielik libretro tuumade komplekt (emulaatorid ise), nii et kõik klassikalised süsteemid on kaetud.

RetroArch on täielikult eelkonfigureeritud kauni CRT Royale varjutajaga selle täiusliku retro välimuse jaoks. Selle menüü on pikselkunsti päikeseloojang neoonvõre kohal, joonistatud sinu praeguse teema värvides, iga mängu kõrval karbipildiga, kui oled oma ROMid skanninud. Vaheta teemat ja menüü järgib seda järgmisel RetroArchi käivitamisel.

Alustamiseks:

1. Pane oma BIOS-failid kausta `~/Games/bios` ja ROMid kausta `~/Games/roms`.
2. Käivita RetroArch, vajutades `Super + Space` ja tippides `retro`.
3. Skanni kataloog `~/Games/roms` ja oledki mängimiseks valmis.

Võid lemmikmängule anda ka oma kirje Omarchy menüüs valikuga _Paigalda > Mängimine > RetroArch Game Launcher_, mis laseb sul valida tuuma ja ROMi ning hüpata otse mängu valikust `Super + Space`.

![CRT-filtriga RetroArchis töötav arkaadimäng](images/gaming-retroarch.webp)

## Minecraft

Paigalda Minecraft valikuga _Paigalda > Mängimine > Minecraft_.

Nagu Steam, võib pärast sisselogimist või käivitamist võtta aega, kuni järgmine ekraan ilmub, ja sa ei saa ootamise ajal mingit tagasisidet.

![Minecrafti käivitaja](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Paigalda Xbox Cloud Gamingu veebirakendus valikuga _Paigalda > Mängimine > Xbox Cloud Gaming_. See on „lihtsalt” teenuse veebirakendus, kuid see käivitub kiiresti ja töötab suurepäraselt 1080p juures.

Kus teenus on saadaval, voogedastub Fortnite tasuta Microsofti kontoga ja pilvemänguga Game Passi plaanid avavad ülejäänud kataloogi.

![Xbox Cloud Gamingu teek](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Paigalda pilvemänguteenuse [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) valikuga _Paigalda > Mängimine > NVIDIA GeForce NOW_. Veel üks suurepärane viis mängida pealkirju, mis pole Linuxil natiivselt saadaval.

![NVIDIA GeForce NOW mänguteek](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

Paigalda [Moonlighti klient](https://github.com/moonlight-stream/moonlight-qt) valikuga _Paigalda > Mängimine > Moonlight_ ja saad voogedastada mänge Windowsi arvutist, kus töötab [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kui mõlemad masinad on juhtmega ühendatud, tundub voog kohalik. Sea natiivne eraldusvõime, 120Hz ja maksimaalne bitikiirus ning saad oma Omarchy töölaualt mängida ainult Windowsi mänge nagu Valorant või Call of Duty.

Võid Omarchy masina muuta ka hostiks, käivitades `omarchy install service sunshine`, mis paigaldab Sunshine'i ja avab Moonlighti voogesituse pordid sinu LANi ja Tailscale'i jaoks.

## Laptops with two GPUs

Mõnel mängusülearvutil, nagu ASUS ROG Zephyrus G14, on nii energiasäästlik integreeritud GPU kui ka mängude jaoks mõeldud eraldiseisev GPU. Nendel on Omarchy menüüs lüliti jaotises _Käivita > Riistvara_ (`Super + Ctrl + H`):

- _Lülitu iGPU-le_ kasutab ainult integreeritud GPU-d ja hoiab eraldiseisva väljas. See on akukestvuse jaoks.
- _Lülitu dGPU-le_ läheb tagasi hübriidrežiimi, kus eraldiseisev GPU on mängude jaoks saadaval.

Näidatakse ainult seda, milles sa parajasti ei ole. Selle valimine palub sul kinnitada, seejärel taaskäivitab, sest muutus jõustub ainult värskel käivitamisel. Esimesel korral paigaldab see ka tööriista `supergfxctl`, mis lülitamise teeb.

Terminalist teeb sama `omarchy device gpu hybrid`. Ühe GPU-ga masinal pole seda kirjet menüüs üldse.

## Xbox Controllers

Xboxi kontrollerid töötavad lihtsalt. Ühenda üks USB-kaabliga või seo see Bluetoothi kaudu (`Super + Ctrl + B`).

Kui juhtmevaba kontroller vilgub pärast sidumist edasi, käivita _Paigalda > Mängimine > Xbox Controllers_, kui see seal on, seejärel unusta kontroller ja seo see uuesti. Ka teised Bluetoothi seadmed võivad vajada uuesti sidumist.

Kui oled paigaldanud teise tuuma või hoidnud Omarchy tuuma uuendustest tagasi, lisab _Paigalda > Mängimine > Xbox Controllers_ Bluetoothi toe, mis töötab ainult siis, kui [Secure Boot](49-security.md#secure-boot) on väljas. Allkirjastatud draiverile lülitumiseks mine tagasi ainult Omarchy tuuma juurde, lase sel uuendada, seejärel käivita `omarchy install gaming xbox-controllers`.
