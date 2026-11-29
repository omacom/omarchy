# Navigointi

Kaikki Omarchyssa tapahtuu näppäimistön kautta — _KAIKKI!_ Kun järjestelmä käynnistyy ensimmäisen kerran, et kirjaimellisesti saa mitään aikaan pelkällä hiirellä. Mutta voit painaa `Super + Space` paljastaaksesi Omarchy-valikon, ja täältä voit tehdä melkein kaiken.

Mutta Omarchy-valikon ei ole edes tarkoitus olla pääasiallinen tapa käyttää järjestelmää suurimman osan ajasta. Pääsemme nopeammaksikin! Kaikki tärkeimmät sovellukset on sidottu suoraan yksittäisiin pikanäppäimiin. Käynnistät päätteen näppäimillä `Super + Return` ja selaimen näppäimillä `Super + Shift + Return`. Kokeile tehdä toinen toisensa jälkeen, niin näet Hyprlandin laatoituksen taian toiminnassa:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Voit sitten painaa `Super + J` pinotaksesi ne päällekkäin vierekkäin olemisen sijaan:

 ![navigation-stacked](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin asentoihinsa. Kokeile sitten `Super + Shift + Arrow Right` selaimessa ollessasi vaihtaaksesi ikkunat.

Kokeile nyt `Super + Shift + T` käynnistääksesi Activity monitorin. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi vetää, ja painikkeet sen pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä tahansa se onkin. Voit laatoittaa sen käyttämällä sen laatoituspainiketta tai näppäimiä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan, koska laatoitetulla ikkunalla ei ole otsikkopalkkia). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Sinulla on siisti neljän ikkunan kokoonpano:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Siirryt aktiiviseksi haluamasi ikkunan välillä näppäimillä `Super + Arrow`. Tämä vaihtaa kohdistuksen ja siirtää osoittimen uuden sovelluksen keskelle. Näytön reunalla se jatkaa sillä puolella olevalle näytölle.

Jos painat `Super + Shift + 2`, siirrät parhaillaan kohdistetun sovelluksen toiselle työtilalle. `Super + Shift + 1` siirtää sen takaisin. (Ja `Super + Shift + Alt + 2` siirtää parhaillaan kohdistetun sovelluksen toiselle työtilalle vaihtamatta siihen).

Useammalla kuin yhdellä näytöllä jokaisella näytöllä on omat työtilansa 1–10. `Super + 2` siirtyy käyttämäsi näytön toiselle työtilalle, ja jokaisen näytön yläpalkki näyttää sen omat työtilat ja sen, jota se parhaillaan näyttää. `Super + Tab` selaa käyttämäsi näytön työtiloja läpi. `Super + Shift + Ctrl + Arrows` siirtää käyttämäsi ikkunan siihen suuntaan olevalle näytölle, sen näyttämälle työtilalle, ja `Super + Shift + Alt + Arrows` siirtää käyttämäsi työtilan siihen suuntaan olevalle näytölle, jossa se saa saman numeron, jos se on vapaa. Näyttö säilyttää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin numeroituna sen jo olemassa olevien perään ja palaavat vanhoilla numeroillaan, kun näyttö palaa.

Jos pidät `Super`-näppäintä pohjassa ja napsautat ikkunaa hiirellä, voit järjestellä sen sijaintia uudelleen. Jos pidät `Super`-näppäintä pohjassa ja käytät hiiren oikeaa painiketta, voit vapaasti muuttaa ikkunan kokoa.

Suljet ikkunan näppäimillä `Super + W` tai `Super + Q` (ja suljet kaikki ikkunat näppäimillä `Ctrl + Alt + Delete`).

Voit myös siirtyä koko näytölle näppäimillä `Super + F` tai jopa vain koko leveydelle (yläpalkki säilyttäen) näppäimillä `Super + Alt + F` tai koko näytölle ikkunan sisällä näppäimillä `Super + Ctrl + F` (hyvä YouTubelle!).

### Dwindle vs scrolling-asettelu

