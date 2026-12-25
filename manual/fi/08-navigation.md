# Ikkunat ja työtilat

Omarchy on laatoittava työpöytä: ikkunat järjestyvät täyttämään näytön sen sijaan, että ne olisivat päällekkäin, ja liikut niiden välillä ja työtilojen (virtuaalisten työpöytien) välillä näppäimistöltä. Kaikki Omarchyssa tapahtuu näppäimistön kautta. _KAIKKI!_

Kun järjestelmä käynnistyy ensimmäisen kerran, saat tyhjän työtilan, jossa on yläpalkki ja telakka, ja voit napsauttaa sovellusta telakassa tai Omarchy-logoa yläpalkissa. Nopea tapa on kuitenkin painaa `Super + Space`, jotta Omarchy-valikko tulee esiin, ja täältä voit tehdä melkein kaiken.

![Tyhjä työtila, jossa yläpalkki ylhäällä ja kiinnitettyjen sovellusten telakka alhaalla](images/navigation-dock.webp)

Mutta Omarchy-valikkoa ei ole edes tarkoitettu pääasialliseksi tavaksi käyttää järjestelmää suurimman osan ajasta. Voit päästä vielä sitäkin nopeammaksi! Kaikki tärkeimmät sovellukset on sidottu suoraan yksittäisiin pikanäppäimiin. Käynnistät päätteen näppäimillä `Super + Return` ja selaimen näppäimillä `Super + Shift + Return`. Kokeile tehdä toinen toisensa jälkeen, niin näet Hyprlandin laatoituksen taian toiminnassa:

![Selain ja pääte laatoitettuna vierekkäin](images/navigation-browser-terminal.webp)

Sitten voit painaa `Super + J` pinotaksesi ne päällekkäin sen sijaan, että ne olisivat vierekkäin:

![Selain pinottuna päätteen päälle](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin asentoihinsa. Kokeile sitten näppäimiä `Super + Shift + Arrow Right` selaimessa ollessasi vaihtaaksesi ikkunat.

Kokeile nyt näppäimiä `Super + Shift + T` käynnistääksesi Activity Monitorin. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi vetää, ja painikkeet sen pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä tahansa se onkin. Voit laatoittaa sen käyttämällä sen laatoituspainiketta tai näppäimiä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan, koska laatoitetulla ikkunalla ei ole otsikkopalkkia). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Sinulla on siisti neljän ikkunan kokoonpano:

![Neljä laatoitettua ikkunaa: selain, pääte, Activity Monitor ja tiedostonhallinta](images/navigation-fourway-tiling.webp)

### Liikkuminen

