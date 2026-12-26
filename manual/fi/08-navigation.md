# Ikkunat ja työtilat

Omarchy on laatoittava työpöytä: ikkunat järjestyvät täyttämään näytön sen sijaan, että ne menisivät päällekkäin, ja siirryt niiden ja työtilojen (virtuaalityöpöytien) välillä näppäimistöltä. Kaikki Omarchyssa tapahtuu näppäimistön kautta. _KAIKKI!_

Kun järjestelmä käynnistyy ensimmäisen kerran, saat tyhjän työtilan, jossa on yläpalkki ja telakka, ja voit napsauttaa sovellusta telakassa tai Omarchy-logoa yläpalkissa. Nopea tapa on kuitenkin painaa `Super + Space`, jolloin Omarchy-valikko tulee esiin, ja täältä voit tehdä melkein kaiken.

![Tyhjä työtila, jossa on yläpalkki ylhäällä ja kiinnitettyjen sovellusten telakka alhaalla](images/navigation-dock.webp)

Mutta Omarchy-valikkoa ei ole edes tarkoitettu järjestelmän pääasialliseksi käyttötavaksi suurimman osan ajasta. Voit päästä vielä nopeammaksi! Kaikki tärkeimmät sovellukset on sidottu suoraan yksittäisiin pikanäppäimiin. Käynnistät päätteen näppäinyhdistelmällä `Super + Return` ja selaimen näppäinyhdistelmällä `Super + Shift + Return`. Kokeile tehdä toinen toisensa jälkeen, niin näet Hyprlandin laatoituksen taian toiminnassa:

![Selain ja pääte laatoitettuna vierekkäin](images/navigation-browser-terminal.webp)

Sitten voit painaa `Super + J` pinotaksesi ne toistensa päälle vierekkäin asettamisen sijaan:

![Selain pinottuna päätteen päälle](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin asentoihinsa. Kokeile sitten näppäinyhdistelmää `Super + Shift + Arrow Right`, kun olet selaimessa, vaihtaaksesi ikkunoiden paikat keskenään.

Kokeile nyt näppäinyhdistelmää `Super + Shift + T` käynnistääksesi Activity Monitorin. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi vetää, ja painikkeet sen pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä tahansa se onkin. Voit laatoittaa sen sen laatoituspainikkeella tai näppäinyhdistelmällä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan, koska laatoitetulla ikkunalla ei ole otsikkopalkkia). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Sinulla on siisti neljän ikkunan kokoonpano:

![Neljä laatoitettua ikkunaa: selain, pääte, Activity Monitor ja tiedostonhallinta](images/navigation-fourway-tiling.webp)

### Liikkuminen

