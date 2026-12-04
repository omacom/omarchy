# Näytöt

Omarchy on parhaimmillaan 2x-skaalaukseen kykenevällä retina-luokan näytöllä. Sitä tarvitset saadaksesi ne kivat, terävät ohjelmoijafontit. Siihen lähes kaikki uudet korkean resoluution näytöillä varustetut premium-kannettavat on optimoitu. Sellaisen haluaisit käyttöösi 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) -näytöllä tai 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) -näytöllä.

Omarchy antaa Hyprlandin valita skaalauksen jokaiselle näytölle, joten matalamman tiheyden näyttöä ei pakoteta 2x-skaalaukseen. Jos valinta ei ole mieleesi, esimerkiksi 27" tai 32" 4K-näytöllä, valitse murtolukuskaalaus yläpalkin näyttöpaneelista (`Super + Ctrl + D`) tai aseta oletus jokaiselle näytölle avaamalla `~/.config/hypr/monitors.lua` ja vaihtamalla kyseiselle yhdistelmälle suositeltuun vaihtoehtoon:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK- ja X11-sovellukset ovat poikkeus: ne piirretään aluksi 2x-näytölle, kunnes valitset skaalauksen näyttöpaneelista. Jos käytät 1080p- tai 1440p-näyttöä ja ne tulevat ulos ylisuurina, valitse paneelista 1x tai aseta se itse:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

`GDK_SCALE`-muutokset koskevat muutoksen jälkeen käynnistettyjä sovelluksia (ja GTK kunnioittaa vain kokonaislukuja, joten pidä se näyttösi skaalauksen lähimmässä kokonaisluvussa). Varmista siis, että suljet muutoksen jälkeen ne ikkunat, jotka ovat ylisuuria (tai sulje kaikki ikkunat näppäimillä `Ctrl + Alt + Del`!).

Voit myös selata nopeasti tärkeimpiä näytön skaalaussuhteita (1x, 1.25x, 1.6x, 2x, 3x, 4x) näppäimillä `Super + /` siirtyäksesi suurempaan ja `Super + Alt + /` siirtyäksesi pienempään, tai valita yhden yläpalkin näyttöpaneelista. Nämä muuttavat vain näyttöä, johon olet keskittynyt, joten kannettavan näytöllä ja ulkoisella näytöllä voi kummallakin olla oma skaalauksensa. Paneelista asetetaan myös kunkin näytön kirkkaus, resoluutio, virkistystaajuus ja kierto, ja siinä on alla kuvattu tekstin koon liukusäädin. Valintasi tallennetaan kyseiselle fyysiselle näytölle tiedostoon `~/.local/state/omarchy/monitors/settings`, joten ne säilyvät uudelleenkäynnistyksen jälkeen ja seuraavat näyttöä riippumatta siitä, mihin porttiin tai telakkaan se seuraavaksi kytketään. Ne ovat etusijalla samaa näyttöä koskevaan sääntöön nähden tiedostossa `~/.config/hypr/monitors.lua`, jota Omarchy ei koskaan muokkaa. Jos haluat mieluummin asettaa näyttösi kokonaan kyseisessä tiedostossa, lisää siihen `omarchy_monitor_panel_settings = false`, niin paneelin muutokset kestävät vain siihen asti, kun Hyprland ladataan uudelleen. Koska `GDK_SCALE` on yksi arvo kaikille näytöille, valittu skaalaus asettaa sen matalimman skaalauksen näytön perusteella, joten X11-sovellukset tulevat hieman pieninä tiheämmälle näytölle sen sijaan, että ne olisivat ylisuuria toisella.

### Tekstin suurentaminen tai pienentäminen

Näytön skaalaus muuttaa kaiken kokoa. Jos haluat vain suurempaa tai pienempää _tekstiä_, siihen on yksi ainoa säädin:

```
omarchy display text size 14
```

Se ottaa pikselikoon välillä 9–20 ja siirtää Omarchyn kuorta, GTK-sovelluksia ja päätettäsi yhdessä, joten koko työpöytä pysyy oikeassa suhteessa. Suorita se ilman argumenttia nähdäksesi, missä olet, ja `omarchy display text size reset` palataksesi oletukseen. Foot on ainoa jäljessä laahaaja: sillä ei ole tapaa ladata asetuksiaan uudelleen, joten käynnissä olevat päätteet pitävät vanhan kokonsa, kunnes avaat uuden.

### Kannettavan näytön laajentaminen ja peilaaminen

Kun kytket ulkoisen näytön kannettavaasi, näyttö laajennetaan automaattisesti. Mutta voit vaihtaa sen sen sijaan peilaamiseen yläpalkin näyttöpaneelin _Extend_ | _Mirror_ -vaihtoehdoilla, Omarchy-valikon _Trigger > Hardware_ -kohdasta tai näppäimillä `Super + Ctrl + Alt + Delete`. Tämä on erityisen hyödyllistä, jos ulkoinen näyttö on projektori ja haluat näyttää jotain samalla kun työskentelet.

Kun laajennat näyttöä, kannettavan kannen sulkeminen sammuttaa sisäisen näytön automaattisesti. Kannen avaaminen kytkee sen takaisin päälle. Voit myös hallita tätä manuaalisesti Omarchy-valikon _Trigger > Hardware_ -kohdasta tai näppäimillä `Super + Ctrl + Delete`.

