# Ikkunat ja työtilat

Omarchy on laatoittava työpöytä: ikkunat järjestyvät täyttämään näytön sen sijaan, että ne olisivat päällekkäin, ja liikut niiden ja työtilojen (virtuaalisten työpöytien) välillä näppäimistöllä. Kaikki Omarchyssa tapahtuu näppäimistön kautta. _KAIKKI!_

Nopein tapa oppia tämä on antaa Omin näyttää: valitse Omarchy-valikosta _Opi > Kierros Omin kanssa_ tai napsauta ilmoitusta, jonka saat uudessa asennuksessa. Hän avaa muutaman sovelluksen, siirtelee niitä ympäriinsä ja antaa sitten sinun kokeilla pikanäppäimiä itse. Se kestää pari minuuttia, kytkee äänen päälle, jos se on mykistetty, ja päättyy näppäinyhdistelmään `Super + D`.

Kun järjestelmä käynnistyy ensimmäisen kerran, saat tyhjän työtilan, jossa ovat yläpalkki ja telakka, ja voit napsauttaa sovellusta telakassa tai Omarchy-logoa yläpalkissa. Nopea tapa on kuitenkin painaa `Super + Space`, jolloin Omarchy-valikko tulee esiin, ja täältä voit tehdä lähes kaiken.

![Tyhjä työtila, yläpalkki yläpuolella ja kiinnitettyjen sovellusten telakka alapuolella](images/navigation-dock.webp)

Omarchy-valikkoa ei kuitenkaan ole edes tarkoitettu järjestelmän pääasialliseksi käyttötavaksi suurimman osan ajasta. Pääset sitäkin nopeammaksi! Kaikki tärkeimmät sovellukset on sidottu suoraan yksittäisiin pikanäppäimiin. Käynnistät päätteen näppäinyhdistelmällä `Super + Return` ja selaimen näppäinyhdistelmällä `Super + Shift + Return`. Kokeile tehdä toinen toisensa jälkeen, niin näet Hyprlandin laatoituksen taian toiminnassa:

![Selain ja pääte laatoitettuina vierekkäin](images/navigation-browser-terminal.webp)

Voit sitten painaa `Super + J` pinotaksesi ne päällekkäin vierekkäisyyden sijaan:

![Selain pinottuna päätteen päälle](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin paikkoihinsa. Kokeile sitten `Super + Shift + Arrow Right`, kun olet selaimessa, vaihtaaksesi ikkunat keskenään.

Kokeile nyt `Super + Shift + T` käynnistääksesi Activity Monitorin. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi vetää, ja painikkeet sen pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä tahansa se onkin. Voit laatoittaa sen sen laatoituspainikkeella tai näppäinyhdistelmällä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan, koska laatoitetussa ikkunassa ei ole otsikkopalkkia). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Sinulla on siisti neljän ikkunan kokoonpano:

![Neljä laatoitettua ikkunaa: selain, pääte, Activity Monitor ja tiedostonhallinta](images/navigation-fourway-tiling.webp)

### Liikkuminen

Nämä ovat pikanäppäimet, joita käytät koko päivän. Koko luettelo on kohdassa [pikanäppäimet](10-hotkeys.md), ja `Super + K` näyttää sen näytöllä.

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Arrow` | Siirrä kohdistus kyseisessä suunnassa olevaan ikkunaan. Kohdistin siirtyy sen keskelle, ja näytön reunalla kohdistus jatkuu sillä puolella olevalle näytölle |
| `Super + Shift + Arrow` | Vaihda ikkuna kyseisessä suunnassa olevan ikkunan kanssa |
| `Super + 2` | Siirry toiseen työtilaan |
| `Super + Shift + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan (`Super + Shift + 1` siirtää sen takaisin) |
| `Super + Shift + Alt + 2` | Siirrä kohdistettu ikkuna toiseen työtilaan vaihtamatta siihen |
| `Super + W` tai `Super + Q` | Sulje ikkuna |
| `Ctrl + Alt + Delete` | Sulje kaikki ikkunat |
| `Super + F` | Koko näyttö |
| `Super + Alt + F` | Koko leveys, yläpalkki säilyttäen |
| `Super + Ctrl + F` | Koko näyttö ikkunan sisällä (hyvä YouTubelle!) |

