# Pikanäppäimet

Tämä on hakuteos kaikille Omarchyn määrittämille pikanäppäimille. Sinun ei tarvitse opetella niitä ulkoa: `Super + K` näyttää kaikki tärkeimmät pikanäppäimet näytöllä (`Super + Alt + K` Tmuxin pikanäppäimille ja `Super + Ctrl + K` Herdrin pikanäppäimille). Jos olet vasta aloittamassa, lue ensin [ikkunat ja työtilat](08-navigation.md).

Super on Windows-näppäin PC-näppäimistöllä ja Command Mac-näppäimistöllä.

## Miten pikanäppäimet on järjestetty

Jokainen pikanäppäin on tasolla, jonka sen muokkausnäppäimet määräävät, ja jokaisella tasolla on yksi tehtävä. Se pitää pikanäppäimet erillään toisistaan, ja sen ansiosta yleensä arvaat, missä jokin sijaitsee.

| Taso | Mitä siellä on | Esimerkkejä |
| --- | --- | --- |
| `Super + key` | Järjestelmä: ikkunat, työtilat, asettelut ja ydinvalikot | `Super + Space` Omarchy-valikko, `Super + W` sulje ikkuna, `Super + F` koko näyttö |
| `Super + Shift + key` | Sovellukset | `Super + Shift + B` selain, `Super + Shift + E` sähköposti, `Super + Shift + N` editori |
| `Super + Ctrl + key` | Paneelit ja järjestelmävalikot | `Super + Ctrl + A` ääni, `Super + Ctrl + N` verkko, `Super + Ctrl + C` kaappausvalikko |
| `Super + Ctrl + Alt + key` | Pikatoiminnot ja ilmoitukset | `Super + Ctrl + Alt + T` näytä aika, `Super + Ctrl + Alt + B` akku, `Super + Ctrl + Alt + C` kuvakaappaus |

`Alt`-näppäimen lisääminen pikanäppäimeen antaa saman asian muunnelman, ei koskaan mitään täysin muuta:

- `Super + Shift + B` avaa selaimen; `Super + Shift + Alt + B` avaa yksityisen ikkunan
- `Super + Shift + E` avaa sähköpostin; `Super + Shift + Alt + E` aloittaa uuden sähköpostin
- `Super + F` siirtyy koko näyttöön; `Super + Alt + F` siirtyy koko leveyteen
- `Super + Ctrl + C` avaa kaappausvalikon; `Super + Ctrl + Alt + C` ohittaa valikon ja ottaa kuvakaappauksen

Kun lisäät pikanäppäimen:

1. Valitse taso sen perusteella, mitä se tekee, ja valitse sitten näppäin.
2. Älä siirrä olemassa olevaa pikanäppäintä tehdäksesi tilaa. Etsi vapaa näppäin oikealta tasolta.
3. Käytä `Alt`-näppäintä vain sellaisen pikanäppäimen muunnelmalle, jossa sitä ei ole.

Muutama pikanäppäin rikkoo näitä sääntöjä, koska ne ovat käteviä. `Shift` nuolinäppäimen tai `Tab`-näppäimen kanssa siirtää tai kääntää suunnan sen sijaan, että avaisi sovelluksen, ja `Print`, medianäppäimet, `Alt + Tab` ja `Ctrl + Alt + Del` toimivat samalla tavalla kuin kaikkialla muuallakin. Ne ovat poikkeuksia, eivät malleja, joita kannattaa kopioida.

Jos oletus ei sovi sinulle (sanotaan, että haluat näppäinyhdistelmän `Super + Shift + S` kuvakaappauksille kuten Windowsissa), sido se uudelleen Omarchy-valikon kohdassa _Setup > Keyboard > Keybindings_.

## Navigointi

Katso näiden läpikäynti kohdasta [ikkunat ja työtilat](08-navigation.md).

