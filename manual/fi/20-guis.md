# Työpöytäsovellukset

Nämä ovat graafiset sovellukset, jotka tulevat Omarchyn mukana, asioihin, joita et mieluummin hoida terminaalissa. Useimmat käynnistyvät Omarchy-valikosta (`Super + Space`, kirjoita sitten nimi), ja päivittäin käyttämilläsi on oma pikanäppäimensä. Selaimilla on [oma lukunsa](18-browsers.md), samoin [verkkosovelluksilla](19-web-apps.md) ja [terminaalisovelluksilla](29-tuis.md).

## Tiedostot ja levyt

### Files

Files (Folio) on graafinen tiedostonhallinta. `Super + Shift + F` avaa sen, ja `Super + Shift + Alt + F` avaa sen kansiossa, jossa terminaalisi parhaillaan on, mikä säästää paljolta klikkailulta. `Ctrl + L` antaa kirjoittaa polun, ja `Space`-näppäimen painaminen minkä tahansa tiedoston kohdalla esikatselee sen täysikokoisena avaamatta sitä.

![Files, jossa Pictures-kansio näkyy sarakkeina ja valitusta kuvasta on esikatselu ja tiedot](images/guis-folio.webp)

Liitä USB-tikku tai SD-kortti, niin se liitetään automaattisesti, joten se vain ilmestyy sivupalkkiin. Vaativampiin hommiin — aseman alustamiseen, SMART-terveyden tarkistamiseen, osioiden luomiseen — käynnistä _Disks_ Omarchy-valikosta (`Super + Space`). SMART on aseman oma terveysraportti.

Salattu asema pyytää salasanaansa, kun se liitetään. Saat yhden avautumaan itsestään näin:

1. Lisää siihen avaintiedosto komennolla `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Selvitä salatun osion UUID komennolla `lsblk -dno UUID /dev/sdX1`.
3. Sijoita avaintiedosto polkuun `~/.config/omarchy/drive-keys/<UUID>`, vain sinun luettavaksesi (`chmod 600`).

Jos avaintiedosto puuttuu tai se hylätään, sinulta pyydetään salasana tavalliseen tapaan.

Kaksoisnapsautus noudattaa järkeviä oletuksia: kuvat, videot ja musiikki avautuvat Omaview'ssa, PDF:t Document Viewerissä, Markdown Omawritessa ja pelkkä teksti editorissasi, Plainissa, ellet valitse toista kohdassa _Setup > Defaults > Editor_.

#### Muut tietokoneet, verkkolevyjaot ja puhelimet

[Tailscale](36-networking.md#tailscale)-verkossasi olevat koneet näkyvät Filesin sivupalkissa itsestään ja avautuvat SFTP:n kautta. Se on helpoin tapa tavoittaa omat tietokoneesi.

Windows-jako tai NAS vaatii ensin yhden komennon terminaalissa. Omarchyssa on mukana niiden liittämiseen tarvittava, mutta Filesissa ei ole sille painiketta:

```
gio mount smb://nas.local/photos
```

Se pyytää käyttäjätunnusta ja salasanaa, jos jako niitä vaatii. Jako ilmestyy sen jälkeen kansiona polun `/run/user/$UID/gvfs/` alle, jonka voit avata Filesissa painamalla `Ctrl + L` ja kirjoittamalla polun, ja kiinnittää näppäinyhdistelmällä `Ctrl + P`, niin se on seuraavalla kerralla yhden napsautuksen päässä. NFS toimii samalla tavalla muodossa `nfs://server/path`. `gio mount -u smb://nas.local/photos` irrottaa sen.

Android-puhelin toimii samalla tavalla USB-kaapelilla. Aseta puhelin tilaan _File transfer_, kun se kysyy, mihin kaapeli on tarkoitettu, ja aja sitten `gio mount -li` nähdäksesi sen osoitteen (se alkaa merkkijonolla `mtp://`), liitä se komennolla `gio mount`, niin sen tallennustila ilmestyy samaan kansioon.

