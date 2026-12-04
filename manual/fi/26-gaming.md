# Pelaaminen

Omarchy ei ole vain _pRoDUcTiVItY_:ä varten, se on myös hauskanpitoa varten, ja mikä olisi hauskempaa kuin pelaaminen? Omarchy toimitetaan kokonaisen pelivalikoiman kera — Steam ja RetroArch natiivi- ja retropelaamiseen, Epic Games Launcher, Battle.net, Lutris ja Heroic muihin kuin Steam-kauppoihin, Moonlight PC-suoratoistoon, Xbox Cloud Gaming + NVIDIA GeForce NOW pilvipelaamiseen, sekä ikivihreä Minecraft.

Valven uskomattoman työn ansiosta [Proton-yhteensopivuuskerroksen](https://en.wikipedia.org/wiki/Proton_(software)) parissa Linuxilla on nyt pelattavissa kymmeniätuhansia moderneja pelejä. Ai niin, tiesitkö, että [Steam Deck](https://store.steampowered.com/steamdeck/) pyörii itse asiassa Archilla!

Kaikki pelien asennusohjelmat löytyvät Omarchy-valikon kohdasta _Asenna > Pelaaminen_ (`Super + Space`). Jos haluat joskus perua jonkin niistä, käytä kohtaa _Poista > Pelaaminen_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic tarjotaan vain x86-koneille.

Kun peli on aktiivisena, hiiren kursori pysyy poissa tieltä: se piiloutuu parin sekunnin paikallaan olon jälkeen ja palaa, kun liikutat hiirtä. Kätevä, kun pelaat ohjaimella.

## Steam

Asenna [Steam](https://store.steampowered.com/) valitsemalla Omarchy-valikosta _Asenna > Pelaaminen > Steam_ (`Super + Space`).

Asennuksen jälkeen voit käynnistää Steamin näppäimillä `Super + Space`.

Huomaa, että Steamin käynnistyminen voi kestää 10-20 sekuntia, eikä se anna mitään visuaalista palautetta latautumisesta.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Asenna [Epic Games Launcher](https://launcher.epicgames.com/) valitsemalla Omarchy-valikosta _Asenna > Pelaaminen > Epic Games_ (`Super + Space`). Tämä on Epicin oma natiivi Linux-käynnistin, vielä esikatseluvaiheessa, ja se ottaa Protonin käyttöön itsestään ensimmäisellä kerralla, kun Windows-peli sitä tarvitsee. Huijauksenestoa käyttävät pelit, kuten Fortnite, eivät vielä toimi Linuxilla.

## RetroArch

Asenna [RetroArch](https://www.retroarch.com/) valitsemalla Omarchy-valikosta _Asenna > Pelaaminen > RetroArch_ (`Super + Space`). Sen mukana tulee täysi valikoima libretro-ytimiä, joten kaikki klassiset järjestelmät ovat katettuina.

RetroArch on täysin valmiiksi määritetty kauniilla CRT Royale -varjostimella täydellistä retroilmettä varten.

Aloita näin:

1. Pudota BIOS-tiedostosi kansioon `~/Games/bios` ja ROM-tiedostosi kansioon `~/Games/roms`.
2. Käynnistä RetroArch näppäimillä `Super + Space` ja kirjoittamalla `retro`.
3. Skannaa `~/Games/roms`-hakemisto, ja olet valmis pelaamaan.

Voit myös antaa lempipelillesi oman merkinnän sovelluskäynnistimeen kohdalla _Asenna > Pelaaminen > RetroArch Game Launcher_, jonka avulla voit valita ytimen ja ROMin ja hypätä suoraan peliin näppäimillä `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Asenna Xbox Cloud Gaming -verkkosovellus valitsemalla Omarchy-valikosta _Asenna > Pelaaminen > Xbox Cloud Gaming_ (`Super + Space`). Se on "pelkkä" palvelun verkkosovellus, mutta se käynnistyy nopeasti ja toimii loistavasti 1080p-tarkkuudella.

Jos sinulla on jo Xbox Game Pass, tämä on mainio tapa pelata Fortnitea ja muita nimikkeitä, joita et voi ajaa natiivisti Linuxilla.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Asenna pilvipalvelu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) valitsemalla Omarchy-valikosta _Asenna > Pelaaminen > NVIDIA GeForce NOW_ (`Super + Space`). Toinen loistava tapa pelata nimikkeitä, jotka eivät ole saatavilla natiivisti Linuxille.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Asenna Minecraft valitsemalla Omarchy-valikosta _Asenna > Pelaaminen > Minecraft_ (`Super + Space`).

Kuten Steaminkin kohdalla, huomaa, että sisäänkirjautumisen tai käynnistymisen jälkeen voi kestää jonkin aikaa, ennen kuin seuraava näyttö tulee näkyviin, etkä saa mitään palautetta odottaessasi.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-ohjaimet

Asenna tuki Bluetooth Xbox -ohjaimille valitsemalla Omarchy-valikosta _Asenna > Pelaaminen > Xbox Controllers_ (`Super + Space`). Yhdistä ohjaimet Bluetoothin kautta (`Super + Ctrl + B`), niin ne toimivat kaikissa peleissäsi. Et tarvitse tätä, jos vain kytket ohjaimesi kiinteästi USB-C-kaapelilla.

## Moonlight (Pelien suoratoisto PC:ltä)

Asenna [Moonlight-asiakasohjelma](https://github.com/moonlight-stream/moonlight-qt) valitsemalla Omarchy-valikosta _Asenna > Pelaaminen > Moonlight_ (`Super + Space`), niin voit suoratoistaa pelejä Windows-PC:ltä, jossa pyörii [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jos sekä Omarchy-koneesi että etäpelikoneesi ovat kiinteästi verkossa, kokemus ei eroa paikallisesta pelaamisesta. Nosta resoluutio natiiviksi, aseta virkistystaajuudeksi 120Hz ja bittinopeus maksimiin — tämä on paras tapa pelata kilpailullisia räiskintöjä, kuten Fortnitea, Linuxilla.

Voit myös muuttaa Omarchy-koneen isännäksi ajamalla komennon `omarchy install service sunshine`, joka asentaa Sunshinen ja avaa Moonlight-suoratoiston portit LAN-verkollesi ja Tailscalelle.

## Battle.net

Asenna [Battle.net](https://eu.shop.battle.net/en-us) valitsemalla Omarchy-valikosta _Asenna > Pelaaminen > Battle.net_ (`Super + Space`). Saat näin nimikkeet, kuten Diablo, Starcraft ja World of Warcraft, erillisenä asennuksena, joka pyörii GE-Protonin alla — Steamiä, Lutrisia tai Heroicia ei tarvita.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-pelit)

Asenna [Lutris](https://lutris.net/) valitsemalla Omarchy-valikosta _Asenna > Pelaaminen > Lutris_ (`Super + Space`). Lutris on tapa pelata Windows-pelejä sellaisista kaupoista kuin EA ja Ubisoft Connect, joilla ei ole omaa asennusohjelmaa yllä.

Asennus on hieman kömpelö ja välillä näyttää siltä, ettei mitään tapahdu — ole vain kärsivällinen, se toimii taustalla.

## Heroic Launcher

Asenna [Heroic Launcher](https://heroicgameslauncher.com/) valitsemalla Omarchy-valikosta _Asenna > Pelaaminen > Heroic Launcher_ (`Super + Space`). Heroic on avoimen lähdekoodin käynnistin GOGin ja Amazon Prime Gamingin peleille, ja se voi ajaa myös Epic Games -kirjastoasi.

Kuten Lutris, se voi tuntua hitaalta ja kömpelöltä pelejä asennettaessa. Anna sille aikaa.
