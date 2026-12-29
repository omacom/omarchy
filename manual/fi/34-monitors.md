# Näytöt

Lähes kaikki näyttöihisi liittyvä määritetään yhdessä paikassa: yläpalkin näyttöpaneelissa, jonka avaat napsauttamalla näyttökuvaketta tai painamalla `Super + Ctrl + D`. Siellä määritetään jokaisen näytön skaalaus, kirkkaus, resoluutio, virkistystaajuus, kierto ja sijainti sekä koko työpöydän tekstikoko. Tässä luvussa käydään läpi paneeli, siihen liittyvät pikanäppäimet ja asetustiedosto niitä harvoja asioita varten, joihin paneeli ei yllä.

![Näyttöpaneeli, jossa on tekstikoon liukusäädin, skaalauspainikkeet 1x–4x ja kahden näytön asettelu](images/monitors-display-panel.webp)

### Skaalaus

Skaalaus määrittää, kuinka suurena kaikki piirretään. Omarchy antaa Hyprlandin valita skaalauksen jokaiselle näytölle, joten matalatiheyksistä näyttöä ei pakoteta 2x-tilaan. Jos valinta ei miellytä, esimerkiksi 27" tai 32" 4K-näytöllä, muuta sitä:

- Valitse skaalaus näyttöpaneelissa (`Super + Ctrl + D`), tai
- Käy läpi yleisimmät vaihtoehdot (1x, 1.25x, 1.5x, 2x, 3x, 4x) painamalla `Super + /` suurempaan suuntaan ja `Super + Alt + /` pienempään suuntaan.

Kummallakin tavalla muutos koskee vain näyttöä, joka on kohdistettuna, joten kannettavan näyttö ja ulkoinen näyttö voivat kumpikin käyttää omaa skaalaustaan.

Paneelissa tekemäsi valinnat tallennetaan fyysistä näyttöä kohti tiedostoon `~/.local/state/omarchy/monitors/settings`, joten ne säilyvät uudelleenkäynnistyksen yli ja seuraavat näyttöä riippumatta siitä, mihin porttiin tai telakkaan sen seuraavaksi kytket.

#### Kun jotkin sovellukset näkyvät ylisuurina

GTK- ja X11-sovellukset ovat poikkeus näyttökohtaiseen skaalaukseen. Ne jakavat yhden skaalauksen kaikille näytöille. Sen määrittää ympäristömuuttuja `GDK_SCALE`, ja ne piirretään aluksi 2x-näytölle tarkoitettuina, kunnes valitset skaalauksen näyttöpaneelissa. Niinpä 1080p- tai 1440p-näytöllä ne voivat näkyä ylisuurina.

Korjaus on valita paneelissa kyseiselle näytölle 1x ja sitten sulkea ja avata ylisuuret sovellukset uudelleen, koska muutos koskee vain sen jälkeen käynnistettyjä sovelluksia. (Voit sulkea kaikki ikkunat kerralla painamalla `Ctrl + Alt + Del`!)

Kun olet valinnut skaalauksen, `GDK_SCALE` seuraa näyttöä, jolla on pienin skaalaus. Kahdella erilaisella näytöllä nämä sovellukset näkyvät siis hieman pieninä tiheämmällä näytöllä sen sijaan, että ne olisivat ylisuuria toisella.

### Tekstin suurentaminen tai pienentäminen

Näytön skaalaus muuttaa kaiken kokoa. Jos haluat vain suurempaa tai pienempää _tekstiä_, käytä näyttöpaneelin tekstikoon liukusäädintä tai sen taustalla olevaa komentoa:

```
omarchy display text size 14
```