### Valikot ja ohje

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Space` | Omarchy-valikko (sovellukset ja kaikki muu) |
| `Super + Alt + Space` | Sovellusruudukko |
| `Super + D` | Aloita tai lopeta puhuminen Omin kanssa (sano "stop" lopettaaksesi) |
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
| `Super + T` | Vaihda ikkuna laatoituksen/kellumisen välillä |
| `Super + J` | Vaihda ikkunan sijainti (vaaka-/pystysuunta) |
| `Super + O` | Vaihda ikkuna sticky'n'floating-ponnahdusikkunaksi |
| `Super + F` | Siirry koko näyttöön |
| `Super + Alt + F` | Siirry koko leveyteen |
| `Super + Ctrl + F` | Siirry koko näyttöön ikkunan sisällä |
| `Super + Arrow` | Siirrä kohdistus nuolen suuntaiseen ikkunaan, ylittäen näytön reunalla sillä puolella olevalle näytölle |
| `Super + Shift + Arrow` | Vaihda ikkuna nuolen suuntaisen toisen ikkunan kanssa, mukaan lukien sillä puolella olevalla näytöllä oleva ikkuna |
| `Super + Left Mouse` | Vedä ikkunaa ympäri |
| `Super + Right Mouse` | Muuta ikkunan kokoa |
| `Alt + Tab` | Kierrä eteenpäin aktiivisen työtilan ikkunoiden läpi |
| `Alt + Shift + Tab` | Kierrä taaksepäin aktiivisen työtilan ikkunoiden läpi |

### Asettelut

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + L` | Kierrä dwindle-, floating- ja scrolling-asettelujen läpi |
| `Super + Alt + L` | Kierrä asettelujen läpi käänteisessä järjestyksessä |

### Työtilat

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + 1…9/0` | Siirry tiettyyn työtilaan (0 on 10) kohdistetulla näytöllä |
| `Super + Tab` | Siirry seuraavaan työtilaan kohdistetulla näytöllä |
| `Super + Shift + Tab` | Siirry edelliseen työtilaan kohdistetulla näytöllä |
| `Super + Ctrl + Tab` | Siirry aiempaan työtilaan kohdistetulla näytöllä |
| `Super + Shift + 1…9/0` | Siirrä ikkuna työtilaan kohdistetulla näytöllä |
| `Super + Shift + Alt + 1…9/0` | Siirrä ikkuna työtilaan kohdistetulla näytöllä seuraamatta mukana |
| `Super + Scroll Wheel` | Vieritä työtilojen läpi kohdistetulla näytöllä |
| `Super + S` | Vaihda koko scratchpad |
| `Super + Alt + S` | Siirrä ikkuna koko scratchpadiin |
| `Super + U` | Näytä tai piilota agenttien työtila, jossa agentit työskentelevät poissa tieltäsi |
| `Super + the key above Tab` (grave yhdysvaltalaisissa asetteluissa) | Vaihda Quake-konsoli |
| `Super + Shift + the key above Tab` (grave yhdysvaltalaisissa asetteluissa) | Siirrä ikkuna Quake-konsoliin |

Kosketuslevyllä kolmen ja neljän sormen pyyhkäisyt vaihtavat työtiloja, siirtävät ikkunoita ja avaavat valikon ja Quake-konsolin; katso eleet kohdasta [näppäimistö, hiiri ja kosketuslevy](35-keyboard-mouse-trackpad.md).

### Näytöt ja zoomaus

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Siirrä ikkuna siinä suunnassa olevalle näytölle |
| `Super + Shift + Alt + Arrows` | Siirrä työtila siinä suunnassa olevalle näytölle |
| `Ctrl + Alt + Tab`| Kierrä kohdistusta eteenpäin näyttöjen läpi |
| `Ctrl + Alt + Shift + Tab`| Kierrä kohdistusta taaksepäin näyttöjen läpi |
| `Super + /` | Astu eteenpäin näytön skaalausvaihtoehtojen läpi |
| `Super + Alt + /` | Astu taaksepäin näytön skaalausvaihtoehtojen läpi |
| `Super + Ctrl + Z` | Zoomaa näyttöä lähemmäs (toista zoomausta varten) |
| `Super + Ctrl + Alt + Z` | Zoomaa kokonaan ulos näytöstä |

### Ikkunoiden koon muuttaminen

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + Minus` | Laajenna ikkunaa vasemmalle |
| `Super + Equal` | Kutista ikkunaa vasemmalle |
| `Super + Shift + Minus` | Kutista ikkunaa ylöspäin |
| `Super + Shift + Equal` | Laajenna ikkunaa alaspäin |
| `Super + Alt + Minus/Equal` | Sama koonmuutos pienemmin askelin |
| `Super + Ctrl + Minus/Equal` | Sama koonmuutos suuremmin askelin |
| `Super + Alt + Home` | Tallenna ikkunan leveys |
| `Super + Home` | Palauta tallennettu ikkunan leveys |

