# Päivitykset

Yksi valikkokohta pitää kaiken ajan tasalla: _Päivitys > Omarchy_ Omarchy-valikossa (`Super + Space`) tai `omarchy update` päätteessä. Se päivittää Omarchyn itsensä ja järjestelmän jokaisen paketin, ja ottaa ensin [tilannekuvan](48-system-snapshots.md), joten huono päivitys ei ole koskaan kuin yhden uudelleenkäynnistyksen päässä peruuttamisesta.

Kun uusi julkaisu on saatavilla, kellon oikealle puolelle ilmestyy ympyränuolikuvake. Napsauta sitä, niin päivitysprosessi käynnistyy.

![Päivityskuvake kellon vieressä yläpalkissa](images/update-available.webp)

### Mitä päivitys tekee

Omarchy itsessään asennetaan tavallisina pacman-paketteina (pacman on Archin paketinhallinta) [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs) -sivustolta. Päivitys:

1. Ottaa tilannekuvan järjestelmästä sellaisena kuin se on.
2. Asentaa [uusimman Omarchy-julkaisun](https://github.com/omacom/omarchy/releases) ja päivittää kaikki järjestelmäpaketit [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) -peilistä.
3. Suorittaa kaikki odottavat migraatiot, pienet skriptit, jotka tuovat nykyisen kokoonpanosi uuden julkaisun tasalle.
4. Päivittää [AUR](https://aur.archlinux.org/)-paketit, jos olet asentanut sellaisia.

### Älä päivitä suoraan pacmanilla tai yaylla

Jos Arch on jo tuttu, voi olla houkuttelevaa ajaa vain itse `pacman -Syu` tai `yay -Syu`. Mutta silloin jäisit ilman tilannekuvaa, migraatioita ja määrityspäivityksiä, jotka Omarchy ajaa yhdessä uusien pakettien kanssa. Siksi Omarchy pysäyttää suoran järjestelmäpäivityksen ja ohjaa sinut sen sijaan käyttämään `omarchy update` -komentoa. (Jos todella tiedät, mitä olet tekemässä, suoja kertoo, miten sen voi ohittaa yhden tapahtuman ajaksi.)

### Huonojen päivitysten peruminen

Jos päivityksen jälkeen ilmenee ongelma, palauta järjestelmä tilannekuvaan, joka otettiin juuri ennen sitä. Valitse Omarchy-valikosta _Järjestelmä > Tilannekuvat_ tai pidä `Space` painettuna koneen käynnistyessä ja valitse päivitystä edeltävä tilannekuva. Vanhemmissa asennuksissa, jotka käynnistyvät Limine-käynnistyslataajalla, paina mitä tahansa näppäintä Limine-käynnistyksen alkaessa ja valitse tilannekuva sieltä. Katso koko ohje kohdasta [järjestelmän tilannekuvat](48-system-snapshots.md), mukaan lukien mitä tehdä, kun kone ei käynnisty lainkaan.

Jos päivityksen sijaan määritystiedostosi ovat rikki, katso [oletusasetuksiin palauttaminen](44-dotfiles.md#resetting-to-the-defaults).

### Laiteohjelmiston päivitykset

Paketit eivät ole ainoa asia, joka vanhenee. Monet kannettavat tietokoneet ja oheislaitteet toimittavat BIOS-, SSD- ja telakkalaiteohjelmistoja Linux Vendor Firmware Servicen kautta, ja Omarchy-valikon _Päivitys > Laiteohjelmisto_ hakee ja asentaa kaiken, mitä laitteistollesi on tarjolla. Se asentaa `fwupd`:n ensimmäisellä käyttökerralla. Suuri osa laiteohjelmistoista voidaan kirjoittaa vain uudelleenkäynnistyksen aikana, joten älä ylläty, jos sinua pyydetään käynnistämään kone uudelleen.

Kun sinun tarvitsee muuttaa asetusta itse BIOSissa, pidä `Alt` painettuna järjestelmävalikossa (`Super + Escape`), niin _Käynnistä uudelleen_ muuttuu muotoon _Käynnistä uudelleen BIOSiin_, joka käynnistää koneen suoraan laiteohjelmiston asetuksiin ilman, että sinun täytyy napata oikea näppäin käynnistyksen aikana. Päätteessä komento on `omarchy system firmware`.

### Neljä kanavaa

Kanava päättää, kuinka tuoreita päivityksesi ovat. Useimpien kannattaa pysyä stable-kanavalla.

| Kanava | Mitä saat | Kenelle se sopii |
| --- | --- | --- |
| stable | [Viralliset julkaisut](https://github.com/omacom/omarchy/releases/) sekä [vakaa Omarchy Arch -peili](https://github.com/omacom-io/omarchy-mirror), joka kulkee kuukauden uusimpien Arch-pakettien jäljessä, jotta uudet yhteensopimattomuudet ehditään huomata ennen kuin ne aiheuttavat sinulle ongelmia | Kaikille. Uudet asennukset alkavat täältä (Apple Siliconilla käytössä on edge, jossa voit valita stable-kanavan kohdasta _Päivitys > Kanava_). |
| RC | Seuraavan suuren julkaisun julkaisuehdokas lopulliseen validointiin | Jokaiselle, joka haluaa auttaa viimeistelyssä. Tule viettämään aikaa Discordiin kanavalle #omarchy-release-candidates. |
| edge | Uusimmat Omarchyn kehitysversiot ja uusimmat Arch-paketit heti, kun ne ovat saatavilla | Kokeneille Linux-käyttäjille, jotka osaavat palauttaa ongelmiin joutuneen järjestelmän ja haluavat auttaa havaitsemaan ongelmat ajoissa. |
| dev | Omarchy linkitettynä suoraan lähdekoodin git-työkopioon kansiossa `~/omarchy`, yhdistettynä edge-paketteihin | Kokeneille Linux-käyttäjille, jotka työskentelevät suoraan Omarchyn parissa ja sietävät rikkoutumista. |

Vaihda kanavien välillä Omarchy-valikon kohdasta _Päivitys > Kanava_ tai päätteessä komennolla `omarchy channel set <stable|rc|edge|dev>`, ja komennolla `omarchy channel current` näet, missä olet.

### Ytimen vaihtaminen

Ydin on Linuxin keskeinen osa, se osa, joka kommunikoi laitteistosi kanssa. Omarchy käynnistyy omalla `linux-omarchy`-ytimellään, mutta voit pitää sen rinnalla asennettuina muitakin, kuten Archin vakio-`linux`-ytimen tai testaamasi kokeellisen koontiversion.

Kun ytimiä on useampi kuin yksi, Omarchy-valikon _Päivitys > Ydin_ listaa ne ja merkitsee oletuksena käynnistyvän valintamerkillä. Valitse toinen, syötä salasanasi kerran, niin se käynnistyy seuraavan uudelleenkäynnistyksen jälkeen. Muut ytimet pysyvät käynnistysvalikossa, joten voit edelleen valita yhden käsin, jos uusi oletus aiheuttaa ongelmia.

Päätteessä:

- `omarchy kernel` näyttää nykyisen oletuksen.
- `omarchy kernel list` näyttää asennetut ytimet.
- `omarchy kernel set <kernel>` vaihtaa ytimen.