Omarchyn oletusasettelu on nimeltään dwindle. Se pitää kaikki yhdelle työtilalle avaamasi ikkunat näkyvissä koko ajan, vaikka sen pitäisi pienentää niitä.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mutta voit myös valita muuttaa työtilan scrolling-asetteluksi, jossa ikkunat rivittyvät vierekkäin näytön näkyvän reunan ulkopuolelle. Tai voit tehdä siitä kelluvan, jossa ikkunat limittyvät vapaasti ja sijoitat ne itse.

Näppäinten `Super + L` painaminen tekee yksittäisestä työtilasta kelluvan, sen painaminen uudelleen tekee siitä scrolling-asettelun, ja kolmas painallus palauttaa sen dwindleen. `Super + Alt + L` käy ne läpi toiseen suuntaan. Ikkuna, joka kelluu joka tapauksessa — sellainen, jonka irrotit näppäimillä `Super + T`, tai sovellus, joka avautuu aina kelluvana — pysyy kelluvana, kun työtila palaa laatoitukseen. Yläpalkki merkitsee käyttämäsi työtilan sen asettelulla: neliö dwindlelle, kolmio kelluvalle ja ympyrä scrollingille. Myös tuon merkin napsauttaminen selaa asettelua, ja niin tekee myös näyttönäppäin kannettavissa, joissa sellainen on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valinta on työtilakohtainen, ja se pysyy. Voit siis pitää työtilan 1 dwindlessa selailua varten ja työtilan 2 scrollingissa koodia varten, ja ne palaavat sellaisina uudelleenkäynnistyksen jälkeen.

Jos haluat käyttää scrolling-asettelua oletuksena, voit asettaa sen tiedostossa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Kelluvat työtilat

Kelluva työtila toimii kuin perinteinen työpöytä: ikkunat limittyvät, ja siirrät ja mitoitat ne itse. Jokainen ikkuna saa teemasi väreissä olevan otsikkopalkin, jossa on painikkeet pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Myös `Super + M` pienentää kohdistetun ikkunan. Pienennetty ikkuna odottaa telakassa; napsauta sen sovellusta tuodaksesi sen takaisin. Napsauta ikkunaa tuodaksesi sen eteen. Muuta sen kokoa mistä tahansa reunasta tai kulmasta. Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan pitäen samalla yläpalkin näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin. Chrome ja muut Chromium-pohjaiset selaimet, Disks ja Document Viewer ohittavat otsikkopalkin ja käyttävät sen sijaan omaa otsakealuettaan; `Super + Alt + F` suurentaa ne, ja `Super + M` pienentää ne.

Jokaisella työtilalla on telakka, jossa ovat kiinnittämäsi sovellukset, kaikki käynnissä olevat ja sovelluspainikkeen takana ruudukko jokaisesta sovelluksesta, jonka myös `Super + Alt + Space` ja Omarchy-valikon _Apps_ avaavat. Napsauta sovellusta ruudukossa hiiren oikealla painikkeella tai paina `Delete` poistaaksesi sen asennuksen. Napsauta sovellusta avataksesi sen tai tuodaksesi sen ikkunan eteen; napsauta uudelleen selataksesi sen ikkunoita läpi. Files tuo takaisin vain ikkunan käyttämältäsi työtilalta ja avaa muuten uuden, ja Terminal ja Agent käynnistävät aina uuden, vaikka pienennetty ikkuna palaa ensin. Keskinapsautus avaa uuden ikkunan. Vedä kuvaketta telakkaa pitkin siirtääksesi sitä; käynnissä olevan sovelluksen vetäminen muiden joukkoon pitää sen siellä. Napsauta hiiren oikealla painikkeella pitääksesi sovelluksen telakassa, poistaaksesi sen sieltä tai lopettaaksesi sen. Telakka pysyy esillä työtilan ollessa tyhjä, ja kun työtilalla on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Koko näytön ikkuna piilottaa sen kokonaan. Vedä sovelluspainiketta kohti näytön toista reunaa siirtääksesi telakan sinne. Napsauta sitä hiiren oikealla painikkeella saadaksesi _Position_ valitaksesi reunan, _Layout_ asettaaksesi oletusasettelun, kuten _Appearance > Workspace Layout_ tekee, ja _Visibility_ pitääksesi telakan aina päällä, saadaksesi ensimmäisen sovelluksen piilottamaan sen tai pitääksesi sen aina piilossa. `omarchy dock visibility always` asettaa sen päätteestä. Sijainti on myös kohdassa _Appearance > Dock > Dock Position_, ja `omarchy dock position left` asettaa sen päätteestä. Sovellukset, jotka pidät telakassa, ovat haalistuneita, kun ne eivät ole käynnissä. Kytkeäksesi telakan pois päältä käytä kohtaa _Appearance > Dock > Dock Visibility > Disable Dock_ tai komentoa `omarchy dock visibility off`.