Komennolle annetaan pikselikoko väliltä 9–20, ja se muuttaa Omarchyn shellin, GTK-sovellusten ja päätteen kokoa yhdessä, joten koko työpöytä pysyy oikeassa suhteessa. Näet nykyisen tilanteen ajamalla komennon ilman argumenttia, ja `omarchy display text size reset` palauttaa oletusarvon. Foot on ainoa hidasliikkeinen: se ei voi ladata asetuksiaan uudelleen, joten jo käynnissä olevat päätteet säilyttävät vanhan kokonsa, kunnes avaat uuden.

### Kirkkauden säätäminen

Näytön kirkkautta säädetään erillisillä kirkkauden lisäys- ja vähennystoimintonäppäimillä. Siirry enimmäis- tai vähimmäiskirkkauteen pitämällä `Shift` painettuna samalla, kun painat niitä. Näppäimet ohjaavat kohdistettuna olevaa näyttöä, joten ulkoisia näyttöjä säädetään samalla tavalla kuin kannettavan näyttöä, joko näytön paljastaman ytimen taustavalon kautta tai DDC/CI:llä (standardi näytön ohjaamiseen sen kaapelin kautta).

### Kannettavan näyttöjen laajentaminen ja peilaaminen

Kun kytket kannettavaan ulkoisen näytön, työpöytä laajennetaan automaattisesti. Voit vaihtaa sen sijaan peilaamiseen käyttämällä näyttöpaneelin _Extend_ | _Mirror_ -valintoja, Omarchy-valikon _Trigger > Hardware_ -valintoja tai painamalla `Super + Ctrl + Alt + Delete`. Tämä on erityisen hyödyllistä, jos ulkoinen näyttö on videoprojektori ja haluat näyttää jotakin samalla, kun työskentelet.

Kun käytät laajennusta, kannettavan kannen sulkeminen sammuttaa sisäisen näytön automaattisesti, ja kannen avaaminen kytkee sen takaisin päälle. Voit ohjata tätä myös manuaalisesti Omarchy-valikon _Trigger > Hardware_ -valinnoilla tai painamalla `Super + Ctrl + Delete`.

Se, mitä kannen sulkeminen tekee, riippuu virtalähteestä ja näytöistä:

| Tilanne | Kannen sulkeminen |
| --- | --- |
| Kytketty virtalähteeseen, ulkoinen näyttö liitetty | Kannettava pysyy hereillä, vaikka ulkoinen näyttö katkeaisi hetkeksi |
| Kytketty virtalähteeseen, ei ulkoista näyttöä | Kannettava lukittuu, mutta ei nuku |
| Akulla | Kannettava siirtyy lepotilaan tavalliseen tapaan |

### Useiden näyttöjen järjestäminen

Näyttöpaneeli piirtää näyttösi niiden sijainnin mukaan: vedä yksi toisen sivua vasten siirtääksesi sen sinne, ja järjestely tallennetaan jokaisen näytön muiden asetusten mukana.

