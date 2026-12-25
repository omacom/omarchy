# Työpöytäsovellukset

Nämä ovat Omarchyn mukana tulevat graafiset sovellukset niihin asioihin, joita et mieluummin tee päätteessä. Useimmat käynnistetään Omarchy-valikosta (`Super + Space`, kirjoita sitten nimi), ja niillä, joita käytät päivittäin, on oma pikanäppäimensä. Selaimilla on [oma lukunsa](18-browsers.md), kuten myös [verkkosovelluksilla](19-web-apps.md) ja [päätesovelluksilla](29-tuis.md).

## Tiedostot ja levyt

### Files

Files (Folio) on graafinen tiedostonhallinta. `Super + Shift + F` avaa sen, ja `Super + Shift + Alt + F` avaa sen hakemistoon, jossa päätteesi parhaillaan on, mikä säästää paljon napsauttelua. `Ctrl + L` antaa kirjoittaa polun, ja minkä tahansa tiedoston kohdalla painettu `Space` esikatselee sen täysikokoisena avaamatta sitä.

![Files näyttää Kuvat-kansion sarakkeina sekä valitun kuvan esikatselun ja tiedot](images/guis-folio.webp)

Kytke USB-tikku tai SD-kortti, niin se liitetään automaattisesti, joten se vain ilmestyy sivupalkkiin. Vaativampiin asioihin — levyn alustamiseen, SMART-terveyden tarkistamiseen, osioiden luomiseen — käynnistä _Disks_ Omarchy-valikosta (`Super + Space`). SMART on levyn oma terveysraportti.

Salattu levy kysyy salasanaansa, kun se kytketään. Saadaksesi levyn avautumaan itsestään:

1. Lisää siihen avaintiedosto komennolla `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Selvitä salatun osion UUID komennolla `lsblk -dno UUID /dev/sdX1`.
3. Sijoita avaintiedosto polkuun `~/.config/omarchy/drive-keys/<UUID>`, vain sinun luettavaksesi (`chmod 600`).

Jos avaintiedosto puuttuu tai se hylätään, sinulta kysytään salasanaa tavalliseen tapaan.

Kaksoisnapsautus noudattaa järkeviä oletuksia: kuvat, videot ja musiikki avautuvat Omaview-ohjelmassa, PDF-tiedostot Document Viewer -ohjelmassa, Markdown Omawrite-ohjelmassa ja pelkkä teksti editorissasi, joka on Plain, ellet valitse toista kohdassa _Setup > Defaults > Editor_.

#### Muut tietokoneet, verkkojaot ja puhelimet

Koneet [Tailscale](36-networking.md#tailscale)-verkossasi näkyvät Filesin sivupalkissa itsestään, ja ne avautuvat SFTP:n kautta. Se on helpoin tapa päästä omille tietokoneillesi.

Windows-jako tai NAS vaatii ensin yhden komennon päätteessä. Omarchyn mukana tulee kaikki niiden liittämiseen tarvittava, mutta Filesissa ei ole sille painiketta:

```
gio mount smb://nas.local/photos
```

Se kysyy käyttäjänimeä ja salasanaa, jos jako niitä vaatii. Jako näkyy sen jälkeen kansiona polussa `/run/user/$UID/gvfs/`, jonka voit avata Filesissa painamalla `Ctrl + L` ja kirjoittamalla kyseisen polun, ja kiinnittää painamalla `Ctrl + P`, jotta se on seuraavalla kerralla yhden napsautuksen päässä. NFS toimii samalla tavalla muodossa `nfs://server/path`. `gio mount -u smb://nas.local/photos` irrottaa sen.

Android-puhelin toimii samalla tavalla USB-kaapelin kautta. Aseta puhelin tilaan _File transfer_, kun se kysyy, mihin kaapelia käytetään, suorita sitten `gio mount -li` nähdäksesi sen osoitteen (se alkaa merkeillä `mtp://`), liitä se komennolla `gio mount`, niin sen tallennustila ilmestyy samaan kansioon.

