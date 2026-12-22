# Työpöytäsovellukset

Nämä ovat Omarchyn mukana tulevat graafiset sovellukset asioihin, joita et mieluummin tee päätteessä. Useimmat käynnistetään Omarchy-valikosta (`Super + Space`, kirjoita sitten nimi), ja päivittäin käyttämilläsi on oma pikanäppäimensä. Selaimilla on [oma lukunsa](18-browsers.md), samoin [verkkosovelluksilla](19-web-apps.md) ja [päätesovelluksilla](29-tuis.md).

## Tiedostot ja levyt

### Files

Files (Folio) on graafinen tiedostonhallinta. `Super + Shift + F` avaa sen, ja `Super + Shift + Alt + F` avaa sen hakemistossa, jossa päätteesi on, mikä säästää paljon napsauttelua. `Ctrl + L` antaa kirjoittaa polun, ja `Space` minkä tahansa tiedoston kohdalla esikatselee sen täysikokoisena avaamatta sitä.

![Files näyttää Pictures-kansion sarakkeina, valitun kuvan esikatselun ja tiedot](images/guis-folio.webp)

Kytke USB-tikku tai SD-kortti, niin se liitetään automaattisesti ja näkyy vain sivupalkissa. Monimutkaisempia asioita varten — aseman alustaminen, SMART-kunnon tarkistaminen, osioiden luominen — käynnistä _Disks_ Omarchy-valikosta (`Super + Space`). SMART on aseman oma kuntoraportti.

Salattu asema pyytää salasanaansa, kun se kytketään. Saat yhden avautumaan itsestään näin:

1. Lisää siihen avaintiedosto komennolla `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Selvitä salatun osion UUID komennolla `lsblk -dno UUID /dev/sdX1`.
3. Sijoita avaintiedosto polkuun `~/.config/omarchy/drive-keys/<UUID>`, vain sinun luettavaksesi (`chmod 600`).

Jos avaintiedosto puuttuu tai se hylätään, sinulta pyydetään salasana tavalliseen tapaan.

Kaksoisnapsautus noudattaa järkeviä oletuksia: kuvat, videot ja musiikki avautuvat sovelluksessa Omaview, PDF-tiedostot sovelluksessa Document Viewer, Markdown sovelluksessa Omawrite ja pelkkä teksti editorissasi, joka on Plain, ellet valitse toista kohdassa _Setup > Defaults > Editor_.

#### Muut tietokoneet, verkkojaot ja puhelimet

[Tailscale](36-networking.md#tailscale)-verkossasi olevat koneet näkyvät itsestään Filesin sivupalkissa ja avautuvat SFTP:n kautta. Se on helpoin tapa päästä omille tietokoneillesi.

Windows-jako tai NAS vaatii ensin yhden komennon päätteessä. Omarchy sisältää kaiken niiden liittämiseen tarvittavan, mutta Filesissa ei ole sille painiketta:

```
gio mount smb://nas.local/photos
```

Se pyytää käyttäjätunnusta ja salasanaa, jos jako ne vaatii. Jako näkyy sen jälkeen kansiona polussa `/run/user/$UID/gvfs/`, jonka voit avata Filesissa painamalla `Ctrl + L` ja kirjoittamalla polun, ja kiinnittää painamalla `Ctrl + P`, jotta se on ensi kerralla yhden napsautuksen päässä. NFS toimii samoin muodossa `nfs://server/path`. `gio mount -u smb://nas.local/photos` irrottaa sen.

Android-puhelin toimii samoin USB-kaapelin kautta. Aseta puhelin tilaan _File transfer_, kun se kysyy, mihin kaapelia käytetään, aja sitten `gio mount -li` nähdäksesi sen osoitteen (se alkaa muodossa `mtp://`), liitä se komennolla `gio mount`, niin sen tallennustila näkyy samassa kansiossa.