Lisää kaikkea paneelin ulottumattomissa olevaa varten `hl.monitor`-merkintöjä tiedostoon `~/.config/hypr/monitors.lua`. Tiedostossa on valmiina kommentoituja esimerkkejä näytön pitämisestä pois käytöstä, tiloista, joita paneeli ei tarjoa, 10-bittisestä väristä ja muuttuvasta virkistystaajuudesta, ja [Hyprlandin näyttödokumentaatiossa](https://wiki.hypr.land/Configuring/Basics/Monitors/) on loput. Voit myös tutustua [Hyprmoniin](https://github.com/erans/hyprmon/), jos haluat TUI:n auttamaan useiden näyttöjen sijoittelussa.

Omarchy ei koskaan muokkaa `monitors.lua`-tiedostoa, ja paneelissa tehdyt valinnat ovat etusijalla samaa näyttöä koskeviin sääntöihin nähden. Jos haluat mieluummin määrittää näyttösi kokonaan kyseisessä tiedostossa, lisää siihen `omarchy_monitor_panel_settings = false`, jolloin paneelin muutokset kestävät vain siihen asti, kun Hyprland latautuu uudelleen.

### Näyttöjen välillä siirtyminen

Nuolinäppäimet toimivat näyttöjen välillä, joilla on yhteinen reuna asettelussasi. Näytöt, jotka koskettavat toisiaan vain kulmasta tai joiden välissä on rako, eivät ole naapureita, joten käytä niiden välillä siirtymiseen `Ctrl + Alt + Tab`.

| Pikanäppäin | Näyttöjen välillä |
| --- | --- |
| `Super + Arrow` | Siirtää kohdistuksen sillä sivulla olevalle näytölle, kun kyseiseen suuntaan ei ole enää ikkunaa |
| `Super + Shift + Arrow` | Vaihtaa paikkaa sillä sivulla olevalla näytöllä olevan ikkunan kanssa |
| `Super + Alt + Arrow` | Siirtää ikkunan sillä sivulla olevalla näytöllä olevaan ryhmään |
| `Super + Shift + Ctrl + Arrow` | Siirtää ikkunan sillä sivulla olevalle näytölle, sen näyttämälle työtilalle |
| `Super + Shift + Alt + Arrow` | Siirtää työtilan sillä sivulla olevalle näytölle ja säilyttää sen numeron, jos se on vapaana |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Siirtää kohdistuksen seuraavalle tai edelliselle näytölle asettelusta riippumatta |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Pysyy nykyisellä näytölläsi |

### Kunkin näytön työtilat

Jokaisella näytöllä on omat työtilansa 1–10, joten `Super + 1` tarkoittaa aina kohdistettuna olevan näytön ensimmäistä työtilaa.

Tarvitset loput tästä vain, jos kirjoitat Hyprlandin [työtilasääntöjä](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) tai ikkunasääntöjä tietylle näytölle. Kulissien takana Hyprland numeroi työtilat silti kaikkien näyttöjen yli: kannettavan näyttö (tai ensimmäinen näyttö) saa tilat 1–10, seuraava näyttö tilat 11–20 ja niin edelleen, ja jokainen näyttö säilyttää oman lohkonsa joka kerta, kun kytket sen. Käytä näitä numeroita säännöissäsi, joten työtila 12 on toisen näyttösi toinen työtila. Tiedosto `~/.local/state/omarchy/monitors/workspaces` luetteloi, mikä lohko kullakin näytöllä on.

### Apple-näytöt

Jos käytät Apple-näyttöä, tavalliset näppäimistön kirkkausnäppäimet toimivat myös automaattisesti, kun näyttö on kohdistettuna. Tämä tapahtuu ytimen taustavalon kautta, kun näyttö paljastaa sellaisen, ja muussa tapauksessa `asdcontrol`-komennolla.

Kytke Intel-koneet Apple-näyttöihin tavallisella Thunderbolt-kaapelilla. Muilla koneilla, joissa ei ole Thunderboltia, joudut yleensä käyttämään [DP + USB-A -> USB-C -kaapelia](https://www.amazon.com/dp/B0BNX7MS6N), jotta se toimii. Samalla kaapelilla myös Studio Displayn kaiuttimet ja verkkokamera toimivat luotettavasti.

Jos käytät Apple 6K XDR -näyttöä, `hyprctl monitors` -listauksessa voi näkyä haamunäyttö. Voit poistaa tämän käytöstä esimerkiksi merkinnällä `hl.monitor({ output = "DP-2", disabled = true })` tiedostossa `~/.config/hypr/monitors.lua`.

### Mikä näyttö kannattaa ostaa

Omarchy on parhaimmillaan 2x-skaalaukseen pystyvällä retina-luokan näytöllä. Sitä tarvitset saadaksesi ne kauniit, terävät ohjelmoijafontit, ja lähes kaikki uudet korkealuokkaiset kannettavat, joissa on korkean resoluution näyttö, on optimoitu sitä varten. Pöytäkoneella se tarkoittaa 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) -näyttöä tai 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) -näyttöä.
