# Ikkunat ja työtilat

Omarchy on laatoittava työpöytäympäristö: ikkunat järjestyvät täyttämään näytön sen sijaan, että ne olisivat päällekkäin, ja siirryt niiden välillä, ja työtilojen (virtuaalisten työpöytien) välillä, näppäimistöllä. Kaikki Omarchyssa tapahtuu näppäimistön kautta. _KAIKKI!_

Kun järjestelmä käynnistyy ensimmäisen kerran, saat tyhjän työtilan, jossa ovat yläpalkki ja dock, ja voit napsauttaa sovellusta dockissa tai Omarchy-logoa yläpalkissa. Mutta nopea tapa on painaa `Super + Space`, jolloin Omarchy-valikko tulee esiin, ja sieltä voit tehdä melkein kaiken.

![Tyhjä työtila, yläpalkki ylhäällä ja kiinnitettyjen sovellusten dock alhaalla](images/navigation-dock.webp)

Mutta Omarchy-valikkoa ei ole edes tarkoitettu järjestelmän pääasialliseksi käyttötavaksi suurimman osan ajasta. Pääset vieläkin nopeammin! Kaikki tärkeimmät sovellukset on sidottu suoraan yksittäisiin pikanäppäimiin. Käynnistät päätteen näppäimillä `Super + Return` ja selaimen näppäimillä `Super + Shift + Return`. Kokeile tehdä toinen toisensa jälkeen, niin näet Hyprlandin laatoituksen taian toiminnassa:

![Selain ja pääte laatoitettuna vierekkäin](images/navigation-browser-terminal.webp)

Sitten voit painaa `Super + J` pinotaksesi ne päällekkäin sen sijaan, että ne olisivat vierekkäin:

![Selain pinottuna päätteen päälle](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin asentoihinsa. Kokeile sitten `Super + Shift + Arrow Right` selaimessa ollessasi vaihtaaksesi ikkunat keskenään.

Kokeile nyt `Super + Shift + T` käynnistääksesi Activity Monitorin. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi vetää, ja painikkeet sen pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä tahansa se onkin. Voit laatoittaa sen sen laatoituspainikkeella tai näppäimillä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan, koska laatoitetulla ikkunalla ei ole otsikkopalkkia). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Sinulla on siisti neljän ikkunan kokoonpano:

![Neljä laatoitettua ikkunaa: selain, pääte, Activity Monitor ja tiedostonhallinta](images/navigation-fourway-tiling.webp)

### Liikkuminen

