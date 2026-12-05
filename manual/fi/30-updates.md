# Päivitykset

Omarchy ja pakettisi pidetään ajan tasalla Omarchy-valikon kohdan _Päivitys > Omarchy_ kautta (`Super + Space`).

Omarchy itse asennetaan tavallisina pacman-paketteina [Omarchy-pakettivarastosta](https://github.com/omacom-io/omarchy-pkgs), joten päivitys asentaa [uusimman Omarchy-julkaisun](https://github.com/omacom/omarchy/releases), suorittaa kaikki odottavat migraatiot, jotta järjestelmäsi pysyy uusimman version tasalla, ja päivittää kaikki järjestelmäpaketit [Omarchy Arch Mirrorista](https://github.com/omacom-io/omarchy-mirror) ja [AUR:sta](https://aur.archlinux.org/) (jos olet asentanut AUR-paketteja).

Kun uusia julkaisuja tulee, kellosi oikealle puolelle ilmestyy ympyränuolikuvake. Napsauta sitä, niin päivitys alkaa.

![update-available](images/update-available.webp)

### Neljä kanavaa

Omarchy päivitetään neljää kanavaa pitkin: stable, RC, edge ja dev. Uudet asennukset alkavat stable-kanavalta (edge Apple Siliconilla, jossa voit valita stablen kohdasta _Päivitys > Kanava_), joka seuraa [virallisia julkaisuja](https://github.com/omacom/omarchy/releases/) sekä [vakaata Omarchy Arch -peiliä](https://github.com/omacom-io/omarchy-mirror), joka kulkee kuukauden uusimman perässä, jotta voimme havaita kaikki uudet yhteensopimattomuudet, jotka vaativat kokoonpanomuutoksia, ennen kuin ne aiheuttavat ongelmia ihmisille.

Mutta jos haluat auttaa havaitsemaan nuo mahdolliset ongelmat, voit käyttää edge-kanavaa. Se pitää Omarchy-pakettisi uusimpien kehitysversioiden tasalla ja antaa sinun päivittää uusimpiin Arch-paketteihin heti, kun ne ovat saatavilla. Tee näin vain, jos olet kokenut Linuxin kanssa ja osaat palauttaa ongelmiin joutuneen järjestelmän.

Ennen jokaista uutta suurta julkaisua teemme viimeisen validoinnin RC-kanavalla. Jos olet kiinnostunut auttamaan viimeistelyssä, tule viettämään aikaa Discordissa kanavalle #omarchy-release-candidates.

Lopuksi on dev-kanava, joka linkittää Omarchyn suoraan lähdekoodin git-kopioon kansiossa `~/omarchy` yhdistettynä edge-paketteihin. Käytä tätä kanavaa vain, jos olet kokenut Linux-käyttäjä, työskentelet suoraan Omarchyn parissa ja olet valmis sietämään rikkoutumista.

Voit vaihtaa kanavien välillä Omarchy-valikon kohdasta _Päivitys > Kanava_ (tai terminaalissa komennolla `omarchy channel set <stable|rc|edge|dev>`, ja `omarchy channel current` näyttää, missä olet).

### Ytimen vaihtaminen

Omarchy käynnistyy omalla `linux-omarchy`-ytimellään, mutta voit pitää sen rinnalla asennettuina muitakin, kuten Archin vakio-`linux`-ytimen tai testaamasi kokeellisen version. Kun ytimiä on useampi kuin yksi, Omarchy-valikon _Päivitys > Ydin_ listaa ne ja merkitsee rastilla sen, joka käynnistyy oletuksena. Valitse toinen, syötä salasanasi kerran, niin se käynnistyy seuraavan uudelleenkäynnistyksen jälkeen. Muut ytimet jäävät käynnistysvalikkoon, joten voit silti valita yhden käsin, jos uusi oletus aiheuttaa ongelmia. Terminaalissa `omarchy kernel` näyttää nykyisen oletuksen, `omarchy kernel list` asennetut ytimet ja `omarchy kernel set <kernel>` vaihtaa ytimen.

### Laiteohjelmistopäivitykset

Pakettisi eivät ole ainoa asia, joka vanhenee. Monet kannettavat ja oheislaitteet toimittavat BIOS-, SSD- ja telakka-laiteohjelmistoja Linux Vendor Firmware Servicen kautta, ja Omarchy-valikon _Päivitys > Laiteohjelmisto_ hakee ja asentaa kaiken, mitä laitteistollesi on odottamassa. Se asentaa `fwupd`:n ensimmäisellä käyttökerralla. Paljon laiteohjelmistoa voidaan kirjoittaa vain uudelleenkäynnistyksen aikana, joten älä ylläty, jos sinua pyydetään käynnistämään uudelleen.

Kun sinun täytyy muuttaa asetusta itse BIOSissa, pidä `Alt` painettuna järjestelmävalikossa (`Super + Escape`), niin _Käynnistä uudelleen_ muuttuu muotoon _Käynnistä uudelleen BIOSiin_, joka käynnistyy suoraan laiteohjelmiston asetuksiin ilman, että sinun täytyy napata oikea näppäin käynnistyksessä. Terminaalista se on `omarchy system firmware`.

### Varoitus suorista pacman/yay-päivityksistä

Jos Arch on jo tuttu, sinua saattaa houkuttaa ajaa vain `pacman -Syu` tai `yay -Syu` itse, mutta jos teet niin, ohitat tilannekuvan, migraatiot ja kokoonpanopäivitykset, jotka Omarchy ajaa yhdessä uusien pakettien kanssa. Siksi Omarchy itse asiassa pysäyttää suoran järjestelmäpäivityksen ja ohjaa sinut sen sijaan käyttämään `omarchy update` -komentoa. (Jos todella tiedät, mitä teet, suoja kertoo, kuinka sen voi ohittaa yhden tapahtuman ajaksi.)

### Huonojen päivitysten palauttaminen

Jos sinulla on koskaan ongelma päivityksen jälkeen, voit palauttaa järjestelmäsi ennen päivitystä otettuun tilannekuvaan. Uusissa asennuksissa valitse Omarchy-valikosta _Järjestelmä > Tilannekuvat_ tai pidä `Space` painettuna koneen käynnistyessä ja valitse päivitystä edeltävä tilannekuva. Vanhemmissa asennuksissa, jotka käynnistyvät Liminellä, paina mitä tahansa näppäintä Limine käynnistyessä ja valitse tilannekuva sieltä. Katso [järjestelmän tilannekuvat](47-system-snapshots.md), kuinka tilannekuvasta tehdään taas järjestelmäsi.

![bootloader](images/bootloader.webp)

Jos kokoonpanotiedostosi ovat jotenkin vioittuneet, voit myös suorittaa Omarchyn uudelleenasennuksen terminaalissa komennolla `omarchy reinstall`. Tämä asentaa uudelleen kaikki Omarchyn oletuspaketit, laittaa sinut stable-kanavalle (edge Apple Siliconilla) ja alentaa kaikki liian uudet paketit sekä nollaa kaikki kokoonpanotiedostot. Huomaa, että kaikki Omarchyn oletuksiin tekemäsi käyttäjäkokoonpanon muutokset ylikirjoitetaan tässä!
