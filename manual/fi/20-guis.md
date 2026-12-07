# Työpöytäsovellukset

Nämä ovat Omarchyn mukana tulevat graafiset sovellukset asioihin, joita et mieluummin tee päätteessä. Useimmat käynnistyvät Omarchy-valikosta (`Super + Space`, kirjoita sitten nimi), ja päivittäin käyttämilläsi on oma pikanäppäimensä. Selaimilla on [oma lukunsa](18-browsers.md), samoin [verkkosovelluksilla](19-web-apps.md) ja [päätesovelluksilla](29-tuis.md).

## Tiedostot ja levyt

### Files

Files (Folio) on graafinen tiedostonhallinta. `Super + Shift + F` avaa sen, ja `Super + Shift + Alt + F` avaa sen hakemistoon, jossa päätteesi parhaillaan on, mikä säästää paljon napsauttelua. `Ctrl + L` antaa kirjoittaa polun, ja `Space` tiedoston kohdalla näyttää siitä täysikokoisen esikatselun avaamatta sitä.

![Files näyttää Pictures-kansion sarakkeina, valitusta kuvasta esikatselu ja tiedot](images/guis-folio.webp)

Kytke USB-tikku tai SD-kortti, niin se liitetään automaattisesti, joten se vain ilmestyy sivupalkkiin. Kaikkeen vaativampaan — aseman alustamiseen, SMART-terveyden tarkistamiseen, osioiden luomiseen — käynnistä _Disks_ Omarchy-valikosta (`Super + Space`). SMART on aseman oma kuntoraportti.

Salattu asema pyytää salasanaansa, kun se kytketään. Jotta yksi avautuisi itsestään:

1. Lisää siihen avaintiedosto komennolla `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Etsi salatun osion UUID komennolla `lsblk -dno UUID /dev/sdX1`.
3. Sijoita avaintiedosto polkuun `~/.config/omarchy/drive-keys/<UUID>`, vain sinun luettavaksesi (`chmod 600`).

Jos tuo avaintiedosto puuttuu tai se hylätään, salasanaa kysytään tavalliseen tapaan.

Kaksoisnapsautus noudattaa järkeviä oletuksia: kuvat, videot ja musiikki avautuvat Omaviewissa, PDF:t Document Viewerissa, Markdown Omawriteissa ja pelkkä teksti editorissasi, Plain ellei valitse toista kohdassa _Setup > Defaults > Editor_.

#### Muut tietokoneet, verkkojaot ja puhelimet

[Tailscale](36-networking.md#tailscale)-verkossasi olevat koneet näkyvät Filesin sivupalkissa itsestään, ja ne avautuvat SFTP:n kautta. Se on helpoin tapa päästä omille tietokoneillesi.

Windows-jako tai NAS vaatii ensin yhden komennon päätteessä. Omarchyn mukana toimitetaan kaikki niiden liittämiseen tarvittava, mutta Filesissa ei ole sille painiketta:

```
gio mount smb://nas.local/photos
```

Se kysyy käyttäjänimeä ja salasanaa, jos jako ne haluaa. Jako näkyy sitten kansiona polussa `/run/user/$UID/gvfs/`, jonka voit avata Filesissa painamalla `Ctrl + L` ja kirjoittamalla tuon polun, ja kiinnittää näppäimillä `Ctrl + P`, jotta se on seuraavalla kerralla yhden napsautuksen päässä. NFS toimii samalla tavalla muodossa `nfs://server/path`. `gio mount -u smb://nas.local/photos` irrottaa sen.

Android-puhelin toimii samalla tavalla USB-kaapelilla. Aseta puhelin tilaan _File transfer_, kun se kysyy, mihin kaapelia käytetään, aja sitten `gio mount -li` nähdäksesi sen osoitteen (se alkaa `mtp://`), liitä se komennolla `gio mount`, niin sen tallennustila ilmestyy samaan kansioon.