Koon muuttaminen käyttää kahta näppäintä 0:n oikealla puolella, mitä tahansa näppäimistösi niihin painaakin: `-` ja `=` yhdysvaltalaisissa näppäimistöissä, `+` ja `´` tanskalaisissa ja ruotsalaisissa, `+` ja `\` norjalaisissa, `ß` ja `´` saksalaisissa, `'` ja `¡` espanjalaisissa ja `-` ja `^` japanilaisissa (JIS). `Super + K` luettelee ne sellaisina kuin näppäimistösi ne painaa. JIS-asettelussa `Super + ^` on `Super + Equal`, kun taas `Super + Shift + -` (joka kirjoittaa merkin `=`) on `Super + Shift + Minus`. Näytön skaalaus ja salasananhallinta käyttävät merkkiä `/`; asetteluissa, jotka kirjoittavat merkin `/` vain Shift-näppäimellä, kuten useimmat eurooppalaiset asettelut, ne käyttävät sen sijaan oikean Shift-näppäimen vasemmalla puolella olevaa näppäintä (`-` tanskalaisissa ja saksalaisissa).

### Ikkunaryhmät

| Pikanäppäin | Toiminto |
| --- | --- |
| `Super + G` | Vaihda ikkunoiden ryhmittely |
| `Super + Alt + G` | Siirrä ikkuna pois ryhmittelystä |
| `Super + Alt + Tab` | Kierrä ryhmittelyn ikkunoiden välillä |
| `Super + Alt + Shift + Tab` | Kierrä taaksepäin ryhmittelyn ikkunoiden välillä |
| `Super + Alt + Scroll Wheel` | Kierrä ryhmittelyn ikkunoiden välillä |
| `Super + Alt + 1/2/3/4/5` | Siirry tiettyyn ikkunaan ryhmittelyssä |
| `Super + Alt + Arrow` | Siirrä ikkuna ryhmittelyyn nuolen suunnassa, mukaan lukien sillä puolella olevalla näytöllä oleva ikkuna |
| `Super + Ctrl + Left/Right` | Siirry ikkunoiden välillä laatoitusryhmän sisällä |

## Järjestelmän ohjaimet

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
| `Super + Ctrl + 1-9`           | Vaihda palkin paneelia sijainnin mukaan    |
| `Super + Ctrl + S` | Jakamisvalikko (LocalSendin kautta) |
| `Super + Ctrl + C` | Kaappausvalikko (kuvakaappaus, tallennus, värinvalitsin) |
| `Super + Ctrl + O` | Vaihtovalikko |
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
| `Alt + Brightness Up/Down` | Tarkat 1 %:n kirkkauden muutokset |
| `Alt + Volume Up/Down` | Tarkat 1 %:n äänenvoimakkuuden muutokset |
| `Keyboard Brightness Up/Down` | Näppäimistön taustavalo kirkkaammaksi/himmeämmäksi |
| `Keyboard Backlight` | Kierrä näppäimistön taustavalon tasojen läpi |
| `Ctrl + Brightness Up/Down` | Näppäimistön taustavalo kirkkaammaksi/himmeämmäksi näppäimistöissä, joissa ei ole omia näppäimiä |
| `Mic Mute` | Mykistä mikrofoni |
| `Shift + Mute` | Vaihda äänilähtöä |
| `Touchpad Toggle` | Kytke kosketuslevy päälle tai pois päältä |
| `Display` key | Kierrä työtilan asettelun läpi |
| `Alt + Play` | Seuraava kappale |
| `Alt + Shift + Play` | Edellinen kappale |