Nämä ovat pikanäppäimet, joita käytät koko päivän. Täysi luettelo on kohdassa [pikanäppäimet](10-hotkeys.md), ja `Super + K` näyttää sen näytöllä.

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Arrow` | Siirrä kohdistus ikkunaan siinä suunnassa. Kohdistin siirtyy sen keskelle, ja näytön reunalla kohdistus jatkuu sillä puolella olevalle näytölle |
| `Super + Shift + Arrow` | Vaihda ikkuna siinä suunnassa olevan ikkunan kanssa |
| `Super + 2` | Siirry toiseen työtilaan |
| `Super + Shift + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan (`Super + Shift + 1` siirtää sen takaisin) |
| `Super + Shift + Alt + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan vaihtamatta siihen |
| `Super + W` tai `Super + Q` | Sulje ikkuna |
| `Ctrl + Alt + Delete` | Sulje kaikki ikkunat |
| `Super + F` | Koko näyttö |
| `Super + Alt + F` | Koko leveys, yläpalkki säilyttäen |
| `Super + Ctrl + F` | Koko näyttö ikkunan sisällä (hyvä YouTubelle!) |

Jos pidät `Super` painettuna ja käytät hiirtä napsauttaaksesi ikkunaa, voit järjestää uudelleen, missä se sijaitsee. Jos pidät `Super` painettuna ja käytät hiiren oikeaa painiketta, voit vapaasti muuttaa ikkunan kokoa.

### Useampi kuin yksi näyttö

Useammalla kuin yhdellä näytöllä jokaisella näytöllä on omat työtilansa 1–10, ja kunkin näytön yläpalkki näyttää sen omat työtilat ja sen, jota se parhaillaan näyttää.

- `Super + 2` siirtyy sen näytön toiseen työtilaan, jolla olet.
- `Super + Tab` käy läpi sen näytön työtilat, jolla olet.
- `Super + Shift + Ctrl + Arrows` siirtää ikkunan, jolla olet, siinä suunnassa olevalle näytölle sen näyttämään työtilaan.
- `Super + Shift + Alt + Arrows` siirtää työtilan, jolla olet, siinä suunnassa olevalle näytölle, jossa se saa saman numeron, jos se on vapaa.

Näyttö säilyttää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin numeroituina sen jo olemassa olevien jälkeen ja palaavat vanhojen numerojensa alle, kun näyttö palaa.

### Dwindle vs. vierivä asettelu

Omarchyn oletusasettelua kutsutaan nimellä dwindle. Se pitää kaikki ikkunat, jotka avaat yhdessä työtilassa, näkyvissä koko ajan, vaikka sen täytyisi pienentää niitä.

![Dwindle-asettelu, jossa kolme ikkunaa jakaa yhden työtilan](images/navigation-dwindle-layout.webp)

Mutta voit myös valita muuttavasi työtilan vieriväksi asetteluksi, jossa ikkunat ovat rivissä vierekkäin näytön näkyvän reunan ulkopuolelle asti. Tai voit tehdä siitä kelluvan, jossa ikkunat ovat vapaasti päällekkäin ja sijoitat ne itse.

![Vierivä asettelu, jossa kaksi täyskorkeaa ikkunaa ja ilmoitus siitä, että työtilan asetteluksi on asetettu vierivä](images/navigation-scrolling-layout.webp)

`Super + L` -näppäinten painaminen tekee yksittäisestä työtilasta kelluvan, sen painaminen uudelleen tekee siitä vierivän, ja kolmas painallus palauttaa sen dwindleen. `Super + Alt + L` käy ne läpi toiseen suuntaan.

Yläpalkki merkitsee työtilan, jolla olet, sen asettelulla: neliö dwindlelle, kolmio kelluvalle ja ympyrä vierivälle. Sen merkin napsauttaminen vaihtaa asettelua myös, ja niin tekee myös näyttönäppäin kannettavissa, joissa sellainen on.

Valinta on työtilakohtainen, ja se pysyy. Voit siis pitää työtilan 1 dwindlessa selaamista varten ja työtilan 2 vierivänä koodia varten, ja ne palaavat sellaisina uudelleenkäynnistyksen jälkeen.

Ikkuna, joka kelluu joka tapauksessa (sellainen, jonka ponnautit ulos näppäimillä `Super + T`, tai sovellus, joka avautuu aina kelluvana), pysyy kelluvana, kun työtila palaa laatoitukseen.

### Oletusasettelu

Uudet työtilat ja kaikki, joille et ole antanut omaa asetteluaan näppäimillä `Super + L`, käyttävät oletusasettelua. Valitse se kohdasta _Appearance > Workspace Layout_: Tiling, Floating tai Scrolling. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

Oletuksen muuttaminen palauttaa jokaisen ikkunattoman työtilan siihen, kun taas työtila, jossa on ikkunoita, säilyttää asettelun, joka sillä on. Telakkaan pienennetty ikkuna lasketaan edelleen ikkunaksi työtilassa, josta se lähti.

### Kelluvat työtilat

Kelluva työtila toimii kuin perinteinen työpöytä: ikkunat ovat päällekkäin, ja siirrät niitä ja muutat niiden kokoa itse. Jokainen ikkuna saa otsikkopalkin teemasi väreissä, jossa on painikkeet pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen.

![Kelluva työtila, jossa on päällekkäisiä ikkunoita, jokaisessa otsikkopalkki ja pienennä-, suurenna-, laatoita- ja sulje-painikkeet](images/navigation-floating-workspace.webp)

- Napsauta ikkunaa tuodaksesi sen eteen.
- Muuta sen kokoa mistä tahansa reunasta tai kulmasta.
- Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan pitäen yläpalkin näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin.
- `Super + M` pienentää myös kohdistetun ikkunan. Pienennetty ikkuna odottaa telakassa; napsauta sen sovellusta tuodaksesi sen takaisin.

Chrome ja muut Chromium-pohjaiset selaimet saavat saman otsikkopalkin, koska Omarchy asettaa ne käyttämään järjestelmän otsikkopalkkia. Selain, jonka olet vaihtanut takaisin omaan kehykseensä, ohittaa otsikkopalkin ja käyttää sen sijaan omaa otsakettaan; `Super + Alt + F` suurentaa sen, ja `Super + M` pienentää sen.

### Telakka

Jokaisessa työtilassa on telakka, jossa ovat kiinnittämäsi sovellukset, kaikki käynnissä olevat ja sovelluspainike, joka avaa ruudukon jokaisesta sovelluksesta. `Super + Alt + Space` ja Omarchy-valikon _Apps_ avaavat myös sen ruudukon. Telakka pysyy poissa, kun työtila on tyhjä, ja kun työtilassa on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Koko näytön ikkuna piilottaa sen kokonaan.

![Telakka kahden laatoitetun ikkunan päällä, tiedostonhallinta ja Neovim](images/navigation-dock-windows.webp)

![Sovellusruudukko, jossa on hakukenttä ja kuvake jokaiselle asennetulle sovellukselle](images/navigation-apps-grid.webp)

| Tee näin | Saadaksesi tämän |
| --- | --- |
| Napsauta sovellusta | Avaa se tai tuo sen ikkuna eteen. Napsauta uudelleen käydäksesi läpi sen ikkunat |
| Keskinapsauta sovellusta | Avaa uusi ikkuna |
| Napsauta sovellusta oikealla painikkeella | Pidä se telakassa, poista se sieltä tai lopeta se |
| Vedä kuvaketta telakkaa pitkin | Siirrä se. Käynnissä olevan sovelluksen vetäminen muiden joukkoon pitää sen siellä |
| Vedä sovelluspainiketta kohti näytön toista reunaa | Siirrä telakka sinne |
| Napsauta sovelluspainiketta oikealla painikkeella | Aseta _Position_, _Layout_, _Visibility_ ja _Background_ |
| Napsauta sovellusta ruudukossa oikealla painikkeella tai paina `Delete` | Poista sen asennus |

Muutama sovellus vastaa napsautukseen eri tavalla. Files tuo takaisin vain ikkunan työtilasta, jolla olet, ja muuten avaa uuden. Terminal ja Agent käynnistävät aina toisen ikkunan, vaikka pienennetty ikkuna palaa ensin. Sovellukset, jotka pidät telakassa, ovat haalistuneita, kun ne eivät ole käynnissä.

Sovelluspainikkeen valikko, Omarchy-valikon _Appearance_ ja päätteessä olevat komennot muuttavat kaikki samoja asetuksia:

| Asetus | Mitä se tekee | Omarchy-valikossa | Päätteestä |
| --- | --- | --- | --- |
| _Position_ | Valitsee näytön reunan, jolla telakka sijaitsee | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Asettaa [oletusasettelun](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pitää telakan aina päällä, ensimmäinen sovellus piilottaa sen tai pitää sen aina piilossa | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pitää kuvakkeet aina tilassa _Glassy_ tai _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Ellet aseta taustaa, kuvakkeet seisovat paljaina tyhjässä työtilassa ja lasisella hyllyllä, joka sumentaa sen, mikä niiden takana on, kun työtilassa on ikkuna.

Sammuttaaksesi telakan käytä kohtaa _Appearance > Dock > Visibility > Disable_ tai komentoa `omarchy dock visibility off`.

### Ikkunoiden ryhmittely

Ryhmä on useita ikkunoita, jotka jakavat yhden laatan, kuten välilehdet. Ryhmität ikkunoita näppäimillä `Super + G`. Kun olet ryhmässä, jokainen ikkuna, jonka käynnistät sen ollessa aktiivinen, kuuluu ryhmään. Voit liikkua näiden ryhmiteltyjen ikkunoiden välillä näppäimillä `Super + Ctrl + Arrow Left/Right` tai `Super + Alt + 1/2/3/4` siirtyäksesi suoraan ryhmiteltyihin ikkunoihin järjestyksessä.

Voit siirtää ikkunan pois ryhmittelystä näppäimillä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolisia ikkunoita siihen näppäimillä `Super + Alt + Arrows`.

### Ikkunoiden ponnauttaminen

Voit ponnauttaa ikkunan pois sen työtilavarauksesta näppäimillä `Super + O`. Se kiinnittää sen kelluvaksi ikkunaksi, joka seuraa sinua mihin tahansa työtilaan siirrytkin. Loistava videosoittimille ja vastaaville.

![Activity Monitor ponnautettuna ja kellumassa kahden laatoitetun ikkunan päällä](images/navigation-popped-window.webp)

### Scratchpad-työtila

On olemassa erityinen täysikokoinen scratchpad-työtila, joka asettuu sen työtilan päälle, jolla parhaillaan olet. Pääset siihen, mitä sillä on, näppäimillä `Super + S`, ja sijoitat ikkunoita sinne näppäimillä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyisestä työtilasta.

### Quake-konsoli

Lopuksi on puolikkaan korkeuden Quake-konsoli, joka putoaa alas sen työtilan päälle, jolla parhaillaan olet. Vaihda sitä näppäimillä `Super + the key above Tab` (grave US-asetteluissa) ja sijoita ikkuna sinne näppäimillä `Super + Shift + the key above Tab`.

Ensimmäisellä kerralla, kun se avautuu, se käynnistää oletus[agenttisi](32-ai.md) tai pyytää sinua valitsemaan yhden, jos et ole vielä valinnut yhtäkään. Kun konsolissa on vain yksi ikkuna, se putoaa alas keskitettyinä paneelina sen sijaan, että se ulottuisi koko näytön poikki. Laita siihen toinen sovellus, ja se palaa täyteen leveyteen, jotta niillä kahdella on tilaa olla vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista lähetä se suoraan toiseen työtilaan esimerkiksi näppäimillä `Super + Shift + 1`.

### Siihen tottuminen vie jonkin aikaa!

Vie jonkin aikaa tottua liikkumaan työpöydälläsi näin, mutta kun tottut, on vaikea palata perinteiseen hiirivetoiseen työpöytäkokemukseen!