iPhoneja ei tueta kaapelin kautta. Käytä sen sijaan [LocalSend](#localsend), joka toimii minkä tahansa samassa Wi-Fi-verkossa olevan puhelimen kanssa eikä tarvitse kaapelia lainkaan.

#### Tiedoston avaaminen eri sovelluksessa

Avataksesi yksittäisen tiedoston muussa kuin oletussovelluksessa napsauta sitä hiiren oikealla painikkeella Filesissa (tai paina `Alt + Enter`) ja valitse sen avaaminen toisella sovelluksella.

Selaimesi, päätteesi ja editorisi valitaan Omarchy-valikon kohdassa _Setup > Defaults_, ja jokainen sovellus noudattaa valintaa.

Muunlaisille tiedostoille vaihdat oletuksen päätteestä. Oletetaan, että haluat PDF-tiedostojen avautuvan Chromessa Document Viewerin sijaan:

1. Kysy, minkä tyyppinen tiedosto on: `xdg-mime query filetype ~/Documents/report.pdf` vastaa `application/pdf`.
2. Selvitä sovelluksen nimi: `ls /usr/share/applications ~/.local/share/applications` listaa jokaisen sovelluksen `.desktop`-tiedostona, ja Chromen tiedosto on `google-chrome.desktop`.
3. Yhdistä ne: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` näyttää, mikä on asetettu juuri nyt.

### Disktree

Kun asema täyttyy etkä tiedä yhtään, mikä sitä syö, käynnistä [Disktree](https://github.com/tobi/disktree) Omarchy-valikosta (`Super + Space`). Se näyttää graafisen puukartan kotihakemistostasi. Suuremmat lohkot vievät enemmän tilaa; liiku hakemistoihin näppäimistöllä tai hiirellä, merkitse poistettavat ja tarkista valintasi ennen kuin poistat mitään. Aja `disktree --disk` skannataksesi koko levyn.

## Kirjoittaminen ja toimisto

### Plain

[Plain](https://github.com/omacom/plain) on Omarchyn oma äärimmäisen yksinkertainen tekstieditori asetustiedostoille, tavallisilla näppäimillä kuten `Ctrl + S`, `Ctrl + Z` ja `Ctrl + F`. Se on oletuseditori uusissa asennuksissa, joten se avaa asetus- ja tekstitiedostot, ellet valitse toista kohdassa _Setup > Defaults > Editor_.

![Plain muokkaa Lua-asetustiedostoa, sivupalkissa tiedostoluettelo](images/guis-plain.webp)

Käynnistät Plainin painamalla `Super + Shift + N` tai nimellä _Text Editor_ Omarchy-valikon kautta (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) on Omarchyn oma äärimmäisen yksinkertainen Markdown-kirjoitussovellus. Ei holveja, ei lisäosia, vain sinä ja sanat.

Käynnistät Omawriten painamalla `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) on ilmainen ja erittäin laajennettava muistiinpanosovellus, joka käyttää tallennukseen yksinkertaisia Markdown-tiedostoja.

Obsidian on ilmainen kaikkiin tarkoituksiin, myös henkilökohtaiseen, kaupalliseen ja voittoa tavoittelemattomaan käyttöön. Se tarjoaa myös [kaupallisen lisäosan synkronointiin](https://obsidian.md/sync) iOS- ja Android-mobiilisovellusten kanssa (katso [hinnoittelu](https://obsidian.md/pricing)).

Käynnistät Obsidianin painamalla `Super + Shift + O`. Saat sen noudattamaan Omarchy-teemaasi valitsemalla Omarchy-teeman sovelluksen kohdassa _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) on täydellinen toimistopaketti, jossa on tekstinkäsittely, taulukkolaskenta, esitykset, piirrossovellus ja paljon muuta. Se on yhteensopiva Microsoft Officen tiedostojen kanssa, joten se on loistava tapa avata nuo Word-asiakirjat.

Käynnistät LibreOfficen Omarchy-valikon kautta (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) on Omarchyn oma esityssovellus. Esityksesi on yksi Markdown-tiedosto, jonka kuvat ja videot ovat sen vieressä: kirjoita jokainen dia reaaliaikaisen esikatselun alle, vedä diat järjestykseen ja esitä sitten koko näytössä tai vie PDF- ja PowerPoint-muotoon. Se ottaa käyttöön jopa Omarchy-teemasi.

![Hype muokkaa diaa, dian pikkukuvat vasemmalla ja dian Markdown esikatselun alla](images/guis-hype.webp)

Käynnistät Hypen Omarchy-valikon kautta (`Super + Space`). Paina `?` sovelluksessa nähdäksesi kaikki pikanäppäimet.

### Signed