## Sovellusten käynnistäminen

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + Return`           | Pääte    |
| `Super + Alt + Return` | Tmux-pääte |
| `Super + Ctrl + Return` | Herdr (agenttien hallinta) |
| `Super + Shift + Return` or `Super + Shift + B`  | Selain    |
| `Super + Shift + Alt + B`           | Selain (yksityinen/incognito)    |
| `Super + Shift + F`           | Tiedostonhallinta    |
| `Super + Shift + Alt + F`           | Tiedostonhallinta päätteen cwd-hakemistossa    |
| `Super + Shift + M`           | Musiikki (Spotify)    |
| `Super + Shift + Alt + M`           | Musiikki (cliamp)    |
| `Super + Shift + /`           | Salasananhallinta (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Laskin (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, kun se on asennettu)    |
| `Super + Shift + T`           | Toiminta (btop)    |
| `Super + Shift + N`           | Editori (Plain tai valitsemasi oletus)  |
| `Super + Shift + C`           | Kalenteri ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Sähköposti ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Uusi sähköposti ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | Tekoäly (ChatGPT)  |
| `Super + Shift + Alt + A`           | Tekoäly (Grok)  |
| `Super + Shift + G`           | Viestipalvelu (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Viestipalvelu (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Viestipalvelu (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Kirjoittaminen (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (uusi julkaisu) |
| `Super + Shift + Y`           | YouTube |

Muuta tai lisää pikanäppäimiä kohdassa _Setup > Keyboard > Keybindings_.

China-versiossa pikanäppäimet palveluille, jotka eivät toimi Manner-Kiinassa, vievät niiden paikallisiin vastineisiin: `Super + Shift + A` avaa DeepSeekin, `Super + Shift + Alt + A` Qwenin, `Super + Shift + Y` Bilibiliin, `Super + Shift + S` Amapiin ja `Super + Shift + X` Weiboon. Spotify-, Signal-, HEY-, WhatsApp-, Google Messages- ja Google Photos -pikanäppäimet jätetään siellä sitomatta.

## Yleinen leikepöytä

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + A`           | Valitse kaikki sovelluksissa, jotka tukevat näppäinyhdistelmää `Ctrl + A`    |
| `Super + C`           | Kopioi    |
| `Super + X`           | Leikkaa (ei päätteessä)    |
| `Super + V`           | Liitä    |
| `Super + Ctrl + V`           | Leikepöydän hallinta    |

Nämä toimivat kaikkialla, myös päätteessä. Katso [leikepöytä](11-unified-clipboard-history.md).

## Kaappaus

