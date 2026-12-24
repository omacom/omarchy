# Näppäimistö, hiiri, kosketuslevy

Näppäimistöasettelut ja syöttökielet valitaan Omarchy-valikosta (`Super + Space`) kohdasta _Setup > Keyboard_. Kaikki tarkemmat asetukset, kuten näppäintoiston nopeus, osoittimen herkkyys, luonnollinen vieritys ja kosketuslevyn eleet, asetetaan kohdassa _Setup > Input_, joka avaa syöttöasetuksesi editorissasi. Kaikki, mitä asetat siellä, korvaa Omarchyn oletusasetukset.

## Näppäimistöasettelut

Valitse asettelut, joilla kirjoitat, kuten englanti ja ranska, kohdasta _Setup > Keyboard > Layouts_. Vaihtoehdot ovat samat, jotka asennusohjelma tarjosi. Kun asetteluja on useampi kuin yksi, paina `Super + I` siirtyäksesi niiden välillä ja `Super + Shift + I` palataksesi takaisin, tai käytä näppäimistön ilmaisinta, joka näkyy yläpalkin oikealla puolella.

## Näppäimistön, hiiren ja kosketuslevyn hienosäätö

Hyprland antaa sinun määrittää kaikki syöttölaitteesi erittäin yksityiskohtaisesti. Voit muuttaa näppäintoiston yliäänennopeaksi tai saada kosketuslevyn käyttämään luonnollista vieritystä. Tässä on esimerkki siitä, mitä voit laittaa kohtaan _Setup > Input_:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Voit [katsoa kaikki syöttöasetukset](https://wiki.hypr.land/Configuring/Basics/Variables/#input) Hyprlandin wikistä.

### Yhdistelmänäppäin

CapsLock toimii normaalina Caps Lockina, ja `Shift + CapsLock` on yhdistelmänäppäin, näppäin, joka aloittaa [pikaemojit](10-hotkeys.md#quick-emojis) ja [muut täydennykset](10-hotkeys.md#quick-completions). Jos haluat yhdistelmänäppäimen mieluummin muualle, korvaa `omarchy:shift_caps_compose` kohdassa `kb_options`. Esimerkiksi tämä siirtää yhdistelmänäppäimen Right Alt -näppäimeen:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Altin käyttäminen Superina

Joillakin näppäimistöillä Windows- tai Cmd-näppäimen käyttäminen Superina ei ole kätevää. Voit vaihtaa sen Altin kanssa tekemällä tämän muutoksen:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Toimintonäppäimet

Kannettavan näppäimistön ylärivi lähettää oletuksena medianäppäimet (äänenvoimakkuus, kirkkaus ja niin edelleen), ja `Fn`-näppäimen pitäminen painettuna antaa F1-F12. `Fn + Esc` lukitsee sen toisin päin, kunnes painat sitä uudelleen.

Useimmat näppäimistöt muistavat lukituksen itse. ASUS-kannettavat ja Apple-tyyliset näppäimistöt jättävät sen Linuxille, joka käynnistää ne medianäppäimillä joka käynnistyksellä. Jotta ne käynnistyvät sen sijaan F1-F12-näppäimillä, suorita `omarchy device keyboard toprow fnkeys` (ja `omarchy device keyboard toprow mediakeys` palataksesi takaisin). Joillakin kannettavilla se tulee voimaan uudelleenkäynnistyksen jälkeen. Apple Silicon -Macit säilyttävät oman asetuksensa.

## Kosketuslevyn eleet

Pyyhkäise kosketuslevyllä liikkuaksesi työpöydällä:

| Ele | Toiminto |
| --- | --- |
| Kolme sormea vasemmalle / oikealle | Edellinen / seuraava työtila, tyhjät mukaan lukien |
| Kolme sormea ylös | Vaihda tekoälykonsolin näkyvyyttä |
| Kolme sormea alas | Avaa Omarchy-valikko |
| Neljä sormea vasemmalle / oikealle | Siirrä aktiivinen ikkuna edelliseen / seuraavaan työtilaan |
| Neljä sormea alas | Vaihda koko näytön tilaa |

Jos haluat muuttaa jotakin niistä, poista se käytöstä kohdassa _Setup > Input_ ennen kuin lisäät oman [kosketuslevyeleesi](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), koska Hyprland ei hyväksy kahta elettä samoilla sormilla ja samaan suuntaan:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Jos haluat poistaa kaikki Omarchyn eleet käytöstä, aseta `omarchy_default_gestures = false` tiedoston `~/.config/hypr/hyprland.lua` yläosaan, ennen kuin Omarchyn oletusasetukset latautuvat.

Dell XPS -kannettavissa, joissa on haptinen kosketuslevy, voit myös asettaa napsautuksen voimakkuuden alhaiseksi, keskitasoiseksi tai korkeaksi kohdassa _Trigger > Hardware > Touchpad Haptics_.

## Kiinan, japanin ja korean kirjoittaminen

Nämä kielet kirjoitetaan syöttömenetelmän kautta: kirjoitat äänteitä tai vetoja tavallisella näppäimistöllä, ja syöttömenetelmä muuttaa ne merkeiksi. Omarchy määrittää sellaisen sinulle ja antaa jokaiselle kielelle samat vaihtopikanäppäimet.

### Käyttöönotto

Valitse asennuksen yhteydessä japani, korea, kiina (yksinkertaistettu, Pinyin), Taiwan (Zhuyin) tai Hongkong (Cangjie), kun asennusohjelma kysyy näppäimistöäsi. Omarchy määrittää näppäimistön ja sopivan syöttömenetelmän automaattisesti, myös offline-tilassa tapahtuvan ensikäynnistyksen määrityksen aikana.

| Asennusohjelman valinta | Syöttömenetelmä |
| --- | --- |
| Japani | Mozc |
| Japani (US-näppäimistö) | Mozc US-näppäimistöasettelulla |
| Korea | Tavallinen kaksiosainen Hangul |
| Kiina (yksinkertaistettu, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing sen tavallisessa Zhuyin-asettelussa |
| Hongkong (Cangjie) | Cangjie Hongkongin merkkimuodoilla |

Asennuksen jälkeen voit lisätä tai poistaa syöttömenetelmiä kohdassa _Setup > Keyboard > Input Methods_. Kuten _Layouts_, valitsin avautuu Omarchy-valikon sisällä niin, että nykyiset valintasi on merkitty valituiksi. Napsauta tai paina `Enter` vaihtaaksesi valinnan, ja jokainen muutos tulee voimaan välittömästi. Syöttömenetelmän valinnan poistaminen poistaa sen kierrosta poistamatta sitä, ja näppäimistöasettelu pysyy käytettävissä.

Syöttökielen valitseminen ei muuta työpöydän kieltä. Toisin päin: japanin, korean tai kiinan valitseminen kohdassa _Setup > Region > Language_ lisää sen syöttömenetelmän, kun sinulla ei vielä ole sellaista.

### Vaihtaminen kirjoittamisen aikana

Kirjoittaminen alkaa latinalaisessa tilassa.

| Näppäin | Mitä se tekee |
| --- | --- |
| `Super + I` | Siirtyy seuraavaan syöttömenetelmään tai näppäimistöasetteluun |
| `Super + Shift + I` | Siirtyy takaisin, joten kolmen määritetyn vaihtoehdon avulla voit liikkua kahden naapurin välillä |
| Paina pelkkää `Shift`-näppäintä | Astuu ulos syöttömenetelmästä, kuten Pinyinista, latinalaisiin kirjaimiin ja takaisin seuraavalla painalluksella samalla tavalla kuin Sogou, Microsoft Pinyin ja macOS toimivat. `Shift` plus kirjain kirjoittaa silti ison kirjaimen. |
| 全角/半角 (japanilaiset näppäimistöt) | Vaihtaa japanin syötön päälle ja pois |
| 変換 / 無変換 (japanilaiset näppäimistöt) | Ottaa japanin syötön käyttöön / poistaa sen käytöstä |
| 한/영 (korea) | Ottaa Hangulin käyttöön ja poistaa sen käytöstä |
| 한자 (korea) | Muuntaa Hanjaksi |

Korean kanssa 한/영 ja 한자 toimivat riippumatta siitä, onko näppäimistössäsi niille omistetut näppäimet vai lähettääkö se niille Right Alt- ja Right Ctrl -näppäimiä, kuten monet kannettavat tekevät. Siksi Right Alt ja Right Ctrl eivät ole siellä tavallisia muokkausnäppäimiä, ja sanelu vaihtuu sen sijaan näppäimillä `Alt + Space`.

Näppäimistön ilmaisin näkyy yläpalkin oikealla puolella, kun sinulla on useampi kuin yksi näppäimistöasettelu tai syöttömenetelmä. Napsauta sitä vaihtaaksesi syöttökieliä; japani näyttää hiraganalle あ. Jos sinulla on myös useita näppäimistöasetteluja, napsauta ilmaisinta hiiren oikealla painikkeella vaihtaaksesi niiden välillä.

Valitaksesi japanilaisten merkkivaihtoehtojen välillä vaihda japaniin, kirjoita sana, kuten `nihongo`, ja paina sitten `Space` kahdesti. Paina `Enter` hyväksyäksesi valintasi.

### Hyvä tietää

- Hangulin, Zhuyinin ja Cangjien näppäimet pysyvät vakioasemissaan, vaikka kirjoittaisit latinalaisia kirjaimia Dvorakilla, Colemakilla tai AZERTYllä. Jos omasi eivät pysy, koska lisäsit Hangulin tai Chewingin Omarchyn vanhemmalla versiolla, poista sen valinta ja valitse se uudelleen kohdassa _Setup > Keyboard > Input Methods_ siirtääksesi sen näppäimet sinne. Omarchy jättää moottorin, jolla jo kirjoitat, rauhaan.
- `Ctrl + Space` pysyy käytettävissä Tmuxille ja Herdrille, ja `Shift + CapsLock` pysyy yhdistelmänäppäimenä.
- `Super + I` toimii kaikkien jo käyttämiesi Fcitx-vaihtonäppäinten rinnalla, ja mukautetut vaihtonäppäimesi säilytetään. Voit ohittaa pikanäppäimen kohdassa _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy ja Array tulevat samassa paketissa kuin Cangjie ja näkyvät _Input Methods_ -valitsimessa.
- Syöttömenetelmät ja yhdistelmänäppäin toimivat molemmat [Fcitx5](https://fcitx-im.org/)-palvelulla, joka on jo käynnissä jokaisessa istunnossa. Vaihtoehtoisia moottorin asetteluja tai näppäimiä varten asenna sen asetustyökalu komennolla `omarchy pkg add fcitx5-configtool` ja käynnistä se päätteestä.

### Päätteestä

`omarchy setup keyboard` ja `omarchy setup input` avaavat samat valitsimet kuin valikko. Lisätäksesi yhden kielen suoraan käytä komentoa `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` tai `cangjie5`.