iPhoneja ei tueta kaapelin kautta. Käytä sen sijaan [LocalSend](#localsend), joka toimii minkä tahansa samassa Wi-Fi-verkossa olevan puhelimen kanssa eikä tarvitse kaapelia lainkaan.

#### Tiedoston avaaminen eri sovelluksessa

Avaa yksi tiedosto muussa kuin oletussovelluksessa napsauttamalla sitä hiiren oikealla painikkeella Filesissa (tai paina `Alt + Enter`) ja valitse sen avaaminen toisella sovelluksella.

Selaimesi, päätteesi ja editorisi valitaan Omarchy-valikon kohdassa _Setup > Defaults_, ja jokainen sovellus noudattaa tuota valintaa.

Kaikille muille tiedostotyypeille vaihdat oletuksen päätteestä. Sano, että haluat PDF:ien avautuvan Chromessa Document Viewerin sijaan:

1. Kysy, minkä tyyppinen tiedosto on: `xdg-mime query filetype ~/Documents/report.pdf` vastaa `application/pdf`.
2. Etsi sovelluksen nimi: `ls /usr/share/applications ~/.local/share/applications` luettelee kaikki sovellukset `.desktop`-tiedostoina, ja Chromen tiedosto on `google-chrome.desktop`.
3. Yhdistä nämä kaksi: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` näyttää, mitä tällä hetkellä on asetettu.

### Disktree

Kun asema täyttyy eikä sinulla ole mitään käsitystä siitä, mikä sitä syö, käynnistä [Disktree](https://github.com/tobi/disktree) Omarchy-valikosta (`Super + Space`). Se näyttää kotihakemistostasi graafisen puukartan. Suuremmat lohkot vievät enemmän tilaa; kulje hakemistoissa näppäimistöllä tai hiirellä, merkitse poistettavat ja tarkista valintasi ennen kuin poistat mitään. Aja `disktree --disk` skannataksesi koko levyn.

## Kirjoittaminen ja toimisto

### Plain

[Plain](https://github.com/omacom/plain) on Omarchyn oma kuoleman yksinkertainen tekstieditori määritystiedostoille, tavallisilla näppäimillä kuten `Ctrl + S`, `Ctrl + Z` ja `Ctrl + F`. Se on oletuseditori uusissa asennuksissa, joten se avaa määritys- ja tekstitiedostot, ellet valitse toista kohdassa _Setup > Defaults > Editor_.

![Plain muokkaa Lua-määritystiedostoa, sivupalkissa tiedostoluettelo](images/guis-plain.webp)

Käynnistät Plainin näppäimillä `Super + Shift + N` tai nimellä _Text Editor_ Omarchy-valikon kautta (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) on Omarchyn oma kuoleman yksinkertainen Markdown-kirjoitussovellus. Ei holveja, ei lisäosia, vain sinä ja sanat.

Käynnistät Omawriten näppäimillä `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) on ilmainen ja erittäin laajennettava muistiinpanosovellus, joka käyttää tallennukseen yksinkertaisia Markdown-tiedostoja.

Obsidian on ilmainen kaikkiin tarkoituksiin, myös henkilökohtaiseen, kaupalliseen ja voittoa tavoittelemattomaan käyttöön. Se tarjoaa myös [kaupallisen lisäosan synkronointiin](https://obsidian.md/sync) iOS- ja Android-mobiilisovellusten kanssa (katso [hinnoittelu](https://obsidian.md/pricing)).

Käynnistät Obsidianin näppäimillä `Super + Shift + O`. Jotta se noudattaa Omarchy-teemaasi, valitse Omarchy-teema sovelluksessa kohdassa _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) on täydellinen toimistopaketti, jossa on tekstinkäsittely, taulukkolaskenta, esitykset, piirrossovellus ja paljon muuta. Se on yhteensopiva Microsoft Office -tiedostojen kanssa, joten tämä on erinomainen tapa pystyä avaamaan nuo Word-asiakirjat.

Käynnistät LibreOfficen Omarchy-valikon kautta (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) on Omarchyn oma esityssovellus. Esityksesi on yksi Markdown-tiedosto, jonka vieressä sen kuvat ja videot ovat: kirjoita jokainen dia elävän esikatselun alle, vedä diat järjestykseen, esitä sitten koko näytöllä tai vie PDF:ksi ja PowerPointiin. Se noudattaa jopa Omarchy-teemaasi.

![Hype muokkaa diaa, vasemmalla diojen pikkukuvat ja esikatselun alla dian Markdown](images/guis-hype.webp)

Käynnistät Hypen Omarchy-valikon kautta (`Super + Space`). Paina `?` sen sisällä nähdäksesi kaikki pikanäppäimet.

### Signed