Nämä ovat pikanäppäimet, joita käytät koko päivän. Koko luettelo on kohdassa [pikanäppäimet](10-hotkeys.md), ja `Super + K` näyttää sen näytöllä.

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Arrow` | Siirrä kohdistus siihen suuntaan olevaan ikkunaan. Kohdistin siirtyy sen keskelle, ja näytön reunalla kohdistus jatkuu sillä puolella olevalle näytölle |
| `Super + Shift + Arrow` | Vaihda ikkuna siihen suuntaan olevan ikkunan kanssa |
| `Super + 2` | Siirry toiseen työtilaan |
| `Super + Shift + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan (`Super + Shift + 1` siirtää sen takaisin) |
| `Super + Shift + Alt + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan vaihtamatta siihen |
| `Super + W` tai `Super + Q` | Sulje ikkuna |
| `Ctrl + Alt + Delete` | Sulje kaikki ikkunat |
| `Super + F` | Koko näyttö |
| `Super + Alt + F` | Koko leveys, yläpalkki säilyttäen |
| `Super + Ctrl + F` | Koko näyttö ikkunan sisällä (sopii hyvin YouTubeen!) |

Jos pidät `Super`-näppäintä painettuna ja napsautat ikkunaa hiirellä, voit järjestää uudelleen, missä se sijaitsee. Jos pidät `Super`-näppäintä painettuna ja käytät hiiren oikeaa painiketta, voit muuttaa ikkunan kokoa vapaasti.

### Useampi kuin yksi näyttö

Useammalla kuin yhdellä näytöllä jokaisella näytöllä on omat työtilansa 1–10, ja jokaisen näytön yläpalkki näyttää sen omat työtilat ja sen, jota se parhaillaan näyttää.

- `Super + 2` siirtyy sillä näytöllä, jolla olet, olevaan toiseen työtilaan.
- `Super + Tab` kiertää sillä näytöllä, jolla olet, olevien työtilojen läpi.
- `Super + Shift + Ctrl + Arrows` siirtää ikkunan, jossa olet, siihen suuntaan olevalle näytölle, sen näyttämään työtilaan.
- `Super + Shift + Alt + Arrows` siirtää työtilan, jossa olet, siihen suuntaan olevalle näytölle, jossa se saa saman numeron, jos se on vapaana.

Näyttö säilyttää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin, numeroituna sen jo olemassa olevien jälkeen, ja palaavat vanhoihin numeroihinsa, kun näyttö palaa.

### Dwindle vastaan vierivä asettelu

Omarchyn oletusasettelua kutsutaan nimellä dwindle. Se pitää kaikki yhdessä työtilassa avaamasi ikkunat näkyvissä koko ajan, vaikka sen pitäisi pienentää niitä.

![Dwindle-asettelu, jossa kolme ikkunaa jakaa yhden työtilan](images/navigation-dwindle-layout.webp)

Mutta voit myös valita muuttaa työtilan vieriväksi asetteluksi, jossa ikkunat ovat rivissä vierekkäin, näytön näkyvän reunan ulkopuolelle asti. Tai voit tehdä siitä kelluvan, jossa ikkunat ovat vapaasti päällekkäin ja sijoitat ne itse.

![Vierivä asettelu, jossa on kaksi täyskorkeaa ikkunaa ja ilmoitus, että työtilan asetteluksi on asetettu vierivä](images/navigation-scrolling-layout.webp)

`Super + L` -näppäinten painaminen tekee yksittäisestä työtilasta kelluvan, niiden painaminen uudelleen tekee siitä vierivän, ja kolmas painallus palauttaa sen dwindleen. `Super + Alt + L` käy ne läpi toiseen suuntaan.

Yläpalkki merkitsee työtilan, jossa olet, sen asettelulla: neliö dwindlelle, kolmio kelluvalle ja ympyrä vierivälle. Myös sen merkin napsauttaminen kiertää asettelua, samoin kuin näyttönäppäin kannettavissa, joissa sellainen on.

Valinta on työtilakohtainen, ja se pysyy. Voit siis pitää työtilan 1 dwindlessä selaamista varten ja työtilan 2 vierivänä koodia varten, ja ne palaavat sellaisina uudelleenkäynnistyksen jälkeen.

Ikkuna, joka kelluu muutenkin (sellainen, jonka ponnautit ulos näppäimillä `Super + T`, tai sovellus, joka avautuu aina kelluvana), pysyy kelluvana, kun työtila palaa laatoitukseen.

### Oletusasettelu

Uudet työtilat, ja kaikki, joille et ole antanut omaa asetteluaan näppäimillä `Super + L`, käyttävät oletusasettelua. Valitse se kohdasta _Ulkoasu > Työtilan asettelu_: Laatoitus, Kelluva tai Vierivä. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

Oletuksen muuttaminen palauttaa jokaisen ikkunattoman työtilan siihen, kun taas työtila, jossa on ikkunoita, säilyttää nykyisen asettelunsa. Dockiin pienennetty ikkuna lasketaan edelleen ikkunaksi työtilassa, josta se lähti.

### Kelluvat työtilat

Kelluva työtila toimii kuin perinteinen työpöytä: ikkunat ovat päällekkäin, ja siirrät ja mitoitat ne itse. Jokainen ikkuna saa teemasi väreissä olevan otsikkopalkin, jossa on painikkeet pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen.

![Kelluva työtila, jossa on päällekkäisiä ikkunoita, joista jokaisessa on otsikkopalkki ja pienennä-, suurenna-, laatoita- ja sulje-painikkeet](images/navigation-floating-workspace.webp)

- Tuo ikkuna eteen napsauttamalla sitä.
- Muuta sen kokoa mistä tahansa reunasta tai kulmasta.
- Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan niin, että yläpalkki pysyy näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin.
- `Super + M` pienentää myös kohdistetun ikkunan. Pienennetty ikkuna odottaa dockissa; tuo se takaisin napsauttamalla sen sovellusta.

Chrome ja muut Chromium-pohjaiset selaimet saavat saman otsikkopalkin, koska Omarchy asettaa ne käyttämään järjestelmän otsikkopalkkia. Selain, jonka olet vaihtanut takaisin käyttämään omaa kehystään, ohittaa otsikkopalkin ja käyttää sen sijaan omaa otsakettaan; `Super + Alt + F` suurentaa sen, ja `Super + M` pienentää sen.

### Dock

Jokaisessa työtilassa on dock, jossa ovat kiinnittämäsi sovellukset, kaikki käynnissä olevat, ja sovelluspainike, joka avaa ruudukon jokaisesta sovelluksesta. `Super + Alt + Space` ja Omarchy-valikon _Sovellukset_ avaavat myös sen ruudukon. Dock pysyy esillä, kun työtila on tyhjä, ja kun työtilassa on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Koko näytön ikkuna piilottaa sen kokonaan.

![Dock kahden laatoitetun ikkunan päällä, tiedostonhallinta ja Neovim](images/navigation-dock-windows.webp)

![Sovellusruudukko, jossa on hakukenttä ja kuvake jokaiselle asennetulle sovellukselle](images/navigation-apps-grid.webp)

| Tee näin | Tähän |
| --- | --- |
| Napsauta sovellusta | Avaa se tai tuo sen ikkuna eteen. Napsauta uudelleen kiertääksesi sen ikkunoiden läpi |
| Keskinapsauta sovellusta | Avaa uusi ikkuna |
| Napsauta sovellusta hiiren oikealla painikkeella | Pidä se dockissa, poista se sieltä tai lopeta se |
| Vedä kuvaketta dockia pitkin | Siirrä se. Käynnissä olevan sovelluksen vetäminen muiden joukkoon pitää sen siellä |
| Vedä sovelluspainiketta kohti näytön toista reunaa | Siirrä dock sinne |
| Napsauta sovelluspainiketta hiiren oikealla painikkeella | Aseta _Sijainti_, _Asettelu_, _Näkyvyys_ ja _Tausta_ |
| Napsauta sovellusta ruudukossa hiiren oikealla painikkeella tai paina `Delete` | Poista sen asennus |

Muutama sovellus vastaa napsautukseen eri tavalla. Files tuo takaisin vain ikkunan työtilasta, jossa olet, ja avaa muuten uuden. Terminal ja Agent käynnistävät aina toisen ikkunan, mutta pienennetty ikkuna palaa ensin. Sovellukset, jotka pidät dockissa, ovat haalistuneita, kun ne eivät ole käynnissä.

Sovelluspainikkeen valikko, Omarchy-valikon _Ulkoasu_ ja päätteen komennot muuttavat kaikki samoja asetuksia:

| Asetus | Mitä se tekee | Omarchy-valikossa | Päätteestä |
| --- | --- | --- | --- |
| _Sijainti_ | Valitsee näytön reunan, jolla dock sijaitsee | _Ulkoasu > Dock > Dockin sijainti_ | `omarchy dock position left` |
| _Asettelu_ | Asettaa [oletusasettelun](#the-default-layout) | _Ulkoasu > Työtilan asettelu_ | `omarchy hyprland workspace layout default scrolling` |
| _Näkyvyys_ | Pitää dockin aina päällä, saa ensimmäisen sovelluksen piilottamaan sen tai pitää sen aina piilotettuna | _Ulkoasu > Dock > Dockin näkyvyys_ | `omarchy dock visibility always` |
| _Tausta_ | Pitää kuvakkeet aina _Glassy_ tai _Clear_ | _Ulkoasu > Dock > Dockin tausta_ | `omarchy dock background glassy` |

Ellet aseta taustaa, kuvakkeet seisovat paljaina tyhjässä työtilassa ja lasisella hyllyllä, joka sumentaa sen, mitä niiden takana on, kun työtilassa on ikkuna.

Sammuttaaksesi dockin käytä kohtaa _Ulkoasu > Dock > Dockin näkyvyys > Poista dock käytöstä_ tai komentoa `omarchy dock visibility off`.

### Ikkunoiden ryhmittely

Ryhmä on useita ikkunoita, jotka jakavat yhden laatan, kuten välilehdet. Ryhmittelet ikkunoita näppäimillä `Super + G`. Kun olet ryhmässä, jokainen ikkuna, jonka käynnistät sen ollessa aktiivinen, kuuluu ryhmään. Voit siirtyä näiden ryhmiteltyjen ikkunoiden välillä näppäimillä `Super + Ctrl + Arrow Left/Right` tai `Super + Alt + 1/2/3/4` siirtyäksesi suoraan ryhmiteltyihin ikkunoihin järjestyksessä.

Voit siirtää ikkunan pois ryhmästä näppäimillä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolella olevia ikkunoita siihen näppäimillä `Super + Alt + Arrows`.

### Ikkunoiden ponnauttaminen ulos

Voit ponnauttaa ikkunan ulos sen työtilavarauksesta näppäimillä `Super + O`. Se kiinnittää sen kelluvana ikkunana, joka seuraa sinua mihin tahansa työtilaan siirrytkin. Mahtavaa videosoittimille ja vastaaville.

![Activity Monitor ponnautettuna ulos ja kellumassa kahden laatoitetun ikkunan päällä](images/navigation-popped-window.webp)

### Scratchpad-työtila

On olemassa erityinen koko näytön scratchpad-työtila, joka asettuu päällekkäin sen työtilan kanssa, jossa parhaillaan olet. Pääset siihen, mitä siellä on, näppäimillä `Super + S`, ja sijoitat ikkunoita sinne näppäimillä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyisestä työtilasta.

### Quake-konsoli

Lopuksi on puolen korkeuden Quake-konsoli, joka putoaa alas sen työtilan päälle, jossa parhaillaan olet. Vaihda se päälle ja pois näppäimillä `Super + the key above Tab` (grave yhdysvaltalaisissa asetteluissa) ja sijoita ikkuna sinne näppäimillä `Super + Shift + the key above Tab`.

Ensimmäisellä kerralla, kun se avautuu, se käynnistää oletus[agenttisi](32-ai.md) tai pyytää sinua valitsemaan sellaisen, ellet ole vielä valinnut. Kun konsolissa on yksi ikkuna, se putoaa alas keskitettynä paneelina sen sijaan, että se ulottuisi koko näytön leveydelle. Laita siihen toinen sovellus, niin se palaa täyteen leveyteen, jotta niillä kahdella on tilaa olla vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista lähetä se suoraan toiseen työtilaan esimerkiksi näppäimillä `Super + Shift + 1`.

### Siihen tottuminen vie jonkin aikaa!

Kestää vähän aikaa tottua liikkumaan työpöydälläsi näin, mutta kun totut, on vaikea palata perinteiseen hiirivetoiseen työpöytäkokemukseen!
