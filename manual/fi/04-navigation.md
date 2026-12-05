# Navigointi

Kaikki Omarchyssa tapahtuu näppäimistön kautta — _KAIKKI!_ Kun järjestelmä käynnistyy ensimmäisen kerran, saat tyhjän työtilan, jossa on yläpalkki ja telakka, ja voit napsauttaa sovellusta telakassa tai Omarchy-logoa palkissa. Nopea tapa on kuitenkin painaa `Super + Space`, jolloin Omarchy-valikko tulee esiin, ja sieltä voit tehdä lähes kaiken.

Omarchy-valikkoa ei kuitenkaan ole edes tarkoitettu järjestelmän pääasialliseksi käyttötavaksi suurimman osan ajasta. Pääsemme vieläkin nopeammin! Kaikki tärkeimmät sovellukset on sidottu suoraan omiin pikanäppäimiinsä. Käynnistät päätteen näppäimillä `Super + Return` ja selaimen näppäimillä `Super + Shift + Return`. Kokeile tehdä toinen toisensa jälkeen, niin näet Hyprlandin laatoituksen taian toiminnassa:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Sitten voit painaa `Super + J` pinotaksesi ne päällekkäin vierekkäisyyden sijaan:

 ![navigation-stacked](images/navigation-stacked.webp)

Paina `Super + J` uudelleen palauttaaksesi ne vierekkäisiin asentoihinsa. Kokeile sitten `Super + Shift + Arrow Right` selaimessa ollessasi vaihtaaksesi ikkunat keskenään.

Kokeile nyt `Super + Shift + T` käynnistääksesi Activity monitor -sovelluksen. Se ilmestyy kelluvana ikkunana, jossa on otsikkopalkki, josta sitä voi vetää, sekä painikkeet sen pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. Jokainen kelluva ikkuna saa sellaisen, missä tahansa se onkin. Voit laatoittaa sen sen laatoituspainikkeella tai näppäimillä `Super + T` (ja painaa sitä uudelleen tehdäksesi siitä taas kelluvan, koska laatoitetulla ikkunalla ei ole otsikkopalkkia). Paina nyt `Super + Shift + F` avataksesi tiedostonhallinnan. Saat siistin neljän ikkunan kokoonpanon:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Siirryt aktivoitavaksi haluamasi ikkunan välillä näppäimillä `Super + Arrow`. Tämä vaihtaa kohdistuksen ja siirtää kohdistimen uuden sovelluksen keskelle. Näytön reunalla se jatkaa sillä puolella olevalle näytölle.

Jos painat `Super + Shift + 2`, siirrät parhaillaan kohdistetun sovelluksen toiseen työtilaan. `Super + Shift + 1` siirtää sen takaisin. (Ja `Super + Shift + Alt + 2` siirtää parhaillaan kohdistetun sovelluksen toiseen työtilaan vaihtamatta siihen).

Kun näyttöjä on useampi kuin yksi, jokaisella näytöllä on omat työtilansa 1–10. `Super + 2` siirtyy käyttämäsi näytön toiseen työtilaan, ja jokaisen näytön yläpalkki näyttää sen omat työtilat ja sen, jota se parhaillaan näyttää. `Super + Tab` kiertää käyttämäsi näytön työtilojen läpi. `Super + Shift + Ctrl + Arrows` siirtää käyttämäsi ikkunan siihen suuntaan olevalle näytölle, sen näyttämään työtilaan, ja `Super + Shift + Alt + Arrows` siirtää käyttämäsi työtilan siihen suuntaan olevalle näytölle, missä se saa saman numeron, jos se on vapaana. Näyttö säilyttää työtilansa, kun irrotat sen: ne liittyvät toisen näytön työtiloihin, numeroituina sen jo olemassa olevien jälkeen, ja palaavat vanhoille numeroilleen, kun näyttö palaa.

Jos pidät `Super`-näppäintä painettuna ja napsautat ikkunaa hiirellä, voit järjestellä uudelleen, missä se sijaitsee. Jos pidät `Super`-näppäintä painettuna ja käytät hiiren oikeaa painiketta, voit muuttaa ikkunan kokoa vapaasti.

Suljet ikkunan näppäimillä `Super + W` tai `Super + Q` (ja suljet kaikki ikkunat näppäimillä `Ctrl + Alt + Delete`).

Voit myös siirtyä koko näytön tilaan näppäimillä `Super + F` tai jopa vain koko leveydelle (yläpalkin säilyttäen) näppäimillä `Super + Alt + F` tai koko näytön tilaan ikkunan sisällä näppäimillä `Super + Ctrl + F` (hyvä YouTubelle!).

### Dwindle vs scrolling-asettelu

