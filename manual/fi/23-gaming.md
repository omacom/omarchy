# Pelaaminen

Omarchy ei ole pelkkää _pRoDUcTiVItY_ä varten, se on myös hauskanpitoa varten, ja mikä onkaan hauskempaa kuin pelaaminen? Valven uskomattoman työn ansiosta [Proton-yhteensopivuuskerroksen](https://en.wikipedia.org/wiki/Proton_(software)) parissa, jonka avulla Windows-pelit toimivat Linuxissa, täällä on nyt pelattavissa kymmeniätuhansia moderneja pelejä. Ai niin, ja tiesitkö, että [Steam Deck](https://store.steampowered.com/steamdeck/) pyörittää itse asiassa Archia!

Jokainen peliasentaja löytyy Omarchy-valikosta kohdasta _Install > Gaming_ (`Super + Space`), ja _Remove > Gaming_ peruu ne kaikki. Asennuksen jälkeen käynnistät jokaisen kirjoittamalla sen nimen sinne, kuten minkä tahansa muun sovelluksen.

| Asentaja | Mihin se on tarkoitettu | Koneet |
| --- | --- | --- |
| [Steam](#steam) | Steam-kirjastosi, Windows-pelit pyörivät Protonin kautta | Kaikki |
| [Epic Games](#epic-games) | Epic Games Launcher, Fortnite mukaan lukien | vain x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | vain x86 |
| [Lutris](#lutris-windows-games) | Windows-pelit kaupoista kuten EA ja Ubisoft Connect | vain x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming ja Epic-kirjastosi | vain x86 |
| [RetroArch](#retroarch) | Klassikkojärjestelmien emulointi | Kaikki |
| [Minecraft](#minecraft) | Minecraft | vain x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Pilvistriimaus Microsoftilta | Kaikki |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Pilvistriimaus NVIDIAlta | vain x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Striimaus omalta peli-PC:ltäsi | Kaikki |
| [Xbox Controllers](#xbox-controllers) | Korjaus langattomille ohjaimille, jotka eivät paritu | Kaikki |

Kun peli on kohdistettuna, hiiren kursori pysyy poissa tieltä: se piiloutuu parin sekunnin paikallaan olon jälkeen ja palaa, kun liikutat hiirtä. Kätevä, kun pelaat ohjaimella.

## Steam

Asenna [Steam](https://store.steampowered.com/) kohdasta _Install > Gaming > Steam_.

Huomaa, että Steamin käynnistyminen voi kestää 10-20 sekuntia, eikä se anna mitään visuaalista palautetta latautumisesta.

![Steamin kauppa käynnissä Omarchyssa](images/gaming-steam.webp)

## Epic Games

Asenna [Epic Games Launcher](https://launcher.epicgames.com/) kohdasta _Install > Gaming > Epic Games_.

### Fortnite

Fortnite toimii Omarchyssa Epicin Linux-betassa Intel- ja AMD-PC:illä, joissa Secure Boot on otettu käyttöön:

1. Ota käyttöön [Secure Boot](49-security.md#secure-boot).
2. Asenna Epic Games Launcher, kirjaudu sisään ja asenna Fortnite.
3. Käynnistä Fortnite ja seuraa Easy Anti-Cheat -kehotteita.

Turnaukset eivät ole vielä saatavilla Linux-betassa. Katso [Epicin Linux-betan usein kysytyt kysymykset](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Asenna [Battle.net](https://eu.shop.battle.net/en-us) kohdasta _Install > Gaming > Battle.net_. Saat sillä pelejä kuten Diablo, Starcraft ja World of Warcraft erillisenä asennuksena, joka toimii GE-Protonin (Protonin yhteisöversio) alla, joten Steamia, Lutrisia tai Heroicia ei tarvita.

![StarCraft käynnissä Battle.netin kautta](images/gaming-starcraft.webp)

## Lutris (Windows-pelit)

Asenna [Lutris](https://lutris.net/) kohdasta _Install > Gaming > Lutris_. Lutris on tapa pelata Windows-pelejä kaupoista kuten EA ja Ubisoft Connect, joilla ei ole omaa asentajaa täällä.

Asennus on hieman kömpelö ja näyttää ajoittain siltä, ettei mitään tapahdu. Ole vain kärsivällinen, se toimii taustalla.

## Heroic Launcher

Asenna [Heroic Launcher](https://heroicgameslauncher.com/) kohdasta _Install > Gaming > Heroic Launcher_. Heroic on avoimen lähdekoodin käynnistin GOGin ja Amazon Prime Gamingin peleille, ja se osaa pyörittää myös Epic Games -kirjastoasi.

Lutrisin tapaan se voi tuntua hitaalta ja kömpelöltä pelejä asennettaessa. Anna sille aikaa.

## RetroArch

Asenna [RetroArch](https://www.retroarch.com/) kohdasta _Install > Gaming > RetroArch_. Sen mukana tulee täysi valikoima libretro-ytimiä (itse emulaattorit), joten kaikki klassikkojärjestelmät ovat katettuna.

RetroArch on täysin esiasetettu kauniilla CRT Royale -shaderilla sitä täydellistä retroilmettä varten. Sen valikko on pikseligrafiikalla piirretty auringonlasku neonruudukon yllä, joka on piirretty nykyisen teemasi väreillä, ja jokaisen pelin vieressä on kansikuva, kun olet skannannut ROMisi. Vaihda teemaa, niin valikko seuraa perässä, kun käynnistät RetroArchin seuraavan kerran.

Pääset alkuun näin:

1. Pudota BIOS-tiedostosi kansioon `~/Games/bios` ja ROMisi kansioon `~/Games/roms`.
2. Käynnistä RetroArch painamalla `Super + Space` ja kirjoittamalla `retro`.
3. Skannaa `~/Games/roms`-kansio, ja olet valmis pelaamaan.

Voit myös antaa suosikkipelillesi oman merkinnän Omarchy-valikkoon kohdasta _Install > Gaming > RetroArch Game Launcher_, jossa voit valita ytimen ja ROMin ja hypätä suoraan peliin kohdasta `Super + Space`.

![Arcade-peli käynnissä RetroArchissa CRT-suodattimen kanssa](images/gaming-retroarch.webp)

## Minecraft

Asenna Minecraft kohdasta _Install > Gaming > Minecraft_.

Steamin tapaan seuraavan näytön ilmestyminen kirjautumisen tai käynnistymisen jälkeen voi kestää hetken, etkä saa mitään palautetta odottaessasi.

![Minecraft-käynnistin](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Asenna Xbox Cloud Gaming -verkkosovellus kohdasta _Install > Gaming > Xbox Cloud Gaming_. Se on "vain" palvelun verkkosovellus, mutta se käynnistyy nopeasti ja toimii hienosti 1080p-tarkkuudella.

Siellä missä palvelu on saatavilla, Fortnite striimaa ilmaiseksi Microsoft-tilillä, ja pilvipelaamista sisältävät Game Pass -tilaukset avaavat loput katalogista.

![Xbox Cloud Gaming -kirjasto](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Asenna pilvipelaamispalvelu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) kohdasta _Install > Gaming > NVIDIA GeForce NOW_. Toinen hieno tapa pelata pelejä, joita ei ole saatavilla natiivisti Linuxille.

![NVIDIA GeForce NOW -pelikirjasto](images/gaming-geforce-now.webp)

## Moonlight (Pelien striimaus PC:ltä)

Asenna [Moonlight-asiakas](https://github.com/moonlight-stream/moonlight-qt) kohdasta _Install > Gaming > Moonlight_, niin voit striimata pelejä Windows-PC:ltä, jossa pyörii [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jos molemmat koneet on kytketty langallisesti, striimi tuntuu paikalliselta. Aseta natiivitarkkuus, 120Hz ja enimmäisbittinopeus, niin voit pelata vain Windowsille saatavilla olevia pelejä kuten Valorant tai Call of Duty Omarchy-työpöydältäsi.

Voit myös muuttaa Omarchy-koneen isännäksi ajamalla `omarchy install service sunshine`, joka asentaa Sunshinen ja avaa Moonlight-striimausportit LANillesi ja Tailscalle.

## Kahdella GPU:lla varustetut kannettavat

Joissakin pelikannettavissa, kuten ASUS ROG Zephyrus G14, on sekä virtaa säästävä integroitu GPU että peleille tarkoitettu erillinen GPU. Niissä Omarchy-valikossa on kytkin kohdassa _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ käyttää vain integroitua GPU:ta ja pitää erillisen GPU:n pois päältä. Se on valinta akunkestoa varten.
- _Switch to dGPU_ palaa hybriditilaan, jossa erillinen GPU on saatavilla peleille.

Vain se, jossa et tällä hetkellä ole, näytetään. Sen valitseminen pyytää vahvistuksen ja käynnistää sitten uudelleen, koska muutos tulee voimaan vasta tuoreessa käynnistyksessä. Ensimmäisellä kerralla se asentaa myös `supergfxctl`-työkalun, joka hoitaa vaihtamisen.

Terminaalista `omarchy device gpu hybrid` tekee saman. Yhden GPU:n koneella merkintää ei ole valikossa lainkaan.

## Xbox-ohjaimet

Xbox-ohjaimet vain toimivat. Kytke yksi USB-kaapelilla tai parita se Bluetoothin kautta (`Super + Ctrl + B`).

Jos langaton ohjain jatkaa vilkkumista parituksen jälkeen, aja _Install > Gaming > Xbox Controllers_, jos se on siellä, unohda sitten ohjain ja parita se uudelleen. Muutkin Bluetooth-laitteet saattavat tarvita parituksen uudelleen.

Jos olet asentanut toisen ytimen tai pidättänyt Omarchyn ytimen päivityksistä, _Install > Gaming > Xbox Controllers_ lisää Bluetooth-tuen, joka toimii vain, kun [Secure Boot](49-security.md#secure-boot) on pois päältä. Vaihtaaksesi allekirjoitettuun ajuriin palaa pelkkään Omarchyn ytimeen, anna sen päivittyä ja aja sitten `omarchy install gaming xbox-controllers`.
