# Ikkunat ja työtilat

Omarchy on laatoittava työpöytä: ikkunat järjestyvät täyttämään näytön sen sijaan, että ne menisivät päällekkäin, ja liikut niiden välillä sekä työtilojen (virtuaalisten työpöytien) välillä näppäimistöltä. Kaikki Omarchyssa tapahtuu näppäimistön kautta. _KAIKKI!_

Kun järjestelmä käynnistyy ensimmäisen kerran, saat tyhjän työtilan, jossa on yläpalkki ja dock, ja voit napsauttaa sovellusta dockissa tai Omarchy-logoa yläpalkissa. Mutta nopea tapa on painaa `Super + Space`, jolloin Omarchy-valikko tulee esiin, ja täältä voit tehdä melkein kaiken.

![Tyhjä työtila, jossa on yläpalkki ylhäällä ja kiinnitettyjen sovellusten dock alhaalla](images/navigation-dock.webp)

Mutta Omarchy-valikon ei ole edes tarkoitus olla pääasiallinen tapa käyttää järjestelmää suurimman osan ajasta. Pääset vieläkin nopeammaksi! Kaikki tärkeimmät sovellukset on sidottu suoraan yksittäisiin pikanäppäimiin. Käynnistät päätteen näppäimillä `Super + Return` ja selaimen näppäimillä `Super + Shift + Return`. Kokeile tehdä yksi toisensa jälkeen, niin näet Hyprlandin laatoituksen taian toiminnassa:

![Selain ja pääte laatoitettuna vierekkäin](images/navigation-browser-terminal.webp)

Sen jälkeen voit painaa `Super + J` pinotaksesi ne päällekkäin vierekkäisyyden sijaan:

![Selain pinottuna päätteen päälle](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin asentoihinsa. Kokeile sitten `Super + Shift + Arrow Right` selaimessa ollessasi vaihtaaksesi ikkunat keskenään.

Kokeile nyt `Super + Shift + T` käynnistääksesi Activity Monitorin. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi vetää, ja painikkeet sen pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä tahansa se onkin. Voit laatoittaa sen sen laatoituspainikkeella tai näppäimillä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan, koska laatoitetulla ikkunalla ei ole otsikkopalkkia). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Sinulla on siisti neljän ikkunan kokoonpano:

![Neljä laatoitettua ikkunaa: selain, pääte, Activity Monitor ja tiedostonhallinta](images/navigation-fourway-tiling.webp)

### Liikkuminen