Jos pidät `Super`-näppäintä painettuna ja napsautat ikkunaa hiirellä, voit järjestellä, missä se sijaitsee. Jos pidät `Super`-näppäintä painettuna ja käytät hiiren oikeaa painiketta, voit vapaasti muuttaa ikkunan kokoa.

### Useampi näyttö

Kun näyttöjä on useampi kuin yksi, jokaisella näytöllä on omat työtilansa 1–10, ja jokaisen näytön yläpalkki näyttää sen omat työtilat ja sen, jota se parhaillaan näyttää.

- `Super + 2` siirtyy sillä näytöllä, jolla olet, olevaan toiseen työtilaan.
- `Super + Tab` kiertää sillä näytöllä, jolla olet, olevien työtilojen läpi.
- `Super + Shift + Ctrl + Arrows` siirtää ikkunan, jolla olet, kyseisessä suunnassa olevalle näytölle, sen näyttämään työtilaan.
- `Super + Shift + Alt + Arrows` siirtää työtilan, jolla olet, kyseisessä suunnassa olevalle näytölle, jossa se saa saman numeron, jos se on vapaana.

Näyttö säilyttää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin, numeroituina sen jo olemassa olevien jälkeen, ja palaavat vanhojen numerojensa alle, kun näyttö palaa.

### Dwindle vastaan vierivä asettelu

Omarchyn oletusasettelua kutsutaan nimellä dwindle. Se pitää kaikki yhdessä työtilassa avaamasi ikkunat aina näkyvissä, vaikka sen pitäisi pienentää niitä.

![Dwindle-asettelu, jossa kolme ikkunaa jakaa yhden työtilan](images/navigation-dwindle-layout.webp)

Mutta voit myös päättää muuttaa työtilan vieriväksi asetteluksi, jossa ikkunat ovat rivissä vierekkäin, näytön näkyvän reunan ulkopuolelle asti. Tai voit tehdä siitä kelluvan, jossa ikkunat ovat vapaasti päällekkäin ja sijoitat ne itse.

![Vierivä asettelu, jossa on kaksi täyskorkeaa ikkunaa ja ilmoitus siitä, että työtilan asetteluksi on asetettu vierivä](images/navigation-scrolling-layout.webp)

`Super + L` -näppäinyhdistelmän painaminen muuttaa yksittäisen työtilan kelluvaksi, sen painaminen uudelleen muuttaa sen vieriväksi, ja kolmas painallus palauttaa sen dwindleen. `Super + Alt + L` käy ne läpi toiseen suuntaan.

Yläpalkki merkitsee työtilan, jolla olet, sen asettelulla: neliö dwindlelle, kolmio kelluvalle ja ympyrä vierivälle. Myös tuon merkin napsauttaminen kiertää asettelua, ja samoin tekee näyttönäppäin kannettavissa, joissa sellainen on.

Valinta on työtilakohtainen, ja se pysyy. Voit siis pitää työtilan 1 dwindlessa selaamista varten ja työtilan 2 vierivässä koodia varten, ja ne palaavat sellaisina uudelleenkäynnistyksen jälkeen.

Ikkuna, joka kelluu joka tapauksessa (sellainen, jonka nostit esiin näppäinyhdistelmällä `Super + T`, tai sovellus, joka avautuu aina kelluvana), pysyy kelluvana, kun työtila palaa laatoitukseen.

### Oletusasettelu

Uudet työtilat ja kaikki sellaiset, joille et ole antanut omaa asetteluaan näppäinyhdistelmällä `Super + L`, käyttävät oletusasettelua. Valitse se kohdasta _Ulkoasu > Työtilan asettelu_: Laatoitus, Kelluva tai Vierivä. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

Oletuksen muuttaminen palauttaa jokaisen ikkunattoman työtilan siihen, kun taas sellainen, jossa on ikkunoita, säilyttää nykyisen asettelunsa. Telakkaan pienennetty ikkuna lasketaan edelleen ikkunaksi työtilassa, josta se lähti.

