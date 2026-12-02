# Pelaaminen

Omarchy ei ole vain _tUoTtAvUuTtA_ varten, se on myös hauskanpitoa varten, ja mikä on hauskempaa kuin pelaaminen? Omarchy toimitetaan kokonaisen pelivalikoiman kanssa — Steam ja RetroArch natiivi- ja retropelaamiseen, Epic Games Launcher, Battle.net, Lutris ja Heroic muille kuin Steam-kaupoille, Moonlight PC-suoratoistoon, Xbox Cloud Gaming + NVIDIA GeForce NOW pilvipelaamiseen, sekä ikivihreä Minecraft.

Kiitos Valven uskomattoman työn [Proton-yhteensopivuuskerroksen](https://en.wikipedia.org/wiki/Proton_(software)) parissa, Linuxilla on nyt kymmeniä tuhansia pelattavia nykyaikaisia pelejä. Ai niin, ja tiesitkö, että [Steam Deck](https://store.steampowered.com/steamdeck/) käyttää itse asiassa Archia!

Kaikki pelien asennusohjelmat löytyvät Omarchy-valikon kohdasta _Asenna > Pelaaminen_ (`Super + Space`). Jos haluat joskus kumota jonkin niistä, käytä kohtaa _Poista > Pelaaminen_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic ovat tarjolla vain x86-koneille.

## Steam

Asenna [Steam](https://store.steampowered.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Steam_.

Asennuksen jälkeen voit käynnistää Steamin näppäimillä `Super + Space`.

Huomaa, että Steamin käynnistyminen voi kestää 10-20 sekuntia, eikä se anna mitään visuaalista palautetta siitä, että se latautuu.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Asenna [Epic Games Launcher](https://launcher.epicgames.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Epic Games Launcher_. Tämä on Epicin oma natiivi Linux-käynnistin, joka on edelleen esikatseluvaiheessa, ja se määrittää Protonin itse ensimmäisellä kerralla, kun Windows-peli tarvitsee sitä. Pelit, jotka nojaavat huijauksenestoon, kuten Fortnite, eivät vielä toimi Linuxilla.

## RetroArch

Asenna [RetroArch](https://www.retroarch.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > RetroArch_. Sen mukana tulee täysi libretro-ydinten valikoima, joten kaikki klassiset järjestelmät on katettu.

RetroArch on täysin esikonfiguroitu kauniilla CRT Royale -shaderilla, jotta saat täydellisen retroilmeen.

Alkuun pääset näin:

1. Pudota BIOS-tiedostosi hakemistoon `~/Games/bios` ja ROM-tiedostosi hakemistoon `~/Games/roms`.
2. Käynnistä RetroArch näppäimillä `Super + Space` ja kirjoittamalla `retro`.
3. Skannaa hakemisto `~/Games/roms` ja olet valmis pelaamaan.

Voit myös antaa suosikkipelillesi oman merkinnän sovellusten käynnistimeen kohdalla _Asenna > Pelaaminen > RetroArch Game Launcher_, jonka avulla voit valita ytimen ja ROM-tiedoston ja hypätä suoraan peliin näppäimillä `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Asenna Xbox Cloud Gaming -verkkosovellus valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Xbox Cloud Gaming_. Se on "vain" verkkosovellus palvelulle, mutta se käynnistyy nopeasti ja toimii erinomaisesti 1080p-tarkkuudella.

Jos sinulla on jo Xbox Game Pass, tämä on kelpo tapa pelata Fortnitea ja muita nimikkeitä, joita et voi pelata natiivisti Linuxilla.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Asenna pilvipelipalvelu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > NVIDIA GeForce NOW_. Toinen erinomainen tapa pelata nimikkeitä, jotka eivät ole saatavilla natiivisti Linuxilla.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Asenna Minecraft valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Minecraft_.

Kuten Steamin kohdalla, huomaa, että kirjautumisen tai käynnistyksen jälkeen seuraavan näytön ilmestyminen voi kestää hetken, etkä saa mitään palautetta odottaessasi.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-ohjaimet

Asenna Bluetooth Xbox -ohjainten tuki valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Xbox Controllers_. Yhdistä ohjaimet Bluetoothin kautta (`Super + Ctrl + B`) ja ne toimivat kaikissa peleissäsi. Et tarvitse tätä, jos vain kytket ohjaimesi kiinteästi USB-C-kaapelilla.

## Moonlight (pelien suoratoisto PC:ltä)

Asenna [Moonlight-asiakasohjelma](https://github.com/moonlight-stream/moonlight-qt) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Moonlight_, ja voit suoratoistaa pelejä Windows-PC:ltä, jossa on käynnissä [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jos sekä Omarchy-koneesi että etäpeli-PC:si ovat kiinteästi kaapelilla kytkettyjä, kokemus on erottamaton paikallisesti pelaamisesta. Nosta resoluutio natiiviksi, aseta virkistystaajuus 120Hz:iin ja bittinopeus maksimiin — tämä on paras tapa pelata kilpailullisia räiskintäpelejä, kuten Fortnitea, Linuxilla.

Voit myös muuttaa Omarchy-koneen isännäksi suorittamalla komennon `omarchy install service sunshine`, joka asentaa Sunshinen ja avaa Moonlight-suoratoistoportit LAN- ja Tailscale-verkkojasi varten.

## Battle.net

Asenna [Battle.net](https://eu.shop.battle.net/en-us) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Battle.net_. Tämä tuo sinulle nimikkeet, kuten Diablo, Starcraft ja World of Warcraft, erillisenä GE-Protonin alla toimivana asennuksena — et tarvitse Steamia, Lutrisia tai Heroicia.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-pelit)

Asenna [Lutris](https://lutris.net/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Lutris_. Lutris on tapa pelata Windows-pelejä kaupoista, kuten EA ja Ubisoft Connect, joilla ei ole omaa asennusohjelmaa yllä.

Asennus on hieman kömpelö ja näyttää ajoittain siltä, ettei mitään tapahdu — ole vain kärsivällinen, se toimii taustalla.

## Heroic Launcher

Asenna [Heroic Launcher](https://heroicgameslauncher.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Heroic Launcher_. Heroic on avoimen lähdekoodin käynnistin GOGin ja Amazon Prime Gamingin peleille, ja se voi pyörittää myös Epic Games -kirjastoasi.

Kuten Lutris, se voi tuntua hitaalta ja kömpelöltä pelejä asennettaessa. Anna sille aikaa.