| Pikanäppäin              | Toiminto                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Kuvakaappaus                      |
| `Super + Ctrl + Alt + C`            | Kuvakaappaus (sama otos näppäimistöille, joissa ei ole Print Screen -näppäintä) |
| `Super + Ctrl + C` | Kaappausvalikko |
| `Alt + Print Screen`            | Näytön tallennus                     |
| `Super + Shift + Ctrl + Alt + C` | Näytön tallennus ilman ääntä, valikko ohittaen (paina uudelleen lopettaaksesi) |
| `Super + Print Screen` | Värinvalitsin |
| `Super + Ctrl + Print Screen` | Tekstin poiminta leikepöydälle |
| `Super + Alt + [` | Pienennä web-kameran peittokuvaa tallennuksen aikana |
| `Super + Alt + ]` | Suurenna web-kameran peittokuvaa tallennuksen aikana |
| `Alt + Shift + L` | Kopioi nykyinen URL verkkosovelluksesta tai selaimesta |
| `Alt + Shift + D` | Lataa nykyisellä sivulla oleva video kansioon `~/Videos` |
| `Alt + Space` | Aloita/lopeta sanelu (vaatii kohdan _Setup > Dictation > Engine_) |
| `Right Alt` | Pidä painettuna sanellaksesi (vaatii kohdan _Setup > Dictation > Engine_) |

Näyttötallennuksissa pikanäppäin kysyy ensin, mitä ääntä haluat, ja aloittaa sitten tallennuksen. Paina sitä uudelleen lopettaaksesi. Katso tarkemmat tiedot kohdasta [kuvakaappaukset ja tallennus](14-screenshots-recording.md).

Kaikki kaappausvaihtoehdot ovat käytettävissä myös Omarchy-valikon kohdassa _Trigger > Capture_ (`Super + Space`).

## Ilmoitukset

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + ,` | Toimi uusimman ilmoituksen mukaan: avaa se tai paina sen ainoaa painiketta, valitse sen vaihtoehdoista tai hylkää se, kun siinä ei ole yhtään  |
| `Super + Shift + ,` | Hylkää kaikki ilmoitukset |
| `Super + Ctrl + ,` | Hallitse ilmoituksia näppäimistöllä  |
| `Super + Alt + ,` | Hylkää uusin ilmoitus  |
| `Super + Shift + Alt + ,` | Avaa ilmoitushistoria  |
| `Super + Ctrl + Alt + ,` | Vaihda ilmoitusten hiljentäminen  |

## Tyyli

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Valitse uusi teema (myös `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Valitse teeman tausta (myös `Super + Ctrl + Space`) |
| `Super + Backspace` | Vaihda ikkunan läpinäkyvyys |
| `Super + Ctrl + Backspace` | Vaihda yksittäisen ikkunan neliömäinen kuvasuhde |

Lisää omia taustakuviasi Omarchy-valikon kohdassa _Appearance > Background > Install_.

Kaikki tyylivaihtoehdot ovat käytettävissä myös Omarchy-valikon kohdassa _Appearance_ (`Super + Space`).

## Kytkimet

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Vaihda lukitus käyttämättömyyden aikana |
| `Super + Ctrl + Delete` | Vaihda kannettavan näyttö päälle/pois päältä |
| `Super + Ctrl + Alt + Delete` | Vaihda kannettavan näytön peilaus |
| `Super + Shift + Space` | Vaihda yläpalkki  |
| `Shift + Play` | Vaihda seuraavaan medialähteeseen |
| `Super + Shift + Backspace` | Vaihda ikkunoiden välit |
| `Super + Ctrl + Alt + F` | Vaihda koko näytön työpöytä (yläpalkki + ikkunoiden välit) |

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
| `Super + Ctrl + Alt + W` | Vaihda sää ilmoituksena  |

## Tmux

