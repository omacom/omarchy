# Navigointi

Kaikki Omarchyssa tapahtuu näppäimistöllä — _KAIKKI!_ Kun järjestelmä käynnistyy ensimmäisen kerran, et kirjaimellisesti saa mitään aikaan pelkällä hiirellä. Mutta voit painaa `Super + Space` avataksesi Omarchy-valikon, ja täältä voit tehdä melkein kaiken.

Mutta Omarchy-valikkoa ei ole edes tarkoitettu järjestelmän pääasialliseksi käyttötavaksi suurimman osan ajasta. Pääsemme vielä nopeammiksi! Kaikki tärkeimmät sovellukset on sidottu suoraan yksittäisiin pikanäppäimiin. Käynnistät päätteen näppäimillä `Super + Return` ja selaimen näppäimillä `Super + Shift + Return`. Kokeile tehdä toinen toisensa jälkeen, niin näet Hyprlandin laatoituksen taian toiminnassa:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Voit sitten painaa `Super + J` pinotaksesi ne päällekkäin vierekkäin asettamisen sijaan:

 ![navigation-stacked](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin asentoihinsa. Kokeile sitten painaa `Super + Shift + Arrow Right` selaimessa ollessasi vaihtaaksesi ikkunat keskenään.

Kokeile nyt painaa `Super + Shift + T` käynnistääksesi Activity-monitorin. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi vetää, ja painikkeet sen pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä tahansa se onkin. Voit laatoittaa sen sen laatoituspainikkeella tai näppäimillä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan, koska laatoitetulla ikkunalla ei ole otsikkopalkkia). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Sinulla on siisti neljän ikkunan kokoonpano:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navigoit sen ikkunan välillä, jonka haluat olevan aktiivinen, näppäimillä `Super + Arrow`. Tämä vaihtaa kohdistuksen ja siirtää kohdistimen uuden sovelluksen keskelle. Näytön reunalla se jatkaa sillä puolella olevalle näytölle.

Jos painat `Super + Shift + 2`, siirrät parhaillaan kohdistetun sovelluksen toiselle työtilalle. `Super + Shift + 1` siirtää sen takaisin. (Ja `Super + Shift + Alt + 2` siirtää parhaillaan kohdistetun sovelluksen toiselle työtilalle vaihtamatta sille).

Kun näyttöjä on useampi kuin yksi, jokaisella näytöllä on omat työtilansa 1–10. `Super + 2` siirtyy sillä näytöllä, jolla olet, olevalle toiselle työtilalle, ja jokaisen näytön yläpalkki näyttää sen omat työtilat ja sen, jota se parhaillaan näyttää. `Super + Tab` selaa sillä näytöllä, jolla olet, olevia työtiloja. `Super + Shift + Ctrl + Arrows` siirtää ikkunan, jolla olet, siinä suunnassa olevalle näytölle, sen näyttämälle työtilalle, ja `Super + Shift + Alt + Arrows` siirtää työtilan, jolla olet, siinä suunnassa olevalle näytölle, jossa se saa saman numeron, jos se on vapaa. Näyttö pitää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin, numeroituina sen jo olemassa olevien jälkeen, ja palaavat vanhojen numerojensa alle, kun näyttö palaa.

Jos pidät `Super`-näppäintä painettuna ja napsautat ikkunaa hiirellä, voit järjestellä uudelleen, missä se sijaitsee. Jos pidät `Super`-näppäintä painettuna ja käytät hiiren oikeaa painiketta, voit muuttaa ikkunan kokoa vapaasti.

Suljet ikkunan näppäimillä `Super + W` tai `Super + Q` (ja suljet kaikki ikkunat näppäimillä `Ctrl + Alt + Delete`).

Voit myös siirtyä koko näytön tilaan näppäimillä `Super + F` tai jopa vain koko leveydelle (yläpalkin säilyttäen) näppäimillä `Super + Alt + F` tai koko näytön tilaan ikkunan sisällä näppäimillä `Super + Ctrl + F` (hyvä YouTubelle!).

### Dwindle vs scrolling layout

