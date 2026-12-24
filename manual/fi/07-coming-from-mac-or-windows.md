# Kun tulet Macista tai Windowsista

Jos olet viettänyt vuosia macOS:n tai Windowsin parissa, sormesi osaavat sata asiaa, jotka aivosi ovat unohtaneet koskaan oppineensakaan. Tämä luku on käännöskerros: minne nuo vaistot menevät Omarchyssa. Ominaisuudet itsessään käsitellään perusteellisesti muualla. Tämä on vain kartta.

### Super on kaiken keskipiste

Kaikki Cmd:n tai Windows-näppäimen ympärille rakentunut lihasmuistisi siirtyy yhdelle näppäimelle: Super. Se on PC-näppäimistön Windows-näppäin, ja se on lähes jokaisen Omarchyn pikanäppäimen ankkuri.

Spotlight-, Raycast- tai Käynnistä-valikko-refleksistäsi tulee `Super + Space`. Se avaa Omarchy-valikon, josta käynnistät sovelluksia, muutat asetuksia, asennat ohjelmistoja, kaappaat näyttöä ja teet melkein kaiken muunkin. Ala kirjoittaa suodattaaksesi. `Super + Alt + Space` näyttää kaikki sovellukset yhdessä ruudukossa, kuten Launchpad tekee. Katso [ikkunat ja työtilat](08-navigation.md).

### Ei työpöytäkuvakkeita, ja telakka pysyy poissa tieltä

