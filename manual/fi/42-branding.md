# Brändäys

Sekä näytönsäästäjä että Tietoja-näyttö näyttävät Omarchy-logon tekstimerkeillä piirrettynä. Voit korvata sen yrityksesi logolla, omalla taiteellasi tai muutamalla sanalla. Molemmat vaihdetaan Omarchy-valikon kohdassa _Ulkoasu > Brändäys_ (`Super + Space`).

### Näytönsäästäjä

Vaihda näytönsäästäjän logo kohdassa _Ulkoasu > Brändäys > Näytönsäästäjä_. Se on ASCII-logo, joten voit muokata tekstiä suoraan, mutta voit myös antaa sille png- tai svg-kuvan, ja Omarchy muuntaa sen ASCII-muotoon. Se näyttää aika siistiltä.

![Näytönsäästäjä animoi Omarchy-logon tekstimerkeillä](images/branding-screensaver.webp)

Tuossa valikossa on kolme kohtaa:

- **Muokkaa tekstiä** avaa tiedoston `~/.config/omarchy/branding/screensaver.txt` editorissasi. Kirjoita tai liitä mitä haluat: ASCII-taidetta, nimesi, ruma sana. Tallenna ja lopeta, niin näytönsäästäjä käynnistyy heti, jotta näet sen.
- **Aseta kuvasta** avaa tiedostonvalitsimen png- tai svg-tiedostolle, muuntaa sen ASCII-muotoon ja näyttää tuloksen sinulle. Logot, joilla on selkeä siluetti, toimivat paljon paremmin kuin valokuvat.
- **Palauta oletus** palauttaa Omarchy-logon takaisin.

### Tietoja-näyttö

Samat kolme vaihtoehtoa ovat kohdassa _Ulkoasu > Brändäys > Tietoja_ Omarchy-valikosta avautuvalle _Tietoja_-näytölle, ja ne toimivat täsmälleen samalla tavalla. Tiedosto on `~/.config/omarchy/branding/about.txt`, ja Tietoja-ikkuna ponnahtaa esiin jokaisen muutoksen jälkeen. Tietoja-näytön taide muunnetaan pienempään kokoon kuin näytönsäästäjän, koska sen on mahduttava ikkunaan sen sijaan, että se täyttäisi näyttösi.

Kun ikkuna on auki, kirkkaan valkoisen valon kaistale pyyhkäisee taiteen yli muutaman sekunnin välein. Myös oma taiteesi saa sen, kunhan jokainen merkki siinä on yhden sarakkeen levyinen, kuten kaikki _Aseta kuvasta_ -toiminnolla tuotettu on. Emojista tai kaksoislevyisistä merkeistä rakennettu taide pysyy paikallaan, ja niin pysyy näyttökin, jos pidät omaa fastfetch-määritystäsi. Se on tarkoituksellista, ei bugi.

![Tietoja-näyttö, jossa Omarchy-logo laitteisto- ja ohjelmistotietojen vieressä](images/branding-about.webp)

### Kuvien muuntaminen itse

Molemmat _Aseta kuvasta_ -vaihtoehdot kutsuvat vain komentoa `omarchy transcode ascii`, jonka voit ajaa suoraan, jos haluat hallita muunnosta:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Se ottaa `--width`- ja `--height`-arvot päätteen sarakkeina ja riveinä, `--mode`-arvon, joka on joko `braille` (oletus ja paljon tarkempi) tai `block`, `--threshold`-prosentin sen päättämiseen, mitkä pikselit lasketaan osaksi logoa, ja `--invert`-valitsimen sitä varten, kun logosi on vaalea tummalla taustalla. Jos muunnoksesta tulee möykky, kynnysarvo on yleensä se säädin, jota kannattaa kääntää.

### Sanoja logon sijaan

`omarchy ascii` piirtää tekstiä Delta Corps Priest 1 -fontilla, sillä FIGlet-fontilla, jolla Omarchy-sanalogo itse on piirretty, joten näytönsäästäjä voi sanoa jotakin kuvan näyttämisen sijaan:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Se ottaa tekstin argumentteina tai lukee sen putkesta, kun argumentteja ei anneta. Fontissa on vain kirjaimia ja välilyöntejä, ei numeroita eikä välimerkkejä, joten kaikki muu jätetään pois, ja komento kertoo sinulle, mitkä merkit se pudotti.