Useimmat Tmux-pikanäppäimet alkavat etuliitenäppäimellä: paina sitä, päästä irti ja paina sitten seuraavaa näppäintä. Etuliite on `Ctrl + Space` (`Ctrl + B` toimii myös). Voit muuttaa näitä pikanäppäimiä tiedostossa `~/.config/tmux/tmux.conf`. Katso kohdasta [pääte](25-terminal.md#tmux), mitä Tmux on.

### Paneelit

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Prefix + v` | Jaa paneeli viereen (pystysuunnassa) |
| `Prefix + h` | Jaa paneeli alle (vaakasuunnassa) |
| `Prefix + x` | Tapa paneeli |
| `Prefix + z` | Vaihda paneelin zoomaus (koko näyttö) |
| `Alt + Return` | Jaa paneeli alle (ei etuliitettä) |
| `Alt + Shift + Return` | Jaa paneeli viereen (ei etuliitettä) |
| `Alt + Escape` | Tapa paneeli (ei etuliitettä) |
| `Ctrl + Alt + Arrows` | Siirry paneelien välillä |
| `Ctrl + Alt + Shift + Arrows` | Muuta paneelien kokoa |

### Ikkunat

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Prefix + c` | Uusi ikkuna |
| `Prefix + k` | Tapa ikkuna |
| `Prefix + r` | Nimeä ikkuna uudelleen |
| `Alt + 1-9` | Siirry tiettyyn ikkunaan |
| `Alt + Arrow Left/Right` | Siirry ikkunoiden välillä |
| `Alt + Shift + Arrow Left/Right` | Siirrä ikkunaa vasemmalle/oikealle |

### Istunnot

| Pikanäppäin                  | Toiminto              |
| ----------------------- | --------------------- |
| `Prefix + C` | Uusi istunto |
| `Prefix + K` | Tapa istunto |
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
| `tdl <ai> [<second_ai>]` | Luo kehitysasettelu editorilla, tekoälyllä ja päätteellä |
| `tdlm <ai> [<second_ai>]` | Luo kehitysasettelu alihakemistoa kohden |
| `tds` | Luo kehitysneliö editorilla, diff-valvojalla, päätteellä ja opencodella |
| `tsl <count> <command>` | Luo monipaneelinen swarm-asettelu |

## Ghostty-pääte

Ghostty on yksi [päätteistä](25-terminal.md), jonka voit asentaa Omarchy-valikon kohdassa _Install > Terminal_.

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
| `Shift + Pg Up/Down` | Vieritä historiaa |
| `Ctrl + Left mouse` | Avaa linkki selaimessa |

## Tiedostonhallinta

| Pikanäppäin              | Toiminto                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Siirry polkuun                     |
| `Space`               | Esikatsele tiedostoa (nuolet navigoivat) |
| `Alt + Up`       | Siirry ylös ylähakemistoon        |

## Neovim (w/ lazyvim)

### Navigointi

| Pikanäppäin                   | Toiminto                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Näytä komentovaihtoehdot            |
| `Space Space`              | Avaa tiedosto sumealla haulla      |
| `Space E`                  | Vaihda sivupalkki                  |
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
| `A`                        | Lisää uusi tiedosto ylähakemistoon      |
| `Shift + A`                | Lisää uusi alihakemisto ylähakemistoon    |
| `D`                        | Poista korostettu tiedosto/hakemisto     |
| `M`                        | Siirrä korostettu tiedosto/hakemisto       |
| `R`                        | Nimeä korostettu tiedosto/hakemisto uudelleen     |
| `?`                        | Näytä kaikkien komentojen ohje      |

[Katso kaikki LazyVimin määrittämät Neovim-pikanäppäimet](https://www.lazyvim.org/keymaps).

## Nopeat emojit

Voit käyttää näppäinyhdistelmää `Super + Ctrl + E` näyttääksesi täydellisen emoji-valitsimen, joka kirjoittaa valintasi suoraan käyttämääsi sovellukseen, tai voit käyttää näitä pikakäyttövaihtoehtoja. Paina `Shift + CapsLock`, päästä irti ja kirjoita sitten kaksi seuraavaa näppäintä.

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
| `Shift + CapsLock Space N` | Nimesi (kuten se annettiin käyttöönotossa)  |
| `Shift + CapsLock Space E` | Sähköpostisi (kuten se annettiin käyttöönotossa)  |

Voit lisätä lisää omiasi muokkaamalla tiedostoa `~/.XCompose` ja suorittamalla sitten päätteessä komennon `omarchy restart xcompose`, jotta muutokset tulevat käyttöön.