iPhoneja ei tueta kaapelin kautta. Käytä sen sijaan [LocalSend](#localsend)-sovellusta, joka toimii minkä tahansa samassa Wi-Fi-verkossa olevan puhelimen kanssa eikä vaadi kaapelia lainkaan.

#### Tiedoston avaaminen eri sovelluksessa

Avataksesi yksittäisen tiedoston jossakin muussa kuin oletussovelluksessa, napsauta sitä hiiren oikealla painikkeella Filesissa (tai paina `Alt + Enter`) ja valitse sen avaaminen toisella sovelluksella.

Selaimesi, päätteesi ja editorisi valitaan Omarchy-valikon kohdassa _Setup > Defaults_, ja jokainen sovellus noudattaa kyseistä valintaa.

Kaikille muille tiedostotyypeille vaihdat oletuksen päätteestä. Sanotaan, että haluat PDF-tiedostojen avautuvan Chromessa Document Viewerin sijaan:

1. Kysy, minkä tyyppinen tiedosto on kyseessä: `xdg-mime query filetype ~/Documents/report.pdf` vastaa `application/pdf`.
2. Selvitä sovelluksen nimi: `ls /usr/share/applications ~/.local/share/applications` luettelee jokaisen sovelluksen `.desktop`-tiedostona, ja Chromen tiedosto on `google-chrome.desktop`.
3. Yhdistä nämä kaksi: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` näyttää, mikä on parhaillaan asetettuna.

### Disktree

Kun levy täyttyy eikä sinulla ole aavistustakaan, mikä sitä syö, käynnistä [Disktree](https://github.com/tobi/disktree) Omarchy-valikosta (`Super + Space`). Se näyttää kotihakemistostasi graafisen puukartan. Suuremmat lohkot vievät enemmän tilaa; kulje hakemistoissa näppäimistöllä tai hiirellä, merkitse poistettavat kohteet ja tarkista valintasi ennen kuin poistat mitään. Suorita `disktree --disk` skannataksesi koko levyn.

## Kirjoittaminen ja toimisto

### Plain

[Plain](https://github.com/omacom/plain) on Omarchyn oma äärimmäisen yksinkertainen tekstieditori asetustiedostoille, tavallisilla näppäimillä kuten `Ctrl + S`, `Ctrl + Z` ja `Ctrl + F`. Se on oletuseditori uusissa asennuksissa, joten se avaa asetus- ja tekstitiedostot, ellet valitse toista kohdassa _Setup > Defaults > Editor_.

![Plain muokkaa Lua-asetustiedostoa, sivupalkissa tiedostoluettelo](images/guis-plain.webp)

Käynnistät Plainin näppäimillä `Super + Shift + N` tai nimellä _Text Editor_ Omarchy-valikon kautta (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) on Omarchyn oma äärimmäisen yksinkertainen Markdown-kirjoitussovellus. Ei holveja, ei liitännäisiä, vain sinä ja sanat.

Käynnistät Omawriten näppäimillä `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) on ilmainen ja erittäin laajennettava muistiinpanosovellus, joka käyttää tallennukseen yksinkertaisia Markdown-tiedostoja.

Obsidian on ilmainen kaikkiin tarkoituksiin, myös henkilökohtaiseen, kaupalliseen ja voittoa tavoittelemattomaan käyttöön. Se tarjoaa myös [maksullisen lisäosan synkronointiin](https://obsidian.md/sync) iOS- ja Android-mobiilisovellusten kanssa (katso [hinnoittelu](https://obsidian.md/pricing)).

Käynnistät Obsidianin näppäimillä `Super + Shift + O`. Saadaksesi sen noudattamaan Omarchy-teemaasi, valitse Omarchy-teema sovelluksen kohdassa _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) on täydellinen toimistopaketti, jossa on tekstinkäsittely, taulukkolaskenta, esitykset, piirrossovellus ja paljon muuta. Se on yhteensopiva Microsoft Officen tiedostojen kanssa, joten tämä on erinomainen tapa pystyä avaamaan nuo Word-asiakirjat.

Käynnistät LibreOfficen Omarchy-valikon kautta (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) on Omarchyn oma esityssovellus. Esityksesi on yksi Markdown-tiedosto, jonka kuvat ja videot ovat sen vieressä: kirjoita jokainen dia reaaliaikaisen esikatselun alle, vedä diat järjestykseen ja esitä sitten koko näytöllä tai vie PDF- ja PowerPoint-muotoon. Se ottaa jopa Omarchy-teemasi käyttöön.

![Hype muokkaa diaa, vasemmalla diojen pikkukuvat ja esikatselun alla dian Markdown](images/guis-hype.webp)

Käynnistät Hypen Omarchy-valikon kautta (`Super + Space`). Paina sen sisällä `?` nähdäksesi jokaisen pikanäppäimen.

### Signed

