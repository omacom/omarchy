# Pelaaminen

Omarchy ei ole pelkkää _tUoTtAvUuTtA_ varten, se on myös hauskanpitoa varten, ja mikä onkaan hauskempaa kuin pelaaminen? Omarchyssa on mukana kokonainen valikoima pelivaihtoehtoja — Steam ja RetroArch natiivi- ja retropelaamiseen, Epic Games Launcher, Battle.net, Lutris ja Heroic muille kuin Steam-kaupoille, Moonlight PC-suoratoistoon, Xbox Cloud Gaming + NVIDIA GeForce NOW pilvipelaamiseen sekä ikivihreä Minecraft.

Valven uskomattoman työn ansiosta [proton-yhteensopivuuskerroksen](https://en.wikipedia.org/wiki/Proton_(software)) parissa Linuxilla pelattavia moderneja pelejä on nyt kymmeniätuhansia. Ai niin, ja tiesitkö, että [Steam Deck](https://store.steampowered.com/steamdeck/) käyttää itse asiassa Archia!

Kaikki peliasentimet löytyvät Omarchy-valikosta (`Super + Space`) kohdasta _Asenna > Pelaaminen_. Jos haluat joskus kumota asennuksen, käytä kohtaa _Poista > Pelaaminen_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic tarjotaan vain x86-koneille.

Kun peli on kohdistettuna, hiiren osoitin väistyy tieltä: se piiloutuu parin sekunnin paikallaan olon jälkeen ja palaa, kun liikutat hiirtä. Kätevä, kun pelaat ohjaimella.

## Steam

Asenna [Steam](https://store.steampowered.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Steam_.

Asennuksen jälkeen voit käynnistää Steamin näppäimillä `Super + Space`.

Huomaa, että Steamin käynnistyminen voi kestää 10-20 sekuntia, eikä se anna mitään visuaalista palautetta latautumisestaan.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Asenna [Epic Games Launcher](https://launcher.epicgames.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Epic Games_.

### Fortnite

Fortnite toimii Omarchyssa Epicin Linux-betassa Intel- ja AMD-PC:illä, joissa Secure Boot on otettu käyttöön:

1. Ota käyttöön [Secure Boot](48-security.md#secure-boot).
2. Asenna Epic Games Launcher, kirjaudu sisään ja asenna Fortnite.
3. Käynnistä Fortnite ja noudata Easy Anti-Cheat -kehotteita.

Turnaukset eivät ole vielä saatavilla Linux-betassa. Katso [Epicin Linux-betan usein kysytyt kysymykset](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Asenna [RetroArch](https://www.retroarch.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > RetroArch_. Sen mukana tulee täysi valikoima libretro-ytimiä, joten kaikki klassiset järjestelmät ovat katettuina.

RetroArch on täysin esiasetettu kauniilla CRT Royale -varjostimella täydellistä retroilmettä varten. Sen valikko on pikseligrafiikalla tehty auringonlasku neonruudukon yllä, piirretty nykyisen teemasi väreillä, ja jokaisen pelin vieressä on kansikuva, kun olet skannannut ROMisi. Vaihda teemaa, niin valikko seuraa mukana seuraavalla RetroArchin käynnistyskerralla.

Näin pääset alkuun:

1. Pudota BIOS-tiedostosi kansioon `~/Games/bios` ja ROMisi kansioon `~/Games/roms`.
2. Käynnistä RetroArch näppäimillä `Super + Space` ja kirjoittamalla `retro`.
3. Skannaa `~/Games/roms`-hakemisto, ja olet valmis pelaamaan.

Voit myös antaa suosikkipelillesi oman merkinnän sovelluskäynnistimeen kohdalla _Asenna > Pelaaminen > RetroArch Game Launcher_, jolloin voit valita ytimen ja ROMin ja hypätä suoraan peliin näppäimillä `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Asenna Xbox Cloud Gaming -verkkosovellus valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Xbox Cloud Gaming_. Se on "vain" palvelun verkkosovellus, mutta se käynnistyy nopeasti ja toimii loistavasti 1080p-tarkkuudella.

Siellä missä palvelu on saatavilla, Fortnite suoratoistetaan ilmaiseksi Microsoft-tilillä, ja pilvipelaamisen sisältävät Game Pass -tilaukset avaavat loput valikoimasta.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Asenna pilvipalvelu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > NVIDIA GeForce NOW_. Toinen loistava tapa pelata pelejä, joita ei ole saatavilla natiivisti Linuxille.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Asenna Minecraft valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Minecraft_.

Kuten Steamin kohdalla, huomaa, että kirjautumisen tai käynnistymisen jälkeen seuraavan näytön ilmestyminen voi kestää hetken, etkä saa mitään palautetta odottaessasi.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-ohjaimet

Xbox-ohjaimet toimivat suoraan. Kytke sellainen USB-kaapelilla tai yhdistä se Bluetoothin kautta (`Super + Ctrl + B`).

Jos langaton ohjain jatkaa vilkkumista pariliitoksen jälkeen, suorita Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Xbox-ohjaimet_, jos se on siellä, ja unohda sitten ohjain ja muodosta siihen pariliitos uudelleen. Muutkin Bluetooth-laitteet saattavat tarvita uuden pariliitoksen.

Jos olet asentanut toisen ytimen tai pidättänyt Omarchyn ydintä päivittymästä, _Asenna > Pelaaminen > Xbox-ohjaimet_ lisää Bluetooth-tuen käytettäväksi Secure Boot pois päältä. Vaihtaaksesi allekirjoitettuun ajuriin palaa pelkkään Omarchyn ytimeen, anna sen päivittyä ja suorita sitten `omarchy install gaming xbox-controllers`.

## Pelityökalut

Asenna MangoHud, Gamescope ja GameMode yhdellä kertaa valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Pelityökalut_. Käytä niitä pelin käynnistysasetuksista Steamissa tai muussa käynnistimessä: `MANGOHUD=1 %command%` näyttää FPS:n ja ruutujen ajat näyttävän peittokerroksen, `gamemoderun %command%` antaa pelille CPU-prioriteetin ja `gamescope -f -- %command%` ajaa sen omassa mikrokompositorissaan. Kirjaudu asennuksen jälkeen ulos ja takaisin sisään, jotta GameMode voi ottaa prioriteettitehostuksensa käyttöön.

## Moonlight (Pelien suoratoisto PC:ltä)

Asenna [Moonlight-asiakasohjelma](https://github.com/moonlight-stream/moonlight-qt) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Moonlight_, ja voit suoratoistaa pelejä Windows-PC:ltä, jossa on käynnissä [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jos molemmat koneet on kytketty kaapelilla, suoratoisto tuntuu paikalliselta. Aseta natiivitarkkuus, 120Hz ja enimmäisbittinopeus, niin voit pelata vain Windowsille saatavilla olevia pelejä, kuten Valorantia tai Call of Dutya, Omarchy-työpöydältäsi.

Voit myös muuttaa Omarchy-koneen isännäksi suorittamalla `omarchy install service sunshine`, joka asentaa Sunshinen ja avaa Moonlight-suoratoistoportit LAN- ja Tailscale-verkoillesi.

## Battle.net

Asenna [Battle.net](https://eu.shop.battle.net/en-us) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Battle.net_. Tämä antaa sinulle pelit, kuten Diablon, Starcraftin ja World of Warcraftin, erillisasennuksena GE-Protonin alla — Steamiä, Lutrisia tai Heroicia ei tarvita.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-pelit)

Asenna [Lutris](https://lutris.net/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Lutris_. Lutris on tapa pelata Windows-pelejä kaupoista, kuten EA ja Ubisoft Connect, joilla ei ole omaa asenninta yllä.

Asennus on vähän kömpelö ja näyttää välillä siltä, ettei mitään tapahdu — ole vain kärsivällinen, se työskentelee taustalla.

## Heroic Launcher

Asenna [Heroic Launcher](https://heroicgameslauncher.com/) valitsemalla Omarchy-valikosta (`Super + Space`) _Asenna > Pelaaminen > Heroic Launcher_. Heroic on avoimen lähdekoodin käynnistin GOGin ja Amazon Prime Gamingin peleille, ja se voi ajaa myös Epic Games -kirjastoasi.

Kuten Lutris, se voi tuntua hitaalta ja kömpelöltä pelejä asennettaessa. Anna sille aikaa.