iPhoneja ei tueta kaapelilla. Käytä sen sijaan [LocalSendiä](#localsend), joka toimii minkä tahansa samassa Wi-Fi-verkossa olevan puhelimen kanssa eikä tarvitse kaapelia lainkaan.

#### Tiedoston avaaminen eri sovelluksessa

Avaa tiedosto muussa kuin oletussovelluksessa napsauttamalla sitä hiiren oikealla painikkeella Filesissa (tai painamalla `Alt + Enter`) ja valitsemalla avaaminen toisella sovelluksella.

Selaimesi, terminaalisi ja editorisi valitaan Omarchy-valikon kohdassa _Setup > Defaults_, ja jokainen sovellus noudattaa valintaa.

Muunlaisille tiedostoille vaihdat oletuksen terminaalista. Sanotaan, että haluat PDF:ien avautuvan Chromessa Document Viewerin sijaan:

1. Kysy, minkä tyyppinen tiedosto on kyseessä: `xdg-mime query filetype ~/Documents/report.pdf` vastaa `application/pdf`.
2. Selvitä sovelluksen nimi: `ls /usr/share/applications ~/.local/share/applications` luettelee jokaisen sovelluksen `.desktop`-tiedostona, ja Chromen tiedosto on `google-chrome.desktop`.
3. Yhdistä ne: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` näyttää, mikä on parhaillaan asetettuna.

### Disktree

Kun asema täyttyy etkä tiedä lainkaan, mikä sitä syö, käynnistä [Disktree](https://github.com/tobi/disktree) Omarchy-valikosta (`Super + Space`). Se näyttää kotikansiosi graafisena treemap-näkymänä. Suuremmat lohkot vievät enemmän tilaa; kulje kansioissa näppäimistöllä tai hiirellä, merkitse poistettavat ja tarkista valintasi ennen kuin poistat mitään. Aja `disktree --disk` skannataksesi koko levyn.

## Kirjoittaminen ja toimisto

### Plain

[Plain](https://github.com/omacom/plain) on Omarchyn oma äärimmäisen yksinkertainen tekstieditori asetustiedostoille, tavallisilla näppäimillä kuten `Ctrl + S`, `Ctrl + Z` ja `Ctrl + F`. Se on oletuseditori uusissa asennuksissa, joten se avaa asetus- ja tekstitiedostot, ellet valitse toista kohdassa _Setup > Defaults > Editor_.

![Plain muokkaa Lua-asetustiedostoa tiedostoluettelon ollessa sivupalkissa](images/guis-plain.webp)

Käynnistät Plainin näppäinyhdistelmällä `Super + Shift + N` tai nimellä _Text Editor_ Omarchy-valikon kautta (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) on Omarchyn oma äärimmäisen yksinkertainen Markdown-kirjoitussovellus. Ei vaultteja, ei plugineja, vain sinä ja sanat.

Käynnistät Omawriten näppäinyhdistelmällä `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) on ilmainen ja erittäin laajennettava muistiinpanosovellus, joka käyttää tallennukseen yksinkertaisia Markdown-tiedostoja.

Obsidian on ilmainen kaikkiin tarkoituksiin, myös henkilökohtaiseen, kaupalliseen ja voittoa tavoittelemattomaan käyttöön. Se tarjoaa myös [kaupallisen lisäosan synkronointiin](https://obsidian.md/sync) iOS- ja Android-mobiilisovellusten kanssa (katso [hinnoittelu](https://obsidian.md/pricing)).

Käynnistät Obsidianin näppäinyhdistelmällä `Super + Shift + O`. Saat sen noudattamaan Omarchy-teemaasi valitsemalla Omarchy-teeman sovelluksen kohdassa _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) on täydellinen toimistopaketti, jossa on tekstinkäsittely, taulukkolaskenta, esitykset, piirrossovellus ja paljon muuta. Se on yhteensopiva Microsoft Officen tiedostojen kanssa, joten tämä on loistava tapa pystyä avaamaan niitä Word-dokumentteja.

Käynnistät LibreOfficen Omarchy-valikon kautta (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) on Omarchyn oma esityssovellus. Esityksesi on yksi Markdown-tiedosto, jonka kuvat ja videot ovat sen vieressä: kirjoita jokainen dia elävän esikatselun alle, raahaa diat järjestykseen ja esitä sitten koko näytöllä tai vie PDF- ja PowerPoint-muotoon. Se jopa poimii Omarchy-teemasi.

![Hype muokkaa diaa, dialuettelon pikkukuvat vasemmalla ja dian Markdown esikatselun alla](images/guis-hype.webp)

Käynnistät Hypen Omarchy-valikon kautta (`Super + Space`). Paina `?` sen sisällä nähdäksesi kaikki pikanäppäimet.

### Signed

