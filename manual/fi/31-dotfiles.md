# Dotfiles

Omarchy määritetään ensisijaisesti niin sanotuilla dotfiles-tiedostoilla, jotka sijaitsevat kohteessa `~/.config`. Niitä pidetään omina tiedostoinasi omia muutoksiasi varten. Tiedostot, jotka sijaitsevat kohteessa `/usr/share/omarchy`, kuuluvat Omarchylle itselleen, eikä sinun pitäisi sorkkia niitä. Jos sinun täytyy muuttaa jotakin kohteessa `/usr/share/omarchy`, sinun pitäisi sen sijaan korvata arvo kohteessa `~/.config`.

Keskeisiä määrityksiä voi muokata suoraan Omarchy-valikosta (`Super + Space`), kuten kohdista _Setup > Keyboard > Keybindings_, _Setup > Input_ ja _Setup > Config > [file]_. Kun teet sen tällä tavalla, kaikki prosessit, jotka täytyy käynnistää uudelleen määritysmuutosten jälkeen, käynnistyvät automaattisesti, kun suljet editorin (Plain uusissa asennuksissa, Neovim koneilla, jotka on asennettu ennen versiota 4.6; vaihda se kohdasta _Setup > Defaults > Editor_).

Tässä on luettelo kohteen `~/.config` keskeisistä tiedostoista ja siitä, mitä ne hallitsevat:

| Tiedosto | Tarkoitus |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprlandin pää-määritystiedosto. Lataa Omarchyn oletukset sekä alla olevat omat ohitustiedostosi. [Lue lisää Hyprlandin määrityksistä](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Omat näppäinsidontasi ja oletusten ohitukset. |
| `~/.config/hypr/monitors.lua` | Näyttöasetukset, joita näyttöpaneeli ei kata, kuten kierto, ylimääräiset tilat tai näytön pitäminen pois päältä. |
| `~/.config/hypr/input.lua` | Hallitsee näppäimistöasettelua, hiirtä ja kosketuslevyn asetuksia. |
| `~/.config/hypr/looknfeel.lua` | Hallitsee rakoja, reunoja, animaatioita ja muuta ulkoasua. |
| `~/.config/hypr/autostart.lua` | Hallitsee istunnon mukana käynnistettäviä lisäprosesseja. |
| `~/.config/omarchy/shell.json` | Hallitsee Omarchy shelliä: palkin sijaintia, asettelua ja widgetejä sekä näytönsäästäjän, lukituksen ja joutilaana olon ajoituksia. |
| `~/.config/foot/foot.ini` | Hallitsee päätettäsi (foot on oletus). |
| `~/.XCompose` | Määrittää pikakäyttöiset emojisi ja nimen/sähköpostin automaattisen täydennyksen. Muista ajaa `omarchy-restart-xcompose` muutosten tekemisen jälkeen. |

Jos päädyt tekemään paljon muutoksia oman kokoonpanosi viilaamiseksi, kannattaa varmuuskopioida kaikki nämä dotfiles-tiedostot. [Stow on loistava tapa tehdä se](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Omien sovellusten käynnistäminen istunnon mukana

Jos haluat jonkin käynnistyvän joka kerta, kun kirjaudut sisään — synkronointidaemonin, keskustelusovelluksen, oman skriptisi — laita se tiedostoon `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Se käynnistää komennon osana istuntoa, joten se siivotaan kunnolla pois, kun kirjaudut uudelleen ulos.

### Skriptien ajaminen järjestelmätapahtumien yhteydessä

Omarchy laukaisee hookeja muutamissa hetkissä, ja voit ripustaa omia skriptejäsi niihin. Ne sijaitsevat kohteessa `~/.config/omarchy/hooks/<event>.d/`, yksi hakemisto tapahtumaa kohti, ja jokainen siellä oleva tiedosto, jonka nimi ei pääty päätteeseen `.sample`, ajetaan bashilla, kun tapahtuma tapahtuu:

| Tapahtuma | Milloin se ajetaan |
| ----- | ------------ |
| `post-boot` | Heti työpöydän käynnistymisen jälkeen |
| `post-update` | Lähellä `omarchy update` -komennon loppua, pakettien, migraatioiden ja palveluiden uudelleenkäynnistysten jälkeen, ennen kuin mise-työkalut päivitetään |
| `pre-refresh-pacman` | Sen jälkeen, kun `omarchy refresh pacman` on synkronoinut pakettimäärityksen uudelleen, ennen kuin se päivittää paketit; kanavan vaihto ajaa sen saman refresh-vaiheen aikana |
| `theme-set` | Teeman vaihdon jälkeen (teeman nimi kohteessa `$1`) |
| `font-set` | Fontin vaihdon jälkeen (fontin nimi kohteessa `$1`) |
| `battery-low` | Kun akku on vähissä (prosentti kohteessa `$1`) |

`pre-refresh-pacman`-hook on paikka, johon mukautetut repositoriot tai `IgnorePkg`-rivit kuuluvat, koska se ajetaan ennen pakettitransaktiota. Molemmat ajetaan sinun käyttäjänäsi. `post-update` ajetaan, kun `omarchy update` -komennon sudo-valtuutus on vielä tuore, joten `sudo`-komentoa käyttävä hook ei kysy salasanaasi uudelleen; `pre-refresh-pacman` ajetaan heti sen jälkeen, kun `omarchy refresh pacman` on itse käyttänyt sudoa.

Jokaisessa näistä hakemistoista on jo `.sample`-tiedosto, joka näyttää hookin muodon — poista nimestä `.sample`, niin saat sen toimimaan. Asentaaksesi muualle kirjoittamasi skriptin käytä komentoa `omarchy hook install post-boot ~/my-hook`, joka kopioi sen paikalleen ja tekee siitä suoritettavan.

### Omien valikkomerkintöjen lisääminen

Omarchy-valikkoa (`Super + Space`) voi laajentaa omilla riveillä muokkaamalla tiedostoa `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Merkinnät avaimistetaan pisteellisellä id:llä, ja id sijoittaa ne puuhun, joten `personal` näkyy päävalikossa ja `personal.notes` näkyy sen sisällä:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Olemassa olevan id:n uudelleenkäyttö ohittaa kyseisen rivin uuden lisäämisen sijaan. Tiedoston mukana toimitetaan kaikki käytettävissä olevat kentät dokumentoituna kommentteina.

### Omien shell-vientien, -funktioiden ja -aliasten lisääminen

Omarchyn mukana tulee joukko ergonomisia aliaksia ja hyödyllisiä funktioita, mutta omien lisääminen on hyvin yleistä. Aliakset, funktiot ja viennit kannattaa lisätä tiedostoon `~/.bashrc`. Tätä tiedostoa ei korvata päivityksissä. Jos haluat muuttaa jotakin Omarchyn oletuksista, voit myös turvallisesti lisätä ne tänne.

### Ympäristömuuttujien asettaminen työpöydälle

Työpöytäistunnon viennit kuuluvat kohteeseen `~/.config/uwsm/env.d/`. Nämä tiedostot ajetaan ennen työpöytäsi käynnistymistä, joten shell-virhe voi lähettää sinut takaisin kirjautumisnäyttöön. Pidä toimiva pääte auki niitä muokatessasi. Poistaaksesi ohituksen käytöstä siirrä se pois kohteesta `env.d`. Katso [kirjautumisen palautus](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), jos muutos estää kirjautumisen.

### Omarchyn sisäisten tiedostojen muuttaminen

Kuule, tämä on sinun tietokoneesi. Voit tehdä sillä mitä haluat, mutta neuvoisin olemaan tekemättä muutoksia suoraan kohteen `/usr/share/omarchy` tiedostoihin. Ne kuuluvat Omarchyn pacman-paketille, joten muutoksesi yksinkertaisesti korvataan seuraavassa päivityksessä. Sinun kannattaa sen sijaan vain korvata kaikki oletusarvot, joista et pidä, kansiossa `~/.config/*`.

Voit muuttaa melkein kaiken sillä tavalla, kuten oletusnäppäinsidonnat. Muokkaa vain tiedostoa `~/.config/hypr/bindings.lua` vaikkapa korvataksesi sovelluksen [Obsidian](https://obsidian.md/) sovelluksella [Joplin](https://joplinapp.org/) (asenna komennolla `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` poistaa olemassa olevan sidonnan ennen korvaavan lisäämistä. Se ottaa samat argumentit kuin `o.bind`, mukaan lukien käynnistysapufunktiot ja sidonnan valinnat. Käytä `o.bind`-funktiota sidonnan lisäämiseen tai `hl.unbind`-funktiota sen poistamiseen ilman korvaamista.

Jos unbedingt vaadit hakkeroida Omarchyn sisäisiä tiedostoja, vaihda dev-kanavalle kohdasta _Update > Channel > Dev_. Se linkittää Omarchyn lähdekoodin git-työkopioon kohteessa `~/omarchy`, jota voit vapaasti muuttaa sydämesi kyllyydestä. Täällä ei ole kukaan kertomassa sinulle, mitä tehdä!

### Muutosten nollaaminen

Jos päädyt sotkemaan määritykset, voit aina palauttaa ne oletuksiin Omarchy-valikon kohdasta _Update > Config_. Tai ajamalla komennon `omarchy reinstall configs` nollataksesi kaiken.
