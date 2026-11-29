# Navigointi

Kaikki Omarchyssa tapahtuu näppäimistöllä — _KAIKKI!_ Kun järjestelmä käynnistyy ensimmäisen kerran, et kirjaimellisesti voi tehdä mitään pelkällä hiirellä. Mutta voit painaa `Super + Space` paljastaaksesi Omarchy Menu -valikon, ja täältä voit tehdä melkein kaiken.

Mutta Omarchy-valikon ei ole edes tarkoitus olla pääasiallinen tapa käyttää järjestelmää suurimman osan ajasta. Pääsemme nopeamminkin! Kaikki tärkeimmät sovellukset on sidottu suoraan yksittäisiin pikanäppäimiin. Käynnistät päätteen näppäimillä `Super + Return` ja selaimen näppäimillä `Super + Shift + Return`. Kokeile tehdä toinen toisensa jälkeen, niin näet Hyprlandin laatoituksen taian toiminnassa:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Sitten voit painaa `Super + J` pinotaksesi ne päällekkäin vierekkäin asettamisen sijaan:

 ![navigation-stacked](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin asemiinsa. Kokeile sitten `Super + Shift + Arrow Right` selaimessa ollessasi vaihtaaksesi ikkunat keskenään.

Kokeile nyt `Super + Shift + T` käynnistääksesi Activity monitor -sovelluksen. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi raahata, ja painikkeet sen pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä tahansa se onkin. Voit laatoittaa sen sen laatoituspainikkeella tai näppäimillä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan, koska laatoitetulla ikkunalla ei ole otsikkopalkkia). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Saat siistin neljän ikkunan kokoonpanon:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Liikut aktivoitavaksi haluamasi ikkunan luo näppäimillä `Super + Arrow`. Tämä vaihtaa kohdistuksen ja siirtää kohdistimen uuden sovelluksen keskelle. Näytön reunalla se jatkaa sillä puolella olevalle näytölle.

Jos painat `Super + Shift + 2`, siirrät parhaillaan kohdistetun sovelluksen toiselle työtilalle. `Super + Shift + 1` siirtää sen takaisin. (Ja `Super + Shift + Alt + 2` siirtää parhaillaan kohdistetun sovelluksen toiselle työtilalle vaihtamatta siihen).

Kun näyttöjä on useampi kuin yksi, jokaisella näytöllä on omat työtilansa 1–10. `Super + 2` siirtyy käyttämäsi näytön toiseen työtilaan, ja jokaisen näytön yläpalkki näyttää sen omat työtilat ja sen, jota se parhaillaan näyttää. `Super + Tab` kiertää käyttämäsi näytön työtilojen läpi. `Super + Shift + Ctrl + Arrows` siirtää ikkunan, jossa olet, siihen suuntaan olevalle näytölle, sen näyttämälle työtilalle, ja `Super + Shift + Alt + Arrows` siirtää työtilan, jossa olet, siihen suuntaan olevalle näytölle, jossa se saa saman numeron, jos se on vapaana. Näyttö säilyttää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin numeroituina sen jo olemassa olevien jälkeen ja palaavat vanhoihin numeroihinsa, kun näyttö palaa.

Jos pidät `Super`-näppäintä pohjassa ja napsautat ikkunaa hiirellä, voit järjestellä uudelleen, missä se sijaitsee. Jos pidät `Super`-näppäintä pohjassa ja käytät hiiren oikeaa painiketta, voit muuttaa ikkunan kokoa vapaasti.

Suljet ikkunan näppäimillä `Super + W` tai `Super + Q` (ja suljet kaikki ikkunat näppäimillä `Ctrl + Alt + Delete`).

Voit myös siirtyä koko näytölle näppäimillä `Super + F` tai jopa vain koko leveydelle (yläpalkin säilyttäen) näppäimillä `Super + Alt + F` tai koko näytölle ikkunan sisällä näppäimillä `Super + Ctrl + F` (hyvä YouTubelle!).