[Signed](https://github.com/omacom/signed) on Omarchyn oma tapa allekirjoittaa PDF:iä ja täyttää niitä. Sijoita tallennettu allekirjoituksesi, tekstiä ja tämän päivän päivämäärä minne tahansa sivulle ja tallenna sitten allekirjoitettu kopio alkuperäisen viereen. Katso ohjeet kohdasta [PDF:ien täyttäminen](21-filling-out-pdfs.md).

![Signed, jossa vuokrasopimus on täytetty päivämäärillä ja allekirjoituksella](images/guis-signed.webp)

Käynnistät Signedin Omarchy-valikon kautta (`Super + Space`) tai avaat sillä PDF:n tiedostonhallinnasta.

## Kuvat, video ja musiikki

### Omaview

[Omaview](https://github.com/omacom/omaview) on Omarchyn oma kuvankatseluohjelma ja mediasoitin: yksi ikkuna valokuvillesi, videoillesi ja musiikillesi. Avaa valokuva, niin nuolinäppäimet selaavat loput sen kansiosta, `N` ja `P` tekevät saman mille tahansa, ja `Ctrl + M` näyttää koko kansion ruudukkona. Se näyttää myös HEIC-, AVIF- ja JPEG XL -valokuvat ja jatkaa pitkissä sisällöissä siitä, mihin jäit.

![Omaview näyttää kuvakansion pikkukuvien ruudukkona](images/guis-omaview.webp)

Paina `F` koko näytön tilaan, `E` muokataksesi kuvaa Omasnapissa tai leikataksesi videota Omacutissa, `Ctrl + P` tulostaaksesi kuvan ja `Delete` siirtääksesi tiedoston roskakoriin (`Ctrl + Z` tuo sen takaisin). Paina `?` sen sisällä nähdäksesi kaikki pikanäppäimet.

Käynnistät Omaview'n nimellä _Media Viewer_ Omarchy-valikon kautta (`Super + Space`) tai yksinkertaisesti kaksoisnapsautat kuvaa, videota tai kappaletta tiedostonhallinnassa.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) on Omarchyn oma videontrimmaaja. Kun sinun tarvitsee vain leikata klipin alku ja loppu pois, se voittaa täyden videoeditorin käynnistämisen mennen tullen.

Käynnistät Omacutin Omarchy-valikon kautta (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) on Omarchyn oma verkkokameratallennin. Valitse kamerasi ja mikrofonisi kerran, paina sitten `Space` tallentaaksesi ja uudelleen keskeyttääksesi ja jatkaaksesi samaa otosta. Se tallentaa aina kamerasi korkeimmalla resoluutiolla, ja elävä mikrofonimittari auttaa tarkistamaan tasosi ennen aloittamista.

Lopeta otos, niin se avautuu heti sisäänrakennetussa editorissa. Kaksoisnapsauta klippiä jakaaksesi sen, raahaa kahvoja trimmataksesi jokaisen palan ja poista osat, joita et halua. Tallenna se sitten MP4:nä. Alkuperäinen tallenteesi säilytetään, kunnes hylkäät sen, joten voit aina palata ja leikata sen toisin.

Käynnistät Monologuen Omarchy-valikon kautta (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) tekee kuvia, videoklippejä ja kappaleita omalla koneellasi Omarchyn [paikallisilla malleilla](32-ai.md#local-models). Kuvaile kuva ja katso, kun se ilmestyy, ja muuta sitä sitten sanomalla, minkä pitäisi muuttua.

![Fantasi näyttää luodun kuvan aiempien tulosten ollessa sivussa](images/guis-fantasi.webp)

Käynnistät Fantasin Omarchy-valikon kautta (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) soittaa loputonta musiikkia valitsemassasi genressä, paikallisen musiikkimallin omalla koneellasi tekemänä.

![Flowtunes soittaa lo-fi-kappaletta aaltomuodon ja toistosäätimien kanssa](images/guis-flowtunes.webp)

Käynnistät Flowtunesin Omarchy-valikon kautta (`Super + Space`).

## Jakaminen ja viestintä

### LocalSend

[LocalSend](https://localsend.org/) antaa lähettää tiedostoja muille samassa verkossa sovellusta käyttäville laitteille, kuten Applen AirDrop. Se on kuitenkin monialustainen, joten voit lähettää tiedostoja Windowsiin, macOS:ään, Androidiin, iOS:ään ja tietysti Linuxiin ja niistä pois.

Voit avata Share-valikon näppäinyhdistelmällä `Super + Ctrl + S` tai Omarchy-valikon kohdassa _Trigger > Share_. Se antaa neljä vaihtoehtoa:

- **Clipboard** lähettää kopioimasi sisällön tekstitiedostona. Loistava tapa saada linkki tai koodinpätkä puhelimeesi lähettämättä itsellesi sähköpostia.
- **File** avaa tiedostonvalitsimen, jossa voit valita useita kerralla.
- **Folder** lähettää kokonaisen kansion.
- **Receive** avaa varsinaisen LocalSendin, jotta toinen laite voi lähettää sinulle jotain.

Sama toimii terminaalista komennoilla `omarchy share clipboard`, `omarchy share file [path]` ja `omarchy share folder [path]`. Jätä polku pois, niin saat valitsimen.

Voit myös lähettää suoraan tiedostonhallinnasta: napsauta mitä tahansa valintaa hiiren oikealla painikkeella Filesissa ja jaa se LocalSendillä.

Omarchyn palomuuri on oletuksena suljettu lukuun ottamatta LocalSendin porttia, joten tämä toimii suoraan uudessa asennuksessa. Katso [tietoturva](49-security.md).

### Signal

[Signal](https://signal.org/) on päästä päähän -salatun viestinnän pioneeri ja loistava viestintävaihtoehto kenelle tahansa, joka mieluummin ei kulkisi yhden suuren teknologiayhtymän kautta.

Käynnistät Signalin näppäinyhdistelmällä `Super + Shift + G`. Se ei ole osa perusasennusta, joten ensimmäisellä kerralla, kun painat sitä, Omarchy tarjoaa sen asentamista puolestasi (se on myös Omarchy-valikon kohdassa _Install > Service_).

## Apuohjelmat ja pelit

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) on Omarchyn oma laskin, joka avautuu kelluvassa ikkunassa.

Käynnistät Omacalcin näppäinyhdistelmällä `Super + Shift + Q` (tai laskinnäppäimellä, jos näppäimistössäsi on sellainen).

### Aether

[Aether](https://github.com/bjarneo/aether) on teemasovellus, joka voi poimia värejä taustakuvasta ja muuttaa ne täydelliseksi, yhtenäiseksi teemaksi. Se on helpoin tapa [tehdä oma teemasi](43-making-your-own-theme.md).

Käynnistät Aetherin Omarchy-valikon kautta (`Super + Space`).

### Game Vibes

Game Vibes Omarchy-valikossa (`Super + Space`) on paikka, jossa Omarchyn pienet pelit asuvat. Jokainen on yksi verkkosivu, joka noudattaa teemaasi:

![Game Vibes -käynnistin, jossa Cards on valittuna ja lisää pelejä oikealla](images/guis-game-vibes.webp)

- **Checkmate** on 3D-shakkipeli ystävää tai sisäänrakennettua vastustajaa vastaan.
- **Cards** on Klondike-pasianssi.
- **Death Wish** on pikselintarkka tasohyppely, jossa on kymmenen piikkejä ja sahoja täynnä olevaa huonetta.
- **Neon Swarm** on arcade-ammuntapeli.

Game Vibes avautuu koko näytöllä: `Super + F` tekee siitä ikkunan ja `Super + W` sulkee sen.

| Näppäin | Toiminto |
| --- | --- |
| Nuolet ja `Return` | Valitse peli |
| `Esc` pelin aloitusnäytöltä tai `Q`, kun se on keskeytetty | Palaa luetteloon |
| `N` luettelossa | Aloita uusi peli [agenttisi](32-ai.md) kanssa |
| `T` luettelossa | Vaihda käynnistimen teema: Cracktro, Synthwave, Arcade tai Terminal |
| `V` pelin kohdalla | Avaa se agenttikeskustelun kanssa sen vieressä ja jatka sen työstämistä livenä |

Pelit, jotka teet agentin kanssa, näkyvät myös täällä: valitse agenttipaneelissa _Vibe Studios > Game_ ja kuvaile peli, tai nimeä Game Vibesissa jo oleva peli jatkaaksesi sen työstämistä. Agentti kopioi sen polkuun `~/Games/vibes`, jossa se on sinun muutettavissasi, ja avaa sen, kun se on valmis. Voit tehdä kopion itse komennolla `omarchy games vibes copy <game>`.

Toisen jakama peli asentuu kuin teema: valitse _Install > Gaming > Game Vibes_ ja liitä sen git-osoite tai aja `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ poistaa pelin taas, ja _Update > Game Vibes Games_ hakee uudet versiot. Pelit käyttävät Omarchyn mukana tulevaa three.js-kopiota, joten ne toimivat ilman yhteyttä.