[Signed](https://github.com/omacom/signed) on Omarchyn oma tapa allekirjoittaa PDF-tiedostoja ja täyttää niitä. Sijoita tallennettu allekirjoituksesi, tekstiä ja tämän päivän päivämäärä minne tahansa sivulla ja tallenna sitten allekirjoitettu kopio alkuperäisen viereen. Katso ohjeet kohdasta [PDF-tiedostojen täyttäminen](21-filling-out-pdfs.md).

![Signed, jossa vuokrasopimus on täytetty päivämäärillä ja allekirjoituksella](images/guis-signed.webp)

Käynnistät Signedin Omarchy-valikon kautta (`Super + Space`) tai avaat PDF-tiedoston sillä tiedostonhallinnasta.

## Kuvat, video ja musiikki

### Omaview

[Omaview](https://github.com/omacom/omaview) on Omarchyn oma kuvankatselin ja mediasoitin: yksi ikkuna valokuvillesi, videoillesi ja musiikillesi. Avaa valokuva, niin nuolinäppäimet selaavat sen kansion loput sisällöt, `N` ja `P` tekevät sen kaikelle sisällölle, ja `Ctrl + M` näyttää koko kansion ruudukkona. Se näyttää myös HEIC-, AVIF- ja JPEG XL -valokuvat ja jatkaa pitkissä sisällöissä siitä, mihin jäit.

![Omaview näyttää kuvakansion pikkukuvien ruudukkona](images/guis-omaview.webp)

Paina `F` siirtyäksesi koko näyttöön, `E` muokataksesi kuvaa sovelluksessa Omasnap tai leikataksesi videota sovelluksessa Omacut, `Ctrl + P` tulostaaksesi kuvan ja `Delete` siirtääksesi tiedoston Trash-kansioon (`Ctrl + Z` tuo sen takaisin). Paina `?` sovelluksessa nähdäksesi kaikki pikanäppäimet.

Käynnistät Omaviewin nimellä _Media Viewer_ Omarchy-valikon kautta (`Super + Space`) tai vain kaksoisnapsautat kuvaa, videota tai kappaletta tiedostonhallinnassa.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) on Omarchyn oma videonleikkaaja. Kun sinun tarvitsee vain leikata klipin alku ja loppu pois, se voittaa täyden videoeditorin käynnistämisen.

Käynnistät Omacutin Omarchy-valikon kautta (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) on Omarchyn oma verkkokameratallennin. Valitse kamerasi ja mikrofonisi kerran, paina sitten `Space` tallentaaksesi ja uudelleen keskeyttääksesi ja jatkaaksesi samaa otosta. Se tallentaa aina kamerasi korkeimmalla tarkkuudella, ja siinä on reaaliaikainen mikrofonimittari, jotta voit tarkistaa tasosi ennen aloittamista.

Lopeta otos, niin se avautuu heti sisäänrakennetussa editorissa. Kaksoisnapsauta klippiä jakaaksesi sen, vedä kahvoja leikataksesi jokaisen osan ja poista osat, joita et halua. Tallenna se sitten MP4-tiedostona. Alkuperäinen tallenteesi säilytetään, kunnes hylkäät sen, joten voit aina palata ja leikata sen toisin.

Käynnistät Monologuen Omarchy-valikon kautta (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) tekee kuvia, videoklippejä ja kappaleita omalla koneellasi Omarchyn [paikallisilla malleilla](32-ai.md#local-models). Kuvaile kuva ja katso sen ilmestyvän, muuta sitä sitten sanomalla, minkä pitäisi muuttua.

![Fantasi näyttää luodun kuvan, aiemmat tulokset sivussa](images/guis-fantasi.webp)

Käynnistät Fantasin Omarchy-valikon kautta (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) soittaa loputonta musiikkia valitsemassasi tyylilajissa, paikallisen musiikkimallin omalla koneellasi tekemänä.

![Flowtunes soittaa lo-fi-kappaletta, aaltomuoto ja toiston ohjaimet näkyvissä](images/guis-flowtunes.webp)

Käynnistät Flowtunesin Omarchy-valikon kautta (`Super + Space`).

## Jakaminen ja viestintä

### LocalSend

[LocalSend](https://localsend.org/) antaa lähettää tiedostoja muihin samassa verkossa sovellusta käyttäviin laitteisiin, kuten Applen AirDrop. Se on kuitenkin monialustainen, joten voit lähettää tiedostoja Windowsin, macOS:n, Androidin, iOS:n ja tietenkin Linuxin välillä molempiin suuntiin.

Voit avata Share-valikon painamalla `Super + Ctrl + S` tai Omarchy-valikon kohdassa _Trigger > Share_. Se tarjoaa neljä vaihtoehtoa:

- **Clipboard** lähettää kopioimasi sisällön tekstitiedostona. Loistava tapa saada linkki tai tekstinpätkä puhelimeesi lähettämättä sähköpostia itsellesi.
- **File** avaa tiedostonvalitsimen, jossa voit valita useita kerralla.
- **Folder** lähettää kokonaisen hakemiston.
- **Receive** avaa varsinaisen LocalSend-sovelluksen, jotta toinen laite voi lähettää sinulle jotain.

Sama toimii päätteestä komennoilla `omarchy share clipboard`, `omarchy share file [path]` ja `omarchy share folder [path]`. Jätä polku pois, niin saat valitsimen.

Voit myös lähettää suoraan tiedostonhallinnasta: napsauta mitä tahansa valintaa hiiren oikealla painikkeella Filesissa ja jaa se LocalSendilla.

Omarchyn palomuuri on oletuksena suljettu lukuun ottamatta LocalSendin porttia, joten tämä toimii suoraan uudessa asennuksessa. Katso [tietoturva](49-security.md).

### Signal

[Signal](https://signal.org/) on päästä päähän salatun viestinnän pioneeri ja loistava viestintävaihtoehto kaikille, jotka eivät mieluummin kulje jonkin suuren teknologiakonglomeraatin kautta.

Käynnistät Signalin painamalla `Super + Shift + G`. Se ei kuulu perusasennukseen, joten kun painat sitä ensimmäisen kerran, Omarchy tarjoaa sen asentamista puolestasi (se on myös Omarchy-valikon kohdassa _Install > Service_).

## Apuohjelmat ja pelit

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) on Omarchyn oma laskin, joka avautuu kelluvassa ikkunassa.

Käynnistät Omacalcin painamalla `Super + Shift + Q` (tai laskinnäppäintä, jos näppäimistössäsi on sellainen).

### Aether

[Aether](https://github.com/bjarneo/aether) on teemasovellus, joka voi poimia värejä taustakuvasta ja muuttaa ne täydelliseksi, yhtenäiseksi teemaksi. Se on helpoin tapa [tehdä oma teemasi](43-making-your-own-theme.md).

Käynnistät Aetherin Omarchy-valikon kautta (`Super + Space`).

### Game Vibes

Game Vibes Omarchy-valikossa (`Super + Space`) on paikka, jossa Omarchyn pienet pelit asuvat. Jokainen on yksi verkkosivu, joka noudattaa teemaasi:

![Game Vibes -käynnistin, jossa Cards on valittuna ja lisää pelejä oikealla](images/guis-game-vibes.webp)

- **Checkmate** on 3D-shakkipeli ystävää tai sisäänrakennettua vastustajaa vastaan.
- **Cards** on Klondike-pasianssi.
- **Death Wish** on pikselintarkka tasohyppely, jossa on kymmenen piikkejä ja sahoja täynnä olevaa huonetta.
- **Neon Swarm** on arcade-räiskintäpeli.

Game Vibes avautuu koko näytössä: `Super + F` tekee siitä ikkunan ja `Super + W` sulkee sen.

| Näppäin | Toiminto |
| --- | --- |
| Nuolet ja `Return` | Valitse peli |
| `Esc` pelin aloitusnäytöstä tai `Q`, kun se on tauotettu | Palaa luetteloon |
| `N` luettelossa | Aloita uusi peli [agenttisi](32-ai.md) kanssa |
| `V` pelin kohdalla | Avaa se agenttikeskustelu vieressä ja jatka sen työstämistä reaaliajassa |

Agentilla tekemäsi pelit näkyvät myös täällä: valitse agenttipaneelissa _Make something cool > Game_ ja kuvaile peli, tai nimeä Game Vibesissa jo oleva peli jatkaaksesi sen työstämistä. Agentti kopioi sen polkuun `~/Games/vibes`, jossa se on sinun muutettavissasi, ja avaa sen, kun se on valmis. Voit tehdä kopion itse komennolla `omarchy games vibes copy <game>`.

Toisen jakama peli asennetaan kuten teema: valitse _Install > Gaming > Game Vibes_ ja liitä sen git-osoite tai aja `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ poistaa pelin taas, ja _Update > Game Vibes Games_ hakee uudet versiot. Pelit käyttävät Omarchyn mukana tulevaa three.js-kopiota, joten ne toimivat ilman yhteyttä.