Nämä ovat pikanäppäimet, joita käytät koko päivän. Koko luettelo on kohdassa [pikanäppäimet](10-hotkeys.md), ja `Super + K` näyttää sen näytöllä.

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Arrow` | Siirrä kohdistus ikkunaan siinä suunnassa. Osoitin siirtyy sen keskelle, ja näytön reunalla kohdistus jatkuu sillä puolella olevalle näytölle |
| `Super + Shift + Arrow` | Vaihda ikkunan paikka siinä suunnassa olevan ikkunan kanssa |
| `Super + 2` | Siirry toiseen työtilaan |
| `Super + Shift + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan (`Super + Shift + 1` siirtää sen takaisin) |
| `Super + Shift + Alt + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan vaihtamatta siihen |
| `Super + W` tai `Super + Q` | Sulje ikkuna |
| `Ctrl + Alt + Delete` | Sulje kaikki ikkunat |
| `Super + F` | Koko näyttö |
| `Super + Alt + F` | Koko leveys yläpalkki säilyttäen |
| `Super + Ctrl + F` | Koko näyttö ikkunan sisällä (hyvä YouTubelle!) |

Jos pidät `Super`-näppäintä painettuna ja napsautat ikkunaa hiirellä, voit järjestää sen paikan uudelleen. Jos pidät `Super`-näppäintä painettuna ja käytät hiiren oikeaa painiketta, voit muuttaa ikkunan kokoa vapaasti.

### Useampi kuin yksi näyttö

Kun näyttöjä on useampi kuin yksi, jokaisella näytöllä on omat työtilansa 1–10, ja jokaisen näytön yläpalkki näyttää sen omat työtilat ja sen, jota se parhaillaan näyttää.

- `Super + 2` siirtyy käyttämäsi näytön toiseen työtilaan.
- `Super + Tab` selaa käyttämäsi näytön työtiloja.
- `Super + Shift + Ctrl + Arrows` siirtää käyttämäsi ikkunan siinä suunnassa olevalle näytölle, sen parhaillaan näyttämään työtilaan.
- `Super + Shift + Alt + Arrows` siirtää käyttämäsi työtilan siinä suunnassa olevalle näytölle, jossa se saa saman numeron, jos se on vapaana.

Näyttö säilyttää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin numeroituina sen jo olemassa olevien jälkeen ja palaavat vanhoilla numeroillaan, kun näyttö palaa.

### Dwindle vs. scrolling-asettelu

Omarchyn oletusasettelu on nimeltään dwindle. Se pitää kaikki yhdelle työtilalle avaamasi ikkunat näkyvissä kaiken aikaa, vaikka sen pitäisi pienentää ne.

![Dwindle-asettelu, jossa kolme ikkunaa jakaa yhden työtilan](images/navigation-dwindle-layout.webp)

Mutta voit myös valita muuttaa työtilan scrolling-asetteluksi, jossa ikkunat on asetettu vierekkäin näytön näkyvän reunan ulkopuolelle asti. Tai voit tehdä siitä kelluvan, jolloin ikkunat menevät vapaasti päällekkäin ja asetat ne itse.

![Scrolling-asettelu, jossa on kaksi täyskorkeaa ikkunaa ja ilmoitus, että työtilan asetteluksi on asetettu scrolling](images/navigation-scrolling-layout.webp)

`Super + L` -näppäinyhdistelmän painaminen tekee yksittäisestä työtilasta kelluvan, sen painaminen uudelleen tekee siitä vierivän ja kolmas painallus palauttaa sen dwindleen. `Super + Alt + L` käy ne läpi toiseen suuntaan.

Yläpalkki merkitsee käyttämäsi työtilan sen asettelulla: neliö dwindlelle, kolmio kelluvalle ja ympyrä vierivälle. Myös kyseisen merkin napsauttaminen vaihtaa asettelua, ja samoin tekee näyttönäppäin kannettavissa, joissa sellainen on.

Valinta on työtilakohtainen ja se pysyy. Voit siis pitää työtilan 1 dwindlessa selailua varten ja työtilan 2 scrollingissa koodia varten, ja ne palaavat sellaisina uudelleenkäynnistyksen jälkeen.

Ikkuna, joka kelluu muutenkin (sellainen, jonka irrotit näppäinyhdistelmällä `Super + T`, tai sovellus, joka avautuu aina kelluvana), pysyy kelluvana, kun työtila palaa laatoitukseen.

### Oletusasettelu

Uudet työtilat ja kaikki, joille et ole antanut omaa asettelua näppäinyhdistelmällä `Super + L`, käyttävät oletusasettelua. Valitse se kohdasta _Appearance > Workspace Layout_: Tiling, Floating tai Scrolling. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

Oletuksen muuttaminen palauttaa siihen jokaisen työtilan, jossa ei ole ikkunoita, kun taas ikkunoita sisältävä työtila säilyttää nykyisen asettelunsa. Telakkaan pienennetty ikkuna lasketaan edelleen ikkunaksi työtilalla, jolta se lähti.

### Kelluvat työtilat

Kelluva työtila toimii kuin perinteinen työpöytä: ikkunat menevät päällekkäin, ja siirrät ja koostat ne itse. Jokainen ikkuna saa teemasi väreissä olevan otsikkopalkin, jossa on painikkeet pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen.

![Kelluva työtila, jossa on päällekkäisiä ikkunoita, joista jokaisessa on otsikkopalkki ja pienennä-, suurenna-, laatoita- ja sulje-painikkeet](images/navigation-floating-workspace.webp)

- Napsauta ikkunaa tuodaksesi sen eteen.
- Muuta sen kokoa mistä tahansa reunasta tai kulmasta.
- Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan siten, että yläpalkki pysyy näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin.
- Myös `Super + M` pienentää kohdistetun ikkunan. Pienennetty ikkuna odottaa telakassa; napsauta sen sovellusta tuodaksesi sen takaisin.

Chrome ja muut Chromium-pohjaiset selaimet saavat saman otsikkopalkin, koska Omarchy asettaa ne käyttämään järjestelmän otsikkopalkkia. Selain, jonka olet vaihtanut takaisin omaan kehykseensä, jättää otsikkopalkin väliin ja käyttää sen sijaan omaa otsakettaan; `Super + Alt + F` suurentaa sen ja `Super + M` pienentää sen.

### Telakka

Jokaisessa työtilassa on telakka, jossa ovat kiinnittämäsi sovellukset, kaikki käynnissä olevat ja sovelluspainike, joka avaa ruudukon jokaisesta sovelluksesta. Myös `Super + Alt + Space` ja Omarchy-valikon _Apps_ avaavat kyseisen ruudukon. Telakka pysyy poissa, kun työtila on tyhjä, ja kun työtilassa on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Koko näytön ikkuna piilottaa sen kokonaan.

![Telakka kahden laatoitetun ikkunan päällä, tiedostonhallinta ja Neovim](images/navigation-dock-windows.webp)

![Sovellusruudukko, jossa on hakukenttä ja kuvake jokaiselle asennetulle sovellukselle](images/navigation-apps-grid.webp)

| Tee näin | Tehdäksesi tämän |
| --- | --- |
| Napsauta sovellusta | Avaa se tai tuo sen ikkuna eteen. Napsauta uudelleen selataksesi sen ikkunoita |
| Napsauta sovellusta hiiren keskipainikkeella | Avaa uusi ikkuna |
| Napsauta sovellusta hiiren oikealla painikkeella | Pidä se telakassa, poista se sieltä tai lopeta se |
| Vedä kuvaketta telakkaa pitkin | Siirrä se. Käynnissä olevan sovelluksen vetäminen muiden joukkoon pitää sen siellä |
| Vedä sovelluspainiketta kohti näytön toista reunaa | Siirrä telakka sinne |
| Napsauta sovelluspainiketta hiiren oikealla painikkeella | Aseta _Position_, _Layout_, _Visibility_ ja _Background_ |
| Napsauta sovellusta ruudukossa hiiren oikealla painikkeella tai paina `Delete` | Poista sen asennus |

Muutama sovellus vastaa napsautukseen eri tavalla. Files tuo takaisin vain käyttämässäsi työtilassa olevan ikkunan ja avaa muussa tapauksessa uuden. Terminal ja Agent käynnistävät aina uuden ikkunan, mutta pienennetty ikkuna palaa ensin. Sovellukset, jotka pidät telakassa, ovat haalistuneita, kun ne eivät ole käynnissä.

Sovelluspainikkeen valikko, Omarchy-valikon _Appearance_ ja päätteen komennot muuttavat kaikki samoja asetuksia:

| Asetus | Mitä se tekee | Omarchy-valikossa | Päätteestä |
| --- | --- | --- | --- |
| _Position_ | Valitsee näytön reunan, jolla telakka sijaitsee | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Asettaa [oletusasettelun](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pitää telakan aina päällä, antaa ensimmäisen sovelluksen piilottaa sen tai pitää sen aina piilossa | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pitää kuvakkeet aina tilassa _Glassy_ tai _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Ellet aseta taustaa, kuvakkeet ovat paljaina tyhjällä työtilalla ja lasisella hyllyllä, joka sumentaa niiden takana olevan, kun työtilassa on ikkuna.

Poista telakka käytöstä valitsemalla _Appearance > Dock > Visibility > Disable_ tai komennolla `omarchy dock visibility off`.

### Työpöydän kuvakkeet

Työpöytä on sellaisenaan paljas. _Appearance > Desktop Icons_ asettaa sen vasempaan tai oikeaan reunaan kuvakkeet tietokoneellesi, kotikansiollesi, asiakirjoillesi, levyllesi, verkollesi, selaimellesi, päätteellesi, asetuksillesi ja roskakorillesi. Kaksoisnapsauta yhtä avataksesi sen.

Jos haluat vain osan niistä, nimeä haluamasi järjestyksessä:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Ikkunoiden ryhmittely

Ryhmä on useita ikkunoita, jotka jakavat yhden laatan, kuten välilehdet. Ryhmittelet ikkunat näppäinyhdistelmällä `Super + G`. Kun olet ryhmässä, jokainen ikkuna, jonka käynnistät sen ollessa aktiivinen, kuuluu ryhmään. Voit siirtyä näiden ryhmiteltyjen ikkunoiden välillä näppäinyhdistelmällä `Super + Ctrl + Arrow Left/Right` tai näppäinyhdistelmällä `Super + Alt + 1/2/3/4` siirtyäksesi suoraan ryhmiteltyihin ikkunoihin järjestyksessä.

Voit siirtää ikkunan pois ryhmittelystä näppäinyhdistelmällä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolisia ikkunoita siihen näppäinyhdistelmällä `Super + Alt + Arrows`.

### Ikkunoiden irrottaminen

Voit irrottaa ikkunan sen työtilavarauksesta näppäinyhdistelmällä `Super + O`. Se kiinnittää sen kelluvaksi ikkunaksi, joka seuraa sinua mihin tahansa työtilaan siirrytkin. Erinomainen videosoittimille ja vastaaville.

![Activity Monitor irrotettuna ja kellumassa kahden laatoitetun ikkunan päällä](images/navigation-popped-window.webp)

### Scratchpad-työtila

On olemassa erityinen täysikokoinen scratchpad-työtila, joka asettuu parhaillaan käyttämäsi työtilan päälle. Pääset sen sisältöön näppäinyhdistelmällä `Super + S` ja asetat sinne ikkunoita näppäinyhdistelmällä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyisestä työtilasta.

### Quake-konsoli

Lopuksi on puolikkaan korkeuden Quake-konsoli, joka putoaa alas parhaillaan käyttämäsi työtilan päälle. Vaihda se päälle ja pois näppäinyhdistelmällä `Super + the key above Tab` (grave Yhdysvaltain asetteluissa) ja aseta sinne ikkuna näppäinyhdistelmällä `Super + Shift + the key above Tab`.

Ensimmäisellä kerralla, kun se avautuu, se käynnistää oletus[agenttisi](32-ai.md) tai pyytää sinua valitsemaan sellaisen, jos et ole vielä valinnut. Kun konsolissa on yksi ikkuna, se putoaa alas keskitettynä paneelina sen sijaan, että se ulottuisi koko näytön levyiseksi. Aseta siihen toinen sovellus, niin se palaa täyteen leveyteen, jotta niillä kahdella on tilaa olla vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista lähetä se suoraan toiseen työtilaan esimerkiksi näppäinyhdistelmällä `Super + Shift + 1`.

### Totuttelu vie aikansa!

Näin työpöydällä liikkumiseen tottuminen vie hieman aikaa, mutta kun siihen tottuu, perinteiseen hiirivetoiseen työpöytäkokemukseen palaaminen on vaikeaa!