Omarchyn oletusasettelu on nimeltään dwindle. Se pitää kaikki yhdellä työtilalla avaamasi ikkunat näkyvissä koko ajan, vaikka sen olisi pienennettävä niitä.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mutta voit myös valita muuttaa työtilan scrolling-asetteluksi, jossa ikkunat on rivissä vierekkäin, näytön näkyvän reunan ulkopuolelle asti. Tai voit tehdä siitä floating-asettelun, jossa ikkunat menevät vapaasti päällekkäin ja sijoitat ne itse.

`Super + L` -näppäinten painaminen muuttaa yksittäisen työtilan floating-asetteluksi, sen painaminen uudelleen muuttaa sen scrolling-asetteluksi, ja kolmas painallus palauttaa sen dwindle-asetteluun. `Super + Alt + L` käy ne läpi toiseen suuntaan. Ikkuna, joka kelluu joka tapauksessa — sellainen, jonka nostit esiin näppäimillä `Super + T`, tai sovellus, joka avautuu aina kelluvana — pysyy kelluvana, kun työtila palaa laatoitukseen. Yläpalkki merkitsee työtilan, jolla olet, sen asettelulla: neliö dwindlelle, kolmio floatingille ja ympyrä scrollingille. Myös sen merkin napsauttaminen selaa asettelua, samoin kuin näyttönäppäin kannettavissa tietokoneissa, joissa sellainen on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valinta on työtilakohtainen, ja se pysyy. Voit siis pitää työtilan 1 dwindlessä selaamista varten ja työtilan 2 scrollingissa koodia varten, ja ne palaavat sellaisina uudelleenkäynnistyksen jälkeen.

Jos haluat käyttää scrolling-asettelua oletuksena, voit asettaa sen tiedostossa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Floating workspaces

Floating-työtila toimii kuin perinteinen työpöytä: ikkunat menevät päällekkäin, ja siirrät ja kokoat niitä itse. Jokainen ikkuna saa teemasi väreissä olevan otsikkopalkin, jossa on painikkeet pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Myös `Super + M` pienentää kohdistetun ikkunan. Pienennetty ikkuna odottaa dockissa; napsauta sen sovellusta tuodaksesi sen takaisin. Napsauta ikkunaa tuodaksesi sen eteen. Muuta sen kokoa mistä tahansa reunasta tai kulmasta. Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan pitäen samalla yläpalkin näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin. Chrome ja muut Chromium-pohjaiset selaimet, Disks ja Document Viewer ohittavat otsikkopalkin ja käyttävät sen sijaan omaa ylätunnistettaan; `Super + Alt + F` suurentaa ne, ja `Super + M` pienentää ne.

Jokaisella työtilalla on dock, jossa ovat kiinnittämäsi sovellukset, kaikki käynnissä oleva, ja ruudukko jokaisesta sovelluksesta sovelluspainikkeen takana, jonka myös `Super + Alt + Space` ja Omarchy-valikon _Apps_ avaavat. Napsauta hiiren oikealla painikkeella sovellusta ruudukossa, tai paina `Delete`, poistaaksesi sen asennuksen. Napsauta sovellusta avataksesi sen, tai tuodaksesi sen ikkunan eteen; napsauta uudelleen selataksesi sen ikkunoita. Files tuo takaisin ikkunan vain työtilalta, jolla olet, ja avaa muuten uuden, ja Terminal ja Agent käynnistävät aina toisen, vaikka pienennetty ikkuna palaa ensin. Keskimmäinen napsautus avaa uuden ikkunan. Vedä kuvaketta dockia pitkin siirtääksesi sitä; käynnissä olevan sovelluksen vetäminen muiden joukkoon pitää sen siellä. Napsauta hiiren oikealla painikkeella pitääksesi sovelluksen dockissa, ottaaksesi sen pois sieltä tai lopettaaksesi sen. Dock pysyy näkyvissä, kun työtila on tyhjä, ja kun työtilalla on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Koko näytön ikkuna piilottaa sen kokonaan. Vedä sovelluspainiketta kohti näytön toista reunaa siirtääksesi dockin sinne. Napsauta sitä hiiren oikealla painikkeella valitaksesi _Position_ valitaksesi reunan, _Layout_ asettaaksesi oletusasettelun kuten _Appearance > Workspace Layout_ tekee, ja _Visibility_ pitääksesi dockin aina päällä, saadaksesi ensimmäisen sovelluksen piilottamaan sen, tai pitääksesi sen aina piilossa. `omarchy dock visibility always` asettaa sen päätteestä. Kuvakkeet seisovat paljaina sen päällä, mitä niiden takana on; _Backdrop_ samassa valikossa laittaa niiden alle sumennetun hyllyn, kuten _Appearance > Dock > Dock Backdrop_ ja `omarchy dock backdrop on` tekevät. Sijainti on myös kohdassa _Appearance > Dock > Dock Position_, ja `omarchy dock position left` asettaa sen päätteestä. Sovellukset, jotka pidät dockissa, ovat haalistuneita, kun ne eivät ole käynnissä. Sammuttaaksesi dockin käytä kohtaa _Appearance > Dock > Dock Visibility > Disable Dock_ tai komentoa `omarchy dock visibility off`.

