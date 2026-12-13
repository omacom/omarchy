# Näytöt

Lähes kaikki näyttöihisi liittyvä asetetaan yhdessä paikassa: yläpalkin näyttöpaneelissa, jonka avaat napsauttamalla näyttökuvaketta tai painamalla `Super + Ctrl + D`. Siellä asetetaan kunkin näytön skaala, kirkkaus, resoluutio, virkistystaajuus, kierto ja sijainti sekä koko työpöydän tekstin koko. Tässä luvussa käydään läpi paneeli, siihen liittyvät pikanäppäimet ja asetustiedosto niitä harvoja asioita varten, joihin paneeli ei ulotu.

![Näyttöpaneeli, jossa on tekstin koon liukusäädin, skaalapainikkeet 1x–4x ja kahden näytön asettelu](images/monitors-display-panel.webp)

### Skaalaus

Skaala määrittää, kuinka suurena kaikki piirretään. Omarchy antaa Hyprlandin valita skaalan kullekin näytölle, joten pienemmän pikselitiheyden näyttöä ei pakoteta 2x-skaalaan. Jos valinta ei ole mieleesi, esimerkiksi 27" tai 32" 4K-näytöllä, muuta se näin:

- Valitse skaala näyttöpaneelissa (`Super + Ctrl + D`), tai
- Käy läpi tärkeimmät vaihtoehdot (1x, 1.25x, 1.6x, 2x, 3x, 4x) näppäimillä `Super + /` suurempaan ja `Super + Alt + /` pienempään.

Kummallakin tavalla muutos koskee vain näyttöä, jossa kohdistus on, joten kannettavan näytöllä ja ulkoisella näytöllä voi kummallakin olla oma skaalansa.

Paneelissa tekemäsi valinnat tallennetaan fyysisen näytön mukaan tiedostoon `~/.local/state/omarchy/monitors/settings`, joten ne säilyvät uudelleenkäynnistyksen yli ja seuraavat näyttöä siihen porttiin tai telakkaan, johon se seuraavaksi kytketään.

#### Kun jotkin sovellukset näkyvät liian suurina

GTK- ja X11-sovellukset ovat poikkeus näyttökohtaisessa skaalauksessa. Niillä on yksi yhteinen skaala kaikille näytöille, ja sen asettaa ympäristömuuttuja nimeltä `GDK_SCALE`, ja ne piirretään aluksi 2x-näytölle sopivina, kunnes valitset skaalan näyttöpaneelissa. Niinpä 1080p- tai 1440p-näytöllä ne voivat näkyä liian suurina.

Korjaus on valita kyseiselle näytölle paneelissa 1x ja sitten sulkea ja avata uudelleen liian suurina näkyvät sovellukset, koska muutos koskee vain sen jälkeen käynnistettyjä sovelluksia. (Voit sulkea kaikki ikkunat kerralla näppäimillä `Ctrl + Alt + Del`!)

Kun olet valinnut skaalan, `GDK_SCALE` seuraa pienimmän skaalan näyttöä, joten kahdella erilaisella näytöllä nämä sovellukset näkyvät hieman pieninä tiheämmällä näytöllä sen sijaan, että ne näkyisivät liian suurina toisella.

### Tekstin suurentaminen tai pienentäminen

Näytön skaalaus muuttaa kaiken kokoa. Jos haluat vain suurempaa tai pienempää _tekstiä_, käytä näyttöpaneelin tekstin koon liukusäädintä tai sen taustalla olevaa komentoa:

```
omarchy display text size 14
```

Se ottaa pikselikoon väliltä 9–20 ja liikuttaa Omarchy-kuorta, GTK-sovelluksia ja päätettäsi yhdessä, joten koko työpöytä pysyy oikeassa suhteessa. Aja se ilman argumenttia nähdäksesi, missä olet nyt, ja `omarchy display text size reset` palataksesi oletukseen. Foot on ainoa jäärä: sillä ei ole tapaa ladata asetuksiaan uudelleen, joten käynnissä olevat päätteet säilyttävät vanhan kokonsa, kunnes avaat uuden.

### Kirkkauden säätäminen

Näytön kirkkautta säädetään kirkkauden lisäämiseen ja vähentämiseen tarkoitetuilla toimintonäppäimillä. Pidä `Shift` painettuna samalla, kun painat niitä, siirtyäksesi enimmäis- tai vähimmäiskirkkauteen. Näppäimet säätävät näyttöä, jossa kohdistus on, joten ulkoisia näyttöjä, jotka puhuvat DDC/CI:tä (standardi näytön ohjaamiseen sen kaapelin kautta), säädetään samalla tavalla kuin kannettavan näyttöä.

### Kannettavan näyttöjen laajentaminen ja peilaaminen

Kun kytket ulkoisen näytön kannettavaasi, näyttö laajennetaan automaattisesti. Voit vaihtaa sen sen sijaan peilaukseen valinnalla _Extend_ | _Mirror_ näyttöpaneelissa, valinnalla _Trigger > Hardware_ Omarchy-valikossa tai näppäimillä `Super + Ctrl + Alt + Delete`. Tästä on erityisesti apua, jos ulkoinen näyttö on projektori ja haluat näyttää jotakin samalla, kun työskentelet.

Kun käytät laajennusta, kannettavan kannen sulkeminen sammuttaa sisäisen näytön automaattisesti, ja kannen avaaminen käynnistää sen uudelleen. Voit myös ohjata tätä manuaalisesti Omarchy-valikon valinnalla _Trigger > Hardware_ tai näppäimillä `Super + Ctrl + Delete`.

Se, mitä kannen sulkeminen tekee, riippuu virrasta ja näytöistä:

| Tilanne | Kannen sulkeminen |
| --- | --- |
| Verkkovirtaan kytketty, ulkoinen näyttö liitettynä | Kannettava pysyy hereillä, vaikka ulkoinen näyttö irtoaisi hetkeksi |
| Verkkovirtaan kytketty, ei ulkoista näyttöä | Kannettava lukittuu, mutta ei nuku |
| Akkuvirralla | Kannettava siirtyy keskeytystilaan tavalliseen tapaan |

### Useiden näyttöjen järjestäminen

Näyttöpaneeli piirtää näyttösi siihen, missä ne sijaitsevat: vedä yksi toisen sivua vasten siirtääksesi sen sinne, ja asettelu tallennetaan kunkin näytön muiden asetusten mukana.

Kaikkea sitä varten, mitä paneeli ei kata, lisää `hl.monitor`-merkintöjä tiedostoon `~/.config/hypr/monitors.lua`. Tiedostossa on valmiina kommentoituja esimerkkejä näytön pitämisestä pois käytöstä, tiloista, joita paneeli ei tarjoa, 10-bittisestä väristä ja muuttuvasta virkistystaajuudesta, ja [Hyprlandin näyttödokumentaatiossa](https://wiki.hypr.land/Configuring/Basics/Monitors/) on loput. Voit myös tutustua työkaluun [Hyprmon](https://github.com/erans/hyprmon/), jos haluat TUI:n auttamaan useiden näyttöjen sijoittelussa.

Omarchy ei koskaan muokkaa tiedostoa `monitors.lua`, ja paneelissa tehdyt valinnat ovat etusijalla samaa näyttöä koskevaan sääntöön nähden siinä. Jos haluat mieluummin asettaa näyttösi kokonaan kyseisessä tiedostossa, lisää siihen `omarchy_monitor_panel_settings = false`, niin paneelin muutokset kestävät vain siihen asti, kun Hyprland latautuu uudelleen.

### Näyttöjen välillä siirtyminen

Nuolinäppäimet toimivat näyttöjen välillä, joilla on yhteinen reuna asettelussasi. Näytöt, jotka koskettavat toisiaan vain kulmasta tai joiden välillä on rako, eivät ole naapureita, joten käytä näppäimiä `Ctrl + Alt + Tab` päästäksesi niiden välillä.

| Pikanäppäin | Näyttöjen välillä |
| --- | --- |
| `Super + Arrow` | Siirtää kohdistuksen sillä puolella olevalle näytölle, kun ikkunoita ei enää ole siihen suuntaan |
| `Super + Shift + Arrow` | Vaihtaa paikkaa sillä puolella olevalla näytöllä olevan ikkunan kanssa |
| `Super + Alt + Arrow` | Siirtää ikkunan ryhmään sillä puolella olevalla näytöllä |
| `Super + Shift + Ctrl + Arrow` | Siirtää ikkunan sillä puolella olevalle näytölle, sen näyttämälle työtilalle |
| `Super + Shift + Alt + Arrow` | Siirtää työtilan sillä puolella olevalle näytölle säilyttäen sen numeron, jos se on vapaa |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Siirtää kohdistuksen seuraavalle tai edelliselle näytölle asettelusta riippumatta |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Pysyvät näytöllä, jolla olet |

### Kunkin näytön työtilat

Jokaisella näytöllä on omat työtilansa 1–10, joten `Super + 1` tarkoittaa aina sen näytön ensimmäistä työtilaa, jolla olet.

Tarvitset loppuosaa tästä vain, jos kirjoitat Hyprlandin [työtilasääntöjä](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) tai ikkunasääntöjä tietylle näytölle. Kulissien takana Hyprland numeroi työtilat silti kaikkien näyttöjen yli: kannettavasi näyttö (tai ensimmäinen näyttö) saa tilat 1–10, seuraava näyttö tilat 11–20 ja niin edelleen, ja jokainen näyttö säilyttää oman lohkonsa joka kerta, kun kytket sen. Käytä näitä numeroita säännöissäsi, joten työtila 12 on toisen näyttösi toinen työtila. Tiedosto `~/.local/state/omarchy/monitors/workspaces` luettelee, mikä lohko kullakin näytöllä on.

### Apple-näytöt

Jos käytät Apple-näyttöä, tavalliset näppäimistön kirkkausnäppäimet toimivat myös automaattisesti, kun kohdistus on siinä. Tämä tehdään `asdcontrol`-komennon kautta.

Intel-koneilla kytke Apple-näyttöihin tavallisella Thunderbolt-kaapelilla. Muilla koneilla, joissa ei ole Thunderboltia, joudut yleensä käyttämään [DP + USB-A -> USB-C -kaapelia](https://www.amazon.com/dp/B0BNX7MS6N) saadaksesi sen toimimaan. Kyseinen kaapeli saa myös Studio Displayn kaiuttimet ja verkkokameran toimimaan luotettavasti.

Jos käytät Apple 6K XDR -näyttöä, saatat nähdä haamunäytön `hyprctl monitors` -listauksessasi. Voit poistaa tämän käytöstä esimerkiksi merkinnällä `hl.monitor({ output = "DP-2", disabled = true })` tiedostossa `~/.config/hypr/monitors.lua`.

### Minkä näytön ostaa

Omarchy on parhaimmillaan 2x-skaalaan pystyvällä retina-luokan näytöllä. Sitä tarvitset saadaksesi ne hienot, terävät ohjelmoijafontit, ja sille lähes kaikki uudet premium-kannettavat, joissa on korkean resoluution näyttö, on optimoitu. Työpöydällä se tarkoittaa 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) tai 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
