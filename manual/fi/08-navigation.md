# Ikkunat ja työtilat

Omarchy on tiilivä työpöytä: ikkunat järjestyvät itse täyttämään näytön sen sijaan, että ne olisivat päällekkäin, ja siirryt niiden välillä ja työtilojen (virtuaalisten työpöytien) välillä näppäimistöltä. Kaikki Omarchyssa tapahtuu näppäimistön kautta. _KAIKKI!_

Kun järjestelmä käynnistyy ensimmäisen kerran, saat tyhjän työtilan, jossa on yläpalkki ja telakka, ja voit napsauttaa sovellusta telakassa tai Omarchy-logoa yläpalkissa. Nopea tapa on kuitenkin painaa `Super + Space`, niin saat Omarchy-valikon esiin, ja täältä voit tehdä melkein kaiken.

![Tyhjä työtila, yläpalkki ylhäällä ja kiinnitettyjen sovellusten telakka alhaalla](images/navigation-dock.webp)

Omarchy-valikkoa ei kuitenkaan ole edes tarkoitettu järjestelmän pääasialliseksi käyttötavaksi suurimman osan ajasta. Pääset vieläkin nopeammaksi! Kaikki tärkeimmät sovellukset on sidottu suoraan yksittäisiin pikanäppäimiin. Käynnistät päätteen näppäimillä `Super + Return` ja selaimen näppäimillä `Super + Shift + Return`. Kokeile tehdä yksi toisensa jälkeen, niin näet Hyprlandin tiilinnän taian toiminnassa:

![Selain ja pääte tiilitettyinä vierekkäin](images/navigation-browser-terminal.webp)

Voit sitten painaa `Super + J` pinotaksesi ne päällekkäin vierekkäisyyden sijaan:

![Selain pinottuna päätteen päälle](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin paikkoihinsa. Kokeile sitten `Super + Shift + Arrow Right` selaimessa ollessasi ikkunoiden vaihtamiseksi.

Kokeile nyt `Super + Shift + T` käynnistääksesi Activity Monitorin. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi vetää, ja painikkeet sen pienentämiseen, suurentamiseen, tiilimiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä tahansa se onkin. Voit tiiliä sen sen tiilipainikkeella tai näppäimillä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan, koska tiilitetyllä ikkunalla ei ole otsikkopalkkia). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Sinulla on siisti neljän ikkunan järjestely:

![Neljä tiilitettyä ikkunaa: selain, pääte, Activity Monitor ja tiedostonhallinta](images/navigation-fourway-tiling.webp)

### Liikkuminen

