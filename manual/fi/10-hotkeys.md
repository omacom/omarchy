# Pikanäppäimet

Tämä on hakuteos kaikille Omarchyn määrittämille pikanäppäimille. Sinun ei tarvitse opetella sitä ulkoa: `Super + K` näyttää kaikki tärkeimmät pikanäppäimet näytöllä (`Super + Alt + K` Tmux-pikanäppäimille ja `Super + Ctrl + K` Herdr-pikanäppäimille). Jos olet vasta aloittamassa, lue ensin [ikkunat ja työtilat](08-navigation.md).

Super on PC-näppäimistön Windows-näppäin ja Mac-näppäimistön Command-näppäin.

## Miten pikanäppäimet on järjestetty

Jokainen pikanäppäin sijaitsee tasolla, jonka sen muokkausnäppäimet määrittävät, ja jokaisella tasolla on yksi tehtävä. Siksi pikanäppäimet eivät mene sekaisin keskenään, ja yleensä voit arvata, missä jokin sijaitsee.

| Taso | Mitä siellä sijaitsee | Esimerkkejä |
| --- | --- | --- |
| `Super + key` | Järjestelmä: ikkunat, työtilat, asettelut ja ydinvalikot | `Super + Space` Omarchy-valikko, `Super + W` sulje ikkuna, `Super + F` koko näyttö |
| `Super + Shift + key` | Sovellukset | `Super + Shift + B` selain, `Super + Shift + E` sähköposti, `Super + Shift + N` editori |
| `Super + Ctrl + key` | Paneelit ja järjestelmävalikot | `Super + Ctrl + A` ääni, `Super + Ctrl + N` verkko, `Super + Ctrl + C` tallennusvalikko |
| `Super + Ctrl + Alt + key` | Pikatoiminnot ja ilmoitukset | `Super + Ctrl + Alt + T` näytä aika, `Super + Ctrl + Alt + B` akku, `Super + Ctrl + Alt + C` kuvakaappaus |

`Alt`-näppäimen lisääminen pikanäppäimeen antaa sinulle muunnelman samasta asiasta, ei koskaan jotain täysin muuta:

- `Super + Shift + B` avaa selaimen; `Super + Shift + Alt + B` avaa yksityisen ikkunan
- `Super + Shift + E` avaa sähköpostin; `Super + Shift + Alt + E` aloittaa uuden sähköpostin
- `Super + F` siirtyy koko näyttöön; `Super + Alt + F` siirtyy täyteen leveyteen
- `Super + Ctrl + C` avaa tallennusvalikon; `Super + Ctrl + Alt + C` ohittaa valikon ja ottaa kuvakaappauksen

Kun lisäät pikanäppäimen:

1. Valitse taso sen perusteella, mitä se tekee, ja valitse sitten näppäin.
2. Älä siirrä olemassa olevaa pikanäppäintä tehdäksesi tilaa. Etsi vapaa näppäin oikealta tasolta.
3. Käytä `Alt`-näppäintä vain muunnelmana pikanäppäimestä ilman sitä.

Muutama pikanäppäin rikkoo näitä sääntöjä, koska ne ovat käteviä. `Shift` nuolinäppäimen tai `Tab`-näppäimen kanssa siirtää tai kääntää suunnan sen sijaan, että avaisi sovelluksen, ja `Print`, medianäppäimet, `Alt + Tab` ja `Ctrl + Alt + Del` toimivat samalla tavalla kuin kaikkialla muuallakin. Ne ovat poikkeuksia, eivät kopioitavia malleja.

Jos oletus ei sovi sinulle (esimerkiksi haluat kuvakaappauksille `Super + Shift + S` -yhdistelmän kuten Windowsissa), sido se uudelleen Omarchy-valikon kohdassa _Setup > Keyboard > Keybindings_.

## Navigointi

Katso näiden läpikäynti kohdasta [ikkunat ja työtilat](08-navigation.md).

