# Näppäimistö, hiiri, kosketuslevy

Näppäimistöasettelut ja syöttökielet valitaan Omarchy-valikosta (`Super + Space`) kohdasta _Setup > Keyboard_. Kaikki tarkemmat asetukset, kuten näppäintoiston nopeus, osoittimen herkkyys, luonnollinen vieritys ja kosketuslevyn eleet, asetetaan kohdassa _Setup > Hardware > Input_, joka avaa syöttöasetuksesi editorissasi. Kaikki, mitä asetat siellä, korvaa Omarchyn oletusasetukset.

## Näppäimistöasettelut

Valitse asettelut, joilla kirjoitat, kuten English ja French, kohdassa _Setup > Keyboard > Layouts_. Vaihtoehdot ovat samat, jotka asennusohjelma tarjosi. Jos asetteluja on useampi kuin yksi, paina `Super + I` selataksesi niitä eteenpäin ja `Super + Shift + I` palataksesi takaisin, tai käytä näppäimistön ilmaisinta, joka näkyy yläpalkin oikealla puolella.

## Näppäimistön, hiiren ja kosketuslevyn hienosäätö

Hyprland antaa sinun määrittää kaikki syöttölaitteesi erittäin tarkasti. Voit muuttaa näppäintoiston yliääninopean nopeaksi tai asettaa kosketuslevyn käyttämään luonnollista vieritystä. Tässä on esimerkki siitä, mitä kohtaan _Setup > Hardware > Input_ kannattaa laittaa:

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

