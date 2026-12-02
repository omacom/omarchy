# Navigointi

Kaikki Omarchyssa tapahtuu näppäimistöllä — _KAIKKI!_ Kun järjestelmä käynnistyy ensimmäisen kerran, et kirjaimellisesti voi tehdä mitään pelkällä hiirellä. Mutta voit painaa `Super + Space` avataksesi Omarchy-valikon, ja täältä voit tehdä lähes kaiken.

Mutta Omarchy-valikon ei ole edes tarkoitus olla pääasiallinen tapa käyttää järjestelmää suurimman osan ajasta. Pääsemme nopeammaksi kuin se! Kaikki tärkeimmät sovellukset on sidottu suoraan yksittäisiin pikanäppäimiin. Käynnistät päätteen näppäimillä `Super + Return` ja selaimen näppäimillä `Super + Shift + Return`. Kokeile tehdä yksi toisensa jälkeen, niin näet Hyprlandin laatoituksen taian toiminnassa:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Voit sitten painaa `Super + J` pinotaksesi ne päällekkäin vierekkäin asettamisen sijaan:

 ![navigation-stacked](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin asemiinsa. Kokeile sitten `Super + Shift + Arrow Right` selaimessa ollessasi vaihtaaksesi ikkunat keskenään.

Kokeile nyt `Super + Shift + T` käynnistääksesi Activity monitor -sovelluksen. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi vetää, sekä painikkeet sen pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä se sitten onkin. Voit laatoittaa sen sen laatoituspainikkeella tai näppäimillä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan, koska laatoitetulla ikkunalla ei ole otsikkopalkkia). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Saat siistin neljän ikkunan asetelman:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Siirryt siihen ikkunaan, jonka haluat olevan aktiivinen, näppäimillä `Super + Arrow`. Tämä vaihtaa fokuksen ja siirtää kohdistimen uuden sovelluksen keskelle. Näytön reunalla se jatkaa sillä puolella olevalle monitorille.

Jos painat `Super + Shift + 2`, siirrät parhaillaan fokusoidun sovelluksen toiselle työtilalle. `Super + Shift + 1` siirtää sen takaisin. (Ja `Super + Shift + Alt + 2` siirtää parhaillaan fokusoidun sovelluksen toiselle työtilalle vaihtamatta siihen).

Kun monitoreja on useampi kuin yksi, jokaisella monitorilla on omat työtilansa 1–10. `Super + 2` siirtyy sen monitorin toiselle työtilalle, jolla olet, ja jokaisen monitorin yläpalkki näyttää sen omat työtilat ja sen, jota se parhaillaan näyttää. `Super + Tab` kiertää sen monitorin työtilojen läpi, jolla olet. `Super + Shift + Ctrl + Arrows` siirtää ikkunan, jolla olet, siihen suuntaan olevalle monitorille, sen näyttämälle työtilalle, ja `Super + Shift + Alt + Arrows` siirtää työtilan, jolla olet, siihen suuntaan olevalle monitorille, jossa se saa saman numeron, jos se on vapaana. Monitori säilyttää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin numeroituina sen jo olemassa olevien jälkeen, ja palaavat vanhoilla numeroillaan, kun monitori palaa.

Jos pidät `Super` pohjassa ja napsautat ikkunaa hiirellä, voit järjestellä sen sijainnin uudelleen. Jos pidät `Super` pohjassa ja käytät hiiren oikeaa painiketta, voit vapaasti muuttaa ikkunan kokoa.

Suljet ikkunan näppäimillä `Super + W` tai `Super + Q` (ja suljet kaikki ikkunat näppäimillä `Ctrl + Alt + Delete`).

Voit myös siirtyä koko näytölle näppäimillä `Super + F` tai jopa vain koko leveydelle (yläpalkki säilyttäen) näppäimillä `Super + Alt + F` tai koko näytölle ikkunan sisällä näppäimillä `Super + Ctrl + F` (mainio YouTube-katseluun!).

### Dwindle vs vierivä asettelu