Omarchyn oletusasettelu on nimeltään dwindle. Se pitää kaikki yhdessä työtilassa avaamasi ikkunat näkyvissä koko ajan, vaikka sen pitäisi pienentää niitä.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mutta voit myös valita muuttaa työtilan scrolling-asetteluksi, jossa ikkunat on rivitetty vierekkäin näytön näkyvän reunan ulkopuolelle. Tai voit tehdä siitä kelluvan, jolloin ikkunat menevät vapaasti päällekkäin ja sijoitat ne itse.

`Super + L` -näppäinten painaminen muuttaa yksittäisen työtilan kelluvaksi, sen painaminen uudelleen muuttaa sen scrolling-asetteluksi, ja kolmas painallus palauttaa sen dwindle-asetteluun. `Super + Alt + L` käy ne läpi toiseen suuntaan. Ikkuna, joka kelluu joka tapauksessa — sellainen, jonka irrotit näppäimillä `Super + T`, tai sovellus, joka avautuu aina kelluvana — pysyy kelluvana, kun työtila palaa laatoitukseen. Yläpalkki merkitsee käyttämäsi työtilan sen asettelulla: neliö dwindlelle, kolmio kelluvalle ja ympyrä scrollingille. Myös sen merkin napsauttaminen kiertää asettelua, samoin kuin näyttönäppäin kannettavissa, joissa sellainen on.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valinta on työtilakohtainen, ja se pysyy. Voit siis pitää työtilan 1 dwindlessä selailua varten ja työtilan 2 scrollingissa koodia varten, ja ne palaavat sellaisina uudelleenkäynnistyksen jälkeen.

Jos haluat käyttää scrolling-asettelua oletuksena, voit asettaa sen tiedostossa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Kelluvat työtilat

Kelluva työtila toimii kuin perinteinen työpöytä: ikkunat menevät päällekkäin, ja siirrät niitä ja muutat niiden kokoa itse. Jokainen ikkuna saa teemasi väreissä olevan otsikkopalkin, jossa on painikkeet pienentämiseen, suurentamiseen, laatoittamiseen ja sulkemiseen. `Super + M` pienentää myös kohdistetun ikkunan. Pienennetty ikkuna odottaa telakassa; napsauta sen sovellusta tuodaksesi sen takaisin. Napsauta ikkunaa tuodaksesi sen eteen. Muuta sen kokoa mistä tahansa reunasta tai kulmasta. Kaksoisnapsauta otsikkopalkkia suurentaaksesi ikkunan pitäen yläpalkin näkyvissä, ja uudelleen saadaksesi sen vanhan koon takaisin. Chrome ja muut Chromium-pohjaiset selaimet saavat saman otsikkopalkin, koska Omarchy asettaa ne käyttämään järjestelmän otsikkopalkkia. Selain, jonka olet vaihtanut takaisin omaan kehykseensä, ohittaa otsikkopalkin ja käyttää sen sijaan omaa yläosiotaan; `Super + Alt + F` suurentaa sen, ja `Super + M` pienentää sen.

Jokaisella työtilalla on telakka, jossa ovat kiinnittämäsi sovellukset, kaikki käynnissä olevat sovellukset sekä jokaisen sovelluksen ruudukko sovelluspainikkeen takana, jonka myös `Super + Alt + Space` ja Omarchy-valikon _Apps_ avaavat. Napsauta sovellusta ruudukossa hiiren oikealla painikkeella tai paina `Delete` poistaaksesi sen asennuksen. Napsauta sovellusta avataksesi sen tai tuodaksesi sen ikkunan eteen; napsauta uudelleen kiertääksesi sen ikkunoiden läpi. Files tuo takaisin ikkunan vain käyttämästäsi työtilasta ja avaa muussa tapauksessa uuden, ja Terminal ja Agent käynnistävät aina uuden, tosin pienennetty ikkuna palaa ensin. Keskinapsautus avaa uuden ikkunan. Vedä kuvaketta telakkaa pitkin siirtääksesi sitä; käynnissä olevan sovelluksen vetäminen muiden joukkoon pitää sen siellä. Napsauta hiiren oikealla painikkeella pitääksesi sovelluksen telakassa, poistaaksesi sen sieltä tai lopettaaksesi sen. Telakka pysyy esillä, kun työtila on tyhjä, ja kun työtilassa on ikkuna, se piiloutuu, kunnes osoitin saavuttaa sen reunan. Koko näytön ikkuna piilottaa sen kokonaan. Vedä sovelluspainiketta kohti näytön toista reunaa siirtääksesi telakan sinne. Napsauta sitä hiiren oikealla painikkeella valitaksesi _Position_ reunan valitsemiseksi, _Layout_ oletusasettelun asettamiseksi samoin kuin _Appearance > Workspace Layout_ tekee, ja _Visibility_ pitääksesi telakan aina näkyvissä, laittaaksesi ensimmäisen sovelluksen piilottamaan sen tai pitääksesi sen aina piilossa. `omarchy dock visibility always` asettaa sen päätteestä. Kuvakkeet seisovat paljaina tyhjässä työtilassa ja lasisella hyllyllä, joka sumentaa sen, mitä niiden takana on, kun työtilassa on ikkuna; saman valikon _Background_ pitää ne sen sijaan aina _Glassy_- tai _Clear_-tilassa, samoin kuin _Appearance > Dock > Dock Background_ ja `omarchy dock background glassy` tekevät. Sijainti on myös kohdassa _Appearance > Dock > Dock Position_, ja `omarchy dock position left` asettaa sen päätteestä. Telakassa pitämäsi sovellukset näkyvät haalistuneina, kun ne eivät ole käynnissä. Sammuta telakka käyttämällä kohtaa _Appearance > Dock > Dock Visibility > Disable Dock_ tai komentoa `omarchy dock visibility off`.

