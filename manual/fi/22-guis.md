# Graafiset sovellukset

## Files

Files (Folio) on graafinen tiedostonhallinta. `Super + Shift + F` avaa sen, ja `Super + Shift + Alt + F` avaa sen hakemistossa, jossa päätteesi parhaillaan on, mikä säästää paljolta klikkailulta. `Ctrl + L` antaa kirjoittaa polun, ja `Space` minkä tahansa tiedoston kohdalla näyttää sen esikatseluna täysikokoisena avaamatta sitä.

Liitä USB-tikku tai SD-kortti, niin se liitetään automaattisesti, joten se vain ilmestyy sivupalkkiin. Vaativampiin hommiin — aseman alustamiseen, SMART-kunnon tarkistamiseen, osioiden luomiseen — käynnistä _Disks_ sovelluskäynnistimestä (`Super + Space`).

Salattu asema pyytää salasanaansa, kun se liitetään. Jos haluat sellaisen avautuvan itsestään, lisää siihen avaintiedosto komennolla `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` ja sijoita kyseinen avaintiedosto osoitteeseen `~/.config/omarchy/drive-keys/<UUID>`, nimettynä sillä UUID:llä, jonka `lsblk -dno UUID /dev/sdX1` tulostaa salatulle osiolle, ja vain sinun luettavissasi (`chmod 600`). Jos kyseinen avaintiedosto puuttuu tai se torjutaan, sinulta pyydetään salasanaa tavalliseen tapaan.

Kaksoisnapsautus noudattaa järkeviä oletuksia: kuvat, videot ja musiikki avautuvat Omaviewissa, PDF:t Document Viewerissa, Markdown Omawriteissa ja pelkkä teksti editorissasi, Plainissa, ellet valitse toista kohdassa _Setup > Defaults > Editor_.

## Disktree

