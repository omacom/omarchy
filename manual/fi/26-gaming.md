# Pelaaminen

Omarchy ei ole vain _tUoTtAvUuTtA_ varten, se on myös hauskanpitoa varten, ja mikä onkaan hauskempaa kuin pelaaminen? Omarchyn mukana tulee kokonainen valikoima pelivaihtoehtoja — Steam ja RetroArch natiivi- ja retropelaamiseen, Epic Games Launcher, Battle.net, Lutris ja Heroic muille kuin Steam-kaupoille, Moonlight PC-suoratoistoon, Xbox Cloud Gaming + NVIDIA GeForce NOW pilveen sekä ikivihreä Minecraft.

Valven proton-yhteensopivuuskerroksen parissa tekemän uskomattoman työn ansiosta Linuxilla on nyt pelattavissa kymmeniätuhansia moderneja pelejä. Ai niin, ja tiesitkö, että [Steam Deck](https://store.steampowered.com/steamdeck/) käyttää itse asiassa Archia!

Kaikki peliasentajat löytyvät Omarchy-valikon kohdasta _Asenna > Pelaaminen_ (`Super + Space`). Jos haluat joskus perua jonkin asennuksen, käytä kohtaa _Poista > Pelaaminen_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic tarjotaan vain x86-koneille.

Kun peli on kohdistettuna, hiiren kursori pysyy poissa tieltä: se piiloutuu parin sekunnin paikallaan olon jälkeen ja palaa näkyviin, kun liikutat hiirtä. Kätevä, kun pelaat ohjaimella.

Kiitos Valven uskomattoman työn [proton-yhteensopivuuskerroksen](https://en.wikipedia.org/wiki/Proton_(software)) parissa, Linuxilla on nyt pelattavissa kymmeniätuhansia moderneja pelejä — korjaus edellä: tämä lause kuuluu toiseen kappaleeseen.

## Steam

Asenna [Steam](https://store.steampowered.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Steam_.

Kun olet asentanut sen, voit käynnistää Steamin näppäimillä `Super + Space`.

Huomaa, että Steamin käynnistyminen voi kestää 10-20 sekuntia, eikä se anna mitään visuaalista palautetta latautumisestaan.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Asenna [Epic Games Launcher](https://launcher.epicgames.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Epic Games_.

### Fortnite

Fortnite toimii Omarchylla Epicin Linux-betassa Intel- ja AMD-PC:illä, joissa Secure Boot on otettu käyttöön:

1. Ota käyttöön [Secure Boot](48-security.md#secure-boot).
2. Asenna Epic Games Launcher, kirjaudu sisään ja asenna Fortnite.
3. Käynnistä Fortnite ja noudata Easy Anti-Cheat -kehotteita.

Turnaukset eivät ole vielä saatavilla Linux-betassa. Katso [Epicin Linux-betan usein kysytyt kysymykset](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Asenna [RetroArch](https://www.retroarch.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > RetroArch_. Sen mukana tulee täysi valikoima libretro-ytimiä, joten kaikki klassiset järjestelmät ovat katettu.

RetroArch on täysin esiasetettu kauniilla CRT Royale -shaderilla sitä täydellistä retroulkoasua varten. Sen valikko on pikseligrafiikalla tehty auringonlasku neonruudukon yllä, piirretty nykyisen teemasi väreillä, ja jokaisen pelin vieressä on kansikuva, kun olet skannannut ROM-tiedostosi. Vaihda teemaa, ja valikko seuraa mukana seuraavalla RetroArchin käynnistyskerralla.

Pääset alkuun näin:

1. Pudota BIOS-tiedostosi kansioon `~/Games/bios` ja ROM-tiedostosi kansioon `~/Games/roms`.
2. Käynnistä RetroArch näppäimillä `Super + Space` ja kirjoittamalla `retro`.
3. Skannaa `~/Games/roms`-hakemisto, ja olet valmis pelaamaan.

Voit myös antaa suosikkipelillesi oman merkinnän sovelluskäynnistimeen kohdalla _Asenna > Pelaaminen > RetroArch Game Launcher_, jolla voit valita ytimen ja ROM-tiedoston ja hypätä suoraan peliin näppäimillä `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Asenna Xbox Cloud Gaming -verkkosovellus valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Xbox Cloud Gaming_. Se on "vain" palvelun verkkosovellus, mutta se käynnistyy nopeasti ja toimii loistavasti 1080p-tarkkuudella.

Siellä missä palvelu on saatavilla, Fortnitea suoratoistetaan ilmaiseksi Microsoft-tilillä, ja pilvipelaamista tukevat Game Pass -tilaukset avaavat loputkin valikoimasta.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Asenna pilvipelaamispalvelu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > NVIDIA GeForce NOW_. Toinen loistava tapa pelata nimikkeitä, joita ei ole saatavilla natiivisti Linuxille.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Asenna Minecraft valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Minecraft_.

Kuten Steamissa, huomaa, että kirjautumisen tai käynnistämisen jälkeen voi kestää hetken ennen kuin seuraava näyttö tulee näkyviin, etkä saa mitään palautetta odottaessasi.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-ohjaimet

Xbox-ohjaimet toimivat suoraan. Kytke yksi USB-kaapelilla tai parita se Bluetoothin kautta (`Super + Ctrl + B`).

Jos langaton ohjain vilkkuu edelleen parituksen jälkeen, suorita Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Xbox Controllers_, jos se on siellä, unohda sitten ohjain ja parita se uudelleen. Muut Bluetooth-laitteetkin voi olla tarpeen parittaa uudelleen.

Jos olet asentanut toisen ytimen tai estänyt Omarchyn ydintä päivittymästä, _Asenna > Pelaaminen > Xbox Controllers_ lisää Bluetooth-tuen käytettäväksi Secure Boot pois päältä. Vaihtaaksesi allekirjoitettuun ajuriin palaa käyttämään vain Omarchyn ydintä, anna sen päivittyä ja suorita sitten `omarchy install gaming xbox-controllers`.

## Moonlight (Pelien suoratoisto PC:ltä)

Asenna [Moonlight-asiakas](https://github.com/moonlight-stream/moonlight-qt) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Moonlight_, ja voit suoratoistaa pelejä Windows-PC:ltä, jossa on käynnissä [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jos molemmat koneet ovat langallisessa yhteydessä, suoratoisto tuntuu paikalliselta. Aseta natiiviresoluutio, 120Hz ja enimmäisbittinopeus, niin voit pelata vain Windowsille saatavilla olevia pelejä, kuten Valorantia tai Call of Dutya, Omarchy-työpöydältäsi.

Voit myös muuttaa Omarchy-koneen isännäksi suorittamalla `omarchy install service sunshine`, joka asentaa Sunshinen ja avaa Moonlight-suoratoistoportit LAN-verkollesi ja Tailscalelle.

## Battle.net

Asenna [Battle.net](https://eu.shop.battle.net/en-us) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Battle.net_. Tämä antaa sinulle nimikkeet kuten Diablo, Starcraft ja World of Warcraft erillisasennuksena, joka toimii GE-Protonin alla — Steamiä, Lutrisia tai Heroicia ei tarvita.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-pelit)

Asenna [Lutris](https://lutris.net/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Lutris_. Lutris on tapa pelata Windows-pelejä kaupoista kuten EA ja Ubisoft Connect, joilla ei ole omaa asentajaa yllä.

Asennus on hieman kömpelöä ja näyttää välillä siltä kuin mitään ei tapahtuisi — ole vain kärsivällinen, se toimii taustalla.

## Heroic Launcher

Asenna [Heroic Launcher](https://heroicgameslauncher.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Heroic Launcher_. Heroic on avoimen lähdekoodin käynnistin GOGin ja Amazon Prime Gamingin peleille, ja sillä voi pelata myös Epic Games -kirjastoasi.

Kuten Lutris, se voi tuntua hitaalta ja kömpelöltä pelejä asennettaessa. Anna sille aikaa.