Uudet työtilat ja kaikki, joille et ole antanut omaa asetteluaan näppäimillä `Super + L`, käyttävät oletusasettelua. Oletuksen muuttaminen palauttaa jokaisen ikkunattoman työtilan siihen, kun taas ikkunoita sisältävä säilyttää nykyisen asettelunsa. Telakkaan pienennetty ikkuna lasketaan edelleen ikkunaksi työtilalla, jolta se lähti. Valitse se kohdasta _Appearance > Workspace Layout_: Tiling, Floating tai Scrolling. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

### Ikkunoiden ryhmittely

Ikkunoita voidaan ryhmitellä näppäimillä `Super + G`. Kun olet ryhmässä, jokainen ikkuna, jonka käynnistät sen ollessa aktiivisena, kuuluu ryhmään. Voit siirtyä näiden ryhmiteltyjen ikkunoiden välillä näppäimillä `Super + Ctrl + Arrow Left/Right` tai `Super + Alt + 1/2/3/4` siirtyäksesi suoraan ryhmiteltyihin ikkunoihin järjestyksessä.

Voit siirtää ikkunan pois ryhmittelystä näppäimillä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolisia ikkunoita siihen näppäimillä `Super + Alt + Arrows`.

### Ikkunoiden irrottaminen

Voit irrottaa ikkunan sen työtilavarauksesta näppäimillä `Super + O`. Se kiinnittää sen kelluvaksi ikkunaksi, joka seuraa sinua mille tahansa työtilalle siirrytkin. Loistavaa videosoittimille ja vastaaville.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-työtila

On olemassa erityinen koko näytön scratchpad-työtila, joka asettuu minkä tahansa parhaillaan käyttämäsi työtilan päälle. Pääset sen sisältöön näppäimillä `Super + S`, ja sijoitat ikkunoita sinne näppäimillä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyiseltä työtilalta.

### Quake-konsoli

Lopuksi on puolen korkeuden Quake-konsoli, joka putoaa alas minkä tahansa parhaillaan käyttämäsi työtilan päälle. Vaihda sitä näppäimillä `Super + the key above Tab` (grave yhdysvaltalaisissa asetteluissa) ja sijoita ikkuna sinne näppäimillä `Super + Shift + the key above Tab`.

Ensimmäisellä avauskerralla se käynnistää oletusagenttisi tai pyytää sinua valitsemaan sellaisen, jos et ole vielä valinnut. Kun konsolissa on yksi ikkuna, se putoaa alas keskitettynä paneelina sen sijaan, että se ulottuisi koko näytön leveydelle. Aseta sinne toinen sovellus, niin se palaa täyteen leveyteen, jotta kahdella on tilaa olla vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista lähetä se suoraan toiseen työtilaan esimerkiksi näppäimillä `Super + Shift + 1`.

### Tähän tottuminen vie aikansa!

Kestää hetken tottua työpöydälläsi liikkumiseen tällä tavalla, mutta kun totut, on vaikea palata perinteiseen hiirivetoiseen työpöytäkokemukseen!