Kun asema täyttyy etkä tiedä yhtään, mikä sitä syö, käynnistä [Disktree](https://github.com/tobi/disktree) sovelluskäynnistimestä (`Super + Space`). Se näyttää kotihakemistostasi graafisen puukartan. Suuremmat lohkot vievät enemmän tilaa; kulje hakemistoissa näppäimistöllä tai hiirellä, merkitse poistettavat ja tarkista valintasi ennen kuin poistat mitään. Suorita `disktree --disk` skannataksesi koko levyn.

## Obsidian

[Obsidian](https://obsidian.md/) on ilmainen ja erittäin laajennettava muistiinpanosovellus, joka käyttää tallennukseen yksinkertaisia Markdown-tiedostoja.

Obsidian on ilmainen kaikkiin tarkoituksiin, myös henkilökohtaiseen, kaupalliseen ja voittoa tavoittelemattomaan käyttöön.

Obsidian tarjoaa myös [kaupallisen lisäosan synkronointiin](https://obsidian.md/sync) iOS:n ja Androidin mobiilisovellusten kanssa. (https://obsidian.md/pricing).

Käynnistät Obsidianin näppäimillä `Super + Shift + O`. Teemojen synkronoinnin käyttämiseksi sinun on valittava `Omarchy`-teema asetuksista.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) on Omarchyn oma äärimmäisen yksinkertainen Markdown-kirjoitussovellus. Ei holveja, ei lisäosia, vain sinä ja sanat.

Käynnistät Omawriten näppäimillä `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) on Omarchyn oma äärimmäisen yksinkertainen tekstieditori asetustiedostoille, tavallisilla näppäimillä kuten `Ctrl + S`, `Ctrl + Z` ja `Ctrl + F`. Se on oletuseditori uusissa asennuksissa, joten se avaa asetus- ja tekstitiedostot, ellet valitse toista kohdassa _Setup > Defaults > Editor_.

Käynnistät Plainin näppäimillä `Super + Shift + N` tai nimellä _Text Editor_ sovelluskäynnistimen kautta (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) tekee kuvia, videoleikkeitä ja kappaleita omalla koneellasi Omarchyn [paikallisilla malleilla](17-ai.md#local-models). Kuvaile kuva ja katso sen ilmestyvän, ja muuta sitä sitten sanomalla, minkä pitäisi muuttua.

Käynnistät Fantasin sovelluskäynnistimen kautta (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) soittaa loputonta musiikkia valitsemassasi genressä, paikallisen musiikkimallin omalla koneellasi tekemänä.

Käynnistät Flowtunesin sovelluskäynnistimen kautta (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) on peruskuvankäsittelytyökalu, joka sopii loistavasti rajaamiseen, koon muuttamiseen ja muuhun perusmuokkaukseen. Älä vain odota sen korvaavan Photoshopia. Mutta on siinä silti Magic Wand ja tasot!

Käynnistät Pintan sovelluskäynnistimen kautta (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) on teemasovellus, joka osaa poimia värejä taustakuvasta ja tehdä niistä täydellisen, yhtenäisen teeman. Se on helpoin tapa [tehdä oma teemasi](43-making-your-own-theme.md).

Käynnistät Aetherin sovelluskäynnistimen kautta (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) antaa lähettää tiedostoja muille samassa verkossa sovellusta käyttäville laitteille, kuten Applen AirDrop. Se on kuitenkin monialustainen, joten voit lähettää tiedostoja Windowsiin, macOS:ään, Androidiin, iOS:ään ja tietysti Linuxiin ja niistä pois.

Voit avata Share-valikon näppäimillä `Super + Ctrl + S` tai Omarchy-valikossa kohdasta _Trigger > Share_. Se antaa sinulle neljä vaihtoehtoa:

- **Clipboard** lähettää kopioimasi sisällön tekstitiedostona. Loistava tapa saada linkki tai koodinpätkä puhelimeesi lähettämättä itsellesi sähköpostia.
- **File** avaa tiedostonvalitsimen, jossa voit valita useita kerralla.
- **Folder** lähettää kokonaisen hakemiston.
- **Receive** avaa varsinaisen LocalSendin, jotta toinen laite voi lähettää sinulle jotain.

Sama toimii päätteestä komennoilla `omarchy share clipboard`, `omarchy share file [path]` ja `omarchy share folder [path]`. Jätä polku pois, niin saat valitsimen.

Voit lähettää myös suoraan tiedostonhallinnasta: napsauta mitä tahansa valintaa Filesissa hiiren oikealla painikkeella ja jaa se LocalSendilla.

Omarchyn palomuuri on oletuksena suljettu lukuun ottamatta LocalSendin porttia, joten tämä toimii heti tuoreessa asennuksessa. Katso [tietoturva](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) on täydellinen toimistopaketti, jossa on tekstinkäsittely, taulukkolaskenta, esitykset, piirrossovellus ja paljon muuta. Se on yhteensopiva Microsoft Officen tiedostojen kanssa, joten tämä on loistava tapa pystyä avaamaan nuo Word-asiakirjat.

Käynnistät LibreOfficen sovelluskäynnistimen kautta (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) on Omarchyn oma äärimmäisen yksinkertainen esityssovellus. Esityksesi on yksi Markdown-tiedosto, jonka kuvat ja videot ovat sen vieressä: kirjoita jokainen dia elävän esikatselun alle, vedä diat järjestykseen ja esitä sitten koko näytöllä tai vie PDF:ksi ja PowerPointiin. Se nappaa jopa Omarchy-teemasi.

Käynnistät Hypen sovelluskäynnistimen kautta (`Super + Space`). Paina `?` sen sisällä nähdäksesi kaikki pikanäppäimet.

## Signed

[Signed](https://github.com/omacom/signed) on Omarchyn oma äärimmäisen yksinkertainen tapa allekirjoittaa PDF-tiedostoja ja täyttää niitä. Sijoita tallennettu allekirjoituksesi, tekstiä ja tämän päivän päivämäärä minne tahansa sivulle ja tallenna sitten allekirjoitettu kopio alkuperäisen viereen. Katso ohjeet kohdasta [PDF-tiedostojen täyttäminen](27-filling-out-pdfs.md).

Käynnistät Signedin sovelluskäynnistimen kautta (`Super + Space`) tai avaat PDF:n sillä tiedostonhallinnasta.

## Game Vibes

Game Vibes sovelluskäynnistimessä (`Super + Space`) on paikka, jossa Omarchyn pienet pelit asuvat: Checkmate, 3D-shakkipeli ystävää tai sisäänrakennettua vastustajaa vastaan; Cards, Klondike-pasianssi; Death Wish, pikselintarkka tasohyppely, jossa on kymmenen piikkejä ja sahoja täynnä olevaa huonetta; ja Neon Swarm, arcade-räiskintä. Jokainen on yksi verkkosivu, joka noudattaa teemaasi. Valitse yksi nuolinäppäimillä ja `Enter`illä ja palaa luetteloon painamalla `Esc` pelin otsikkonäkymästä tai `Q`, kun se on tauotettu. Se avautuu koko näytöllä: `Super + F` tekee siitä ikkunan ja `Super + W` sulkee sen. Paina luettelossa `N` aloittaaksesi uuden pelin agenttisi kanssa tai `V` pelin kohdalla avataksesi sen agenttikeskustelu vierellään ja jatkaaksesi sen työstämistä livenä.

Myös agentin kanssa tekemäsi pelit näkyvät täällä: valitse agenttipaneelissa _Make something cool → Game_ ja kuvaile peli, tai nimeä Game Vibesissa jo oleva peli jatkaaksesi sen työstämistä. Agentti kopioi sen kansioon `~/Games/vibes`, jossa se on sinun muutettavissasi, ja avaa sen, kun se on valmis. Voit tehdä kyseisen kopion itse komennolla `omarchy games vibes copy <game>`. Jonkun toisen jakama peli asentuu kuin teema: valitse _Install > Gaming > Game Vibes_ ja liitä sen git-osoite, tai suorita `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ poistaa pelin taas, ja _Update > Game Vibes Games_ hakee uudet versiot. Pelit käyttävät Omarchyn mukana tulevaa three.js-kopiota, joten ne toimivat ilman yhteyttä.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) on Omarchyn oma äärimmäisen yksinkertainen laskin, joka avautuu kelluvassa ikkunassa.

Käynnistät Omacalcin näppäimillä `Super + Shift + Q` (tai laskinnäppäimellä, jos näppäimistössäsi on sellainen).

## Signal

[Signal](https://signal.org/) on E2E-salatun viestinnän pioneeri ja loistava viestintävaihtoehto kaikille, jotka eivät mielellään kulkisi yhden suuren teknologiajätin kautta.

Käynnistät Signalin näppäimillä `Super + Shift + G`. Se ei ole osa perusasennusta, joten ensimmäisellä kerralla, kun painat sitä, Omarchy tarjoaa sen asentamista puolestasi (se on myös Omarchy-valikossa kohdassa _Install > Service_). 

## Omaview

[Omaview](https://github.com/omacom/omaview) on Omarchyn oma äärimmäisen yksinkertainen kuvankatselin ja mediasoitin: yksi ikkuna valokuvillesi, videoillesi ja musiikillesi. Avaa valokuva, niin nuolinäppäimet kulkevat sen kansion muiden tiedostojen läpi, `N` ja `P` tekevät sen kaikelle, ja `Ctrl + M` näyttää koko kansion ruudukkona. Se näyttää myös HEIC-, AVIF- ja JPEG XL -valokuvia ja jatkaa siitä, mihin jäit missä tahansa pitkässä sisällössä.

Paina `F` koko näyttöön, `E` muokataksesi kuvaa Omasnapissa tai leikataksesi videota Omacutissa, `Ctrl + P` tulostaaksesi kuvan ja `Delete` siirtääksesi tiedoston roskakoriin (`Ctrl + Z` tuo sen takaisin). Paina `?` sen sisällä nähdäksesi kaikki pikanäppäimet.

Käynnistät Omaviewin nimellä _Media Viewer_ sovelluskäynnistimen kautta (`Super + Space`) tai vain kaksoisnapsautat kuvaa, videota tai kappaletta tiedostonhallinnassa.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) on Omarchyn oma äärimmäisen yksinkertainen videonleikkaaja. Kun tarvitset vain leikata leikkeen alun ja lopun pois, se voittaa täyden videoeditorin käynnistämisen.

Käynnistät Omacutin sovelluskäynnistimen kautta (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) on Omarchyn oma äärimmäisen yksinkertainen verkkokameratallennin. Valitse kamerasi ja mikrofonisi kerran, paina sitten `Space` tallentaaksesi ja uudelleen tauottaaksesi ja jatkaaksesi samaa otosta. Se tallentaa aina kamerasi korkeimmalla tarkkuudella, ja siinä on elävä mikrofonimittari, jotta voit tarkistaa tasosi ennen aloittamista.

Lopeta otos, niin se avautuu heti sisäänrakennetussa editorissa. Kaksoisnapsauta leikettä jakaaksesi sen, vedä kahvoja leikataksesi jokaisen palan ja poista osat, joita et halua. Tallenna se sitten MP4:nä. Alkuperäinen tallenteesi säilytetään, kunnes hylkäät sen, joten voit aina palata ja leikata sen toisin.

Käynnistät Monologuen sovelluskäynnistimen kautta (`Super + Space`).
