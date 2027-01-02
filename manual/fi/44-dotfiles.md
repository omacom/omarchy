# Asetustiedostot (Dotfiles)

Lähes kaikki Omarchyssa määritetään pelkissä tekstitiedostoissa, ja kokoonpanosi muuttaminen tarkoittaa yhden niistä muokkaamista. Linuxissa niitä kutsutaan dotfile-tiedostoiksi, koska ne sijaitsevat piilokansioissa, joiden nimet alkavat pisteellä. Sinun tarvitsee tuntea kaksi paikkaa:

- `~/.config` sisältää omat tiedostosi, omia muutoksiasi varten. Päivitykset jättävät ne rauhaan, paitsi niissä harvoissa tapauksissa, joissa päivityksen on palautettava asetus alkuperäiseksi, ja silloin oma versiosi säilytetään sen vieressä `.bak.<timestamp>`-tiedostona.
- `/usr/share/omarchy` sisältää Omarchyn omat oletukset. Älä muokkaa näitä: ne kuuluvat Omarchy-pakettiin, joten muutoksesi yksinkertaisesti korvataan seuraavassa päivityksessä. Jos haluat muuttaa oletusta, ohita sen arvo sen sijaan `~/.config`-kansiossa.

Helpoin reitti sisään on Omarchy-valikko (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ ja _Setup > Config > [file]_ avaavat keskeiset asetukset editoriisi (Plain uusissa asennuksissa, Neovim koneissa, jotka on asennettu ennen versiota 4.6; vaihda se kohdassa _Setup > Defaults > Editor_). Kun muokkaat tiedostoa tällä tavalla, kaikki uudelleenkäynnistystä vaativa käynnistetään uudelleen puolestasi, kun suljet editorin.

### Keskeiset tiedostot

| Tiedosto | Tarkoitus |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprlandin pääasetustiedosto. Lataa Omarchyn oletukset sekä alla olevat omat ohitustiedostosi. [Lue lisää Hyprlandin asetuksista](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Omat pikanäppäimesi ja oletusten ohitukset. |
| `~/.config/hypr/monitors.lua` | Näyttöasetukset, joita näyttöpaneeli ei kata, kuten kierto, lisätilat tai näytön pitäminen pois päältä. |
| `~/.config/hypr/input.lua` | Hallitsee näppäimistöasetteluasi, hiirtä ja kosketuslevyn asetuksia. |
| `~/.config/hypr/looknfeel.lua` | Hallitsee välejä, reunuksia, animaatioita ja muuta ulkoasua. |
| `~/.config/hypr/autostart.lua` | Hallitsee istunnon mukana käynnistettäviä lisäprosesseja. |
| `~/.config/omarchy/shell.json` | Hallitsee Omarchy-kuorta: palkin sijaintia, asettelua ja widgettejä sekä näytönsäästäjän, lukituksen ja joutoajan ajoituksia. |
| `~/.config/foot/foot.ini` | Hallitsee päätettäsi (foot on oletus). |
| `~/.XCompose` | Määrittää pikakäyttöiset emojisi sekä nimi- ja sähköpostiautomaattitäydennyksen. Muista ajaa `omarchy restart xcompose` muutosten tekemisen jälkeen. |

Jos päädyt tekemään paljon muutoksia oman kokoonpanosi virittämiseksi, kaikki nämä dotfile-tiedostot kannattaa varmuuskopioida. [Stow on loistava tapa tehdä se](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Palauttaminen oletuksiin

Jos sotket asetuksesi, kumoamiseen on kolme tasoa, lievimmästä jyrkimpään:

| Mitä | Miten | Mitä se tekee |
| --- | --- | --- |
| Yksi asetus | _Update > Config_ Omarchy-valikossa | Palauttaa valitsemasi asetuksen Omarchyn oletukseksi |
| Kaikki asetukset | `omarchy reinstall configs` | Palauttaa jokaisen asetuksen oletukseksi |
| Asetukset ja paketit | `omarchy reinstall` | Asentaa uudelleen kaikki Omarchyn oletuspaketit, siirtää sinut stable-kanavalle (edge Apple Siliconilla), alentaa kaikki liian uudet paketit ja palauttaa kaikki asetustiedostot |

Kaikki kolme korvaavat omat muutoksesi palautettaviin asetuksiin, joten kopioi ensin kaikki, mitä haluat säilyttää.

Jos ongelma johtui päivityksestä eikä omista muokkauksistasi, [palaa sen sijaan tilannekuvaan](48-system-snapshots.md).

### Pikanäppäimen muuttaminen

Voit muuttaa lähes jokaisen oletuksen `~/.config`-kansiossa, kuten oletuspikanäppäimet. Muokkaa tiedostoa `~/.config/hypr/bindings.lua` esimerkiksi korvataksesi sovelluksen [Obsidian](https://obsidian.md/) sovelluksella [Joplin](https://joplinapp.org/) (asenna komennolla `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` poistaa olemassa olevan sidonnan ennen korvaavan lisäämistä. Se ottaa samat argumentit kuin `o.bind`, mukaan lukien käynnistysapufunktiot ja sidontavaihtoehdot. Käytä funktiota `o.bind` sidonnan lisäämiseen tai funktiota `hl.unbind` sidonnan poistamiseen korvaamatta sitä.

### Omien sovellusten käynnistäminen istunnon mukana

Jos haluat jonkin käynnistyvän joka kerta, kun kirjaudut sisään, kuten synkronointidaemonin, chattisovelluksen tai oman skriptisi, laita se tiedostoon `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Se käynnistää komennon osana istuntoa, joten se siivotaan kunnolla pois, kun kirjaudut taas ulos.

### Omien shell-vientien, funktioiden ja aliasten lisääminen

Omarchyn mukana tulee joukko ergonomisia aliaksia ja hyödyllisiä funktioita, mutta omien lisääminen on hyvin yleistä. Lisää aliakset, funktiot ja viennit tiedostoon `~/.bashrc`. Tätä tiedostoa ei korvata päivityksissä. Jos haluat muuttaa jotakin Omarchyn oletuksista, voit tehdä sen turvallisesti myös täällä.

### Ympäristömuuttujien asettaminen työpöydälle

Muuttujat, jotka koko työpöydän, graafiset sovellukset mukaan lukien, tulee nähdä, kuuluvat tiedostoihin hakemiston `~/.config/uwsm/env.d/` alla. Omarchyn istuntoapuri lukee nämä Bash-tiedostot ennen Hyprlandin käynnistämistä. Pidä toimiva pääte auki niitä muokatessasi. Poista ohitus käytöstä siirtämällä se pois `env.d`-hakemistosta. Katso [kirjautumisen palautus](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), jos muutos estää kirjautumisen.

### Omien valikkomerkintöjen lisääminen

Omarchy-valikkoa (`Super + Space`) voi laajentaa omilla riveillä muokkaamalla tiedostoa `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Merkinnät avainnetaan pisteellisellä id:llä, ja id sijoittaa ne puuhun, joten `personal` näkyy päävalikossa ja `personal.notes` sen sisällä:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Olemassa olevan id:n uudelleenkäyttö ohittaa kyseisen rivin uuden lisäämisen sijaan. Tiedoston mukana tulevat kaikki käytettävissä olevat kentät kommentteina dokumentoituina.

### Skriptien ajaminen järjestelmätapahtumissa

Omarchy laukaisee koukkuja muutamina hetkinä, ja voit ripustaa omat skriptisi niihin. Ne sijaitsevat hakemistossa `~/.config/omarchy/hooks/<event>.d/`, yksi hakemisto tapahtumaa kohti, ja jokainen siellä oleva tiedosto, joka ei pääty `.sample`-päätteeseen, ajetaan bashilla omana käyttäjänäsi tapahtuman sattuessa:

| Tapahtuma | Milloin se ajetaan |
| ----- | ------------ |
| `post-boot` | Heti työpöydän käynnistymisen jälkeen |
| `post-update` | Lähellä `omarchy update` -komennon loppua, pakettien, migraatioiden ja palvelujen uudelleenkäynnistysten jälkeen, ennen mise-työkalujen päivittämistä |
| `pre-refresh-pacman` | Kun `omarchy refresh pacman` on synkronoinut pakettiasetukset uudelleen, ennen pakettien päivittämistä; kanavan vaihto ajaa sen saman refresh-vaiheen aikana |
| `theme-set` | Teeman vaihdon jälkeen (teeman nimi muuttujassa `$1`) |
| `font-set` | Fontin vaihdon jälkeen (fontin nimi muuttujassa `$1`) |
| `battery-low` | Kun akku käy vähiin (prosenttiosuus muuttujassa `$1`) |

Jokaisessa näistä hakemistoista on jo `.sample`-tiedosto, joka näyttää koukun muodon. Poista nimestä `.sample`, niin se otetaan käyttöön. Asenna muualle kirjoittamasi skripti komennolla `omarchy hook install post-boot ~/my-hook`, joka kopioi sen paikalleen ja tekee siitä suoritettavan.

Kaksi huomiota pakettikoukuista:

- `pre-refresh-pacman` on paikka, johon mukautetut repositoriot tai `IgnorePkg`-rivit kuuluvat, koska se ajetaan ennen pakettitransaktiota.
- `sudo`-komentoa käyttävä koukku ei kysy salasanaasi uudelleen: `post-update` ajetaan, kun `omarchy update` -komennon sudo-valtuutus on vielä voimassa, ja `pre-refresh-pacman` ajetaan heti sen jälkeen, kun `omarchy refresh pacman` on itse käyttänyt sudoa.

### Omarchyn hakkerointi

Katso, tämä on sinun tietokoneesi. Voit tehdä sillä ihan mitä haluat. Mutta jos välttämättä haluat muuttaa Omarchyn sisäisiä tiedostoja, älä muokkaa hakemistoa `/usr/share/omarchy`. Vaihda sen sijaan dev-kanavalle kohdassa _Update > Channel > Dev_. Se linkittää Omarchyn lähdekoodin git-työkopioon hakemistossa `~/omarchy`, jota voit vapaasti muuttaa mielesi mukaan. Kukaan täällä ei tule sanomaan sinulle, mitä tehdä!