### Valikot ja ohje

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Space` | Omarchy-valikko (sovellukset ja kaikki muu) |
| `Super + Alt + Space` | Sovellusruudukko |
| `Super + D` | Aloita tai lopeta puhuminen Omavoicen kanssa (sano "stop" lopettaaksesi) |
| `Super + Escape` | Järjestelmävalikko (lepotila, uudelleenkäynnistys jne.) |
| `Super + Ctrl + L` | Lukitse tietokone |
| `Super + K` | Näytä kaikki pikanäppäimet |
| `Super + Alt + K` | Näytä tmux-pikanäppäimet |
| `Super + Ctrl + K` | Näytä herdr-pikanäppäimet |
| `Super + I` | Vaihda syöttökieli (kun käytössä on useampi kuin yksi asettelu tai syöttötapa) |
| `Super + Shift + I` | Vaihda syöttökieli takaisin |

### Ikkunat ja kohdistus

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + W` or `Super + Q` | Sulje ikkuna |
| `Ctrl + Alt + Del` | Sulje kaikki ikkunat |
| `Super + M` | Pienennä ikkuna telakkaan |
| `Super + T` | Vaihda ikkuna laatoitetun ja kelluvan välillä |
| `Super + J` | Vaihda ikkunan sijainti (vaaka-/pystysuuntainen) |
| `Super + O` | Vaihda ikkuna sticky'n'floating-tilaan ja siitä pois |
| `Super + F` | Siirry koko näyttöön |
| `Super + Alt + F` | Siirry täyteen leveyteen |
| `Super + Ctrl + F` | Siirry koko näyttöön ikkunan sisällä |
| `Super + Arrow` | Siirrä kohdistus nuolen suuntaan olevaan ikkunaan, siirtyen näytön reunalla sillä puolella olevalle näytölle |
| `Super + Shift + Arrow` | Vaihda ikkuna toiseen nuolen suuntaan olevaan ikkunaan, mukaan lukien sillä puolella olevalla näytöllä oleva ikkuna |
| `Super + Left Mouse` | Vedä ikkunaa ympäriinsä |
| `Super + Right Mouse` | Muuta ikkunan kokoa |
| `Alt + Tab` | Kierrä eteenpäin aktiivisen työtilan ikkunoiden läpi |
| `Alt + Shift + Tab` | Kierrä taaksepäin aktiivisen työtilan ikkunoiden läpi |

### Asettelut

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + L` | Kierrä dwindle-, floating- ja scrolling-asettelujen läpi |
| `Super + Alt + L` | Kierrä asetteluja läpi käänteisessä järjestyksessä |

### Työtilat

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + 1…9/0` | Siirry tiettyyn työtilaan (0 on 10) kohdistetulla näytöllä |
| `Super + Tab` | Siirry seuraavaan työtilaan kohdistetulla näytöllä |
| `Super + Shift + Tab` | Siirry edelliseen työtilaan kohdistetulla näytöllä |
| `Super + Ctrl + Tab` | Siirry aiempaan työtilaan kohdistetulla näytöllä |
| `Super + Shift + 1…9/0` | Siirrä ikkuna työtilaan kohdistetulla näytöllä |
| `Super + Shift + Alt + 1…9/0` | Siirrä ikkuna työtilaan kohdistetulla näytöllä seuraamatta mukana |
| `Super + Scroll Wheel` | Selaa työtiloja kohdistetulla näytöllä |
| `Super + S` | Vaihda täysi scratchpad näkyviin ja piiloon |
| `Super + Alt + S` | Siirrä ikkuna täyteen scratchpadiin |
| `Super + U` | Näytä tai piilota agenttityötila, jossa agentit työskentelevät poissa tieltäsi |
| `Super + the key above Tab` (grave on US layouts) | Vaihda Quake-konsoli näkyviin ja piiloon |
| `Super + Shift + the key above Tab` (grave on US layouts) | Siirrä ikkuna Quake-konsoliin |

Kosketuslevyllä kolmen ja neljän sormen pyyhkäisyt vaihtavat työtiloja, siirtävät ikkunoita ja avaavat valikon ja Quake-konsolin; katso eleet kohdasta [näppäimistö, hiiri ja kosketuslevy](35-keyboard-mouse-trackpad.md).

