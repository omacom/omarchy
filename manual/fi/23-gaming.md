# Pelaaminen

Omarchy ei ole vain _pRoDUcTiVItY_:ä varten, se on myös hauskanpitoa varten, ja mikä olisi hauskempaa kuin pelaaminen? Kiitos Valven uskomattoman työn [Proton-yhteensopivuuskerroksen](https://en.wikipedia.org/wiki/Proton_(software)) parissa, jonka ansiosta Windows-pelit toimivat Linuxissa, täällä on nyt kymmeniätuhansia pelattavia moderneja pelejä. Ai niin, ja tiesitkö, että [Steam Deck](https://store.steampowered.com/steamdeck/) käyttää itse asiassa Archia!

Jokainen peliasennusohjelma löytyy Omarchy-valikon kohdasta _Install > Gaming_, ja _Remove > Gaming_ peruu niistä minkä tahansa. Asennuksen jälkeen käynnistät jokaisen kirjoittamalla sen nimen siellä, kuten minkä tahansa muun sovelluksen.

| Asennusohjelma | Mihin se on tarkoitettu | Koneet |
| --- | --- | --- |
| [Steam](#steam) | Steam-kirjastosi, Windows-pelit toimivat Protonin kautta | Kaikki |
| [Epic Games](#epic-games) | Epic Games Launcher, Fortnite mukaan lukien | vain x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | vain x86 |
| [Lutris](#lutris-windows-games) | Windows-pelit kaupoista, kuten EA ja Ubisoft Connect | vain x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming ja Epic-kirjastosi | vain x86 |
| [RetroArch](#retroarch) | Klassisten järjestelmien emulointi | Kaikki |
| [Minecraft](#minecraft) | Minecraft | vain x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Pilvisuoratoisto Microsoftilta | Kaikki |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Pilvisuoratoisto NVIDIA:lta | vain x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Suoratoisto omalta peli-PC:ltäsi | Kaikki |
| [Pelityökalut](#gaming-tools) | MangoHud, Gamescope ja GameMode | Kaikki |
| [Xbox-ohjaimet](#xbox-controllers) | Korjaus langattomille ohjaimille, jotka eivät muodosta paria | Kaikki |

Kun peli on kohdistettuna, hiiren kursori pysyy poissa tieltä: se piiloutuu parin sekunnin paikallaan olon jälkeen ja palaa, kun liikutat hiirtä. Kätevä, kun pelaat ohjaimella.

## Steam

Asenna [Steam](https://store.steampowered.com/) valikosta _Install > Gaming > Steam_.

Huomaa, että Steam voi viedä 10-20 sekuntia käynnistyäkseen, eikä se anna mitään visuaalista palautetta latautumisestaan.

![Steam-kauppa käynnissä Omarchyssa](images/gaming-steam.webp)

## Epic Games

Asenna [Epic Games Launcher](https://launcher.epicgames.com/) valikosta _Install > Gaming > Epic Games_.

### Fortnite

Fortnite toimii Omarchyssa Epicin Linux-betassa Intel- ja AMD-PC:illä, joissa Secure Boot on otettu käyttöön:

1. Ota käyttöön [Secure Boot](49-security.md#secure-boot).
2. Asenna Epic Games Launcher, kirjaudu sisään ja asenna Fortnite.
3. Käynnistä Fortnite ja seuraa mahdollisia Easy Anti-Cheat -kehotteita.

Turnaukset eivät ole vielä saatavilla Linux-betassa. Katso [Epicin Linux-betan usein kysytyt kysymykset](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Asenna [Battle.net](https://eu.shop.battle.net/en-us) valikosta _Install > Gaming > Battle.net_. Näin saat pelit, kuten Diablo, Starcraft ja World of Warcraft, erillisenä asennuksena, joka toimii GE-Protonilla (Protonin yhteisöversio), joten Steam, Lutris tai Heroic ei ole tarpeen.

![StarCraft käynnissä Battle.netin kautta](images/gaming-starcraft.webp)

## Lutris (Windows-pelit)

Asenna [Lutris](https://lutris.net/) valikosta _Install > Gaming > Lutris_. Lutris on tapa pelata Windows-pelejä kaupoista, kuten EA ja Ubisoft Connect, joille ei ole täällä omaa asennusohjelmaa.

Asennus on vähän kömpelö ja näyttää välillä siltä, ettei mitään tapahdu. Ole vain kärsivällinen, se toimii taustalla.

## Heroic Launcher

Asenna [Heroic Launcher](https://heroicgameslauncher.com/) valikosta _Install > Gaming > Heroic Launcher_. Heroic on avoimen lähdekoodin käynnistin peleille kaupoista GOG ja Amazon Prime Gaming, ja se voi ajaa myös Epic Games -kirjastoasi.

Kuten Lutris, se voi tuntua hitaalta ja kömpelöltä pelejä asennettaessa. Anna sille aikaa.

## RetroArch

Asenna [RetroArch](https://www.retroarch.com/) valikosta _Install > Gaming > RetroArch_. Sen mukana tulee täysi valikoima libretro-ytimiä (itse emulaattorit), joten kaikki klassiset järjestelmät ovat katettuina.

RetroArch on täysin valmiiksi määritetty kauniilla CRT Royale -shaderilla sitä täydellistä retroilmettä varten. Sen valikko on pikselitaiteena tehty auringonlasku neonruudukon yllä, piirretty nykyisen teemasi väreillä, ja jokaisen pelin vieressä on kansikuva, kun olet skannannut ROM-tiedostosi. Vaihda teemaa, niin valikko seuraa mukana, kun seuraavan kerran käynnistät RetroArchin.

Pääset alkuun näin:

1. Pudota BIOS-tiedostosi kansioon `~/Games/bios` ja ROM-tiedostosi kansioon `~/Games/roms`.
2. Käynnistä RetroArch painamalla `Super + Space` ja kirjoittamalla `retro`.
3. Skannaa `~/Games/roms`-kansio, niin olet valmis pelaamaan.

Voit myös antaa suosikkipelillesi oman merkinnän Omarchy-valikkoon valikosta _Install > Gaming > RetroArch Game Launcher_, jolloin voit valita ytimen ja ROM-tiedoston ja hypätä suoraan peliin kohdasta `Super + Space`.

![Arcade-peli käynnissä RetroArchissa CRT-suodattimella](images/gaming-retroarch.webp)

## Minecraft

Asenna Minecraft valikosta _Install > Gaming > Minecraft_.

Kuten Steam, se voi viedä hetken kirjautumisen tai käynnistymisen jälkeen, ennen kuin seuraava näyttö ilmestyy, etkä saa mitään palautetta odottaessasi.

![Minecraft-käynnistin](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Asenna Xbox Cloud Gaming -verkkosovellus valikosta _Install > Gaming > Xbox Cloud Gaming_. Se on "vain" palvelun verkkosovellus, mutta se käynnistyy nopeasti ja toimii loistavasti 1080p-tarkkuudella.

Siellä missä palvelu on saatavilla, Fortnite suoratoistuu ilmaiseksi Microsoft-tilillä, ja pilvipelaamista sisältävät Game Pass -tilaukset avaavat loput valikoimasta.

![Xbox Cloud Gaming -kirjasto](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Asenna pilvipelipalvelu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) valikosta _Install > Gaming > NVIDIA GeForce NOW_. Toinen loistava tapa pelata pelejä, joita ei ole saatavilla natiivisti Linuxille.

![NVIDIA GeForce NOW -pelikirjasto](images/gaming-geforce-now.webp)

## Moonlight (Pelien suoratoisto PC:ltä)

Asenna [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) valikosta _Install > Gaming > Moonlight_, niin voit suoratoistaa pelejä Windows-PC:ltä, jossa toimii [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jos molemmat koneet ovat kiinni johdolla, suoratoisto tuntuu paikalliselta. Aseta natiivi tarkkuus, 120Hz ja suurin bittinopeus, niin voit pelata vain Windowsille saatavia pelejä, kuten Valorant tai Call of Duty, Omarchy-työpöydältäsi.

Voit myös muuttaa Omarchy-koneen isännäksi ajamalla `omarchy install service sunshine`, joka asentaa Sunshinen ja avaa Moonlight-suoratoistoportit LAN-verkollesi ja Tailscalelle.

## Pelityökalut

Asenna MangoHud, Gamescope ja GameMode yhdellä kertaa valikosta _Install > Gaming > Gaming Tools_. Käytät niitä pelin käynnistysasetuksista Steamissa tai toisessa käynnistimessä:

| Käynnistysasetus | Mitä se tekee |
| --- | --- |
| `MANGOHUD=1 %command%` | Näyttää päällekkäisnäkymän, jossa ovat FPS ja ruutuajat |
| `gamemoderun %command%` | Antaa pelille CPU-etusijan |
| `gamescope -f -- %command%` | Ajaa pelin koko näytöllä omassa pienessä kompositoijassaan, eristettynä työpöydästä |

Kirjaudu ulos ja takaisin sisään asennuksen jälkeen, jotta GameMode voi ottaa käyttöön prioriteettitehostuksensa.

## Kannettavat, joissa on kaksi GPU:ta

Joissakin pelikannettavissa, kuten ASUS ROG Zephyrus G14, on sekä virtaa säästävä integroitu GPU että peleille tarkoitettu erillinen GPU. Niissä Omarchy-valikossa on kytkin kohdassa _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ käyttää vain integroitua GPU:ta ja pitää erillisen GPU:n pois päältä. Se on valinta akunkestoa varten.
- _Switch to dGPU_ palaa hybriditilaan, jossa erillinen GPU on saatavilla peleille.

Vain se vaihtoehto näytetään, jossa et tällä hetkellä ole. Sen valinta pyytää sinua vahvistamaan ja käynnistää sitten uudelleen, koska muutos tulee voimaan vasta tuoreessa käynnistyksessä. Ensimmäisellä kerralla se asentaa myös `supergfxctl`-työkalun, joka tekee vaihdon.

Terminaalista `omarchy device gpu hybrid` tekee saman. Koneessa, jossa on yksi GPU, merkintää ei ole valikossa lainkaan.

## Xbox-ohjaimet

Xbox-ohjaimet vain toimivat. Kytke yksi USB-johdolla tai muodosta siihen pari Bluetoothin kautta (`Super + Ctrl + B`).

Jos langaton ohjain vilkkuu edelleen parin muodostamisen jälkeen, aja _Install > Gaming > Xbox Controllers_, jos se on siellä, unohda sitten ohjain ja muodosta siihen pari uudelleen. Muut Bluetooth-laitteetkin voivat vaatia parin muodostamisen uudelleen.

Jos olet asentanut toisen ytimen tai estänyt Omarchyn ydintä päivittymästä, _Install > Gaming > Xbox Controllers_ lisää Bluetooth-tuen, joka toimii vain [Secure Boot](49-security.md#secure-boot) pois päältä. Vaihtaaksesi allekirjoitettuun ajuriin palaa pelkästään Omarchyn ytimeen, anna sen päivittyä ja aja sitten `omarchy install gaming xbox-controllers`.