Työpöydällä ei ole järjesteltäviä kuvakkeita. Telakka on, mutta se piiloutuu, kun työtilassa on ikkuna, kunnes työnnät osoittimen sen ruudun reunaan (alareunaan, ellet siirrä sitä). Katso [telakka](08-navigation.md#the-dock).

Sovellukset käynnistyvät pikanäppäimellä tai valikosta: `Super + Return` päätteelle, `Super + Shift + Return` selaimelle ja `Super + K` listalle kaikesta, mitä on määritetty.

Ainoa pysyvä käyttöliittymän osa on [yläpalkki](09-the-top-bar.md), joka kattaa sen, mitä valikkopalkki, ilmoitusalue ja Ilmoituskeskus tekivät sinulle aiemmin. Lähes jokainen sen widget tekee jotakin vasemmalla, oikealla ja keskimmäisellä napsautuksella.

### Ikkunat sijoittuvat itse paikalleen

Suurin ajattelutavan muutos: et raahaa ikkunoita ympäriinsä etkä napsauta niitä ruudun puolikkaille. Avaa ikkuna, ja se ottaa koko ruudun. Avaa toinen, ja ne jakavat sen. Et koskaan kalastele ikkunaa toisen alta, koska ikkunat eivät mene päällekkäin.

Kun todella tarvitset kelluvan ikkunan, `Super + T` vaihtaa aktiivisen ikkunan pois laatoituksesta (ja takaisin). Mutta anna laatoitukselle ensin kunnon mahdollisuus. Se on koko jutun sydän. [Ikkunat ja työtilat](08-navigation.md) opastaa sinut sen läpi.

Työtilat tuntuvat tutuilta: ne ovat macOS:n Spaces tai Windowsin virtuaalityöpöydät, paitsi että todella käytät niitä, koska `Super + 1/2/3/4` hyppää suoraan yhteen ja `Super + Shift + 1/2/3/4` lähettää aktiivisen ikkunan sinne. Ei animaatioviivettä, vain välittömiä hyppyjä. Tämä tarkoittaa, ettet ehkä edes tarvitse useita näyttöjä, jos olit tottunut siihen aiemmin.

### Kopiointi ja liittäminen vain toimivat

Macilla sinulla oli Cmd + C kaikkialla. Windowsilla sinulla oli Ctrl + C kaikkialla, paitsi päätteessä, jossa se tappaa ohjelmasi. Omarchy antaa sinulle `Super + C`, `Super + X` ja `Super + V`, ja ne toimivat kaikkialla, myös päätteessä. Erillistä refleksiä ei tarvitse opetella komentotulkille.

Windows-väki: Win + V -leikepöytähistoriasi on näppäimillä `Super + Ctrl + V`, ja se säilyttää kuvia sekä tekstiä. Katso [leikepöytä](11-unified-clipboard-history.md).

### Käännöstaulukko

| Etsit tätä | Omarchyssa |
| ------------- | ---------- |
| Spotlight / Raycast / Käynnistä-valikko | `Super + Space`, Omarchy-valikko |
| AirDrop | LocalSend, näppäimillä `Super + Ctrl + S`. Katso [työpöytäsovellukset](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` tai `Print Screen`. Katso [kuvakaappaukset ja tallennus](14-screenshots-recording.md) |
| Näytön jakaminen puhelussa | Aloita se puhelusta ja valitse sitten näyttö, ikkuna tai alue. Katso [näytön jakaminen](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Tulostimet ja skannerit | _Print Settings_ sovellusruudukossa (`Super + Alt + Space`). Katso [miten lisään tulostimen?](51-faq.md#how-do-i-add-a-printer) |
| Ilmoituskeskus | Ilmoitushistoria näppäimillä `Super + Shift + Alt + ,` |
| Time Machine (järjestelmälle) | Automaattiset [järjestelmän tilannevedokset](48-system-snapshots.md) jokaisen päivityksen yhteydessä |
| App Store / asennusohjelman lataaminen | _Install_ valikossa tai `omarchy pkg add`. Katso [muut paketit](17-other-packages.md) |
| Järjestelmäasetukset / Ohjauspaneeli | _Setup_ valikossa, joka muokkaa tavallisia asetustiedostoja. Katso [dotfiles](44-dotfiles.md) |
| Finder / Resurssienhallinta | Files, näppäimillä `Super + Shift + F`. Katso [työpöytäsovellukset](20-guis.md#files) |
| Safari / Edge | Google Chrome näppäimillä `Super + Shift + Return`; valitse toinen kohdasta _Setup > Defaults > Browser_. Katso [selaimet](18-browsers.md) |
| Esikatselu / Kuvat | Omaview kuville, videolle ja musiikille, Document Viewer PDF-tiedostoille. Katso [työpöytäsovellukset](20-guis.md#omaview) |
| TextEdit / Muistio | Plain, näppäimillä `Super + Shift + N`; valitse toinen kohdasta _Setup > Defaults > Editor_ |

### Jotkin asiat todella ovat toisin

Monet asetukset ovat muokattavissa tekstitiedostoissa, eivät napsauteltavissa paneeleissa. Se kuulostaa alkeelliselta, kunnes tajuat, että se tarkoittaa, että jokainen säätö voidaan nähdä, kopioida seuraavalle koneellesi ja laittaa versionhallintaan. _Setup_-valikko pudottaa sinut suoraan oikeaan tiedostoon ja käynnistää uudelleen sen, mikä tarvitsee uudelleenkäynnistyksen, kun olet valmis.

Päivitykset tulevat yhden komennon kautta, _Update > Omarchy_, joka päivittää itse Omarchyn ja jokaisen järjestelmän paketin ja ottaa ensin tilannevedoksen. Ei yksittäisten sovellusten päivittäjiä, jotka nalkuttavat sinulle satunnaisesti. Katso [päivitykset](47-updates.md).

Ohjelmistot tulevat paketinhallinnasta, eivät ladatuista asennusohjelmista. Katso [muut paketit](17-other-packages.md).

Ja kun suljet ikkunan, sovellus todella sulkeutuu. Ei ole macOS:n välitilaa, jossa ohjelma jatkaa käynnissä ilman ikkunoita. `Super + W` (tai `Super + Q`, jos se on se sormimuisti, jonka kanssa saavuit) tarkoittaa poissa.

### Mac-laitteistolla

Omarchy toimii hyvin Intel-Maceissa ja M1-, M2- ja M3-Maceissa Omarchy for Apple Siliconin avulla. Katso [Mac-tuki](05-mac-support.md). Ja näppäimistö on sinulle ystävällinen: Omarchy ei määritä mitään uudelleen, ja Linux käsittelee Command-näppäintä Superina, joten Super on juuri siellä, missä Cmd aina oli. Peukalosi ei huomaa siirtoa.

### Anna sille kaksi viikkoa

Vaistot siirtyvät nopeammin kuin luuletkaan. Selaa [pikanäppäimet](10-hotkeys.md)-luku kerran läpi, ja aina kun et muista näppäinyhdistelmää, paina `Super + K`. Se näyttää ne kaikki sinulle. Se on ainoa pikanäppäin, joka sinun todella täytyy opetella ulkoa.
