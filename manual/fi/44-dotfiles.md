# Määritystiedostot (Dotfiles)

Lähes kaikki Omarchyssa määritetään pelkissä tekstitiedostoissa, ja oman asennuksesi muuttaminen tarkoittaa jonkin niistä muokkaamista. Linuxilla näitä kutsutaan dotfileiksi, koska ne sijaitsevat piilokansioissa, joiden nimet alkavat pisteellä. Tietämisen arvoisia paikkoja on kaksi:

- `~/.config` sisältää omat tiedostosi omia muutoksiasi varten. Päivitykset jättävät ne rauhaan lukuun ottamatta harvinaista tilannetta, jossa päivityksen on pakko palauttaa määritys alkuperäiseksi, ja silloin oma versiosi säilytetään sen vieressä `.bak.<timestamp>`-tiedostona.
- `/usr/share/omarchy` sisältää Omarchyn omat oletusarvot. Älä muokkaa näitä: ne kuuluvat Omarchy-pakettiin, joten muutoksesi yksinkertaisesti korvataan seuraavassa päivityksessä. Jos haluat muuttaa oletusarvoa, korvaa sen arvo sen sijaan kohdassa `~/.config`.

Helpoin tie sisään on Omarchy-valikko (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ ja _Setup > Config > [file]_ avaavat tärkeimmät määritykset editorissasi (Plain uusissa asennuksissa, Neovim koneissa, jotka on asennettu ennen versiota 4.6; vaihda se kohdassa _Setup > Defaults > Editor_). Kun muokkaat tiedostoa tällä tavalla, kaikki uudelleenkäynnistystä tarvitseva käynnistetään puolestasi uudelleen, kun suljet editorin.

### Tärkeimmät tiedostot

| Tiedosto | Tarkoitus |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprlandin päämääritys. Lataa Omarchyn oletusarvot sekä alla olevat omat korvaustiedostosi. [Lue lisää Hyprland-määrityksistä](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Omat pikanäppäimesi ja oletusarvojen korvaukset. |
| `~/.config/hypr/monitors.lua` | Näytön asetukset, joita näyttöpaneeli ei kata, kuten kierto, ylimääräiset tilat tai näytön pitäminen pois päältä. |
| `~/.config/hypr/input.lua` | Ohjaa näppäimistöasettelua, hiiren ja kosketuslevyn asetuksia. |
| `~/.config/hypr/looknfeel.lua` | Ohjaa välejä, reunuksia, animaatioita ja muuta ulkoasua. |
| `~/.config/hypr/autostart.lua` | Ohjaa istunnon mukana käynnistettäviä ylimääräisiä prosesseja. |
| `~/.config/omarchy/shell.json` | Ohjaa Omarchy-shelliä: palkin sijaintia, asettelua ja widgettejä sekä näytönsäästäjän, lukituksen ja valmiustilan ajoituksia. |
| `~/.config/foot/foot.ini` | Ohjaa päätettäsi (foot on oletus). |
| `~/.XCompose` | Määrittää pikakäyttöemojisi ja nimen/sähköpostin automaattisen täydennyksen. Muista suorittaa `omarchy restart xcompose` muutosten tekemisen jälkeen. |

Jos päädyt tekemään paljon muutoksia oman asennuksesi hienosäätämiseksi, kaikki nämä dotfilet kannattaa varmuuskopioida. [Stow on loistava tapa tehdä se](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Oletusarvojen palauttaminen

Jos sotket määrityksesi, kumoamisessa on kolme tasoa lievästä rajimpaan:

| Mikä | Miten | Mitä se tekee |
| --- | --- | --- |
| Yksi määritys | _Update > Config_ Omarchy-valikossa | Palauttaa valitsemasi määrityksen Omarchyn oletusarvoon |
| Kaikki määritykset | `omarchy reinstall configs` | Palauttaa jokaisen määrityksen oletusarvoon |
| Määritykset ja paketit | `omarchy reinstall` | Asentaa uudelleen kaikki oletusarvoiset Omarchy-paketit, siirtää sinut stable-kanavalle (edge Apple Siliconilla), palauttaa liian uudet paketit vanhempiin versioihin ja palauttaa kaikki määritystiedostot |

Kaikki kolme korvaavat omat muutoksesi palauttamissaan määrityksissä, joten kopioi ensin talteen kaikki, mitä haluat säilyttää.

Jos ongelma tuli päivityksestä omien muokkaustesi sijaan, [palaa tilannekuvaan](48-system-snapshots.md) sen sijaan.

### Pikanäppäimen muuttaminen

Voit muuttaa melkein jokaista oletusarvoa kohdasta `~/.config`, kuten oletuspikanäppäimiä. Muokkaa tiedostoa `~/.config/hypr/bindings.lua` esimerkiksi korvataksesi sovelluksen [Obsidian](https://obsidian.md/) sovelluksella [Joplin](https://joplinapp.org/) (asenna komennolla `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` poistaa olemassa olevan sidonnan ennen korvaavan lisäämistä. Se ottaa samat argumentit kuin `o.bind`, myös käynnistysapuohjelmat ja sidonta-asetukset. Käytä sidonnan lisäämiseen toimintoa `o.bind` tai poista sidonta korvaamatta sitä toiminnolla `hl.unbind`.

### Omien sovellusten käynnistäminen istunnon mukana

Jos haluat jonkin suoritettavan joka kerta, kun kirjaudut sisään, kuten synkronointidaemonin, chat-sovelluksen tai oman skriptisi, laita se tiedostoon `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Se käynnistää komennon osana istuntoa, joten se siivotaan kunnolla pois, kun kirjaudut taas ulos.

### Omien shell-vientien, funktioiden ja aliasten lisääminen

Omarchyn mukana tulee joukko ergonomisia aliaksia ja hyödyllisiä funktioita, mutta omien lisääminen on hyvin tavallista. Lisää aliakset, funktiot ja viennit tiedostoon `~/.bashrc`. Tätä tiedostoa ei korvata päivityksissä. Jos haluat muuttaa jotkin Omarchyn oletusarvoista, voit tehdä sen myös turvallisesti täällä.

### Ympäristömuuttujien asettaminen työpöydälle

Muuttujat, jotka koko työpöydän eikä vain päätteesi pitäisi nähdä, kuuluvat tiedostoihin kohdassa `~/.config/uwsm/env.d/` (UWSM on istunnonhallinta, joka käynnistää työpöydän). Nämä tiedostot suoritetaan ennen työpöydän käynnistymistä, joten shell-virhe yhdessä niistä voi lähettää sinut takaisin kirjautumisnäkymään. Pidä toimiva pääte auki niitä muokatessasi. Jos haluat poistaa korvauksen käytöstä, siirrä se pois kohdasta `env.d`. Katso [kirjautumisen palauttaminen](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), jos muutos estää kirjautumisen.

### Omien valikkomerkintöjen lisääminen

Omarchy-valikkoa (`Super + Space`) voidaan laajentaa omilla riveilläsi muokkaamalla tiedostoa `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Merkinnät avaimistetaan pisteellisellä id:llä, ja id sijoittaa ne puuhun, joten `personal` näkyy juurivalikossa ja `personal.notes` näkyy sen sisällä:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Jos käytät olemassa olevaa id:tä uudelleen, korvaat kyseisen rivin uuden lisäämisen sijaan. Tiedoston mukana tulevat kaikki käytettävissä olevat kentät kommentteina dokumentoituina.

### Skriptien suorittaminen järjestelmätapahtumien yhteydessä

Omarchy laukaisee hookit kourallisessa tilanteita, ja voit ripustaa omia skriptejäsi niihin. Ne sijaitsevat kohdassa `~/.config/omarchy/hooks/<event>.d/`, yksi hakemisto per tapahtuma, ja jokainen siellä oleva tiedosto, joka ei pääty `.sample`-päätteeseen, suoritetaan bashilla sinun käyttäjänäsi, kun tapahtuma sattuu:

| Tapahtuma | Milloin se suoritetaan |
| ----- | ------------ |
| `post-boot` | Heti työpöydän käynnistymisen jälkeen |
| `post-update` | Lähellä komennon `omarchy update` loppua pakettien, migraatioiden ja palveluiden uudelleenkäynnistysten jälkeen, ennen kuin mise-työkalut päivitetään |
| `pre-refresh-pacman` | Kun `omarchy refresh pacman` on synkronoinut pakettimäärityksen uudelleen, ennen kuin se päivittää paketit; kanavan vaihto suorittaa sen saman päivitysvaiheen aikana |
| `theme-set` | Teeman vaihdon jälkeen (teeman nimi kohdassa `$1`) |
| `font-set` | Fontin vaihdon jälkeen (fontin nimi kohdassa `$1`) |
| `battery-low` | Kun akku käy vähiin (prosenttiosuus kohdassa `$1`) |

Jokaisessa näistä hakemistoista on jo `.sample`-tiedosto, joka näyttää hookin muodon. Poista `.sample` nimestä ottaaksesi sen käyttöön. Jos haluat asentaa muualle kirjoittamasi skriptin, käytä komentoa `omarchy hook install post-boot ~/my-hook`, joka kopioi sen paikalleen ja tekee siitä suoritettavan.

Kaksi huomiota pakettihookeista:

- `pre-refresh-pacman` on paikka, johon mukautetut repositoriot tai `IgnorePkg`-rivit kuuluvat, koska se suoritetaan ennen pakettitransaktiota.
- `sudo`a käyttävä hook ei kysy salasanaasi uudelleen: `post-update` suoritetaan, kun komennon `omarchy update` sudo-valtuutus on vielä tuore, ja `pre-refresh-pacman` suoritetaan heti sen jälkeen, kun `omarchy refresh pacman` on itse käyttänyt sudoa.

### Omarchyn itsensä hakkeroiminen

Kuule, tämä on sinun tietokoneesi. Voit tehdä sillä mitä ikinä haluat. Mutta jos välttämättä haluat muuttaa Omarchyn sisäisiä tiedostoja, älä muokkaa kohdetta `/usr/share/omarchy`. Vaihda sen sijaan dev-kanavalle kohdassa _Update > Channel > Dev_. Se linkittää Omarchyn lähdekoodin git-työkopioon kohdassa `~/omarchy`, jota voit vapaasti muuttaa mielesi mukaan. Kukaan täällä ei tule määräämään sinua!