Nämä ovat pikanäppäimet, joita käytät koko päivän. Koko luettelo on kohdassa [pikanäppäimet](10-hotkeys.md), ja `Super + K` näyttää sen näytöllä.

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Arrow` | Siirrä kohdistus siinä suunnassa olevaan ikkunaan. Kohdistin siirtyy sen keskelle, ja näytön reunalla kohdistus jatkuu sillä puolella olevaan näyttöön |
| `Super + Shift + Arrow` | Vaihda ikkuna siinä suunnassa olevan ikkunan kanssa |
| `Super + 2` | Siirry toiseen työtilaan |
| `Super + Shift + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan (`Super + Shift + 1` siirtää sen takaisin) |
| `Super + Shift + Alt + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan siirtymättä siihen |
| `Super + W` tai `Super + Q` | Sulje ikkuna |
| `Ctrl + Alt + Delete` | Sulje kaikki ikkunat |
| `Super + F` | Koko näyttö |
| `Super + Alt + F` | Koko leveys, yläpalkki säilyttäen |
| `Super + Ctrl + F` | Koko näyttö ikkunan sisällä (hyvä YouTubelle!) |

Jos pidät `Super`-näppäintä painettuna ja napsautat ikkunaa hiirellä, voit järjestää uudelleen, missä se sijaitsee. Jos pidät `Super`-näppäintä painettuna ja käytät hiiren oikeaa painiketta, voit vapaasti muuttaa ikkunan kokoa.

### Useampi kuin yksi näyttö

Useammalla kuin yhdellä näytöllä jokaisella näytöllä on omat työtilansa 1–10, ja jokaisen näytön yläpalkki näyttää sen omat työtilat ja sen, jota se parhaillaan näyttää.

- `Super + 2` siirtyy sillä näytöllä, jolla olet, olevaan toiseen työtilaan.
- `Super + Tab` selaa sillä näytöllä, jolla olet, olevia työtiloja.
- `Super + Shift + Ctrl + Arrows` siirtää ikkunan, jolla olet, siinä suunnassa olevaan näyttöön, sen näyttämään työtilaan.
- `Super + Shift + Alt + Arrows` siirtää työtilan, jolla olet, siinä suunnassa olevaan näyttöön, jossa se saa saman numeron, jos se on vapaa.

Näyttö säilyttää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin, numeroituna sen jo olemassa olevien jälkeen, ja palaavat vanhojen numerojensa alle, kun näyttö palaa.

### Dwindle vastaan vierivä asettelu

Omarchyn oletusasettelu on nimeltään dwindle. Se pitää kaikki yhdelle työtilalle avaamasi ikkunat näkyvissä koko ajan, vaikka sen täytyisi pienentää niitä.

![Dwindle-asettelu, jossa kolme ikkunaa jakaa yhden työtilan](images/navigation-dwindle-layout.webp)

Mutta voit myös valita muuttaa työtilan vieriväksi asetteluksi, jossa ikkunat on asetettu vierekkäin, näytön näkyvän reunan ulkopuolelle. Tai voit tehdä siitä kelluvan, jossa ikkunat menevät vapaasti päällekkäin ja sijoitat ne itse.

![Vierivä asettelu, jossa on kaksi täyskorkeaa ikkunaa ja ilmoitus, että työtilan asetteluksi on asetettu vierivä](images/navigation-scrolling-layout.webp)

`Super + L` -näppäinten painaminen muuttaa yksittäisen työtilan kelluvaksi, sen painaminen uudelleen muuttaa sen vieriväksi, ja kolmas painallus palauttaa sen dwindleen. `Super + Alt + L` käy ne läpi toiseen suuntaan.

Yläpalkki merkitsee työtilan, jolla olet, sen asettelulla: neliö dwindlelle, kolmio kelluvalle ja ympyrä vierivälle. Myös tuon merkin napsauttaminen selaa asettelua, ja samoin tekee näyttönäppäin kannettavissa, joissa sellainen on.

Valinta on työtilakohtainen, ja se pysyy. Voit siis pitää työtilan 1 dwindlessä selaamista varten ja työtilan 2 vierivässä koodia varten, ja ne palaavat sellaisina uudelleenkäynnistyksen jälkeen.

Ikkuna, joka kelluu joka tapauksessa (sellainen, jonka irrotit näppäimillä `Super + T`, tai sovellus, joka avautuu aina kelluvana), pysyy kelluvana, kun työtila palaa laatoitukseen.

### Oletusasettelu

Uudet työtilat ja kaikki, joille et ole antanut omaa asettelua näppäimillä `Super + L`, käyttävät oletusasettelua. Valitse se kohdasta _Ulkoasu > Työtilan asettelu_: Laatoittava, Kelluva tai Vierivä. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

Oletuksen muuttaminen palauttaa jokaisen ikkunattoman työtilan siihen, kun taas ikkunoita sisältävä työtila säilyttää nykyisen asettelunsa. Dockiin pienennetty ikkuna lasketaan edelleen ikkunaksi työtilalla, jolta se lähti.

### Kelluvat työtilat

Kelluva työtila toimii kuin perinteinen työpöytä: ikkunat menevät päällekkäin, ja siirrät ja koostat ne itse. Jokainen ikkuna saa teemasi väreissä olevan otsikkopalkin, jossa on painikkeet pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen.

![Kelluva työtila, jossa on päällekkäisiä ikkunoita, jokaisessa otsikkopalkki ja pienennä-, suurenna-, laatoita- ja sulje-painikkeet](images/navigation-floating-workspace.webp)

- Napsauta ikkunaa tuodaksesi sen eteen.
- Muuta sen kokoa mistä tahansa reunasta tai kulmasta.
- Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan pitäen yläpalkin näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin.
- Myös `Super + M` pienentää kohdistetun ikkunan. Pienennetty ikkuna odottaa dockissa; napsauta sen sovellusta tuodaksesi sen takaisin.

Chrome ja muut Chromium-pohjaiset selaimet saavat saman otsikkopalkin, koska Omarchy asettaa ne käyttämään järjestelmän otsikkopalkkia. Selain, jonka olet vaihtanut takaisin omaan kehykseensä, ohittaa otsikkopalkin ja käyttää sen sijaan omaa otsakealuettaan; `Super + Alt + F` suurentaa sen, ja `Super + M` pienentää sen.

### Dock

Jokaisella työtilalla on dock, jossa on kiinnitetyt sovelluksesi, kaikki käynnissä oleva ja sovelluspainike, joka avaa ruudukon jokaisesta sovelluksesta. Myös `Super + Alt + Space` ja Omarchy-valikon _Sovellukset_ avaavat tuon ruudukon. Dock pysyy poissa, kun työtila on tyhjä, ja kun työtilassa on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Koko näytön ikkuna piilottaa sen kokonaan.

![Dock kahden laatoitetun ikkunan päällä, tiedostonhallinta ja Neovim](images/navigation-dock-windows.webp)

![Sovellusruudukko, jossa on hakukenttä ja kuvake jokaiselle asennetulle sovellukselle](images/navigation-apps-grid.webp)

| Tee näin | Tehdäksesi tämän |
| --- | --- |
| Napsauta sovellusta | Avaa se tai tuo sen ikkuna eteen. Napsauta uudelleen selataksesi sen ikkunoita |
| Keskinapsauta sovellusta | Avaa uusi ikkuna |
| Napsauta sovellusta hiiren oikealla painikkeella | Pidä se dockissa, poista se sieltä tai lopeta se |
| Vedä kuvaketta dockia pitkin | Siirrä sitä. Käynnissä olevan sovelluksen vetäminen muiden joukkoon pitää sen siellä |
| Vedä sovelluspainiketta kohti näytön toista reunaa | Siirrä dock sinne |
| Napsauta sovelluspainiketta hiiren oikealla painikkeella | Aseta _Sijainti_, _Asettelu_, _Näkyvyys_ ja _Tausta_ |
| Napsauta sovellusta ruudukossa hiiren oikealla painikkeella tai paina `Delete` | Poista sen asennus |

Muutama sovellus vastaa napsautukseen eri tavalla. Files tuo takaisin ikkunan vain siltä työtilalta, jolla olet, ja avaa muuten uuden. Terminal ja Agent käynnistävät aina toisen ikkunan, vaikka pienennetty ikkuna tulee ensin takaisin. Sovellukset, jotka pidät dockissa, ovat haalistuneita, kun ne eivät ole käynnissä.

Sovelluspainikkeen valikko, Omarchy-valikon _Ulkoasu_ ja päätteessä olevat komennot muuttavat kaikki samoja asetuksia:

| Asetus | Mitä se tekee | Omarchy-valikossa | Päätteestä |
| --- | --- | --- | --- |
| _Sijainti_ | Valitsee näytön reunan, jolla dock sijaitsee | _Ulkoasu > Dock > Sijainti_ | `omarchy dock position left` |
| _Asettelu_ | Asettaa [oletusasettelun](#the-default-layout) | _Ulkoasu > Työtilan asettelu_ | `omarchy hyprland workspace layout default scrolling` |
| _Näkyvyys_ | Pitää dockin aina päällä, antaa ensimmäisen sovelluksen piilottaa sen tai pitää sen aina piilossa | _Ulkoasu > Dock > Näkyvyys_ | `omarchy dock visibility always` |
| _Tausta_ | Pitää kuvakkeet aina _Lasisina_ tai _Kirkkaina_ | _Ulkoasu > Dock > Tausta_ | `omarchy dock background glassy` |

Ellet aseta taustaa, kuvakkeet seisovat paljaina tyhjällä työtilalla ja lasisella hyllyllä, joka sumentaa niiden takana olevan, kun työtilassa on ikkuna.

Sammuttaaksesi dockin käytä _Ulkoasu > Dock > Näkyvyys > Poista käytöstä_ tai `omarchy dock visibility off`. Se tulee sen jälkeen esiin vain, kun ikkuna on pienennetty, jotta voit saada tuon ikkunan takaisin, ellei palkissa ole [ikkunaluetteloa tai valikkopalkkia](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Työpöydän kuvakkeet

Työpöytä on paljas sellaisena kuin se tulee. _Ulkoasu > Työpöydän kuvakkeet_ asettaa kuvakkeet sen vasemmalle tai oikealle puolelle tietokoneellesi, kotikansiollesi, asiakirjoille, levylle, verkolle, selaimelle, päätteelle, asetuksille ja roskakorille. Kaksoisnapsauta yhtä avataksesi sen.

Saadaksesi vain osan niistä nimeä haluamasi, järjestyksessä:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Ikkunoiden ryhmittely

Ryhmä on useita ikkunoita, jotka jakavat yhden laatan, kuten välilehdet. Ryhmität ikkunat käyttämällä `Super + G`. Kun olet ryhmässä, jokainen ikkuna, jonka käynnistät sen ollessa aktiivinen, kuuluu ryhmään. Voit liikkua näiden ryhmiteltyjen ikkunoiden välillä käyttämällä `Super + Ctrl + Arrow Left/Right` tai `Super + Alt + 1/2/3/4` siirtyäksesi suoraan ryhmiteltyihin ikkunoihin järjestyksessä.

Voit siirtää ikkunan ulos ryhmittelystä näppäimillä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolella olevia ikkunoita siihen näppäimillä `Super + Alt + Arrows`.

### Ikkunoiden irrottaminen

Voit irrottaa ikkunan sen työtilavarauksesta näppäimillä `Super + O`. Se kiinnittää sen kelluvaksi ikkunaksi, joka seuraa sinua mille tahansa työtilalle menetkin. Erinomainen videosoittimille ja vastaaville.

![Activity Monitor irrotettuna ja kellumassa kahden laatoitetun ikkunan yläpuolella](images/navigation-popped-window.webp)

### Scratchpad-työtila

On olemassa erityinen täysikokoinen scratchpad-työtila, joka asettuu sen työtilan päälle, jolla parhaillaan olet. Pääset sillä olevaan käsiksi näppäimillä `Super + S`, ja sijoitat ikkunat sinne näppäimillä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyisestä työtilasta.

### Quake-konsoli

Lopuksi on olemassa puolikkaan korkeuden Quake-konsoli, joka putoaa alas sen työtilan päälle, jolla parhaillaan olet. Vaihda sitä näppäimillä `Super + the key above Tab` (grave yhdysvaltalaisissa asetteluissa) ja sijoita ikkuna sinne näppäimillä `Super + Shift + the key above Tab`.

Ensimmäisellä avauskerralla se käynnistää päätteen. Jos haluaisit mieluummin oletus[agenttisi](32-ai.md) sinne, valitse se kohdasta _Asetukset > Näppäimistö > Qconsole_. Koneet, jotka on asennettu ennen tämän asetuksen olemassaoloa, pysyvät agentissa, kunnes muutat sen.

Kun konsolissa on yksi ikkuna, se putoaa alas keskitettynä paneelina sen sijaan, että se ulottuisi koko näytön leveydelle. Aseta sinne toinen sovellus, niin se palaa koko leveyteen, jotta kahdella on tilaa istua vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista lähetä se suoraan toiseen työtilaan esimerkiksi näppäimillä `Super + Shift + 1`.

### Totuttelu vie aikansa!

Tällaisen työpöydällä liikkumisen totuttelu vie hieman aikaa, mutta kun totut siihen, on vaikea palata perinteiseen hiirivetoiseen työpöytäkokemukseen!
