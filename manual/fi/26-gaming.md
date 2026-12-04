# Pelaaminen

Omarchy ei ole vain _tUoTtAVuUtTa_ varten, se on myös hauskanpitoa varten, ja mikä olisikaan hauskempaa kuin pelaaminen? Omarchyn mukana tulee kokonainen valikoima pelivaihtoehtoja — Steam ja RetroArch natiivi- ja retropelaamiseen, Epic Games Launcher, Battle.net, Lutris ja Heroic muille kuin Steam-kaupoille, Moonlight PC-suoratoistoon, Xbox Cloud Gaming + NVIDIA GeForce NOW pilvipelaamiseen sekä ikivihreä Minecraft.

Valven uskomattoman työn ansiosta [Proton-yhteensopivuuskerroksen](https://en.wikipedia.org/wiki/Proton_(software)) parissa Linuxilla on nyt pelattavissa kymmeniätuhansia moderneja pelejä. Ai niin, ja tiesitkö, että [Steam Deck](https://store.steampowered.com/steamdeck/) käyttää oikeasti Archia!

Kaikki peliasentajat löytyvät Omarchy-valikon kohdasta _Install > Gaming_ (`Super + Space`). Jos haluat joskus perua asennuksen, käytä kohtaa _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic tarjotaan vain x86-koneille.

Kun peli on kohdistettuna, hiiren kursori väistyy tieltä: se piiloutuu parin sekunnin paikallaan olon jälkeen ja palaa, kun liikutat hiirtä. Kätevä, kun pelaat ohjaimella.

## Steam

Asenna [Steam](https://store.steampowered.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Install > Gaming > Steam_.

Asennuksen jälkeen voit käynnistää Steamin näppäimillä `Super + Space`.

Huomaa, että Steamin käynnistyminen voi kestää 10-20 sekuntia, eikä se anna mitään visuaalista palautetta latautumisestaan.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Asenna [Epic Games Launcher](https://launcher.epicgames.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Install > Gaming > Epic Games_. Tämä on Epicin oma natiivi Linux-käynnistin, vielä esikatseluvaiheessa, ja se määrittää Protonin itse ensimmäisellä kerralla, kun Windows-peli sitä tarvitsee. Huijauksenestoa käyttävät pelit, kuten Fortnite, eivät vielä toimi Linuxilla.

## RetroArch

Asenna [RetroArch](https://www.retroarch.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Install > Gaming > RetroArch_. Sen mukana tulee täysi valikoima libretro-ytimiä, joten kaikki klassikkojärjestelmät ovat katettuna.

RetroArch on täysin esiasetettu kauniilla CRT Royale -varjostimella täydellistä retroilmettä varten. Sen valikko on pikseligrafiikalla tehty auringonlasku neonruudukon yllä, piirretty nykyisen teemasi väreillä, ja jokaisen pelin vieressä on kansikuva, kun olet skannannut ROM-tiedostosi. Vaihda teemaa, niin valikko seuraa mukana seuraavalla RetroArchin käynnistyskerralla.

Näin pääset alkuun:

1. Pudota BIOS-tiedostosi kansioon `~/Games/bios` ja ROM-tiedostosi kansioon `~/Games/roms`.
2. Käynnistä RetroArch näppäimillä `Super + Space` ja kirjoittamalla `retro`.
3. Skannaa `~/Games/roms`-hakemisto, ja olet valmis pelaamaan.

Voit myös antaa suosikkipelillesi oman merkinnän sovelluskäynnistimeen kohdalla _Install > Gaming > RetroArch Game Launcher_, jolla voit valita ytimen ja ROMin ja hypätä suoraan peliin näppäimillä `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Asenna Xbox Cloud Gaming -verkkosovellus valitsemalla Omarchy-valikosta (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_. Se on "vain" palvelun verkkosovellus, mutta se käynnistyy nopeasti ja toimii loistavasti 1080p-tarkkuudella.

Jos sinulla on jo Xbox Game Pass, tämä on mainio tapa pelata Fortnitea ja muita nimikkeitä, joita et voi ajaa natiivisti Linuxilla.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Asenna pilvipelipalvelu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) valitsemalla Omarchy-valikosta (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_. Toinen loistava tapa pelata nimikkeitä, jotka eivät ole saatavilla natiivisti Linuxilla.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Asenna Minecraft valitsemalla Omarchy-valikosta (`Super + Space`) _Install > Gaming > Minecraft_.

Steamin tavoin huomaa, että kirjautumisen tai käynnistymisen jälkeen voi kestää hetken ennen kuin seuraava näyttö tulee näkyviin, etkä saa mitään palautetta odottaessasi.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-ohjaimet

Asenna Bluetooth Xbox -ohjainten tuki valitsemalla Omarchy-valikosta (`Super + Space`) _Install > Gaming > Xbox Controllers_. Parimuodosta ohjaimet Bluetoothin kautta (`Super + Ctrl + B`), niin ne toimivat kaikissa peleissäsi. Et tarvitse tätä, jos vain kytket ohjaimesi kiinteästi USB-C-kaapelilla.

## Moonlight (pelien suoratoisto PC:ltä)

Asenna [Moonlight-asiakasohjelma](https://github.com/moonlight-stream/moonlight-qt) valitsemalla Omarchy-valikosta (`Super + Space`) _Install > Gaming > Moonlight_, niin voit suoratoistaa pelejä Windows PC:ltä, jossa on käynnissä [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jos sekä Omarchy-koneesi että etäpeli-PC:si ovat kiinteällä yhteydellä, kokemusta ei erota paikallisesta pelaamisesta. Nosta tarkkuus natiiviin, aseta virkistystaajuudeksi 120Hz ja bitrate maksimiin — tämä on paras tapa pelata kilpailullisia ammuskelupelejä, kuten Fortnitea, Linuxilla.

Voit myös tehdä Omarchy-koneesta isännän ajamalla komennon `omarchy install service sunshine`, joka asentaa Sunshinen ja avaa Moonlight-suoratoiston portit LANille ja Tailscalelle.

## Battle.net

Asenna [Battle.net](https://eu.shop.battle.net/en-us) valitsemalla Omarchy-valikosta (`Super + Space`) _Install > Gaming > Battle.net_. Saat näin nimikkeet, kuten Diablon, Starcraftin ja World of Warcraftin, erillisenä GE-Protonilla toimivana asennuksena — Steamia, Lutrisia tai Herocia ei tarvita.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-pelit)

Asenna [Lutris](https://lutris.net/) valitsemalla Omarchy-valikosta (`Super + Space`) _Install > Gaming > Lutris_. Lutris on tapa pelata Windows-pelejä kaupoista, kuten EA ja Ubisoft Connect, joille ei ole omaa asentajaa yllä.

Asennus on hieman kömpelöä ja näyttää välillä siltä kuin mitään ei tapahtuisi — ole vain kärsivällinen, se työskentelee taustalla.

## Heroic Launcher

Asenna [Heroic Launcher](https://heroicgameslauncher.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Install > Gaming > Heroic Launcher_. Heroic on avoimen lähdekoodin käynnistin GOGin ja Amazon Prime Gamingin peleille, ja se voi ajaa myös Epic Games -kirjastoasi.

Lutrisin tavoin se voi tuntua hitaalta ja kömpelöltä pelejä asennettaessa. Anna sille aikaa.
