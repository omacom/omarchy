# Pelaaminen

Omarchy ei ole vain _tUoTtAvUuTtA_ varten, se on myös hauskanpitoa varten, ja mikä on hauskempaa kuin pelaaminen? Omarchy toimitetaan kokonaisen pelivalikoiman kanssa — Steam ja RetroArch natiivi- ja retropelaamiseen, Epic Games Launcher, Battle.net, Lutris ja Heroic muihin kuin Steam-kauppoihin, Moonlight PC-suoratoistoon, Xbox Cloud Gaming + NVIDIA GeForce NOW pilvipelaamiseen sekä ikivihreä Minecraft.

Valven uskomattoman työn ansiosta [Proton-yhteensopivuuskerroksen](https://en.wikipedia.org/wiki/Proton_(software)) parissa Linuxilla on nyt kymmeniätuhansia pelattavia moderneja pelejä. Ai niin, ja tiesitkö, että [Steam Deck](https://store.steampowered.com/steamdeck/) käyttää itse asiassa Archia!

Kaikki pelien asentajat löytyvät Omarchy-valikosta kohdasta _Install > Gaming_ (`Super + Space`). Jos haluat joskus perua jonkin asennuksen, käytä kohtaa _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic tarjotaan vain x86-koneille.

## Steam

Asenna [Steam](https://store.steampowered.com/) valitsemalla Omarchy-valikosta _Install > Gaming > Steam_ (`Super + Space`).

Asennuksen jälkeen voit käynnistää Steamin näppäimillä `Super + Space`.

Huomaa, että Steamin käynnistyminen voi kestää 10-20 sekuntia, eikä se anna mitään visuaalista palautetta latautumisestaan.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Asenna [Epic Games Launcher](https://launcher.epicgames.com/) valitsemalla Omarchy-valikosta _Install > Gaming > Epic Games_ (`Super + Space`). Tämä on Epicin oma natiivi Linux-käynnistin, vielä esikatseluvaiheessa, ja se ottaa Protonin käyttöön itse ensimmäisellä kerralla, kun Windows-peli sitä tarvitsee. Pelit, jotka nojaavat huijauksenestoon, kuten Fortnite, eivät vielä toimi Linuxilla.

## RetroArch

Asenna [RetroArch](https://www.retroarch.com/) valitsemalla Omarchy-valikosta _Install > Gaming > RetroArch_ (`Super + Space`). Sen mukana tulee täysi valikoima libretro-ytimiä, joten kaikki klassiset järjestelmät ovat katettu.

RetroArch on täysin esikonfiguroitu kauniilla CRT Royale -varjostimella sitä täydellistä retroilmettä varten.

Aloita näin:

1. Pudota BIOS-tiedostosi kansioon `~/Games/bios` ja ROM-tiedostosi kansioon `~/Games/roms`.
2. Käynnistä RetroArch näppäimillä `Super + Space` ja kirjoittamalla `retro`.
3. Skannaa `~/Games/roms`-kansio, niin olet valmis pelaamaan.

Voit myös antaa suosikkipelillesi oman merkintänsä sovelluskäynnistimeen kohdalla _Install > Gaming > RetroArch Game Launcher_, jonka avulla voit valita ytimen ja ROMin ja hypätä suoraan peliin näppäimillä `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Asenna Xbox Cloud Gaming -verkkosovellus valitsemalla Omarchy-valikosta _Install > Gaming > Xbox Cloud Gaming_ (`Super + Space`). Se on "vain" palvelun verkkosovellus, mutta se käynnistyy nopeasti ja toimii loistavasti 1080p-tarkkuudella.

Jos sinulla on jo Xbox Game Pass, tämä on toimiva tapa pelata Fortnitea ja muita nimikkeitä, joita et voi pelata natiivisti Linuxilla.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Asenna pilvipelipalvelu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) valitsemalla Omarchy-valikosta _Install > Gaming > NVIDIA GeForce NOW_ (`Super + Space`). Toinen loistava tapa pelata nimikkeitä, jotka eivät ole saatavilla natiivisti Linuxilla.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Asenna Minecraft valitsemalla Omarchy-valikosta _Install > Gaming > Minecraft_ (`Super + Space`).

Kuten Steamin kohdalla, huomaa, että kirjautumisen tai käynnistymisen jälkeen seuraavan näytön ilmestyminen voi kestää hetken, etkä saa mitään palautetta odottaessasi.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-ohjaimet

Asenna tuki Bluetooth Xbox -ohjaimille valitsemalla Omarchy-valikosta _Install > Gaming > Xbox Controllers_ (`Super + Space`). Yhdistä ohjaimet Bluetoothin kautta (`Super + Ctrl + B`), niin ne toimivat kaikissa peleissäsi. Et tarvitse tätä, jos vain kytket ohjaimesi kiinteästi USB-C-kaapelilla.

## Moonlight (Pelien suoratoisto PC:ltä)

Asenna [Moonlight-asiakasohjelma](https://github.com/moonlight-stream/moonlight-qt) valitsemalla Omarchy-valikosta _Install > Gaming > Moonlight_ (`Super + Space`), niin voit suoratoistaa pelejä Windows-PC:ltä, jossa on käytössä [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jos sekä Omarchy-koneesi että etäpeli-PC:si ovat kiinteästi langallisesti kytkettyjä, kokemus on erottamaton paikallisesti pelaamisesta. Nosta tarkkuus natiiviksi, aseta virkistystaajuudeksi 120Hz ja bittinopeus maksimiin — tämä on paras tapa pelata kilpailullisia räiskintäpelejä, kuten Fortnitea, Linuxilla.

Voit myös muuttaa Omarchy-koneen isännäksi suorittamalla `omarchy install service sunshine`, joka asentaa Sunshinen ja avaa Moonlight-suoratoistoportit LAN-verkollesi ja Tailscalelle.

## Battle.net

Asenna [Battle.net](https://eu.shop.battle.net/en-us) valitsemalla Omarchy-valikosta _Install > Gaming > Battle.net_ (`Super + Space`). Näin saat nimikkeet, kuten Diablo, Starcraft ja World of Warcraft, erillisenä asennuksena, joka toimii GE-Protonin alla — et tarvitse Steamia, Lutrisia tai Heroicia.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-pelit)

Asenna [Lutris](https://lutris.net/) valitsemalla Omarchy-valikosta _Install > Gaming > Lutris_ (`Super + Space`). Lutris on tapa pelata Windows-pelejä kaupoista, kuten EA ja Ubisoft Connect, joilla ei ole omaa asentajaa yllä.

Asennus on hieman kömpelöä ja välillä näyttää siltä, ettei mitään tapahdu — ole vain kärsivällinen, se työskentelee taustalla.

## Heroic Launcher

Asenna [Heroic Launcher](https://heroicgameslauncher.com/) valitsemalla Omarchy-valikosta _Install > Gaming > Heroic Launcher_ (`Super + Space`). Heroic on avoimen lähdekoodin käynnistin GOGin ja Amazon Prime Gamingin peleille, ja sillä voi pelata myös Epic Games -kirjastoasi.

Kuten Lutris, se voi tuntua hitaalta ja kömpelöltä pelejä asennettaessa. Anna sille aikaa.