Omarchyn oletusasettelua kutsutaan nimellä dwindle. Se pitää kaikki yhdellä työtilalla avaamasi ikkunat näkyvissä koko ajan, vaikka sen pitäisi pienentää niitä.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mutta voit myös valita muuttaa työtilan vieriväksi asetteluksi, jossa ikkunat ovat rivissä vierekkäin näytön näkyvän reunan ulkopuolelle asti. Tai voit tehdä siitä kelluvan, jossa ikkunat limittyvät vapaasti ja sijoitat ne itse.

`Super + L` -näppäinten painaminen tekee yksittäisestä työtilasta kelluvan, sen painaminen uudelleen tekee siitä vierivän, ja kolmas painallus palauttaa sen dwindleen. `Super + Alt + L` käy ne läpi toiseen suuntaan. Ikkuna, joka kelluu muutenkin — sellainen, jonka ponnautit ulos näppäimillä `Super + T`, tai sovellus, joka avautuu aina kelluvana — pysyy kelluvana, kun työtila palaa laatoitukseen. Yläpalkki merkitsee työtilan, jolla olet, sen asettelulla: neliö dwindlelle, kolmio kelluvalle ja ympyrä vierivälle. Myös kyseisen merkin napsauttaminen kiertää asettelua, samoin kuin näyttönäppäin kannettavissa, joissa sellainen on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valinta on työtilakohtainen, ja se pysyy. Voit siis pitää työtilan 1 dwindlessa selaamista varten ja työtilan 2 vierivänä koodia varten, ja ne palaavat sellaisina uudelleenkäynnistyksen jälkeen.

Jos haluat käyttää vierivää asettelua oletuksena, voit asettaa sen tiedostossa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Kelluvat työtilat

Kelluva työtila toimii kuin perinteinen työpöytä: ikkunat limittyvät, ja siirrät ja mitoitat ne itse. Jokainen ikkuna saa teemasi väreissä olevan otsikkopalkin, jossa on painikkeet pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. `Super + M` pienentää myös fokusoidun ikkunan. Pienennetty ikkuna odottaa dockissa; napsauta sen sovellusta tuodaksesi sen takaisin. Napsauta ikkunaa tuodaksesi sen eteen. Muuta sen kokoa mistä tahansa reunasta tai kulmasta. Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan pitäen samalla yläpalkin näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin. Chrome ja muut Chromium-pohjaiset selaimet, Disks ja Document Viewer ohittavat otsikkopalkin ja käyttävät sen sijaan omaa otsakettaan; `Super + Alt + F` suurentaa ne, ja `Super + M` pienentää ne.

Jokaisella työtilalla on dock, jossa ovat kiinnittämäsi sovellukset, kaikki käynnissä olevat, sekä ruudukko kaikista sovelluksista sovelluspainikkeen takana, jonka myös `Super + Alt + Space` ja Omarchy-valikon _Apps_ avaavat. Napsauta sovellusta ruudukossa hiiren oikealla painikkeella tai paina `Delete` poistaaksesi sen asennuksen. Napsauta sovellusta avataksesi sen tai tuodaksesi sen ikkunan eteen; napsauta uudelleen kiertääksesi sen ikkunoiden läpi. Files palauttaa ikkunan vain työtilalta, jolla olet, ja avaa muussa tapauksessa uuden, ja Terminal ja Agent käynnistävät aina uuden, vaikka pienennetty ikkuna palaa ensin. Keskinapsautus avaa uuden ikkunan. Vedä kuvaketta dockia pitkin siirtääksesi sitä; käynnissä olevan sovelluksen vetäminen muiden joukkoon pitää sen siellä. Napsauta hiiren oikealla painikkeella pitääksesi sovelluksen dockissa, poistaaksesi sen sieltä tai lopettaaksesi sen. Dock pysyy esillä, kun työtila on tyhjä, ja kun työtilalla on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Koko näytön ikkuna piilottaa sen kokonaan. Vedä sovelluspainiketta kohti näytön toista reunaa siirtääksesi dockin sinne. Napsauta sitä hiiren oikealla painikkeella: _Position_ valitaksesi reunan, _Layout_ asettaaksesi oletusasettelun samalla tavalla kuin _Appearance > Workspace Layout_, ja _Visibility_ pitääksesi dockin aina päällä, antaaksesi ensimmäisen sovelluksen piilottaa sen tai pitääksesi sen aina piilossa. `omarchy dock visibility always` asettaa sen päätteestä. Kuvakkeet seisovat paljaina tyhjällä työtilalla ja lasisella hyllyllä, joka sumentaa niiden takana olevan, kun työtilalla on ikkuna; saman valikon _Background_ pitää ne sen sijaan aina _Glassy_- tai _Clear_-tilassa, kuten _Appearance > Dock > Dock Background_ ja `omarchy dock background glassy` tekevät. Sijainti on myös kohdassa _Appearance > Dock > Dock Position_, ja `omarchy dock position left` asettaa sen päätteestä. Dockissa pitämäsi sovellukset näkyvät haalistuneina, kun ne eivät ole käynnissä. Kytkeäksesi dockin pois päältä käytä _Appearance > Dock > Dock Visibility > Disable Dock_ tai `omarchy dock visibility off`.

