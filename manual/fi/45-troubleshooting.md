# Vianmääritys

### Rikkoin järjestelmäni päivityksellä!

Kokeile ensin [palauttaa järjestelmäsi](47-system-snapshots.md) versioon ennen viimeisintä päivitystäsi. Jos se ei toimi, jaa ongelmasi `omarchy-debug`-työkalulla #omarchy-help-kanavalla Discordissa. Ja jos kaikki muu epäonnistuu, voit asentaa oletusasetukset ja -paketit uudelleen komennolla `omarchy-reinstall`.

### Miksi jotkin sovellukset ovat niin suuria näytölläni?

Omarchy olettaa GTK- ja X11-sovelluksille 2x-korkean resoluution näytön, joten se asettaa `GDK_SCALE`-arvoksi 2, kunnes valitset skaalauksen näyttöpaneelista (`Super + Ctrl + D`). Jos käytät 1x-näyttöä ja GTK- tai X11-sovellukset näkyvät ylisuurina, valitse sille 1x näyttöpaneelista tai lisää `hl.env("GDK_SCALE", "1")` tiedostoon `~/.config/hypr/monitors.lua` (ja käynnistä sitten uudelleen jokainen ylisuurena näkyvä sovellus). Katso [näyttöjä käsittelevä opas](33-monitors.md).

Spotifyssa voit pienentää käyttöliittymää näppäinyhdistelmällä `Ctrl + Minus` (ja suurentaa sitä näppäinyhdistelmällä `Ctrl + Plus`).

### Miksi kaikki Super-näppäinsidontani lakkasivat toimimasta?

Joissakin ASUS ROG- ja TUF-kannettavissa `Fn + Super` on helposti huomaamatta jäävä näppäinyhdistelmä, joka kytkee firmware-tason Windows-näppäinlukon päälle ja pois (tarkoitettu pelaamiseen, jotta et poistu pelistä vahingossa). Mikään näytöllä ei kerro, että näin tapahtui. Kun lukko on päällä, Super ei lähetä yhtään mitään — joten jokainen Super-näppäintä käyttävä Omarchy-sidonta vain lakkaa toimimasta, ja näyttää siltä, että Hyprland meni rikki.

Paina `Fn + Super` kerran, ennen kuin alat kaivella `~/.config/hypr/`-kansiota, ja jos se ei palauta Super-näppäintä, paina sitä uudelleen, jotta et jätä lukkoa päälle. Tämä ei ole Fn-lukko, joka muuttaa vain F-näppäinrivin toimintaa.

### Wi-Fi, Bluetooth, ääni tai kosketuslevyni lakkasi juuri toimimasta

Ennen kuin käynnistät koneen uudelleen, kokeile käynnistää viallinen alijärjestelmä uudelleen erikseen. Omarchy-valikon _Update > Hardware_ -kohdassa on Wi-Fi, Bluetooth, Audio ja Trackpad, ja yhden niistä uudelleenlataaminen selvittää suurimman osan "toimi vielä viisi minuuttia sitten" -tilanteista — Bluetooth-kuulokkeet, jotka eivät yhdisty uudelleen, kosketuslevy, joka lakkasi toimimasta lepotilan jälkeen, ääni, joka katosi, kun irrotit näytön.

### Miksi ulkoiset kaiuttimeni eivät soi?

Todennäköisesti siksi, etteivät ne ole asetettu ensisijaiseksi ulostuloksi. Napsauta palkin oikealla puolella olevaa kaiutinkuvaketta, niin se avaa äänenvoimakkuuden ponnahdusikkunan, jossa voit valita ulostulolaitteen (ja säätää myös sovelluskohtaisia äänenvoimakkuuksia).

### Kannettavani kaiuttimet kuulostavat oudolta

Joissakin kannettavissa Omarchy ottaa automaattisesti käyttöön kaiutinsäädön, joka korjaa sisäänrakennettujen kaiuttimien taajuusvasteen. `omarchy audio tuning status` kertoo, onko sellainen käytössä koneellasi, ja `omarchy audio tuning off` poistaa sen käytöstä, jos haluat mieluummin kuulla kaiuttimet sellaisinaan.

### Miksi en voi kirjautua sisään tai käyttää sudoa salasanallani?

Syötit sen todennäköisesti väärin kymmenen kertaa ja jouduit lukituksi ulos. Lukitus poistuu itsestään kahden minuutin kuluttua. Jos et voi odottaa ja tämä tapahtuu lukitusnäytöllä, voit painaa `CTRL + ALT + F2` käynnistääksesi uuden TTY:n, jossa voit kirjautua sisään root-käyttäjänä, ja ajaa sitten komennon `faillock --reset --user [your-username]`. Se nollaa lukituksen, ja voit jatkaa.

### Salasanani hyväksytään, mutta palaan kirjautumisnäyttöön

Rikkoutunut istunnon ympäristötiedosto voi estää työpöytää käynnistymästä, vaikka salasanasi olisi oikein. Tämä kannattaa tarkistaa erityisesti, jos olet muokannut `~/.config/uwsm/env.d/`-kansiota.

Paina `Ctrl + Alt + F2`, kirjaudu sisään tavallisella käyttäjätunnuksellasi ja salasanallasi ja tarkista nykyisen käynnistyksen käyttäjäjournal:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Etsi virhe, joka nimeää jonkin ympäristötiedostoistasi, kuten `bad substitution`, juuri ennen viestiä siitä, että env-ulostulon merkkiä ei löytynyt. Siirrä kyseinen tiedosto pois `env.d`-kansiosta ennen kuin yrität kirjautua uudelleen. Jos virhe nimeää esimerkiksi tiedoston `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM ohittaa tiedoston, jossa on syntaksivirhe, mutta kohtalokas virhe, joka ilmenee vasta tiedostoa ajettaessa, kuten `bad substitution`, voi silti estää työpöytää käynnistymästä. Järjestelmän tilannekuvan palautus ei korjaa näitä tiedostoja, koska `/home`-kansiota ei palauteta.

Kun pääset taas kirjautumaan sisään, korjaa tallennettu kopio ennen kuin siirrät sen takaisin. `sh -n` havaitsee syntaksivirheet ajamatta tiedostoa, mutta ei havaitse jokaista virhettä, joka tapahtuu, kun tiedosto luetaan lähteenä. Pidä toimiva pääte auki, kun testaat muutoksia.

### Miksi 1Passwordin valtuutuskehotteet 1Password SSH Agentille / CLI:lle eivät näy?

Tämä voi johtua kahdesta syystä:

Jotta monipuolinen hyväksyntäkehote näkyisi, Settings > Advanced > Use Hardware Acceleration on oltava käytössä. _Huomautus: Tämä vaatii uudelleenkäynnistyksen alkaakseen toimia._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Tai jos et ole käynnistänyt 1Passwordia koneen käynnistämisen jälkeen, kehote ei näy.