### Näytöt ja zoomaus

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Siirrä ikkuna siinä suunnassa olevalle näytölle |
| `Super + Shift + Alt + Arrows` | Siirrä työtila siinä suunnassa olevalle näytölle |
| `Ctrl + Alt + Tab`| Kierrä kohdistusta eteenpäin näyttöjen läpi |
| `Ctrl + Alt + Shift + Tab`| Kierrä kohdistusta taaksepäin näyttöjen läpi |
| `Super + /` | Siirry eteenpäin näytön skaalausvaihtoehtojen läpi |
| `Super + Alt + /` | Siirry taaksepäin näytön skaalausvaihtoehtojen läpi |
| `Super + Ctrl + Z` | Lähennä näyttöä (toista zoomauksen lisäämiseksi) |
| `Super + Ctrl + Alt + Z` | Loitonna näyttö täysin |

### Ikkunoiden koon muuttaminen

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Minus` | Laajenna ikkunaa vasemmalle |
| `Super + Equal` | Kutista ikkunaa vasemmalle |
| `Super + Shift + Minus` | Kutista ikkunaa ylöspäin |
| `Super + Shift + Equal` | Laajenna ikkunaa alaspäin |
| `Super + Alt + Minus/Equal` | Sama koon muuttaminen pienemmillä askelilla |
| `Super + Ctrl + Minus/Equal` | Sama koon muuttaminen suuremmilla askelilla |
| `Super + Alt + Home` | Tallenna ikkunan leveys |
| `Super + Home` | Palauta tallennettu ikkunan leveys |

Koon muuttaminen käyttää kahta näppäintä, jotka ovat 0:n oikealla puolella, mitä tahansa näppäimistösi niihin painaakin: `-` ja `=` yhdysvaltalaisilla näppäimistöillä, `+` ja `´` tanskalaisilla ja ruotsalaisilla, `+` ja `\` norjalaisilla, `ß` ja `´` saksalaisilla, `'` ja `¡` espanjalaisilla ja `-` ja `^` japanilaisilla (JIS). `Super + K` luettelee ne sellaisina kuin näppäimistösi ne painaa. JIS-asettelussa `Super + ^` on `Super + Equal`, kun taas `Super + Shift + -` (joka kirjoittaa `=`) on `Super + Shift + Minus`. Näytön skaalaus ja salasananhallinta käyttävät `/`-merkkiä; asetteluilla, jotka kirjoittavat `/`-merkin vain Shiftin kanssa, kuten useimmat eurooppalaiset asettelut, ne käyttävät sen sijaan oikean Shift-näppäimen vasemmalla puolella olevaa näppäintä (`-` tanskalaisilla ja saksalaisilla).