### Dwindle vastaan vierivä asettelu

Omarchyn oletusasettelun nimi on dwindle. Se pitää kaikki yhdelle työtilalle avaamasi ikkunat näkyvissä koko ajan, vaikka sen täytyisi kutistaa niitä.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mutta voit myös päättää muuttaa työtilan vieriväksi asetteluksi, jossa ikkunat ovat rivissä vierekkäin näytön näkyvän reunan tuolla puolen. Tai voit tehdä siitä kelluvan, jossa ikkunat limittyvät vapaasti ja sijoitat ne itse.

`Super + L` -näppäinten painaminen tekee yksittäisestä työtilasta kelluvan, niiden painaminen uudelleen tekee siitä vierivän, ja kolmas painallus palauttaa sen dwindleen. `Super + Alt + L` käy ne läpi toiseen suuntaan. Ikkuna, joka kelluu joka tapauksessa — sellainen, jonka ponnautit ulos näppäimillä `Super + T`, tai sovellus, joka avautuu aina kelluvana — pysyy kelluvana, kun työtila palaa laatoitukseen. Yläpalkki merkitsee käyttämäsi työtilan sen asettelulla: neliö dwindlelle, kolmio kelluvalle ja ympyrä vierivälle. Myös tuon merkin napsauttaminen kiertää asettelua, ja samoin tekee näyttönäppäin kannettavissa, joissa sellainen on.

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

Kelluva työtila toimii kuin perinteinen työpöytä: ikkunat limittyvät, ja siirrät ja mitoitat ne itse. Jokainen ikkuna saa otsikkopalkin teemasi väreissä, painikkeilla pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Myös `Super + M` pienentää kohdistetun ikkunan. Pienennetty ikkuna odottaa telakassa; napsauta sen sovellusta tuodaksesi sen takaisin. Napsauta ikkunaa tuodaksesi sen eteen. Muuta sen kokoa mistä tahansa reunasta tai kulmasta. Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan pitäen yläpalkin näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin. Chrome ja muut Chromium-pohjaiset selaimet, Disks ja Document Viewer ohittavat otsikkopalkin ja käyttävät sen sijaan omaa otsakettaan; `Super + Alt + F` suurentaa ne, ja `Super + M` pienentää ne.

Jokaisella työtilalla on telakka, jossa ovat kiinnittämäsi sovellukset, kaikki käynnissä oleva ja ruudukko jokaisesta sovelluksesta sovelluspainikkeen takana, jonka myös `Super + Alt + Space` ja _Apps_ Omarchy-valikossa avaavat. Napsauta sovellusta ruudukossa hiiren oikealla painikkeella tai paina `Delete` poistaaksesi sen asennuksen. Napsauta sovellusta avataksesi sen tai tuodaksesi sen ikkunan eteen; napsauta uudelleen kiertääksesi sen ikkunoiden läpi. Files tuo takaisin ikkunan vain käyttämältäsi työtilalta ja muuten avaa uuden, ja Terminal ja Agent käynnistävät aina toisen, vaikka pienennetty ikkuna palaa ensin. Keskinapsautus avaa uuden ikkunan. Raahaa kuvaketta telakkaa pitkin siirtääksesi sitä; käynnissä olevan sovelluksen raahaaminen muiden joukkoon pitää sen siellä. Napsauta hiiren oikealla painikkeella pitääksesi sovelluksen telakassa, poistaaksesi sen sieltä tai lopettaaksesi sen. Telakka pysyy esillä, kun työtila on tyhjä, ja kun työtilassa on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Kokoruutuikkuna piilottaa sen kokonaan. Raahaa sovelluspainiketta kohti näytön toista reunaa siirtääksesi telakan sinne. Napsauta sitä hiiren oikealla painikkeella saadaksesi _Position_, valitaksesi reunan, _Layout_, asettaaksesi oletusasettelun niin kuin _Appearance > Workspace Layout_ tekee, ja _Visibility_, pitääksesi telakan aina päällä, antaaksesi ensimmäisen sovelluksen piilottaa sen tai pitääksesi sen aina piilotettuna. `omarchy dock visibility always` asettaa sen päätteestä. Sijainti on myös kohdassa _Appearance > Dock > Dock Position_, ja `omarchy dock position left` asettaa sen päätteestä. Telakassa pitämäsi sovellukset ovat haalistuneita, kun ne eivät ole käynnissä. Pitääksesi telakan vain kelluvissa työtiloissa käytä kohtaa _Appearance > Dock > Dock Only on Floating_ tai komentoa `omarchy dock tiling off`.