Uudet työtilat, ja kaikki, joille et ole antanut omaa asettelua näppäimillä `Super + L`, käyttävät oletusasettelua. Oletuksen muuttaminen palauttaa jokaisen ikkunattoman työtilan siihen, kun taas työtila, jolla on ikkunoita, säilyttää nykyisen asettelunsa. Dockiin pienennetty ikkuna lasketaan edelleen ikkunaksi työtilalla, jolta se lähti. Valitse se kohdassa _Appearance > Workspace Layout_: Tiling, Floating tai Scrolling. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

### Ikkunoiden ryhmittely

Ikkunoita voidaan ryhmitellä näppäimillä `Super + G`. Kun olet ryhmässä, jokainen ikkuna, jonka käynnistät sen ollessa aktiivinen, kuuluu ryhmään. Voit siirtyä näiden ryhmiteltyjen ikkunoiden välillä näppäimillä `Super + Ctrl + Arrow Left/Right` tai siirtyä suoraan ryhmiteltyihin ikkunoihin järjestyksessä näppäimillä `Super + Alt + 1/2/3/4`.

Voit siirtää ikkunan ulos ryhmittelystä näppäimillä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolella olevia ikkunoita siihen näppäimillä `Super + Alt + Arrows`.

### Ikkunoiden ponnauttaminen

Voit ponnauttaa ikkunan ulos sen työtilavarauksesta näppäimillä `Super + O`. Se kiinnittää sen kelluvana ikkunana, joka seuraa sinua mille tahansa työtilalle, jolle siirryt. Mainio videosoittimille ja vastaaville.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-työtila

On olemassa erityinen täysikokoinen scratchpad-työtila, joka asettuu päällekkäin sen työtilan kanssa, jolla parhaillaan olet. Pääset sen sisältöön näppäimillä `Super + S`, ja sijoitat ikkunoita sinne näppäimillä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyiseltä työtilalta.

### Quake-konsoli

Lopuksi on puolikkaan korkeuden Quake-konsoli, joka laskeutuu alas minkä tahansa parhaillaan käyttämäsi työtilan päälle. Vaihda se päälle ja pois näppäimillä `Super + the key above Tab` (grave yhdysvaltalaisissa asetteluissa) ja sijoita ikkuna sinne näppäimillä `Super + Shift + the key above Tab`.

Ensimmäisellä avauskerralla se käynnistää oletusagenttisi tai pyytää sinua valitsemaan sellaisen, jos et ole vielä valinnut. Kun konsolissa on yksi ikkuna, se laskeutuu keskitettynä paneelina sen sijaan, että se ulottuisi koko näytön levyiseksi. Laita siihen toinen sovellus, niin se palaa täyteen leveyteen, jotta kahdella on tilaa olla vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista lähetä se suoraan toiselle työtilalle esimerkiksi näppäimillä `Super + Shift + 1`.

### Siihen tottuminen vie jonkin aikaa!

Työpöydällä liikkumiseen tällä tavalla tottuminen vie jonkin aikaa, mutta kun siihen tottuu, on vaikea palata perinteiseen hiirivetoiseen työpöytäkokemukseen!
