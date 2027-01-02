# Näytöt

Lähes kaikki näyttöihisi liittyvä määritetään yhdessä paikassa: yläpalkin näyttöpaneelissa, jonka avaat napsauttamalla näyttökuvaketta tai painamalla `Super + Ctrl + D`. Siinä määritetään jokaisen näytön skaalaus, kirkkaus, tarkkuus, virkistystaajuus, kierto ja sijainti sekä koko työpöydän tekstikoko. Tämä luku käsittelee paneelia, siihen liittyviä pikanäppäimiä ja määritystiedostoa niitä harvoja asioita varten, joihin paneeli ei yllä.

![Näyttöpaneeli, jossa on tekstikoon liukusäädin, skaalauspainikkeet 1x–4x ja kahden näytön asettelu](images/monitors-display-panel.webp)

### Skaalaus

Skaalaus määrittää, kuinka suurena kaikki piirretään. Omarchy antaa Hyprlandin valita skaalauksen jokaiselle näytölle, joten matalamman pikselitiheyden näyttöä ei pakoteta 2x-skaalaukseen. Jos valinta ei miellytä, esimerkiksi 27" tai 32" 4K-näytöllä, vaihda se:

- Valitse skaalaus näyttöpaneelissa (`Super + Ctrl + D`), tai
- Käy tärkeimmät vaihtoehdot (1x, 1.25x, 1.5x, 2x, 3x, 4x) läpi näppäimellä `Super + /` suurempaan ja näppäimellä `Super + Alt + /` pienempään.

Kummallakin tavalla muutos koskee vain näyttöä, johon kohdistus on, joten kannettavan näytöllä ja ulkoisella näytöllä voi kummallakin olla oma skaalauksensa.

Paneelissa tekemäsi valinnat tallennetaan fyysisen näytön mukaan tiedostoon `~/.local/state/omarchy/monitors/settings`, joten ne säilyvät uudelleenkäynnistyksen yli ja seuraavat näyttöä siihen porttiin tai telakkaan, johon se seuraavaksi kytketään.

#### Kun jotkin sovellukset näkyvät liian suurina

GTK- ja X11-sovellukset jakavat yhden skaalauksen kaikille näytöille. Omarchy asettaa `GDK_SCALE`-arvon pienimmän kytketyn näytön skaalauksen perusteella kokonaisluvuksi pyöristettynä jo ennen kuin avaat näyttöpaneelin. Kahdella erilaisella näytöllä nuo sovellukset voivat näyttää hieman pieniltä tiheämmällä näytöllä.

Jos automaattinen skaalaus on näyttöllesi väärä, valitse skaalaus paneelissa ja käynnistä väärän näköiset sovellukset uudelleen. Jos käynnistysohjelmasta avatut sovellukset käyttävät yhä aiempaa skaalausta, kirjaudu ulos ja takaisin sisään. Voit myös asettaa `GDK_SCALE`-arvon rivillä kuten `hl.env("GDK_SCALE", "1")` tiedostossa `~/.config/hypr/monitors.lua`. Paneeliin kytketylle näytölle tallennettu skaalaus on ensisijainen.

### Tekstin suurentaminen tai pienentäminen

Näytön skaalaus muuttaa kaiken kokoa. Jos haluat vain suurempaa tai pienempää _tekstiä_, käytä näyttöpaneelin tekstikoon liukusäädintä tai sen taustalla olevaa komentoa:

```
omarchy display text size 14
```

Se ottaa pikselikoon väliltä 9–20 ja siirtää Omarchyn kuorta, GTK-sovelluksia ja päätteesi yhdessä, joten koko työpöytä pysyy oikeissa mittasuhteissa. Aja se ilman argumenttia nähdäksesi, missä olet nyt, ja `omarchy display text size reset` palataksesi oletukseen. Foot on ainoa jälkijunassa tuleva: sillä ei ole tapaa ladata määritystään uudelleen, joten käynnissä olevat päätteet pitävät vanhan kokonsa, kunnes avaat uuden.

### Kirkkauden säätäminen

Näytön kirkkautta säädetään erillisillä kirkkauden lisäys- ja vähennystoimintonäppäimillä. Pidä `Shift` pohjassa niitä painaessasi siirtyäksesi enimmäis- tai vähimmäiskirkkauteen. Näppäimet ohjaavat näyttöä, johon kohdistus on, joten ulkoisia näyttöjä säädetään samalla tavalla kuin kannettavan näyttöä, joko näytön paljastaman ytimen taustavalon kautta tai DDC/CI:n yli (standardi näytön ohjaamiseen sen kaapelin kautta).

### Kannettavan näyttöjen laajentaminen ja peilaaminen

Kun kytket ulkoisen näytön kannettavaasi, näyttö laajennetaan automaattisesti. Voit vaihtaa sen sen sijaan peilaukseen näyttöpaneelin kohdalla _Extend_ | _Mirror_, Omarchy-valikon kohdalla _Trigger > Hardware_ tai näppäimillä `Super + Ctrl + Alt + Delete`. Tämä on erityisen hyödyllistä, jos tuo ulkoinen näyttö on projektori ja haluat näyttää jotakin samalla kun työskentelet.

Kun laajennat, kannettavan kannen sulkeminen sammuttaa sisäisen näytön automaattisesti, ja kannen avaaminen käynnistää sen uudelleen. Voit myös ohjata tätä manuaalisesti Omarchy-valikon kohdalla _Trigger > Hardware_ tai näppäimillä `Super + Ctrl + Delete`.

Se, mitä kannen sulkeminen tekee, riippuu virrasta ja näytöistä:

| Tilanne | Kannen sulkeminen |
| --- | --- |
| Kytketty virtaan, ulkoinen näyttö liitetty | Kannettava pysyy hereillä, vaikka ulkoinen näyttö irtoaisi hetkeksi |
| Kytketty virtaan, ei ulkoista näyttöä | Kannettava lukittuu, mutta ei nuku |
| Akulla | Kannettava keskeyttää tavalliseen tapaan |

### Useiden näyttöjen järjestäminen

Näyttöpaneeli piirtää näyttösi siihen, missä ne ovat: vedä yksi toisen sivua vasten siirtääksesi sen sinne, ja järjestys tallennetaan jokaisen näytön muiden asetusten mukana.

Mitä tahansa varten, mitä paneeli ei kata, lisää `hl.monitor`-merkintöjä tiedostoon `~/.config/hypr/monitors.lua`. Tiedoston mukana tulee kommentoituja esimerkkejä näytön pitämisestä pois päältä, tiloista, joita paneeli ei tarjoa, 10-bittisestä väristä ja vaihtelevasta virkistystaajuudesta, ja [Hyprlandin näyttödokumentaatiossa](https://wiki.hypr.land/Configuring/Basics/Monitors/) on loput. Voit myös tutustua [Hyprmoniin](https://github.com/erans/hyprmon/), jos haluat TUI:n auttamaan useiden näyttöjen sijoittelussa.

Omarchy ei koskaan muokkaa `monitors.lua`-tiedostoa, ja paneelissa tehdyt valinnat ovat ensisijaisia samaa näyttöä koskevaan sääntöön siinä nähden. Jos haluat mieluummin asettaa näyttösi kokonaan siinä tiedostossa, lisää siihen `omarchy_monitor_panel_settings = false`, ja paneelin muutokset kestävät vain, kunnes Hyprland latautuu uudelleen.

### Näyttöjen välillä siirtyminen

Nuolinäppäimet toimivat näyttöjen välillä, joilla on yhteinen reuna asettelussasi. Näytöt, jotka koskettavat vain kulmasta tai joiden välissä on rako, eivät ole naapureita, joten käytä näppäimiä `Ctrl + Alt + Tab` päästäksesi niiden välillä.

| Pikanäppäin | Näyttöjen välillä |
| --- | --- |
| `Super + Arrow` | Siirtää kohdistuksen sillä puolella olevaan näyttöön, kun siinä suunnassa ei ole enää ikkunaa jäljellä |
| `Super + Shift + Arrow` | Vaihtaa sillä puolella olevalla näytöllä olevan ikkunan kanssa |
| `Super + Alt + Arrow` | Siirtää ikkunan sillä puolella olevalla näytöllä olevaan ryhmään |
| `Super + Shift + Ctrl + Arrow` | Siirtää ikkunan sillä puolella olevaan näyttöön, sen näyttämälle työtilalle |
| `Super + Shift + Alt + Arrow` | Siirtää työtilan sillä puolella olevaan näyttöön säilyttäen sen numeron, jos se on vapaa |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Siirtää kohdistuksen seuraavaan tai edelliseen näyttöön asettelusta riippumatta |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Pysyvät näytöllä, jolla olet |

### Kunkin näytön työtilat

Jokaisella näytöllä on omat työtilansa 1–10, joten `Super + 1` tarkoittaa aina sillä näytöllä, jolla olet, ensimmäistä työtilaa.

Tarvitset loput tästä vain, jos kirjoitat Hyprlandin [työtilasääntöjä](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) tai ikkunasääntöjä tietylle näytölle. Kulissien takana Hyprland numeroi työtilat silti kaikkien näyttöjen yli: kannettavan näyttö (tai ensimmäinen näyttö) saa 1–10, seuraava näyttö 11–20 ja niin edelleen, ja jokainen näyttö säilyttää lohkonsa joka kerta, kun kytket sen. Käytä noita numeroita säännöissäsi, joten työtila 12 on toisen näyttösi toinen työtila. `~/.local/state/omarchy/monitors/workspaces` luetteloi, mikä lohko kullakin näytöllä on.

### Apple-näytöt

Jos käytät Apple-näyttöä, tavalliset näppäimistön kirkkausnäppäimet toimivat myös automaattisesti, kun kohdistus on siinä. Tämä tehdään ytimen taustavalon kautta, kun näyttö paljastaa sellaisen, ja `asdcontrol`-komennon kautta muussa tapauksessa.

Intel-koneilla muodosta yhteys Apple-näyttöihin tavallisella Thunderbolt-kaapelilla. Muilla koneilla, joissa ei ole Thunderboltia, joudut tyypillisesti käyttämään [DP + USB-A -> USB-C -kaapelia](https://www.amazon.com/dp/B0BNX7MS6N), jotta se toimii. Tuo kaapeli saa myös Studio Displayn kaiuttimet ja verkkokameran toimimaan luotettavasti.

Jos käytät Apple 6K XDR -näyttöä, saatat nähdä haamunäytön `hyprctl monitors` -luettelossasi. Voit kytkeä tämän pois esimerkiksi rivillä `hl.monitor({ output = "DP-2", disabled = true })` tiedostossa `~/.config/hypr/monitors.lua`.

### Mikä näyttö kannattaa ostaa

Omarchy on parhaimmillaan 2x-kykyisellä retina-luokan näytöllä. Tätä tarvitset saadaksesi nuo hienot, terävät ohjelmoijafontit, ja tähän lähes kaikki uudet korkealaatuiset, korkean tarkkuuden näytöillä varustetut kannettavat on optimoitu. Pöytäkoneella se tarkoittaa 27" 5K [Apple Studio Displayta](https://www.apple.com/studio-display/)/[ProArt PA27JCV:tä](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9:ää](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P:tä](https://kuycon.us/monitors/G27P/) tai 32" 6K [Apple XDR:ää](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV:tä](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P:tä](https://kuycon.us/monitors/G32P/).