### Ikkunaryhmät

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + G` | Vaihda ikkunoiden ryhmittely päälle ja pois |
| `Super + Alt + G` | Siirrä ikkuna pois ryhmittelystä |
| `Super + Alt + Tab` | Kierrä ryhmittelyn ikkunoiden välillä |
| `Super + Alt + Shift + Tab` | Kierrä taaksepäin ryhmittelyn ikkunoiden välillä |
| `Super + Alt + Scroll Wheel` | Kierrä ryhmittelyn ikkunoiden välillä |
| `Super + Alt + 1/2/3/4/5` | Siirry tiettyyn ikkunaan ryhmittelyssä |
| `Super + Alt + Arrow` | Siirrä ikkuna ryhmittelyyn nuolen suuntaan, mukaan lukien sillä puolella olevalla näytöllä oleva ikkuna |
| `Super + Ctrl + Left/Right` | Siirry laatoitusryhmän sisällä ikkunoiden välillä |

## Järjestelmän ohjaukset

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Äänipaneeli    |
| `Super + Ctrl + B`           | Bluetooth-paneeli    |
| `Super + Ctrl + N`           | Wifi-/verkkopaneeli    |
| `Super + Ctrl + D`           | Näyttöpaneeli    |
| `Super + Ctrl + P`           | Virtapaneeli    |
| `Super + Ctrl + X`           | Agenttipaneeli    |
| `Super + Ctrl + Alt + D`           | Kalenteripaneeli    |
| `Super + Ctrl + Alt + E`           | Maailmankellopaneeli    |
| `Super + Ctrl + 1-9`           | Vaihda palkkipaneeli sijainnin perusteella    |
| `Super + Ctrl + S` | Jakovalikko (LocalSendin kautta) |
| `Super + Ctrl + C` | Tallennusvalikko (kuvakaappaus, tallennus, värinvalitsin) |
| `Super + Ctrl + O` | Kytkinvalikko |
| `Super + Ctrl + H` | Laitteistovalikko |
| `Super + Ctrl + E` | Emoji-valitsin |
| `Super + Ctrl + .` | Transkoodaa media |
| `Super + Shift + Ctrl + A` | Käynnistä oletusagenttisi |
| `Power` key | Järjestelmävalikko |
| `Super + Shift + Copilot` key | Omarchy-valikko |

## Säädöt

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Näytön enimmäiskirkkaus |
| `Shift + Brightness Down` | Näytön vähimmäiskirkkaus |
| `Alt + Brightness Up/Down` | Tarkat 1% kirkkauden muutokset |
| `Alt + Volume Up/Down` | Tarkat 1% äänenvoimakkuuden muutokset |
| `Keyboard Brightness Up/Down` | Näppäimistön taustavalo kirkkaammaksi/himmeämmäksi |
| `Keyboard Backlight` | Kierrä näppäimistön taustavalon tasoja |
| `Ctrl + Brightness Up/Down` | Näppäimistön taustavalo kirkkaammaksi/himmeämmäksi näppäimistöillä, joilla ei ole omia näppäimiä |
| `Mic Mute` | Mykistä mikrofoni |
| `Shift + Mute` | Vaihda äänilähtö |
| `Touchpad Toggle` | Kytke kosketuslevy päälle tai pois |
| `Display` key | Kierrä työtilan asettelua |
| `Alt + Play` | Seuraava kappale |
| `Alt + Shift + Play` | Edellinen kappale |

## Sovellusten käynnistäminen

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminaali    |
| `Super + Alt + Return` | Tmux-terminaali |
| `Super + Ctrl + Return` | Herdr (agenttien hallinta) |
| `Super + Shift + Return` or `Super + Shift + B`  | Selain    |
| `Super + Shift + Alt + B`           | Selain (yksityinen/incognito)    |
| `Super + Shift + F`           | Tiedostonhallinta    |
| `Super + Shift + Alt + F`           | Tiedostonhallinta terminaalin cwd:ssä    |
| `Super + Shift + M`           | Musiikki (Spotify)    |
| `Super + Shift + Alt + M`           | Musiikki (cliamp)    |
| `Super + Shift + /`           | Salasananhallinta (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Laskin (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, kun se on asennettu)    |
| `Super + Shift + T`           | Aktiivisuus (btop)    |
| `Super + Shift + N`           | Editori (Plain tai valitsemasi oletus)  |
| `Super + Shift + C`           | Kalenteri ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Sähköposti ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Uusi sähköposti ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Viestintäsovellus (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Viestintäsovellus (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Viestintäsovellus (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Kirjoittaminen (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (uusi julkaisu) |
| `Super + Shift + Y`           | YouTube |

Muuta tai lisää pikanäppäimiä kohdassa _Setup > Keyboard > Keybindings_.

Kiina-versiossa pikanäppäimet palveluille, jotka eivät toimi Manner-Kiinassa, ohjaavat niiden paikallisiin vastineisiin: `Super + Shift + A` avaa DeepSeekin, `Super + Shift + Alt + A` Qwenin, `Super + Shift + Y` Bilibiliin, `Super + Shift + S` Amapiin ja `Super + Shift + X` Weiboon. Spotify-, Signal-, HEY-, WhatsApp-, Google Messages- ja Google Photos -pikanäppäimet jätetään siellä sitomatta.

## Universaali leikepöytä

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + A`           | Valitse kaikki sovelluksissa, jotka tukevat `Ctrl + A` -yhdistelmää    |
| `Super + C`           | Kopioi    |
| `Super + X`           | Leikkaa (ei terminaalissa)    |
| `Super + V`           | Liitä    |
| `Super + Ctrl + V`           | Leikepöydän hallinta    |