Uudet työtilat, ja kaikki, joille et ole antanut omaa asetteluaan näppäimillä `Super + L`, käyttävät oletusasettelua. Oletuksen muuttaminen palauttaa jokaisen ikkunattoman työtilan siihen, kun taas työtila, jolla on ikkunoita, pitää asettelun, joka sillä on. Dockiin pienennetty ikkuna lasketaan edelleen ikkunaksi työtilalla, jolta se lähti. Valitse se kohdasta _Appearance > Workspace Layout_: Tiling, Floating tai Scrolling. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

### Ikkunoiden ryhmittely

Ikkunoita voidaan ryhmitellä näppäimillä `Super + G`. Kun olet ryhmässä, jokainen ikkuna, jonka käynnistät sen ollessa aktiivisena, kuuluu ryhmään. Voit siirtyä näiden ryhmiteltyjen ikkunoiden välillä näppäimillä `Super + Ctrl + Arrow Left/Right` tai näppäimillä `Super + Alt + 1/2/3/4` siirtyäksesi suoraan ryhmiteltyihin ikkunoihin järjestyksessä.

Voit siirtää ikkunan pois ryhmittelystä näppäimillä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolella olevia ikkunoita siihen näppäimillä `Super + Alt + Arrows`.

### Ikkunoiden nostaminen esiin

Voit nostaa ikkunan esiin sen työtilavarauksesta näppäimillä `Super + O`. Se kiinnittää sen kelluvaksi ikkunaksi, joka seuraa sinua mille tahansa työtilalle siirrytkin. Loistava videosoittimille ja vastaaville.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-työtila

On erityinen täysikokoinen scratchpad-työtila, joka asettuu sen työtilan päälle, jolla parhaillaan olet. Pääset sillä olevaan sisältöön näppäimillä `Super + S`, ja sijoitat ikkunoita sinne näppäimillä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyiseltä työtilalta.

### Quake-konsoli

Lopuksi on puolikkaan korkeuden Quake-konsoli, joka putoaa alas sen työtilan päälle, jolla parhaillaan olet. Vaihda se päälle ja pois näppäimillä `Super + Tabin yläpuolella oleva näppäin` (grave US-asetteluissa), ja sijoita ikkuna sinne näppäimillä `Super + Shift + Tabin yläpuolella oleva näppäin`.

Ensimmäisellä avauskerralla se käynnistää oletusagenttisi, tai pyytää sinua valitsemaan sellaisen, jos et ole vielä valinnut. Kun konsolissa on yksi ikkuna, se putoaa alas keskitettynä paneelina sen sijaan, että ulottuisi koko näytön levyiseksi. Laita sille toinen sovellus, niin se palaa täyteen leveyteen, jotta kahdella on tilaa istua vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista, lähetä se suoraan toiselle työtilalle esimerkiksi näppäimillä `Super + Shift + 1`.

### Tähän tottuminen vie aikansa!

Työpöydälläsi navigoimiseen tällä tavalla tottuminen vie hieman aikaa, mutta kun totut siihen, on vaikea palata perinteiseen hiirivetoiseen työpöytäkokemukseen!