[Signed](https://github.com/omacom/signed) on Omarchyn oma tapa allekirjoittaa PDF:iä ja täyttää niitä. Sijoita tallennettu allekirjoituksesi, tekstiä ja tämän päivän päivämäärä mihin tahansa sivulle, tallenna sitten allekirjoitettu kopio alkuperäisen viereen. Katso ohjeet kohdasta [PDF:ien täyttäminen](21-filling-out-pdfs.md).

![Signed, vuokrasopimus täytettynä päivämäärillä ja allekirjoituksella](images/guis-signed.webp)

Käynnistät Signedin Omarchy-valikon kautta (`Super + Space`), tai avaa PDF sillä tiedostonhallinnasta.

## Kuvat, video ja musiikki

### Omaview

[Omaview](https://github.com/omacom/omaview) on Omarchyn oma kuvankatselin ja mediasoitin: yksi ikkuna kuvillesi, videoillesi ja musiikillesi. Avaa kuva, niin nuolinäppäimet kulkevat sen kansion loput läpi, `N` ja `P` tekevät sen kaikelle, ja `Ctrl + M` näyttää koko kansion ruudukkona. Se näyttää myös HEIC-, AVIF- ja JPEG XL -kuvat, ja jatkaa pitkissä sisällöissä siitä, mihin jäit.

![Omaview näyttää kuvakansion pikkukuvien ruudukkona](images/guis-omaview.webp)

Paina `F` koko näyttöä varten, `E` muokataksesi kuvaa Omasnapissa tai trimmataaksesi videota Omacutissa, `Ctrl + P` tulostaaksesi kuvan ja `Delete` siirtääksesi tiedoston Trash-kansioon (`Ctrl + Z` tuo sen takaisin). Paina `?` sen sisällä nähdäksesi kaikki pikanäppäimet.

Käynnistät Omaviewin nimellä _Media Viewer_ Omarchy-valikon kautta (`Super + Space`), tai kaksoisnapsautat vain kuvaa, videota tai kappaletta tiedostonhallinnassa.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) on Omarchyn oma videotrimmeri. Kun sinun tarvitsee vain leikata leikkeen alku ja loppu pois, se voittaa täyden videoeditorin käynnistämisen.

Käynnistät Omacutin Omarchy-valikon kautta (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) on Omarchyn oma verkkokameratallennin. Valitse kamerasi ja mikrofonisi kerran, paina sitten `Space` tallentaaksesi ja uudelleen tauottaaksesi ja jatkaaksesi samaa otosta. Se tallentaa aina kamerasi korkeimmalla tarkkuudella, ja siinä on elävä mikrofonimittari, jotta voit tarkistaa tasosi ennen aloittamista.

Pysäytä otos, niin se avautuu heti sisäänrakennetussa editorissa. Kaksoisnapsauta leikettä jakaaksesi sen, vedä kahvoista trimmataaksesi jokaisen palan ja poista osat, joita et halua. Tallenna se sitten MP4:nä. Alkuperäinen tallenteesi säilytetään, kunnes hylkäät sen, joten voit aina palata ja leikata sen toisin.

Käynnistät Monologuen Omarchy-valikon kautta (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) on perustason kuvanmuokkaustyökalu, joka sopii erinomaisesti rajaamiseen, koon muuttamiseen ja muuhun perusmuokkaukseen. Älä vain odota Photoshop-vaihtoehtoa. Mutta siinä on silti Magic Wand ja tasot!

Käynnistät Pintan Omarchy-valikon kautta (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) tekee kuvia, videoleikkeitä ja kappaleita omalla koneellasi Omarchyn [paikallisilla malleilla](32-ai.md#local-models). Kuvaile kuva ja katso sen ilmestyvän, muuta sitä sitten kertomalla, minkä pitäisi muuttua.

![Fantasi näyttää luodun kuvan, aiemmat tulokset sivussa](images/guis-fantasi.webp)

Käynnistät Fantasin Omarchy-valikon kautta (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) soittaa loputonta musiikkia valitsemassasi lajityypissä, paikallisen musiikkimallin omalla koneellasi tekemänä.

![Flowtunes soittaa lo-fi-kappaletta, näkyvissä aaltomuoto ja toisto-ohjaimet](images/guis-flowtunes.webp)

Käynnistät Flowtunesin Omarchy-valikon kautta (`Super + Space`).

## Jakaminen ja viestintä

### LocalSend

[LocalSend](https://localsend.org/) antaa lähettää tiedostoja muille samassa verkossa sovellusta käyttäville laitteille, kuten Applen AirDrop. Se on kuitenkin alustariippumaton, joten voit lähettää tiedostoja Windowsiin, macOS:ään, Androidiin, iOS:ään ja tietysti Linuxiin ja niistä pois.

Voit avata Share-valikon näppäimillä `Super + Ctrl + S` tai Omarchy-valikon kohdasta _Trigger > Share_. Se antaa neljä vaihtoehtoa:

- **Clipboard** lähettää kaiken kopioimasi tekstitiedostona. Erinomainen linkin tai pätkän saamiseen puhelimeesi ilman, että lähetät sähköpostia itsellesi.
- **File** avaa tiedostonvalitsimen, jossa voit valita useita kerralla.
- **Folder** lähettää kokonaisen hakemiston.
- **Receive** avaa varsinaisen LocalSendin, jotta toinen laite voi lähettää sinulle jotakin.

Sama toimii päätteestä komennoilla `omarchy share clipboard`, `omarchy share file [path]` ja `omarchy share folder [path]`. Jätä polku pois, niin saat valitsimen.

Voit myös lähettää suoraan tiedostonhallinnasta: napsauta mitä tahansa valintaa Filesissa hiiren oikealla painikkeella ja jaa se LocalSendilla.

Omarchyn palomuuri on oletuksena suljettu LocalSendin porttia lukuun ottamatta, joten tämä toimii heti tuoreessa asennuksessa. Katso [tietoturva](49-security.md).

### Signal

[Signal](https://signal.org/) on päästä päähän -salatun viestinnän pioneeri ja erinomainen viestintävaihtoehto kaikille, jotka mieluummin eivät kulkisi yhden suuren teknologiakonglomeraatin kautta.

Käynnistät Signalin näppäimillä `Super + Shift + G`. Se ei ole osa perusasennusta, joten ensimmäisellä kerralla, kun painat sitä, Omarchy tarjoaa sen asentamista puolestasi (se on myös Omarchy-valikon kohdassa _Install > Service_).

## Apuohjelmat ja pelit

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) on Omarchyn oma laskin, joka avautuu kelluvassa ikkunassa.

Käynnistät Omacalcin näppäimillä `Super + Shift + Q` (tai laskinnäppäimellä, jos näppäimistössäsi on sellainen).

### Aether

[Aether](https://github.com/bjarneo/aether) on teemasovellus, joka osaa poimia värejä taustakuvasta ja muuttaa ne täydelliseksi, yhtenäiseksi teemaksi. Se on helpoin tapa [tehdä oma teemasi](43-making-your-own-theme.md).

Käynnistät Aetherin Omarchy-valikon kautta (`Super + Space`).

### Game Vibes

Game Vibes Omarchy-valikossa (`Super + Space`) on paikka, jossa Omarchyn pienet pelit asuvat. Jokainen on yksi verkkosivu, joka noudattaa teemaasi:

![Game Vibes -käynnistin, Cards valittuna ja lisää pelejä oikealla](images/guis-game-vibes.webp)

- **Checkmate** on 3D-shakkipeli ystävää tai sisäänrakennettua vastustajaa vastaan.
- **Cards** on Klondike-pasianssi.
- **Death Wish** on pikselintarkka tasohyppely, jossa on kymmenen huonetta täynnä piikkejä ja sahoja.
- **Neon Swarm** on arcade-räiskintä.

Game Vibes avautuu koko näytöllä: `Super + F` tekee siitä ikkunan, ja `Super + W` sulkee sen.

| Näppäin | Toiminto |
| --- | --- |
| Nuolet ja `Return` | Valitse peli |
| `Esc` pelin aloitusnäytöltä tai `Q`, kun se on tauotettu | Palaa luetteloon |
| `N` luettelossa | Aloita uusi peli [agenttisi](32-ai.md) kanssa |
| `V` pelin kohdalla | Avaa se agenttikeskustelu vieressä ja jatka sen työstämistä livenä |

Agentilla tekemäsi pelit näkyvät myös täällä: valitse agenttipaneelista _Make something cool > Game_ ja kuvaile peli, tai nimeä Game Vibesissa jo oleva peli jatkaaksesi sen työstämistä. Agentti kopioi sen polkuun `~/Games/vibes`, jossa se on sinun muutettavissasi, ja avaa sen, kun se on valmis. Voit tehdä tuon kopion itse komennolla `omarchy games vibes copy <game>`.

Toisen jakama peli asentuu kuten teema: valitse _Install > Gaming > Game Vibes_ ja liitä sen git-osoite, tai aja `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ poistaa yhden taas, ja _Update > Game Vibes Games_ hakee uudet versiot. Pelit käyttävät Omarchyn mukana tulevaa three.js-kopiota, joten ne toimivat ilman yhteyttä.
