# Pelaaminen

Omarchy ei ole vain _pRoDUcTiVItY_-käyttöön, se on myös hauskanpitoa varten, ja mikä olisi hauskempaa kuin pelaaminen? Omarchyssa on mukana koko kattaus pelivaihtoehtoja — Steam ja RetroArch natiivi- ja retropelaamiseen, Epic Games Launcher, Battle.net, Lutris ja Heroic muille kuin Steam-kaupoille, Moonlight PC-striimaukseen, Xbox Cloud Gaming + NVIDIA GeForce NOW pilvipelaamiseen sekä ikivihreä Minecraft.

Valven uskomattoman työn ansiosta [Proton-yhteensopivuuskerroksen](https://en.wikipedia.org/wiki/Proton_(software)) parissa Linuxilla on nyt pelattavissa kymmeniätuhansia moderneja pelejä. Ai niin, ja tiesitkö, että [Steam Deckissä](https://store.steampowered.com/steamdeck/) pyörii itse asiassa Arch!

Kaikki peliasentajat löytyvät Omarchy-valikon kohdasta _Asenna > Pelaaminen_ (`Super + Space`). Jos haluat joskus perua jonkin asennuksen, käytä kohtaa _Poista > Pelaaminen_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic tarjotaan vain x86-koneille.

## Steam

Asenna [Steam](https://store.steampowered.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Steam_.

Asennuksen jälkeen voit käynnistää Steamin näppäimillä `Super + Space`.

Huomaa, että Steamin käynnistyminen voi kestää 10-20 sekuntia, eikä se anna mitään visuaalista palautetta latautumisesta.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Asenna [Epic Games Launcher](https://launcher.epicgames.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Epic Games_. Tämä on Epicin oma natiivi Linux-käynnistin, vielä esikatseluvaiheessa, ja se asentaa Protonin itse ensimmäisellä kerralla, kun Windows-peli sitä tarvitsee. Pelit, jotka nojaavat huijauksenestoon, kuten Fortnite, eivät vielä toimi Linuxilla.

## RetroArch

Asenna [RetroArch](https://www.retroarch.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > RetroArch_. Se sisältää täyden valikoiman libretro-ytimiä, joten kaikki klassikkojärjestelmät ovat katettu.

RetroArch on täysin esikonfiguroitu kauniilla CRT Royale -shaderilla sitä täydellistä retrolookia varten.

Pääset alkuun näin:

1. Pudota BIOS-tiedostosi kansioon `~/Games/bios` ja ROM-tiedostosi kansioon `~/Games/roms`.
2. Käynnistä RetroArch näppäimillä `Super + Space` ja kirjoittamalla `retro`.
3. Skannaa `~/Games/roms`-hakemisto, ja olet valmis pelaamaan.

Voit myös antaa lempipelillesi oman merkinnän sovelluskäynnistimeen kohdasta _Asenna > Pelaaminen > RetroArch Game Launcher_, jossa voit valita ytimen ja ROMin ja hypätä suoraan peliin näppäimillä `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Asenna Xbox Cloud Gaming -verkkosovellus valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Xbox Cloud Gaming_. Se on "vain" palvelun verkkosovellus, mutta se käynnistyy nopeasti ja toimii loistavasti 1080p-tarkkuudella.

Jos sinulla on jo Xbox Game Pass, tämä on mainio tapa pelata Fortnitea ja muita pelejä, joita et voi pelata natiivisti Linuxilla.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Asenna pilvipelipalvelu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > NVIDIA GeForce NOW_. Toinen loistava tapa pelata pelejä, joita ei ole saatavilla natiivisti Linuxilla.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Asenna Minecraft valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Minecraft_.

Kuten Steamin kohdalla, huomaa, että sisäänkirjautumisen tai käynnistymisen jälkeen voi kestää jonkin aikaa, ennen kuin seuraava näyttö tulee näkyviin, etkä saa mitään palautetta odottaessasi.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-ohjaimet

Asenna tuki Bluetooth Xbox -ohjaimille valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Xbox Controllers_. Yhdistä ohjaimet Bluetoothin kautta (`Super + Ctrl + B`), niin ne toimivat kaikissa peleissäsi. Tätä ei tarvita, jos vain kytket ohjaimen kiinteästi USB-C-kaapelilla.

## Moonlight (pelien striimaus PC:ltä)

Asenna [Moonlight-asiakasohjelma](https://github.com/moonlight-stream/moonlight-qt) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Moonlight_, niin voit striimata pelejä Windows-PC:ltä, jossa pyörii [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jos sekä Omarchy-koneesi että etäpelikoneesi ovat kiinteästi kaapelilla verkossa, kokemus on erottamaton paikallisesta pelaamisesta. Väännä tarkkuus natiiviin, aseta virkistystaajuudeksi 120Hz ja bitrate maksimiin — tämä on paras tapa pelata kilpailullisia räiskintöjä, kuten Fortnitea, Linuxilla.

Voit myös muuttaa Omarchy-koneen isännäksi suorittamalla komennon `omarchy install service sunshine`, joka asentaa Sunshinen ja avaa Moonlight-striimausportit lähiverkkoasi ja Tailscalea varten.

## Battle.net

Asenna [Battle.net](https://eu.shop.battle.net/en-us) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Battle.net_. Tämä antaa käyttöösi pelit, kuten Diablo, Starcraft ja World of Warcraft, erillisasennuksena, joka pyörii GE-Protonilla — Steamiä, Lutrisia tai Heroicia ei tarvita.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-pelit)

Asenna [Lutris](https://lutris.net/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Lutris_. Lutris on tapa pelata Windows-pelejä kaupoista, kuten EA ja Ubisoft Connect, joille ei ole omaa asentajaa yllä.

Asennus on vähän kömpelö, ja näyttää ajoittain siltä, ettei mitään tapahdu — ole vain kärsivällinen, se työskentelee taustalla.

## Heroic Launcher

Asenna [Heroic Launcher](https://heroicgameslauncher.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Heroic Launcher_. Heroic on avoimen lähdekoodin käynnistin GOGin ja Amazon Prime Gamingin peleille, ja se osaa ajaa myös Epic Games -kirjastoasi.

Kuten Lutris, se voi tuntua hitaalta ja kömpelöltä pelejä asennettaessa. Anna sille aikaa.
