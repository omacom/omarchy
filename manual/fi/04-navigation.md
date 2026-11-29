# Navigointi

Kaikki Omarchyssa tapahtuu näppäimistöllä — _KAIKKI!_ Kun järjestelmä käynnistyy ensimmäisen kerran, et kirjaimellisesti voi tehdä mitään pelkällä hiirellä. Mutta voit painaa `Super + Space` paljastaaksesi Omarchy-valikon, ja sieltä voit tehdä melkein kaiken.

Mutta Omarchy-valikkoa ei ole edes tarkoitettu järjestelmän pääasialliseksi käyttötavaksi suurimman osan ajasta. Pääsemme nopeammaksikin! Kaikki tärkeimmät sovellukset on sidottu suoraan yksittäisiin pikanäppäimiin. Käynnistät päätteen näppäimillä `Super + Return` ja selaimen näppäimillä `Super + Shift + Return`. Kokeile tehdä yksi toisensa jälkeen, niin näet Hyprlandin laatoituksen taian toiminnassa:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Voit sitten painaa `Super + J` pinotaksesi ne päällekkäin vierekkäisyyden sijaan:

 ![navigation-stacked](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin asentoihinsa. Kokeile sitten `Super + Shift + Arrow Right` selaimessa ollessasi vaihtaaksesi ikkunat keskenään.

Kokeile nyt `Super + Shift + T` käynnistääksesi Toimintomonitorin. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi vetää, sekä painikkeet sen pienentämiseen, suurentamiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä tahansa se onkin. Voit laatoittaa sen käyttämällä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Saat siistin neljän ikkunan kokoonpanon:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Siirryt aktiiviseksi haluamasi ikkunan välillä näppäimillä `Super + Arrow`. Tämä vaihtaa fokuksen ja siirtää kursorin uuden sovelluksen keskelle. Näytön reunalla se jatkaa sillä puolella olevalle monitorille.

Jos painat `Super + Shift + 2`, siirrät parhaillaan fokuksessa olevan sovelluksen toiselle työtilalle. `Super + Shift + 1` siirtää sen takaisin. (Ja `Super + Shift + Alt + 2` siirtää parhaillaan fokuksessa olevan sovelluksen toiselle työtilalle vaihtamatta siihen).

Useammalla kuin yhdellä monitorilla jokaisella monitorilla on omat työtilansa 1–10. `Super + 2` siirtyy sillä monitorilla, jolla olet, toiseen työtilaan, ja jokaisen monitorin yläpalkki näyttää sen omat työtilat ja sen, jota se parhaillaan näyttää. `Super + Tab` kiertää sillä monitorilla, jolla olet, olevien työtilojen läpi. `Super + Shift + Ctrl + Arrows` siirtää ikkunan, jolla olet, siihen suuntaan olevalle monitorille, sen näyttämälle työtilalle, ja `Super + Shift + Alt + Arrows` siirtää työtilan, jolla olet, siihen suuntaan olevalle monitorille, jossa se saa saman numeron, jos se on vapaa. Monitori säilyttää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin, numeroituina sen jo olemassa olevien perään, ja palaavat vanhojen numerojensa alle, kun monitori palaa.

Jos pidät `Super` pohjassa ja käytät hiirtä ikkunan napsauttamiseen, voit järjestellä, missä se sijaitsee. Jos pidät `Super` pohjassa ja käytät hiiren oikeaa painiketta, voit muuttaa ikkunan kokoa vapaasti.

Suljet ikkunan näppäimillä `Super + W` tai `Super + Q` (ja suljet kaikki ikkunat näppäimillä `Ctrl + Alt + Delete`).

Voit myös siirtyä koko näytölle näppäimillä `Super + F` tai vaikka vain koko leveydelle (yläpalkki säilyttäen) näppäimillä `Super + Alt + F` tai koko näytölle ikkunan sisällä näppäimillä `Super + Ctrl + F` (hyvä YouTubelle!).

### Dwindle verrattuna vierivään asetteluun

Omarchyn oletusasettelu on nimeltään dwindle. Se pitää kaikki yhdelle työtilalle avaamasi ikkunat näkyvissä koko ajan, vaikka sen täytyisi kutistaa niitä.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mutta voit myös valita muuttaa työtilan vieriväksi asetteluksi, jossa ikkunat on rivitetty vierekkäin, näytön näkyvän reunan ulkopuolelle. Tai voit tehdä siitä kelluvan, jossa ikkunat limittyvät vapaasti ja sijoitat ne itse.

`Super + L` painaminen tekee yksittäisestä työtilasta kelluvan, sen painaminen uudelleen tekee siitä vierivän, ja kolmas painallus palauttaa sen dwindleen. `Super + Alt + L` käy ne läpi toiseen suuntaan. Ikkuna, joka kelluu joka tapauksessa — sellainen, jonka irrotit näppäimillä `Super + T`, tai sovellus, joka avautuu aina kelluvana — pysyy kelluvana, kun työtila palaa laatoitukseen. Yläpalkki merkitsee työtilan, jolla olet, sen asettelulla: neliö dwindlelle, kolmio kelluvalle ja ympyrä vierivälle. Myös sen merkin napsauttaminen kiertää asettelua, samoin kuin näyttönäppäin kannettavissa, joissa sellainen on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valinta on työtilakohtainen, ja se pysyy. Voit siis pitää työtilan 1 dwindlessä selaamista varten ja työtilan 2 vierivänä koodia varten, ja ne palaavat sellaisina uudelleenkäynnistyksen jälkeen.

Jos haluat käyttää vierivää asettelua oletuksena, voit asettaa sen tiedostossa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Kelluvat työtilat

Kelluva työtila toimii kuin perinteinen työpöytä: ikkunat limittyvät, ja siirrät ja mitoitat ne itse. Jokainen ikkuna saa otsikkopalkin teemasi väreissä, painikkeilla pienentämiseen, suurentamiseen ja sulkemiseen. `Super + M` pienentää myös fokuksessa olevan ikkunan. Pienennetty ikkuna odottaa dockissa; napsauta sen sovellusta tuodaksesi sen takaisin. Napsauta ikkunaa tuodaksesi sen eteen. Muuta sen kokoa mistä tahansa reunasta tai kulmasta. Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan pitäen yläpalkin näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin. Chrome ja muut Chromium-pohjaiset selaimet, Disks ja Document Viewer ohittavat otsikkopalkin ja käyttävät sen sijaan omaa otsakettaan; `Super + Alt + F` suurentaa ne, ja `Super + M` pienentää ne.

Jokaisella työtilalla on dock, jossa ovat kiinnittämäsi sovellukset, kaikki käynnissä olevat, sekä sovelluspainikkeen takana ruudukko kaikista sovelluksista, jonka myös `Super + Alt + Space` ja Omarchy-valikon _Apps_ avaavat. Napsauta sovellusta ruudukossa hiiren oikealla painikkeella, tai paina `Delete`, poistaaksesi sen asennuksen. Napsauta sovellusta avataksesi sen tai tuodaksesi sen ikkunan eteen; napsauta uudelleen kiertääksesi sen ikkunoiden läpi. Files tuo takaisin ikkunan vain siltä työtilalta, jolla olet, ja avaa muuten uuden, ja Terminal ja Agent käynnistävät aina uuden, vaikka pienennetty ikkuna palaa ensin. Keskinapsautus avaa uuden ikkunan. Vedä kuvaketta dockia pitkin siirtääksesi sitä; käynnissä olevan sovelluksen vetäminen muiden joukkoon pitää sen siellä. Napsauta hiiren oikealla painikkeella pitääksesi sovelluksen dockissa, poistaaksesi sen sieltä tai lopettaaksesi sen. Dock pysyy esillä, kun työtila on tyhjä, ja kun työtilalla on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Koko näytön ikkuna piilottaa sen kokonaan. Vedä sovelluspainiketta kohti näytön toista reunaa siirtääksesi dockin sinne. Napsauta sitä hiiren oikealla painikkeella valitaksesi _Position_ valitaksesi reunan, _Layout_ asettaaksesi oletusasettelun kuten _Appearance > Workspace Layout_ tekee, ja _Visibility_ pitääksesi dockin aina päällä, antaaksesi ensimmäisen sovelluksen piilottaa sen tai pitääksesi sen aina piilotettuna. `omarchy dock visibility always` asettaa sen päätteestä. Sijainti on myös kohdassa _Appearance > Dock > Dock Position_, ja `omarchy dock position left` asettaa sen päätteestä. Dockiin pitämäsi sovellukset ovat haalistuneita, kun ne eivät ole käynnissä. Pitääksesi dockin vain kelluvissa työtiloissa, käytä _Appearance > Dock > Dock Only on Floating_ tai `omarchy dock tiling off`.

Uudet työtilat, ja kaikki, joille et ole antanut omaa asetteluaan näppäimillä `Super + L`, käyttävät oletusasettelua. Oletuksen muuttaminen palauttaa jokaisen ikkunattoman työtilan siihen, kun taas ikkunoita sisältävä säilyttää nykyisen asettelunsa. Dockiin pienennetty ikkuna lasketaan edelleen ikkunaksi työtilalla, jolta se lähti. Valitse se kohdasta _Appearance > Workspace Layout_: Tiling, Floating tai Scrolling. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

### Ikkunoiden ryhmittely

Ikkunoita voi ryhmitellä näppäimillä `Super + G`. Kun olet ryhmässä, jokainen ikkuna, jonka käynnistät sen ollessa aktiivinen, kuuluu ryhmään. Voit siirtyä näiden ryhmiteltyjen ikkunoiden välillä näppäimillä `Super + Ctrl + Arrow Left/Right` tai `Super + Alt + 1/2/3/4` siirtyäksesi suoraan ryhmiteltyihin ikkunoihin järjestyksessä.

Voit siirtää ikkunan pois ryhmästä näppäimillä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolisia ikkunoita siihen näppäimillä `Super + Alt + Arrows`.

### Ikkunoiden irrottaminen

Voit irrottaa ikkunan sen työtilavarauksesta näppäimillä `Super + O`. Se kiinnittää sen kelluvana ikkunana, joka seuraa sinua mille tahansa työtilalle, jolle menet. Erinomainen videosoittimille ja vastaaville.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-työtila

On erityinen täysikokoinen scratchpad-työtila, joka asettuu päällekkäin sen työtilan kanssa, jolla parhaillaan olet. Pääset siihen, mitä siellä on, näppäimillä `Super + S`, ja sijoitat ikkunoita sinne näppäimillä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyiseltä työtilalta.

### Quake-konsoli

Lopuksi on puolikkaan korkeuden Quake-konsoli, joka laskeutuu alas sen työtilan päälle, jolla parhaillaan olet. Vaihda se päälle ja pois näppäimillä `Super + the key above Tab` (grave US-asetteluissa), ja sijoita ikkuna sinne näppäimillä `Super + Shift + the key above Tab`.

Ensimmäisellä avauskerralla se käynnistää oletusagenttisi tai pyytää sinua valitsemaan sellaisen, jos et ole vielä valinnut. Kun konsolissa on yksi ikkuna, se laskeutuu alas keskitettynä paneelina sen sijaan, että ulottuisi koko näytön levyiseksi. Laita siihen toinen sovellus, ja se palaa täyteen leveyteen, jotta niillä kahdella on tilaa olla vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista, lähetä se suoraan toiselle työtilalle esimerkiksi näppäimillä `Super + Shift + 1`.

### Siihen tottuminen vie jonkin aikaa!

Vie jonkin aikaa tottua työpöydälläsi navigointiin tällä tavalla, mutta kun tottuu, on vaikea palata perinteiseen hiirivetoiseen työpöytäkokemukseen!