Kun kannettava on kytkettynä virtaan, kannen sulkeminen ei koskaan laita sitä lepotilaan, joten telakoitu kannettava pysyy hereillä, vaikka ulkoinen näyttö irtoaisi hetkeksi. Kun ulkoista näyttöä ei ole kytkettynä, kannen sulkeminen virralla vain lukitsee kannettavan. Akulla kannen sulkeminen keskeyttää toiminnan tavalliseen tapaan.

### Useiden näyttöjen järjestäminen

Hyprland toimii erinomaisesti useiden näyttöjen kanssa. Yläpalkin näyttöpaneeli piirtää ne siihen, missä ne sijaitsevat: vedä yksi toisen sivua vasten siirtääksesi sen sinne, ja järjestely tallennetaan kunkin näytön muiden asetusten mukana. Kaikkeen, mitä paneeli ei kata, lue lisää niiden asettelusta [Hyprlandin näyttödokumentaatiosta](https://wiki.hypr.land/Configuring/Basics/Monitors/). Omarchyssa nämä laitetaan tiedostoon `~/.config/hypr/monitors.lua` `hl.monitor`-merkintöinä — tiedoston mukana tulee kommentoituja esimerkkejä näytön pitämisestä pois päältä, tiloista, joita paneeli ei tarjoa, 10-bittisestä väristä ja vaihtelevasta virkistystaajuudesta.

Jokaisella näytöllä on omat työtilansa 1–10, joten `Super + 1` tarkoittaa aina sen näytön ensimmäistä työtilaa, jolla olet. Kulissien takana Hyprland numeroi työtilat silti kaikkien näyttöjen yli: kannettavasi näyttö (tai ensimmäinen näyttö) saa työtilat 1–10, seuraava näyttö 11–20 ja niin edelleen, ja jokainen näyttö pitää oman lohkonsa joka kerta, kun kytket sen. Käytä näitä numeroita, jos kirjoitat [työtilasääntöjä](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) tai ikkunasääntöjä tietylle näytölle, joten työtila 12 on toisen näyttösi toinen työtila. `~/.local/state/omarchy/monitors/workspaces` listaa, mikä lohko kullakin näytöllä on.

Nuolinäppäimet toimivat näyttöjen välillä, joilla on yhteinen reuna asettelussasi. Näytöt, jotka koskettavat toisiaan vain kulmasta tai joiden välissä on rako, eivät ole naapureita, joten käytä näppäimiä `Ctrl + Alt + Tab` päästäksesi niiden välillä.

| Pikanäppäin | Näyttöjen välillä |
| --- | --- |
| `Super + Arrow` | Siirtää fokuksen sillä puolella olevaan näyttöön, kun siinä suunnassa ei ole enää ikkunaa jäljellä |
| `Super + Shift + Arrow` | Vaihtaa paikkaa sillä puolella olevalla näytöllä olevan ikkunan kanssa |
| `Super + Alt + Arrow` | Siirtää ikkunan ryhmään sillä puolella olevalla näytöllä |
| `Super + Shift + Ctrl + Arrow` | Siirtää ikkunan sillä puolella olevaan näyttöön, sen näyttämälle työtilalle |
| `Super + Shift + Alt + Arrow` | Siirtää työtilan sillä puolella olevaan näyttöön, säilyttäen sen numeron, jos se on vapaana |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Siirtää fokuksen seuraavaan tai edelliseen näyttöön asettelusta riippumatta |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Pysyvät näytöllä, jolla olet |

Voit myös tutustua [Hyprmoniin](https://github.com/erans/hyprmon/), jos haluat TUIn auttamaan useiden näyttöjen sijoittelussa.

### Kirkkauden säätäminen

Näytön kirkkautta säädetään kirkkauden lisäämiseen ja vähentämiseen tarkoitetuilla erillisillä toimintonäppäimillä. Jos pidät shift-näppäintä painettuna näitä painaessasi, siirryt enimmäis- tai vähimmäiskirkkauteen. Näppäimet säätelevät näyttöä, johon olet keskittynyt, joten DDC/CI:tä puhuvia ulkoisia näyttöjä säädetään samalla tavalla kuin kannettavan näyttöä.

### Apple-näytöt

Jos käytät Apple-näyttöä, tavalliset näppäimistön kirkkausnäppäimet toimivat myös automaattisesti, jos olet keskittynyt Apple-näyttöön. Tämä tehdään `asdcontrol`-komennon kautta.

Huomaa, että jos käytät Apple 6K XDR -näyttöä, saatat nähdä haamunäytön `hyprctl monitors` -listauksessasi. Voit kytkeä tämän pois päältä esimerkiksi lisäämällä `hl.monitor({ output = "DP-2", disabled = true })` tiedostoon `~/.config/hypr/monitors.lua`.

Intel-koneilla sinun pitäisi kytkeä Apple-näyttöihin tavallisella Thunderbolt-kaapelilla. Muilla koneilla, joissa ei ole Thunderboltia, joudut yleensä käyttämään [DP + USB-A -> USB-C -kaapelia](https://www.amazon.com/dp/B0BNX7MS6N), jotta se toimii.