Nämä toimivat kaikkialla, myös terminaalissa. Katso [leikepöytä](11-unified-clipboard-history.md).

## Tallennus

| Pikanäppäin              | Toiminto                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Kuvakaappaus                      |
| `Super + Ctrl + Alt + C`            | Kuvakaappaus (sama kuva näppäimistöille, joissa ei ole Print Screen -näppäintä) |
| `Super + Ctrl + C` | Tallennusvalikko |
| `Alt + Print Screen`            | Näyttötallennus                     |
| `Super + Shift + Ctrl + Alt + C` | Näyttötallennus ilman ääntä, ohittaen valikon (paina uudelleen lopettaaksesi) |
| `Super + Print Screen` | Värinvalitsin |
| `Super + Ctrl + Print Screen` | Tekstin poiminta leikepöydälle |
| `Super + Alt + [` | Pienennä verkkokameran päällekkäiskuvaa tallennuksen aikana |
| `Super + Alt + ]` | Suurenna verkkokameran päällekkäiskuvaa tallennuksen aikana |
| `Alt + Shift + L` | Kopioi nykyinen URL verkkosovelluksesta tai selaimesta |
| `Alt + Shift + D` | Lataa nykyisellä sivulla oleva video kansioon `~/Videos` |
| `Alt + Space` | Aloita/lopeta sanelu (vaatii kohdan _Setup > Defaults > Dictation_) |
| `Right Alt` | Pidä painettuna sanelua varten (vaatii kohdan _Setup > Defaults > Dictation_) |

Näyttötallennuksissa pikanäppäin kysyy ensin, mitä ääntä haluat, ja aloittaa sitten tallennuksen. Paina sitä uudelleen lopettaaksesi. Katso yksityiskohdat kohdasta [kuvakaappaukset ja tallennus](14-screenshots-recording.md).

Kaikki tallennusvaihtoehdot ovat käytettävissä myös Omarchy-valikon kohdassa _Trigger > Capture_ (`Super + Space`).

## Ilmoitukset

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + ,` | Toimi uusimman ilmoituksen mukaan: avaa se tai paina sen ainoaa painiketta, valitse sen vaihtoehdoista tai hylkää se, kun sillä ei ole yhtään  |
| `Super + Shift + ,` | Hylkää kaikki ilmoitukset |
| `Super + Ctrl + ,` | Hallitse ilmoituksia näppäimistöllä  |
| `Super + Alt + ,` | Hylkää uusin ilmoitus  |
| `Super + Shift + Alt + ,` | Avaa ilmoitushistoria  |
| `Super + Ctrl + Alt + ,` | Vaihda ilmoitusten hiljentäminen päälle ja pois  |

## Tyyli

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Valitse uusi teema (myös `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Valitse teeman tausta (myös `Super + Ctrl + Space`) |
| `Super + Backspace` | Vaihda ikkunan läpinäkyvyys päälle ja pois |
| `Super + Ctrl + Backspace` | Vaihda yhden ikkunan neliönmuotoinen kuvasuhde päälle ja pois |

Lisää omia taustakuviasi Omarchy-valikon kohdassa _Install > Style > Background_.

Kaikki tyylivaihtoehdot ovat käytettävissä myös Omarchy-valikon kohdassa _Appearance_ (`Super + Space`).

## Kytkimet

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Vaihda lukitus käyttämättömyyden aikana päälle ja pois |
| `Super + Ctrl + Delete` | Vaihda kannettavan näyttö päälle/pois |
| `Super + Ctrl + Alt + Delete` | Vaihda kannettavan näytön peilaus päälle ja pois |
| `Super + Shift + Space` | Vaihda yläpalkki päälle ja pois  |
| `Shift + Play` | Vaihda seuraavaan medialähteeseen |
| `Super + Shift + Backspace` | Vaihda ikkunoiden välit päälle ja pois |
| `Super + Ctrl + Alt + F` | Vaihda koko näytön työpöytä päälle ja pois (yläpalkki + ikkunoiden välit) |