[Signed](https://github.com/omacom/signed) on Omarchyn oma tapa allekirjoittaa PDF-tiedostoja ja täyttää niitä. Sijoita tallennettu allekirjoituksesi, tekstiä ja tämän päivän päivämäärä minne tahansa sivulle ja tallenna sitten allekirjoitettu kopio alkuperäisen viereen. Katso ohjeet kohdasta [PDF-tiedostojen täyttäminen](21-filling-out-pdfs.md).

![Signed, vuokrasopimus täytettynä päivämäärillä ja allekirjoituksella](images/guis-signed.webp)

Käynnistät Signedin Omarchy-valikon kautta (`Super + Space`) tai avaat sillä PDF-tiedoston tiedostonhallinnasta.

## Kuvat, video ja musiikki

### Omaview

[Omaview](https://github.com/omacom/omaview) on Omarchyn oma kuvankatseluohjelma ja mediasoitin: yksi ikkuna valokuvillesi, videoillesi ja musiikillesi. Avaa valokuva, niin nuolinäppäimet siirtyvät sen kansion muissa tiedostoissa, `N` ja `P` tekevät saman mille tahansa, ja `Ctrl + M` näyttää koko kansion ruudukkona. Se näyttää myös HEIC-, AVIF- ja JPEG XL -valokuvia ja jatkaa siitä, mihin jäit, kaikessa pitkäkestoisessa.

![Omaview näyttää kuvakansion pikkukuvien ruudukkona](images/guis-omaview.webp)

Paina `F` saadaksesi koko näytön, `E` muokataksesi kuvaa Omasnapissa tai leikataksesi videota Omacutissa, `Ctrl + P` tulostaaksesi kuvan ja `Delete` siirtääksesi tiedoston roskakoriin (`Ctrl + Z` tuo sen takaisin). Paina sen sisällä `?` nähdäksesi jokaisen pikanäppäimen.

Käynnistät Omaview'n nimellä _Media Viewer_ Omarchy-valikon kautta (`Super + Space`) tai napsautat vain kahdesti kuvaa, videota tai kappaletta tiedostonhallinnassa.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) on Omarchyn oma videonleikkaaja. Kun sinun tarvitsee vain leikata klipin alku ja loppu pois, se voittaa täyden videoeditorin käynnistämisen.

Käynnistät Omacutin Omarchy-valikon kautta (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) on Omarchyn oma verkkokameratallennin. Valitse kamerasi ja mikrofonisi kerran, paina sitten `Space` tallentaaksesi ja uudelleen keskeyttääksesi ja jatkaaksesi samaa otosta. Se tallentaa aina kamerasi korkeimmalla tarkkuudella, ja siinä on reaaliaikainen mikrofonimittari, jotta voit tarkistaa tasosi ennen aloittamista.

Pysäytä otos, niin se avautuu heti sisäänrakennetussa editorissa. Kaksoisnapsauta klippiä jakaaksesi sen, vedä kahvoista leikataksesi jokaisen osan ja poista osat, joita et halua. Tallenna se sitten MP4-tiedostona. Alkuperäinen tallenteesi säilytetään, kunnes hylkäät sen, joten voit aina palata ja leikata sen toisin.

Käynnistät Monologuen Omarchy-valikon kautta (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) tekee kuvia, videoklippejä ja kappaleita omalla koneellasi Omarchyn [paikallisilla malleilla](32-ai.md#local-models). Kuvaile kuva ja katso sen ilmestyvän, muuta sitä sitten kertomalla, minkä pitäisi muuttua.

![Fantasi näyttää luodun kuvan, aiemmat tulokset sivussa](images/guis-fantasi.webp)

Käynnistät Fantasin Omarchy-valikon kautta (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) soittaa loputonta musiikkia valitsemassasi lajityypissä, paikallisen musiikkimallin omalla koneellasi tekemänä.

![Flowtunes soittaa lo-fi-kappaletta aaltomuodon ja toistosäätimien kanssa](images/guis-flowtunes.webp)

Käynnistät Flowtunesin Omarchy-valikon kautta (`Super + Space`).

## Jakaminen ja viestintä

### LocalSend

[LocalSend](https://localsend.org/) antaa sinun lähettää tiedostoja muihin samassa verkossa sovellusta käyttäviin laitteisiin, kuten Applen AirDrop. Se on kuitenkin alustariippumaton, joten voit lähettää tiedostoja Windowsin, macOS:n, Androidin, iOS:n ja tietysti Linuxin välillä.

Voit avata Share-valikon näppäimillä `Super + Ctrl + S` tai Omarchy-valikon kohdassa _Trigger > Share_. Se antaa sinulle neljä vaihtoehtoa:

- **Clipboard** lähettää kaiken kopioimasi tekstitiedostona. Erinomainen linkin tai katkelman saamiseen puhelimeesi lähettämättä itsellesi sähköpostia.
- **File** avaa tiedostovalitsimen, jossa voit valita useita kerralla.
- **Folder** lähettää kokonaisen hakemiston.
- **Receive** avaa varsinaisen LocalSendin, jotta toinen laite voi lähettää sinulle jotakin.

Sama toimii päätteestä komennoilla `omarchy share clipboard`, `omarchy share file [path]` ja `omarchy share folder [path]`. Jätä polku pois, niin saat valitsimen.

Voit myös lähettää suoraan tiedostonhallinnasta: napsauta mitä tahansa valintaa Filesissa hiiren oikealla painikkeella ja jaa se LocalSendilla.

Omarchyn palomuuri on oletuksena suljettu LocalSendin porttia lukuun ottamatta, joten tämä toimii heti tuoreessa asennuksessa. Katso [tietoturva](49-security.md).

### Signal

[Signal](https://signal.org/) on päästä päähän salatun viestinnän edelläkävijä ja erinomainen viestintävaihtoehto kaikille, jotka eivät mieluummin kulje yhden suuren teknologiakonglomeraatin kautta.

Käynnistät Signalin näppäimillä `Super + Shift + G`. Se ei ole osa perusasennusta, joten kun painat sitä ensimmäisen kerran, Omarchy tarjoaa sen asentamista puolestasi (se on myös Omarchy-valikon kohdassa _Install > Service_).

## Apuohjelmat ja pelit

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) on Omarchyn oma laskin, joka avautuu kelluvassa ikkunassa.

Käynnistät Omacalcin näppäimillä `Super + Shift + Q` (tai laskinnäppäimellä, jos näppäimistössäsi on sellainen).

### Aether

[Aether](https://github.com/bjarneo/aether) on teemasovellus, joka voi poimia värejä taustakuvasta ja muuttaa ne täydelliseksi, yhtenäiseksi teemaksi. Se on helpoin tapa [tehdä oma teemasi](43-making-your-own-theme.md).

Käynnistät Aetherin Omarchy-valikon kautta (`Super + Space`).

### Game Vibes

Game Vibes Omarchy-valikossa (`Super + Space`) on paikka, jossa Omarchyn pienet pelit asuvat. Jokainen on yksi verkkosivu, joka noudattaa teemaasi:

![Game Vibes -käynnistin, Cards valittuna ja lisää pelejä oikealla](images/guis-game-vibes.webp)

- **Checkmate** on 3D-shakkipeli ystävää tai sisäänrakennettua vastustajaa vastaan.
- **Cards** on Klondike-pasianssi.
- **Death Wish** on pikselintarkka tasohyppely, jossa on kymmenen huonetta täynnä piikkejä ja sahoja.
- **Neon Swarm** on arcade-räiskintä.

Game Vibes avautuu koko näytölle: `Super + F` tekee siitä ikkunan ja `Super + W` sulkee sen.

| Näppäin | Toiminto |
| --- | --- |
| Nuolet ja `Return` | Valitse peli |
| `Esc` pelin otsikkoruudusta tai `Q`, kun se on keskeytetty | Palaa luetteloon |
| `N` luettelossa | Aloita uusi peli [agenttisi](32-ai.md) kanssa |
| `T` luettelossa | Vaihda käynnistimen teema: Cracktro, Synthwave, Arcade tai Terminal |
| `V` pelin kohdalla | Avaa se agenttikeskustelu sen vieressä ja jatka sen työstämistä reaaliaikaisesti |

Myös agentin kanssa tekemäsi pelit näkyvät täällä: valitse agenttipaneelissa _Make something cool > Game_ ja kuvaile peli, tai nimeä Game Vibesissa jo oleva peli jatkaaksesi sen työstämistä. Agentti kopioi sen polkuun `~/Games/vibes`, jossa se on sinun muutettavissasi, ja avaa sen, kun se on valmis. Voit tehdä kyseisen kopion itse komennolla `omarchy games vibes copy <game>`.

Toisen jakama peli asentuu teeman tavoin: valitse _Install > Gaming > Game Vibes_ ja liitä sen git-osoite, tai suorita `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ poistaa pelin taas, ja _Update > Game Vibes Games_ hakee uudet versiot. Pelit käyttävät Omarchyn mukana tulevaa three.js-kopiota, joten ne toimivat ilman yhteyttä.