Nämä ovat pikanäppäimet, joita käytät koko päivän. Koko luettelo on kohdassa [pikanäppäimet](10-hotkeys.md), ja `Super + K` näyttää sen näytöllä.

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Arrow` | Siirrä kohdistus siihen suuntaan olevaan ikkunaan. Kohdistin siirtyy sen keskelle, ja näytön reunalla kohdistus jatkuu sillä puolella olevalle näytölle |
| `Super + Shift + Arrow` | Vaihda ikkuna siihen suuntaan olevan ikkunan kanssa |
| `Super + 2` | Mene toiseen työtilaan |
| `Super + Shift + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan (`Super + Shift + 1` siirtää sen takaisin) |
| `Super + Shift + Alt + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan vaihtamatta siihen |
| `Super + W` tai `Super + Q` | Sulje ikkuna |
| `Ctrl + Alt + Delete` | Sulje kaikki ikkunat |
| `Super + F` | Koko näyttö |
| `Super + Alt + F` | Koko leveys, yläpalkki säilyttäen |
| `Super + Ctrl + F` | Koko näyttö ikkunan sisällä (hyvä YouTubelle!) |

Jos pidät `Super`-näppäintä painettuna ja napsautat ikkunaa hiirellä, voit järjestää uudelleen, missä se sijaitsee. Jos pidät `Super`-näppäintä painettuna ja käytät hiiren oikeaa painiketta, voit vapaasti muuttaa ikkunan kokoa.

### Useampi kuin yksi näyttö

Useamman kuin yhden näytön kanssa jokaisella näytöllä on omat työtilansa 1–10, ja jokaisen näytön yläpalkki näyttää sen omat työtilat ja sen, jota se näyttää.

- `Super + 2` menee sillä näytöllä, jolla olet, olevaan toiseen työtilaan.
- `Super + Tab` selaa sillä näytöllä, jolla olet, olevia työtiloja.
- `Super + Shift + Ctrl + Arrows` siirtää ikkunan, jolla olet, siihen suuntaan olevalle näytölle, sen näyttämälle työtilalle.
- `Super + Shift + Alt + Arrows` siirtää työtilan, jolla olet, siihen suuntaan olevalle näytölle, jossa se saa saman numeron, jos se on vapaa.

Näyttö säilyttää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin, numeroituina sen jo olemassa olevien jälkeen, ja palaavat vanhoilla numeroillaan, kun näyttö palaa.

### Dwindle- ja vierivä asettelu

Omarchyn oletusasettelun nimi on dwindle. Se pitää kaikki yhdellä työtilalla avaamasi ikkunat näkyvissä koko ajan, vaikka sen pitäisi pienentää niitä.

![Dwindle-asettelu, jossa kolme ikkunaa jakaa yhden työtilan](images/navigation-dwindle-layout.webp)

Mutta voit myös valita muuttaa työtilan vieriväksi asetteluksi, jossa ikkunat ovat rivissä vierekkäin näytön näkyvän reunan ulkopuolelle asti. Tai voit tehdä siitä kelluvan, jossa ikkunat menevät vapaasti päällekkäin ja sijoitat ne itse.

![Vierivä asettelu, jossa on kaksi täyskorkeaa ikkunaa ja ilmoitus, että työtilan asetteluksi on asetettu vierivä](images/navigation-scrolling-layout.webp)

`Super + L` -näppäinten painaminen tekee yksittäisestä työtilasta kelluvan, sen painaminen uudelleen tekee siitä vierivän, ja kolmas painallus palauttaa sen dwindleen. `Super + Alt + L` käy ne läpi toiseen suuntaan.

Yläpalkki merkitsee työtilan, jolla olet, sen asettelulla: neliö dwindlelle, kolmio kelluvalle ja ympyrä vierivälle. Myös sen merkin napsauttaminen selaa asettelua, ja samoin tekee näyttönäppäin kannettavissa, joissa sellainen on.

Valinta on työtilakohtainen, ja se säilyy. Voit siis pitää työtilan 1 dwindlessä selaamista varten ja työtilan 2 vierivänä koodia varten, ja ne palaavat sellaisina uudelleenkäynnistyksen jälkeen.

Ikkuna, joka kelluu joka tapauksessa (sellainen, jonka ponnautit ulos näppäimillä `Super + T`, tai sovellus, joka avautuu aina kelluvana), pysyy kelluvana, kun työtila palaa tiilintään.

### Oletusasettelu

Uudet työtilat ja kaikki, joille et ole antanut omaa asetteluaan näppäimillä `Super + L`, käyttävät oletusasettelua. Valitse se kohdasta _Appearance > Workspace Layout_: Tiling, Floating tai Scrolling. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

Oletuksen muuttaminen palauttaa jokaisen ikkunattoman työtilan siihen, kun taas ikkunoita sisältävä säilyttää asettelunsa. Telakkaan pienennetty ikkuna lasketaan edelleen ikkunaksi työtilalla, jolta se lähti.

### Kelluvat työtilat

Kelluva työtila toimii kuin perinteinen työpöytä: ikkunat menevät päällekkäin, ja siirrät ja mitoitat ne itse. Jokainen ikkuna saa teemasi väreissä olevan otsikkopalkin, jossa on painikkeet pienentämiseen, suurentamiseen, tiilimiseen ja sulkemiseen.

![Kelluva työtila, jossa on päällekkäisiä ikkunoita, jokaisessa otsikkopalkki ja pienennä-, suurenna-, tiili- ja sulje-painikkeet](images/navigation-floating-workspace.webp)

- Napsauta ikkunaa tuodaksesi sen eteen.
- Muuta sen kokoa mistä tahansa reunasta tai kulmasta.
- Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan pitäen yläpalkin näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin.
- Myös `Super + M` pienentää kohdistetun ikkunan. Pienennetty ikkuna odottaa telakassa; napsauta sen sovellusta tuodaksesi sen takaisin.

Chrome ja muut Chromium-pohjaiset selaimet saavat saman otsikkopalkin, koska Omarchy asettaa ne käyttämään järjestelmän otsikkopalkkia. Selain, jonka olet vaihtanut takaisin omaan kehykseensä, ohittaa otsikkopalkin ja käyttää sen sijaan omaa otsakettaan; `Super + Alt + F` suurentaa sen ja `Super + M` pienentää sen.

### Telakka

Jokaisella työtilalla on telakka, jossa ovat kiinnittämäsi sovellukset, kaikki käynnissä olevat ja sovelluspainike, joka avaa ruudukon jokaisesta sovelluksesta. Myös `Super + Alt + Space` ja Omarchy-valikon _Apps_ avaavat sen ruudukon. Telakka pysyy esillä, kun työtila on tyhjä, ja kun työtilalla on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Koko näytön ikkuna piilottaa sen kokonaan.

![Telakka kahden tiilitetyn ikkunan päällä, tiedostonhallinta ja Neovim](images/navigation-dock-windows.webp)

![Sovellusruudukko, jossa on hakukenttä ja kuvake jokaiselle asennetulle sovellukselle](images/navigation-apps-grid.webp)

| Tee näin | Niin |
| --- | --- |
| Napsauta sovellusta | Avaa se tai tuo sen ikkuna eteen. Napsauta uudelleen selataksesi sen ikkunoita |
| Keskinapsauta sovellusta | Avaa uusi ikkuna |
| Napsauta sovellusta hiiren oikealla painikkeella | Pidä se telakassa, poista se sieltä tai lopeta se |
| Vedä kuvaketta telakkaa pitkin | Siirrä sitä. Käynnissä olevan sovelluksen vetäminen muiden joukkoon pitää sen siellä |
| Vedä sovelluspainiketta kohti näytön toista reunaa | Siirrä telakka sinne |
| Napsauta sovelluspainiketta hiiren oikealla painikkeella | Aseta _Position_, _Layout_, _Visibility_ ja _Background_ |
| Napsauta sovellusta ruudukossa hiiren oikealla painikkeella tai paina `Delete` | Poista sen asennus |

Muutama sovellus vastaa napsautukseen eri tavalla. Files tuo takaisin vain sillä työtilalla, jolla olet, olevan ikkunan ja avaa muuten uuden. Terminal ja Agent käynnistävät aina toisen ikkunan, vaikka pienennetty ikkuna tuleekin ensin takaisin. Telakassa pitämäsi sovellukset ovat haalistuneita, kun ne eivät ole käynnissä.

Sovelluspainikkeen valikko, Omarchy-valikon _Appearance_ ja päätteen komennot muuttavat kaikki samoja asetuksia:

| Asetus | Mitä se tekee | Omarchy-valikossa | Päätteestä |
| --- | --- | --- | --- |
| _Position_ | Valitsee näytön reunan, jolla telakka sijaitsee | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Asettaa [oletusasettelun](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pitää telakan aina esillä, saa ensimmäisen sovelluksen piilottamaan sen tai pitää sen aina piilossa | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pitää kuvakkeet aina _Glassy_ tai _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Ellet aseta taustaa, kuvakkeet ovat paljaina tyhjällä työtilalla ja lasisella hyllyllä, joka sumentaa niiden takana olevan, kun työtilalla on ikkuna.

Sammuta telakka käyttämällä kohtaa _Appearance > Dock > Visibility > Disable_ tai komentoa `omarchy dock visibility off`.

### Työpöydän kuvakkeet

Työpöytä on paljas sellaisenaan. _Appearance > Desktop Icons_ asettaa kuvakkeet sen vasemmalle tai oikealle puolelle tietokonettasi, kotikansiotasi, asiakirjojasi, levyäsi, verkkoasi, selaintasi, päätettäsi, asetuksiasi ja roskakoriasi varten. Kaksoisnapsauta yhtä avataksesi sen.

Jos haluat vain osan niistä, nimeä haluamasi järjestyksessä:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Ikkunoiden ryhmittely

Ryhmä on useita ikkunoita, jotka jakavat yhden tiilen, kuten välilehdet. Ryhmität ikkunat käyttämällä näppäimiä `Super + G`. Kun olet ryhmässä, jokainen ikkuna, jonka käynnistät sen ollessa aktiivinen, kuuluu ryhmään. Voit siirtyä näiden ryhmiteltyjen ikkunoiden välillä käyttämällä näppäimiä `Super + Ctrl + Arrow Left/Right` tai `Super + Alt + 1/2/3/4` siirtyäksesi suoraan ryhmiteltyihin ikkunoihin järjestyksessä.

Voit siirtää ikkunan pois ryhmittelystä näppäimillä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolella olevia ikkunoita siihen näppäimillä `Super + Alt + Arrows`.

### Ikkunoiden ponnauttaminen ulos

Voit ponnauttaa ikkunan ulos sen työtilavarauksesta näppäimillä `Super + O`. Se kiinnittää sen kelluvana ikkunana, joka seuraa sinua mille tahansa työtilalle, jolle menet. Erinomainen videosoittimille ja vastaaville.

![Activity Monitor ponnautettuna ulos ja kelluvana kahden tiilitetyn ikkunan yläpuolella](images/navigation-popped-window.webp)

### Scratchpad-työtila

On erityinen täysikokoinen scratchpad-työtila, joka asettuu sen työtilan päälle, jolla parhaillaan olet. Pääset sen sisältöön näppäimillä `Super + S`, ja sijoitat ikkunoita sinne näppäimillä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyiseltä työtilalta.

### Quake-konsoli

Lopuksi on puolikkaan korkeuden Quake-konsoli, joka putoaa alas sen työtilan päälle, jolla parhaillaan olet. Vaihda se päälle ja pois näppäimillä `Super + the key above Tab` (grave yhdysvaltalaisissa asetteluissa) ja sijoita ikkuna sinne näppäimillä `Super + Shift + the key above Tab`.

Ensimmäisellä avauskerralla se käynnistää päätteen. Jos haluat mieluummin oletus[agenttisi](32-ai.md) sinne, valitse se kohdasta _Setup > Keyboard > Qconsole_. Koneet, jotka on asennettu ennen tämän asetuksen olemassaoloa, pysyvät agentissa, kunnes muutat sen.

Kun konsolissa on yksi ikkuna, se putoaa alas keskitettyinä paneelina sen sijaan, että se ulottuisi koko näytön leveydelle. Laita siihen toinen sovellus, niin se palaa täyteen leveyteen, jotta niillä kahdella on tilaa olla vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista lähetä se suoraan toiselle työtilalle esimerkiksi näppäimillä `Super + Shift + 1`.

### Siihen tottuminen vie jonkin aikaa!

Tähän tapaan työpöydälläsi liikkumiseen tottuminen vie jonkin aikaa, mutta kun siihen totut, on vaikea palata perinteiseen hiirivetoiseen työpöytäkokemukseen!