Uudet työtilat, ja kaikki, joille et ole antanut omaa asetteluaan näppäimillä `Super + L`, käyttävät oletusasettelua. Oletuksen muuttaminen palauttaa jokaisen ikkunattoman työtilan siihen, kun taas työtila, jossa on ikkunoita, säilyttää nykyisen asettelunsa. Telakkaan pienennetty ikkuna lasketaan edelleen ikkunaksi työtilalla, josta se lähti. Valitse se kohdasta _Appearance > Workspace Layout_: Tiling, Floating tai Scrolling. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

### Ikkunoiden ryhmittely

Ikkunoita voi ryhmitellä näppäimillä `Super + G`. Kun olet ryhmässä, jokainen ikkuna, jonka käynnistät sen ollessa aktiivinen, kuuluu ryhmään. Voit liikkua näiden ryhmiteltyjen ikkunoiden välillä näppäimillä `Super + Ctrl + Arrow Left/Right` tai näppäimillä `Super + Alt + 1/2/3/4` siirtyäksesi suoraan ryhmiteltyihin ikkunoihin järjestyksessä.

Voit siirtää ikkunan pois ryhmittelystä näppäimillä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolisia ikkunoita siihen näppäimillä `Super + Alt + Arrows`.

### Ikkunoiden ponnauttaminen

Voit ponnauttaa ikkunan ulos työtilavarauksestaan näppäimillä `Super + O`. Se kiinnittää sen kelluvaksi ikkunaksi, joka seuraa sinua mille tahansa työtilalle, jolle menet. Loistava videosoittimille ja vastaaville.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-työtila

On erityinen täysikokoinen scratchpad-työtila, joka asettuu päällekkäin minkä tahansa parhaillaan käyttämäsi työtilan kanssa. Pääset siihen, mitä sillä on, näppäimillä `Super + S`, ja sijoitat ikkunoita sinne näppäimillä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyisestä työtilasta.

### Quake-konsoli

Lopuksi on puolikkaan korkeuden Quake-konsoli, joka putoaa alas minkä tahansa parhaillaan käyttämäsi työtilan päälle. Vaihda sitä näppäimillä `Super + the key above Tab` (grave yhdysvaltalaisissa asetteluissa), ja sijoita ikkuna sinne näppäimillä `Super + Shift + the key above Tab`.

Ensimmäisen kerran, kun se avautuu, se käynnistää oletusagenttisi tai pyytää sinua valitsemaan yhden, jos et ole vielä valinnut. Kun konsolissa on yksi ikkuna, se putoaa alas keskitetyn paneelina sen sijaan, että se ulottuisi koko näytön poikki. Laita sille toinen sovellus, niin se palaa täyteen leveyteen, jotta niillä kahdella on tilaa olla vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista lähetä se suoraan toiselle työtilalle esimerkiksi näppäimillä `Super + Shift + 1`.

### Siihen tottuminen vie jonkin aikaa!

Kestää jonkin aikaa tottua liikkumaan työpöydälläsi näin, mutta kun totut, on vaikea palata perinteiseen hiirivetoiseen työpöytäkokemukseen!