### Kelluvat työtilat

Kelluva työtila toimii kuin perinteinen työpöytä: ikkunat ovat päällekkäin, ja siirrät ja mitoitat ne itse. Jokainen ikkuna saa teemasi väreissä olevan otsikkopalkin, jossa on painikkeet pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen.

![Kelluva työtila, jossa on päällekkäisiä ikkunoita, jokaisessa otsikkopalkki ja pienennä-, suurenna-, laatoita- ja sulje-painikkeet](images/navigation-floating-workspace.webp)

- Napsauta ikkunaa tuodaksesi sen eteen.
- Muuta sen kokoa mistä tahansa reunasta tai kulmasta.
- Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan niin, että yläpalkki pysyy näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin.
- `Super + M` pienentää myös kohdistetun ikkunan. Pienennetty ikkuna odottaa telakassa; napsauta sen sovellusta tuodaksesi sen takaisin.

Chrome ja muut Chromium-pohjaiset selaimet saavat saman otsikkopalkin, koska Omarchy asettaa ne käyttämään järjestelmän otsikkopalkkia. Selain, jonka olet vaihtanut takaisin omaan kehykseensä, ohittaa otsikkopalkin ja käyttää sen sijaan omaa otsakealuettaan; `Super + Alt + F` suurentaa sen, ja `Super + M` pienentää sen.

### Telakka

Jokaisella työtilalla on telakka, jossa ovat kiinnittämäsi sovellukset, kaikki käynnissä olevat ja sovelluspainike, joka avaa ruudukon kaikista sovelluksista. `Super + Alt + Space` ja Omarchy-valikon _Apps_ avaavat myös tuon ruudukon. Telakka pysyy esillä, kun työtila on tyhjä, ja kun työtilassa on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Koko näytön ikkuna piilottaa sen kokonaan.

![Telakka kahden laatoitetun ikkunan päällä, tiedostonhallinta ja Neovim](images/navigation-dock-windows.webp)

![Sovellusruudukko, jossa on hakukenttä ja kuvake jokaiselle asennetulle sovellukselle](images/navigation-apps-grid.webp)

| Tee näin | Tähän |
| --- | --- |
| Napsauta sovellusta | Avaa se tai tuo sen ikkuna eteen. Napsauta uudelleen kiertääksesi sen ikkunoiden läpi |
| Napsauta sovellusta keskipainikkeella | Avaa uusi ikkuna |
| Napsauta sovellusta oikealla painikkeella | Pidä se telakassa, poista se sieltä tai sulje se |
| Vedä kuvaketta telakkaa pitkin | Siirrä sitä. Käynnissä olevan sovelluksen vetäminen muiden joukkoon pitää sen siellä |
| Vedä sovelluspainiketta kohti näytön toista reunaa | Siirrä telakka sinne |
| Napsauta sovelluspainiketta oikealla painikkeella | Aseta _Position_, _Layout_, _Visibility_ ja _Background_ |
| Napsauta sovellusta ruudukossa oikealla painikkeella tai paina `Delete` | Poista sen asennus |

Muutama sovellus vastaa napsautukseen eri tavalla. Files tuo takaisin vain sillä työtilalla olevan ikkunan, jolla olet, ja avaa muuten uuden. Terminal ja Agent käynnistävät aina toisen ikkunan, vaikka pienennetty ikkuna palaa ensin. Sovellukset, joita pidät telakassa, ovat haalistuneita, kun ne eivät ole käynnissä.

Sovelluspainikkeen valikko, Omarchy-valikon _Appearance_ ja päätteen komennot muuttavat kaikki samoja asetuksia:

| Asetus | Mitä se tekee | Omarchy-valikossa | Päätteestä |
| --- | --- | --- | --- |
| _Position_ | Valitsee näytön reunan, jolla telakka sijaitsee | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Asettaa [oletusasettelun](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pitää telakan aina esillä, saa ensimmäisen sovelluksen piilottamaan sen tai pitää sen aina piilossa | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pitää kuvakkeet aina _Glassy_- tai _Clear_-muodossa | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Ellet aseta taustaa, kuvakkeet seisovat paljaina tyhjässä työtilassa ja lasimaisella hyllyllä, joka sumentaa sen takana olevan, kun työtilassa on ikkuna.

Kytke telakka pois käytöstä kohdasta _Appearance > Dock > Visibility > Disable_ tai komennolla `omarchy dock visibility off`. Se tulee sen jälkeen esiin vain, kun ikkuna on pienennettynä, jotta saat tuon ikkunan takaisin, ellei palkissa ole [ikkunaluetteloa tai valikkopalkkia](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Työpöytäkuvakkeet

Työpöytä on paljas sellaisena kuin se tulee. _Appearance > Desktop Icons_ sijoittaa kuvakkeet sen vasemmalle tai oikealle puolelle: tietokoneellesi, kotikansiollesi, asiakirjoillesi, levyllesi, verkollesi, selaimellesi, päätteellesi, asetuksillesi ja roskakorillesi. Kaksoisnapsauta yhtä avataksesi sen.

Jos haluat vain osan niistä, nimeä haluamasi järjestyksessä:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Ikkunoiden ryhmittely

Ryhmä on useita ikkunoita, jotka jakavat yhden laatan, kuten välilehdet. Ryhmität ikkunat näppäinyhdistelmällä `Super + G`. Kun olet ryhmässä, jokainen ikkuna, jonka käynnistät sen ollessa aktiivinen, kuuluu ryhmään. Voit liikkua näiden ryhmiteltyjen ikkunoiden välillä näppäinyhdistelmällä `Super + Ctrl + Arrow Left/Right` tai näppäinyhdistelmällä `Super + Alt + 1/2/3/4` siirtyäksesi suoraan ryhmiteltyihin ikkunoihin järjestyksessä.

Voit siirtää ikkunan pois ryhmästä näppäinyhdistelmällä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolella olevia ikkunoita siihen näppäinyhdistelmällä `Super + Alt + Arrows`.

### Ikkunoiden nostaminen esiin

Voit nostaa ikkunan pois sen työtilavarauksesta näppäinyhdistelmällä `Super + O`. Se kiinnittää sen kelluvana ikkunana, joka seuraa sinua mihin tahansa työtilaan menetkin. Erinomainen videosoittimille ja vastaaville.

![Activity Monitor nostettuna esiin ja kellumassa kahden laatoitetun ikkunan yläpuolella](images/navigation-popped-window.webp)

### Scratchpad-työtila

On erityinen täysikokoinen scratchpad-työtila, joka asettuu sen työtilan päälle, jolla parhaillaan olet. Pääset siihen, mitä siellä on, näppäinyhdistelmällä `Super + S`, ja sijoitat ikkunoita sinne näppäinyhdistelmällä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyisestä työtilasta.

### Quake-konsoli

Lopuksi on puolikkaan korkeuden Quake-konsoli, joka laskeutuu sen työtilan päälle, jolla parhaillaan olet. Kytke se näppäinyhdistelmällä `Super + the key above Tab` (grave US-asetteluissa) ja sijoita ikkuna sinne näppäinyhdistelmällä `Super + Shift + the key above Tab`.

Ensimmäisellä avauskerralla se käynnistää päätteen. Jos haluat mieluummin oletus[agenttisi](32-ai.md) sinne, valitse se kohdasta _Setup > Keyboard > Qconsole_. Koneet, jotka on asennettu ennen tämän asetuksen olemassaoloa, pysyvät agentissa, kunnes muutat sen.

Kun konsolissa on yksi ikkuna, se laskeutuu keskitettynä paneelina sen sijaan, että se ulottuisi koko näytön leveydelle. Laita siihen toinen sovellus, niin se palaa koko leveyteen, jotta niillä kahdella on tilaa olla vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista, lähetä se suoraan toiseen työtilaan esimerkiksi näppäinyhdistelmällä `Super + Shift + 1`.

### Siihen tottuminen vie aikansa!

Tähän tapaan navigoida työpöydälläsi tottuminen vie hieman aikaa, mutta kun tottut, on vaikea palata perinteiseen hiirivetoiseen työpöytäkokemukseen!