Uudet työtilat ja kaikki, joille et ole antanut omaa asetteluaan näppäimillä `Super + L`, käyttävät oletusasettelua. Oletuksen muuttaminen palauttaa jokaisen ikkunattoman työtilan siihen, kun taas ikkunoita sisältävä työtila säilyttää nykyisen asettelunsa. Telakkaan pienennetty ikkuna lasketaan edelleen ikkunaksi työtilassa, josta se lähti. Valitse se kohdasta _Appearance > Workspace Layout_: Tiling, Floating tai Scrolling. `omarchy hyprland workspace layout default scrolling` asettaa sen päätteestä.

### Ikkunoiden ryhmittely

Ikkunoita voi ryhmitellä näppäimillä `Super + G`. Kun olet ryhmässä, jokainen sen ollessa aktiivisena käynnistämäsi ikkuna kuuluu ryhmään. Voit siirtyä näiden ryhmiteltyjen ikkunoiden välillä näppäimillä `Super + Ctrl + Arrow Left/Right` tai `Super + Alt + 1/2/3/4` siirtyäksesi suoraan ryhmiteltyihin ikkunoihin järjestyksessä.

Voit siirtää ikkunan pois ryhmästä näppäimillä `Super + Alt + G` tai purkaa koko ryhmän painamalla `Super + G` uudelleen. Lopuksi voit siirtää ryhmän ulkopuolisia ikkunoita siihen näppäimillä `Super + Alt + Arrows`.

### Ikkunoiden irrottaminen

Voit irrottaa ikkunan sen työtilavarauksesta näppäimillä `Super + O`. Se kiinnittää sen kelluvaksi ikkunaksi, joka seuraa sinua mihin tahansa työtilaan menetkin. Erinomainen videosoittimille ja vastaaville.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-työtila

On olemassa erityinen täysikokoinen scratchpad-työtila, joka asettuu päällekkäin sen työtilan kanssa, jossa parhaillaan olet. Pääset siihen, mitä sillä on, näppäimillä `Super + S`, ja sijoitat ikkunoita sinne näppäimillä `Super + Alt + S`.

Se toimii hyvin säätimille tai päätteelle, jonka kanssa haluat toimia nopeasti poistumatta nykyisestä työtilasta.

### Quake-konsoli

Lopuksi on puolikkaan korkeuden Quake-konsoli, joka putoaa alas sen työtilan päälle, jossa parhaillaan olet. Vaihda se näppäimillä `Super + the key above Tab` (grave yhdysvaltalaisissa asetteluissa) ja sijoita ikkuna sinne näppäimillä `Super + Shift + the key above Tab`.

Kun se avautuu ensimmäisen kerran, se käynnistää oletusagenttisi tai pyytää sinua valitsemaan sellaisen, jos et ole vielä valinnut yhtä. Kun konsolissa on yksi ikkuna, se putoaa alas keskitettynä paneelina sen sijaan, että ulottuisi koko näytön yli. Laita siihen toinen sovellus, niin se palaa täyteen leveyteen, jotta kahdella on tilaa istua vierekkäin.

Siirtääksesi ikkunan pois joko scratchpadista tai konsolista, lähetä se suoraan toiseen työtilaan esimerkiksi näppäimillä `Super + Shift + 1`.

### Tähän tottuminen vie hetken!

Tähän tapaan työpöydälläsi liikkumiseen tottuminen vie hieman aikaa, mutta kun siihen totut, on vaikea palata perinteiseen hiirivetoiseen työpöytäkokemukseen!