Näet [kaikki syöttöasetukset](https://wiki.hypr.land/Configuring/Basics/Variables/#input) Hyprlandin wikissä.

### Compose-näppäin

CapsLock toimii normaalina Caps Lockina, ja `Shift + CapsLock` on compose-näppäin, näppäin, joka aloittaa [pikaemojit](10-hotkeys.md#quick-emojis) ja [muut täydennykset](10-hotkeys.md#quick-completions). Jos haluat compose-näppäimen mieluummin muualle, korvaa `omarchy:shift_caps_compose` kohdassa `kb_options`. Tämä siirtää compose-näppäimen esimerkiksi Right Altiin:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Altin käyttäminen Superina

Joillakin näppäimistöillä Windows- tai Cmd-näppäimen käyttäminen Superina ei ole kätevää. Voit vaihtaa sen Altin kanssa tällä muutoksella:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Toimintonäppäimet

Kannettavan näppäimistön ylärivi lähettää oletuksena medianäppäimet (äänenvoimakkuus, kirkkaus ja niin edelleen), ja `Fn`-näppäintä pohjassa pitämällä saat F1-F12. `Fn + Esc` lukitsee sen toisin päin, kunnes painat sitä uudelleen.

Useimmat näppäimistöt muistavat lukituksen itse. ASUS-kannettavat ja Apple-tyyliset näppäimistöt jättävät sen Linuxille, joka käynnistää ne medianäppäimillä jokaisella käynnistyksellä. Jos haluat niiden käynnistyvän sen sijaan F1-F12-näppäimillä, suorita `omarchy device keyboard toprow fnkeys` (ja `omarchy device keyboard toprow mediakeys` palataksesi takaisin). Joillakin kannettavilla se tulee voimaan uudelleenkäynnistyksen jälkeen. Apple Silicon -Maceilla on oma asetuksensa.

## Kosketuslevyn eleet

Sipaise kosketuslevyä liikkuaksesi työpöydällä:

| Ele | Toiminto |
| --- | --- |
| Kolme sormea vasemmalle / oikealle | Edellinen / seuraava työtila, myös tyhjät |
| Kolme sormea ylös | Näytä / piilota AI-konsoli |
| Kolme sormea alas | Avaa Omarchy-valikko |
| Neljä sormea vasemmalle / oikealle | Siirrä aktiivinen ikkuna edelliseen / seuraavaan työtilaan |
| Neljä sormea alas | Näytä / piilota koko näyttö |

Jos haluat muuttaa jotakin elettä, poista se käytöstä kohdassa _Setup > Hardware > Input_, ennen kuin lisäät oman [kosketuslevyeleesi](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), koska Hyprland ei hyväksy kahta elettä samoilla sormilla ja samaan suuntaan:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Jos haluat poistaa kaikki Omarchyn eleet käytöstä, aseta `omarchy_default_gestures = false` tiedoston `~/.config/hypr/hyprland.lua` alkupuolelle, ennen kuin Omarchyn oletusasetukset latautuvat.

Dell XPS -kannettavissa, joissa on haptinen kosketuslevy, voit myös asettaa klikkauksen voimakkuuden matalaksi, keskitasoiseksi tai korkeaksi kohdassa _Trigger > Hardware > Touchpad Haptics_.

## Kirjoittaminen kiinaksi, japaniksi ja koreaksi

Näitä kieliä kirjoitetaan syöttömenetelmän avulla: kirjoitat äänteitä tai vetoja tavallisella näppäimistöllä, ja syöttömenetelmä muuttaa ne merkeiksi. Omarchy määrittää sellaisen puolestasi ja antaa jokaiselle kielelle samat vaihtopikanäppäimet.

### Käyttöönotto

Valitse asennuksen yhteydessä Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) tai Hong Kong (Cangjie), kun asennusohjelma kysyy näppäimistöäsi. Omarchy määrittää näppäimistön ja vastaavan syöttömenetelmän automaattisesti, myös offline-tilassa tapahtuvan ensimmäisen käynnistyksen määrityksen aikana.

| Asennusohjelman valinta | Syöttömenetelmä |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc US-näppäimistöasettelulla |
| Korean | Tavallinen kaksiosainen Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing tavallisessa Zhuyin-asettelussaan |
| Hong Kong (Cangjie) | Cangjie Hongkongin merkkimuodoilla |

Asennuksen jälkeen voit lisätä tai poistaa syöttömenetelmiä kohdassa _Setup > Keyboard > Input Methods_. Kuten _Layouts_, valitsin avautuu Omarchy-valikon sisällä, ja nykyiset valintasi on merkitty valituiksi. Napsauta tai paina `Enter` vaihtaaksesi valinnan, ja jokainen muutos tulee voimaan heti. Syöttömenetelmän valinnan poistaminen poistaa sen kierrosta poistamatta sen asennusta, ja näppäimistöasettelu jää saataville.

Syöttökielen valitseminen ei muuta työpöydän kieltä. Toisin päin valinta Japanese, Korean tai Chinese kohdassa _Setup > Region > Language_ lisää sen syöttömenetelmän, jos sinulla ei vielä ole sellaista.

### Vaihtaminen kirjoittaessasi

Kirjoittaminen alkaa latinalaisessa tilassa.

| Näppäin | Mitä se tekee |
| --- | --- |
| `Super + I` | Siirtyy seuraavaan syöttömenetelmään tai näppäimistöasetteluun |
| `Super + Shift + I` | Siirtyy taaksepäin, joten kolmen määritetyn vaihtoehdon tapauksessa voit liikkua kahden naapurin välillä |
| Pelkän `Shift`-näppäimen napauttaminen | Astuu ulos Pinyin-kaltaisesta syöttömenetelmästä latinalaisiin kirjaimiin ja takaisin seuraavalla napautuksella, samalla tavalla kuin Sogou, Microsoft Pinyin ja macOS toimivat. `Shift` ja kirjain kirjoittavat silti ison kirjaimen. |
| 全角/半角 (japanilaiset näppäimistöt) | Vaihtaa japanin syötön päälle / pois |
| 変換 / 無変換 (japanilaiset näppäimistöt) | Kytkee japanin syötön päälle / pois |
| 한/영 (korea) | Kytkee Hangulin päälle ja pois |
| 한자 (korea) | Muuntaa Hanjaksi |

Korean kanssa 한/영 ja 한자 toimivat riippumatta siitä, onko näppäimistössäsi erilliset näppäimet vai lähettääkö se niiden sijaan Right Alt ja Right Ctrl, kuten monet kannettavat tekevät. Right Alt ja Right Ctrl eivät siis ole siellä pelkkiä muokkausnäppäimiä, ja sanelu vaihtuu sen sijaan näppäimillä `Alt + Space`.

Näppäimistön ilmaisin ilmestyy yläpalkin oikealle puolelle, kun sinulla on useampi kuin yksi näppäimistöasettelu tai syöttömenetelmä. Napsauta sitä vaihtaaksesi syöttökieliä; japani näyttää あ hiraganalle. Jos sinulla on myös useita näppäimistöasetteluja, napsauta ilmaisinta hiiren oikealla painikkeella selataksesi niitä.

Valitaksesi japanilaisten merkkivaihtoehtojen välillä vaihda japaniin, kirjoita sana, kuten `nihongo`, ja paina sitten `Space` kahdesti. Hyväksy valintasi painamalla `Enter`.

### Hyvä tietää

- Hangul-, Zhuyin- ja Cangjie-näppäimet pysyvät vakioasemissaan, vaikka kirjoittaisit latinalaisia kirjaimia Dvorakilla, Colemakilla tai AZERTYlla. Jos omasi eivät pysy, koska lisäsit Hangulin tai Chewingin Omarchyn vanhemmalla versiolla, poista sen valinta ja valitse se uudelleen kohdassa _Setup > Keyboard > Input Methods_, jotta sen näppäimet siirtyvät sinne. Omarchy jättää moottorin, jolla jo kirjoitat, rauhaan.
- `Ctrl + Space` pysyy käytettävissä Tmuxille ja Herdrille, ja `Shift + CapsLock` pysyy compose-näppäimenä.
- `Super + I` toimii kaikkien jo käyttämiesi Fcitx-vaihtonäppäinten rinnalla, ja mukautetut vaihtonäppäimesi säilyvät. Voit ohittaa pikanäppäimen kohdassa _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy ja Array tulevat samassa paketissa kuin Cangjie, ja ne näkyvät _Input Methods_ -valitsimessa.
- Sekä syöttömenetelmät että compose-näppäin toimivat [Fcitx5](https://fcitx-im.org/)-palvelulla, joka on jo käynnissä jokaisessa istunnossa. Jos haluat käyttää vaihtoehtoisia moottorin asetteluja tai näppäimiä, asenna sen asetustyökalu komennolla `omarchy pkg add fcitx5-configtool` ja käynnistä se terminaalista.

### Terminaalista

`omarchy setup keyboard` ja `omarchy setup input` avaavat samat valitsimet kuin valikko. Lisää yksi kieli suoraan käyttämällä komentoa `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` tai `cangjie5`.