## Muistutukset

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Aseta muistutus  |
| `Super + Ctrl + Alt + R` | Näytä kaikki muistutukset  |
| `Super + Ctrl + Shift + R` | Tyhjennä kaikki muistutukset  |

## Huomautukset

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Näytä aika ilmoituksena  |
| `Super + Ctrl + Alt + B` | Näytä akku ilmoituksena  |
| `Super + Ctrl + Alt + W` | Vaihda sää ilmoituksena päälle ja pois  |

## Tmux

Useimmat Tmux-pikanäppäimet alkavat etuliitenäppäimellä: paina sitä, päästä irti ja paina sitten seuraavaa näppäintä. Etuliite on `Ctrl + Space` (`Ctrl + B` toimii myös). Voit muuttaa näitä pikanäppäimiä tiedostossa `~/.config/tmux/tmux.conf`. Katso, mikä Tmux on, kohdasta [terminaali](25-terminal.md#tmux).

### Ruudut

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Prefix + v` | Jaa ruutu viereen (pystysuunnassa) |
| `Prefix + h` | Jaa ruutu alle (vaakasuunnassa) |
| `Prefix + x` | Sulje ruutu |
| `Prefix + z` | Vaihda ruudun zoomaus päälle ja pois (koko näyttö) |
| `Alt + Return` | Jaa ruutu alle (ei etuliitettä) |
| `Alt + Shift + Return` | Jaa ruutu viereen (ei etuliitettä) |
| `Alt + Escape` | Sulje ruutu (ei etuliitettä) |
| `Ctrl + Alt + Arrows` | Siirry ruutujen välillä |
| `Ctrl + Alt + Shift + Arrows` | Muuta ruutujen kokoa |

### Ikkunat

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Prefix + c` | Uusi ikkuna |
| `Prefix + k` | Sulje ikkuna |
| `Prefix + r` | Nimeä ikkuna uudelleen |
| `Alt + 1-9` | Siirry tiettyyn ikkunaan |
| `Alt + Arrow Left/Right` | Siirry ikkunoiden välillä |
| `Alt + Shift + Arrow Left/Right` | Siirrä ikkunaa vasemmalle/oikealle |

### Istunnot

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Prefix + C` | Uusi istunto |
| `Prefix + K` | Sulje istunto |
| `Prefix + R` | Nimeä istunto uudelleen |
| `Prefix + N` | Seuraava istunto |
| `Prefix + P` | Edellinen istunto |
| `Alt + Arrow Up/Down` | Siirry istuntojen välillä |
| `Prefix + s` | Luettele istunnot |
| `Prefix + d` | Irrota istunnosta |

### Kopiointitila (vi-tyylinen)

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Prefix + [` | Siirry kopiointitilaan |
| `v` | Aloita valinta (kopiointitilassa) |
| `y` | Kopioi valinta (kopiointitilassa) |

### Yleistä

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Prefix + q` | Lataa määritykset uudelleen |
| `Prefix + ?` | Näytä Tmux-pikanäppäimet |
| `Prefix + :` | Komentokehote |

### Tmux-asettelufunktiot

Nämä funktiot on suoritettava Tmux-istunnon sisällä. Katso kohdasta [Tmux-asettelufunktiot](25-terminal.md#tmux-layout-functions), miltä kukin niistä näyttää.

| Komento | Toiminto |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Luo kehitysasettelu editorilla, AI:lla ja terminaalilla |
| `tdlm <ai> [<second_ai>]` | Luo kehitysasettelu alikansiota kohden |
| `tds` | Luo kehitysneliö editorilla, diff-valvojalla, terminaalilla ja opencodella |
| `tsl <count> <command>` | Luo moniruutuinen swarm-asettelu |

## Ghostty-terminaali

Ghostty on yksi [terminaaleista](25-terminal.md), jonka voit asentaa Omarchy-valikon kohdassa _Install > Terminal_.

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Uusi jako alle |
| `Ctrl + Shift + O` | Uusi jako viereen |
| `Ctrl + Alt + Arrows` | Siirry jakojen välillä |
| `Super + Ctrl + Shift + Arrows` | Muuta jaon kokoa 10 rivillä |
| `Super + Ctrl + Shift + Alt + Arrows` | Muuta jaon kokoa 100 rivillä |
| `Ctrl + Shift + T` | Uusi välilehti  |
| `Ctrl + Shift + Arrows` | Siirry välilehtien välillä |
| `Alt + Numbers` | Siirry tiettyyn välilehteen |
| `Shift + Pg Up/Down` | Selaa historiaa |
| `Ctrl + Left mouse` | Avaa linkki selaimessa |

## Tiedostonhallinta

| Pikanäppäin              | Toiminto                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Siirry polkuun                     |
| `Space`               | Esikatsele tiedostoa (nuolet navigoivat) |
| `Alt + Up`       | Siirry ylös yläkansioon        |

## Neovim (w/ lazyvim)

### Navigointi

| Pikanäppäin                   | Toiminto                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Näytä komentovaihtoehdot            |
| `Space Space`              | Avaa tiedosto sumealla haulla      |
| `Space E`                  | Vaihda sivupalkki päälle ja pois                  |
| `Space G G`                | Näytä git-ohjaimet               |
| `Space S G`                | Hae tiedoston sisällöstä             |
| `Ctrl + W W`               | Hyppää sivupalkin ja editorin välillä |
| `Ctrl + Left/right arrow`  | Muuta sivupalkin kokoa          |
| `Shift + H`                      | Siirry vasemmanpuoleiseen tiedostovälilehteen             |
| `Shift + L`                      | Siirry oikeanpuoleiseen tiedostovälilehteen            |
| `Space B D`                | Sulje tiedostovälilehti                  |

### Sivupalkissa ollessa

| Pikanäppäin                   | Toiminto                        |
| ------------------------ | ------------------------------- |
| `A`                        | Lisää uusi tiedosto yläkansioon      |
| `Shift + A`                | Lisää uusi alikansio yläkansioon    |
| `D`                        | Poista korostettu tiedosto/kansio     |
| `M`                        | Siirrä korostettu tiedosto/kansio       |
| `R`                        | Nimeä korostettu tiedosto/kansio uudelleen     |
| `?`                        | Näytä ohje kaikille komennoille      |

[Katso kaikki LazyVimin määrittämät Neovim-pikanäppäimet](https://www.lazyvim.org/keymaps).

## Nopeat emojit

Voit käyttää `Super + Ctrl + E` -yhdistelmää näyttääksesi täydellisen emoji-valitsimen, joka kirjoittaa valintasi suoraan käyttämääsi sovellukseen, tai voit käyttää näitä pikakäyttövaihtoehtoja. Paina `Shift + CapsLock`, päästä irti ja kirjoita sitten kaksi seuraavaa näppäintä.

| Pikanäppäin       | EM | Vihje       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | hymy      |
| `Shift + CapsLock M C` | 😂 | itku        |
| `Shift + CapsLock M L` | 😍 | rakkaus       |
| `Shift + CapsLock M V` | ✌️ | voitto    |
| `Shift + CapsLock M H` | ❤️ | sydän      |
| `Shift + CapsLock M Y` | 👍 | kyllä        |
| `Shift + CapsLock M N` | 👎 | ei         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | toive       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | suukko       |
| `Shift + CapsLock M E` | 🙄 | silmien pyörittely    |
| `Shift + CapsLock M I` | 😉 | silmänisku       |
| `Shift + CapsLock M P` | 🙏 | rukoile |
| `Shift + CapsLock M D` | 🤤 | kuolaa      |
| `Shift + CapsLock M M` | 💰 | raha      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | malja      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | tervehdys |
| `Shift + CapsLock M A` |💪 | käsivarsi |
| `Shift + CapsLock M B` |🤯 | räjähtävä |

## Nopeat täydennykset

| Pikanäppäin       | Täydennys       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Nimesi (kuten se syötettiin asennuksen yhteydessä)  |
| `Shift + CapsLock Space E` | Sähköpostisi (kuten se syötettiin asennuksen yhteydessä)  |

Voit lisätä omia kohteitasi muokkaamalla tiedostoa `~/.XCompose` ja suorittamalla sitten terminaalissa komennon `omarchy restart xcompose`, jotta muutokset otetaan käyttöön.
