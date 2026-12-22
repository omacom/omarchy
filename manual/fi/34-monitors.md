# Näytöt

Lähes kaikki näyttöihisi liittyvä asetetaan yhdessä paikassa: yläpalkin näyttöpaneelissa, jonka avaat napsauttamalla näyttökuvaketta tai painamalla `Super + Ctrl + D`. Siellä asetetaan jokaisen näytön skaalaus, kirkkaus, resoluutio, virkistystaajuus, kierto ja sijainti sekä koko työpöydän tekstin koko. Tämä luku käsittelee paneelia, siihen liittyviä pikanäppäimiä ja asetustiedostoa niitä harvoja asioita varten, joihin paneeli ei ulotu.

![Näyttöpaneeli, jossa on tekstin koon liukusäädin, skaalauspainikkeet 1x–4x ja kahden näytön asettelu](images/monitors-display-panel.webp)

### Skaalaus

Skaalaus määrittää, kuinka suurena kaikki piirretään. Omarchy antaa Hyprlandin valita skaalauksen jokaiselle näytölle, joten pienemmän pikselitiheyden näyttöä ei pakoteta 2x-skaalaukseen. Jos valinta ei miellytä, esimerkiksi 27" tai 32" 4K-näytöllä, vaihda se:

- Valitse skaalaus näyttöpaneelissa (`Super + Ctrl + D`) tai
- Käy läpi tärkeimmät vaihtoehdot (1x, 1.25x, 1.6x, 2x, 3x, 4x) näppäimellä `Super + /` suurentaaksesi ja näppäimellä `Super + Alt + /` pienentääksesi.

Kummallakin tavalla muutos koskee vain näyttöä, johon olet keskittynyt, joten kannettavan näytöllä ja ulkoisella näytöllä voi kummallakin olla oma skaalauksensa.

Paneelissa tekemäsi valinnat tallennetaan fyysistä näyttöä kohden tiedostoon `~/.local/state/omarchy/monitors/settings`, joten ne säilyvät uudelleenkäynnistyksen yli ja seuraavat näyttöä siihen porttiin tai telakkaan, johon se seuraavaksi kytketään.

#### Kun jotkin sovellukset näkyvät ylisuurina

GTK- ja X11-sovellukset ovat poikkeus näyttökohtaiseen skaalaukseen. Ne jakavat yhden skaalauksen kaikille näytöille, ja sen asettaa ympäristömuuttuja nimeltä `GDK_SCALE`, ja ne piirretään aluksi 2x-näytölle, kunnes valitset skaalauksen näyttöpaneelissa. Niinpä 1080p- tai 1440p-näytöllä ne voivat näkyä ylisuurina.

Korjaus on valita kyseiselle näytölle paneelissa 1x ja sitten sulkea ja avata ylisuuret sovellukset uudelleen, koska muutos koskee vain sen jälkeen käynnistettyjä sovelluksia. (Voit sulkea kaikki ikkunat kerralla näppäimillä `Ctrl + Alt + Del`!)

Kun olet valinnut skaalauksen, `GDK_SCALE` seuraa näyttöä, jolla on pienin skaalaus, joten kahdella erilaisella näytöllä nämä sovellukset näkyvät hieman pieninä tiheämmällä näytöllä sen sijaan, että ne olisivat ylisuuria toisella.

### Tekstin suurentaminen tai pienentäminen

Näytön skaalaus muuttaa kaiken kokoa. Jos haluat vain suurempaa tai pienempää _tekstiä_, käytä näyttöpaneelin tekstin koon liukusäädintä tai sen taustalla olevaa komentoa:

```
omarchy display text size 14
```

Se ottaa pikselikoon väliltä 9–20 ja siirtää Omarchy-kuorta, GTK-sovelluksia ja päätettäsi yhdessä, joten koko työpöytä pysyy oikeassa suhteessa. Suorita se ilman argumenttia nähdäksesi, missä olet nyt, ja `omarchy display text size reset` palataksesi oletukseen. Foot on ainoa jäljessä laahaaja: sillä ei ole tapaa ladata asetuksiaan uudelleen, joten käynnissä olevat päätteet pitävät vanhan kokonsa, kunnes avaat uuden.

### Kirkkauden säätäminen

Näytön kirkkautta säädetään erillisillä kirkkauden nosto- ja laskunäppäimillä. Pidä `Shift` pohjassa niitä painaessasi siirtyäksesi enimmäis- tai vähimmäiskirkkauteen. Näppäimet säätävät näyttöä, johon olet keskittynyt, joten ulkoisia näyttöjä säädetään samalla tavalla kuin kannettavan näyttöä, joko näytön paljastaman ytimen taustavalon kautta tai DDC/CI:llä (standardi näytön ohjaamiseen sen kaapelin kautta).

### Kannettavan näyttöjen laajentaminen ja peilaaminen

Kun kytket ulkoisen näytön kannettavaasi, näyttö laajennetaan automaattisesti. Voit muuttaa sen sen sijaan peilaamiseksi näyttöpaneelin _Extend_ | _Mirror_ -valinnalla, Omarchy-valikon _Trigger > Hardware_ -kohdasta tai näppäimillä `Super + Ctrl + Alt + Delete`. Tämä on erityisen hyödyllistä, jos ulkoinen näyttö on projektori ja haluat näyttää jotakin samalla, kun työskentelet.

Kun laajennat, kannettavan kannen sulkeminen sammuttaa sisäisen näytön automaattisesti, ja kannen avaaminen kytkee sen takaisin päälle. Voit ohjata tätä myös manuaalisesti Omarchy-valikon _Trigger > Hardware_ -kohdasta tai näppäimillä `Super + Ctrl + Delete`.

Mitä kannen sulkeminen tekee, riippuu virrasta ja näytöistä:

| Tilanne | Kannen sulkeminen |
| --- | --- |
| Verkkovirrassa, ulkoinen näyttö kytkettynä | Kannettava pysyy hereillä, vaikka ulkoinen näyttö irtoaisi hetkeksi |
| Verkkovirrassa, ei ulkoista näyttöä | Kannettava lukittuu, mutta ei nuku |
| Akkuvirralla | Kannettava siirtyy lepotilaan tavalliseen tapaan |

### Usean näytön järjestäminen

Näyttöpaneeli piirtää näyttösi siihen, missä ne sijaitsevat: vedä yksi toisen sivua vasten siirtääksesi sen sinne, ja järjestely tallennetaan kunkin näytön muiden asetusten mukana.

Mitä tahansa varten, mitä paneeli ei kata, lisää `hl.monitor`-merkintöjä tiedostoon `~/.config/hypr/monitors.lua`. Tiedostossa on valmiina kommentoituja esimerkkejä näytön pitämisestä pois päältä, tiloista, joita paneeli ei tarjoa, 10-bittisestä väristä ja vaihtelevasta virkistystaajuudesta, ja [Hyprlandin näyttödokumentaatiossa](https://wiki.hypr.land/Configuring/Basics/Monitors/) on loput. Voit myös tutustua [Hyprmon](https://github.com/erans/hyprmon/), jos haluat TUI:n auttamaan usean näytön sijoittelussa.

Omarchy ei koskaan muokkaa `monitors.lua`-tiedostoa, ja paneelissa tehdyt valinnat ohittavat samaa näyttöä koskevat säännöt siinä. Jos haluat mieluummin asettaa näyttösi kokonaan kyseisessä tiedostossa, lisää siihen `omarchy_monitor_panel_settings = false`, ja paneelin muutokset kestävät vain siihen asti, kunnes Hyprland latautuu uudelleen.

### Näyttöjen välillä siirtyminen

Nuolinäppäimet toimivat näyttöjen välillä, jotka jakavat reunan asettelussasi. Näytöt, jotka koskettavat vain kulmasta tai joiden välissä on rako, eivät ole naapureita, joten käytä näppäimiä `Ctrl + Alt + Tab` siirtyäksesi niiden välillä.

| Pikanäppäin | Näyttöjen välillä |
| --- | --- |
| `Super + Arrow` | Siirtää kohdistuksen sillä puolella olevaan näyttöön, kun siinä suunnassa ei ole enää ikkunaa jäljellä |
| `Super + Shift + Arrow` | Vaihtaa sillä puolella olevalla näytöllä olevaan ikkunaan |
| `Super + Alt + Arrow` | Siirtää ikkunan ryhmään sillä puolella olevalla näytöllä |
| `Super + Shift + Ctrl + Arrow` | Siirtää ikkunan sillä puolella olevaan näyttöön, sen näyttämälle työtilalle |
| `Super + Shift + Alt + Arrow` | Siirtää työtilan sillä puolella olevaan näyttöön ja säilyttää sen numeron, jos se on vapaa |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Siirtää kohdistuksen seuraavaan tai edelliseen näyttöön asettelusta riippumatta |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Pysyvät näytöllä, jolla olet |

### Kunkin näytön työtilat

Jokaisella näytöllä on omat työtilansa 1–10, joten `Super + 1` tarkoittaa aina sen näytön ensimmäistä työtilaa, jolla olet.

Tarvitset loppuosaa tästä vain, jos kirjoitat Hyprlandin [työtilasääntöjä](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) tai ikkunasääntöjä tietylle näytölle. Kulissien takana Hyprland numeroi työtilat silti kaikkien näyttöjen yli: kannettavasi näyttö (tai ensimmäinen näyttö) saa 1–10, seuraava näyttö 11–20 ja niin edelleen, ja jokainen näyttö säilyttää oman lohkonsa joka kerta, kun kytket sen. Käytä näitä numeroita säännöissäsi, joten työtila 12 on toisen näyttösi toinen työtila. `~/.local/state/omarchy/monitors/workspaces` luetteloi, mikä lohko kullakin näytöllä on.

### Apple-näytöt

Jos käytät Apple-näyttöä, tavalliset näppäimistön kirkkausnäppäimet toimivat myös automaattisesti, kun olet keskittynyt siihen. Tämä tapahtuu ytimen taustavalon kautta, kun näyttö paljastaa sellaisen, ja muussa tapauksessa `asdcontrol`-komennolla.

Intel-koneissa yhdistä Apple-näyttöihin tavallisella Thunderbolt-kaapelilla. Muissa koneissa, joissa ei ole Thunderboltia, joudut yleensä käyttämään [DP + USB-A -> USB-C -kaapelia](https://www.amazon.com/dp/B0BNX7MS6N), jotta se toimii. Samalla kaapelilla myös Studio Displayn kaiuttimet ja verkkokamera toimivat luotettavasti.

Jos käytät Apple 6K XDR -näyttöä, saatat nähdä haamunäytön `hyprctl monitors` -listauksessasi. Voit kytkeä tämän pois päältä esimerkiksi koodilla `hl.monitor({ output = "DP-2", disabled = true })` tiedostossa `~/.config/hypr/monitors.lua`.

### Mikä näyttö kannattaa ostaa

Omarchy on parhaimmillaan 2x-kykyisellä retina-luokan näytöllä. Tätä tarvitset saadaksesi ne kauniit, terävät ohjelmoijafontit, ja tähän lähes kaikki uudet premium-kannettavat korkealla resoluutiolla on optimoitu. Pöytäkoneella se tarkoittaa 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) tai 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
