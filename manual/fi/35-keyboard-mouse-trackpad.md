# Näppäimistö, hiiri, kosketuslevy

Näppäimistöasettelut ja syöttökielet valitaan Omarchy-valikosta (`Super + Space`) kohdasta _Setup > Keyboard_. Kaikki tarkempi, kuten näppäintoiston nopeus, osoittimen herkkyys, luonnollinen vieritys ja kosketuslevyeleet, asetetaan kohdasta _Setup > Input_, joka avaa syöttöasetuksesi editorissasi. Kaikki, mitä asetat siellä, korvaa Omarchyn oletusasetukset.

## Näppäimistöasettelut

Valitse asettelut, joilla kirjoitat, kuten englanti ja ranska, kohdasta _Setup > Keyboard > Keyboard Inputs_. Vaihtoehdot ovat samat, jotka asennusohjelma tarjosi. Kun valittuna on useampi kuin yksi, paina `Super + I` vaihtaaksesi niiden välillä ja `Super + Shift + I` mennäksesi takaisin, tai käytä yläpalkin oikealle puolelle ilmestyvää näppäimistöilmaisinta.

## Näppäimistön, hiiren ja kosketuslevyn hienosäätäminen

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

Näet [kaikki syöttöasetukset](https://wiki.hypr.land/Configuring/Basics/Variables/#input) Hyprlandin wikissä.

### Compose-näppäin

CapsLock toimii tavallisena Caps Lockina, ja `Shift + CapsLock` on compose-näppäin, näppäin, joka aloittaa [pikaemojit](10-hotkeys.md#quick-emojis) ja [muut täydennykset](10-hotkeys.md#quick-completions). Jos haluat mieluummin compose-näppäimen muualle, korvaa `omarchy:shift_caps_compose` kohdassa `kb_options`. Tämä esimerkiksi siirtää compose-näppäimen Right Altiin:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Altin käyttäminen Superina

Joillakin näppäimistöillä ei ole kätevää käyttää Windows- tai Cmd-näppäintä Superina. Voit vaihtaa sen Altiin tällä muutoksella:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funktionäppäimet

Kannettavan näppäimistön ylärivi lähettää oletuksena medianäppäimet (äänenvoimakkuus, kirkkaus jne.), ja `Fn`-näppäimen pitäminen pohjassa antaa F1-F12. `Fn + Esc` lukitsee sen toisin päin, kunnes painat sitä uudelleen.

Useimmat näppäimistöt muistavat lukituksen itse. ASUS-kannettavat ja Apple-tyyliset näppäimistöt jättävät sen Linuxille, joka käynnistää ne medianäppäimillä jokaisella käynnistyksellä. Saadaksesi ne käynnistymään sen sijaan F1-F12-näppäimillä, suorita `omarchy device keyboard toprow fnkeys` (ja `omarchy device keyboard toprow mediakeys` palataksesi takaisin). Joillakin kannettavilla muutos tulee voimaan uudelleenkäynnistyksen jälkeen. Apple Silicon -Macit säilyttävät oman asetuksensa.

## Kosketuslevyeleet

Pyyhkäise kosketuslevyllä liikkuaksesi työpöydällä:

| Ele | Toiminto |
| --- | --- |
| Kolme sormea vasemmalle / oikealle | Edellinen / seuraava työpöytä, mukaan lukien tyhjät |
| Kolme sormea ylös | AI-konsolin avaaminen/sulkeminen |
| Kolme sormea alas | Omarchy-valikon avaaminen |
| Neljä sormea vasemmalle / oikealle | Aktiivisen ikkunan siirtäminen edelliseen / seuraavaan työpöytään |
| Neljä sormea alas | Koko näytön tilan avaaminen/sulkeminen |

Muuttaaksesi eleen poista se käytöstä kohdassa _Setup > Input_ ennen kuin lisäät oman [kosketuslevyeleesi](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), koska Hyprland ei hyväksy kahta elettä samoilla sormilla ja samaan suuntaan:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Poistaaksesi kaikki Omarchyn eleet käytöstä aseta `omarchy_default_gestures = false` tiedoston `~/.config/hypr/hyprland.lua` yläosaan, ennen kuin Omarchyn oletusasetukset latautuvat.

Haptisella kosketuslevyllä varustetuissa Dell XPS -kannettavissa voit myös asettaa napsautuksen voimakkuuden alhaiseksi, keskitasoiseksi tai korkeaksi kohdassa _Trigger > Hardware > Touchpad Haptics_.

## Kirjoittaminen kiinaksi, japaniksi ja koreaksi

Näitä kieliä kirjoitetaan syöttömenetelmän kautta: kirjoitat äänteitä tai vetoja tavallisella näppäimistöllä, ja syöttömenetelmä muuntaa ne merkeiksi. Omarchy ottaa sellaisen käyttöön puolestasi ja antaa jokaiselle kielelle samat vaihtopikanäppäimet.

### Käyttöönotto

Valitse asennuksen yhteydessä Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) tai Hong Kong (Cangjie), kun asennusohjelma kysyy näppäimistöstäsi. Omarchy määrittää näppäimistön ja vastaavan syöttömenetelmän automaattisesti, myös offline-tilassa tapahtuvan ensimmäisen käynnistyksen asennuksen aikana.

| Asennusohjelman valinta | Syöttömenetelmä |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc US-näppäimistöasettelulla |
| Korean | Tavanomainen kaksiosainen Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, sen tavanomaisessa Zhuyin-asettelussa |
| Hong Kong (Cangjie) | Cangjie, Hongkongin merkkimuodoilla |

Lisää tai poista syöttömenetelmiä asennuksen jälkeen kohdasta _Setup > Keyboard > Input Methods_. Samoin kuin _Keyboard Inputs_, valitsin avautuu Omarchy-valikon sisälle nykyiset valintasi valittuina. Napsauta tai paina `Enter` vaihtaaksesi valinnan tilaa, ja jokainen muutos tulee voimaan heti. Syöttömenetelmän valinnan poistaminen poistaa sen kierrosta poistamatta sitä, ja näppäimistöasettelu pysyy käytettävissä.

Syöttökielen valitseminen ei muuta työpöydän kieltä. Päinvastoin, Japanese-, Korean- tai Chinese-valinta kohdassa _Setup > Region > Language_ lisää sen syöttömenetelmän, kun sinulla ei vielä ole sellaista.

### Vaihtaminen kirjoittamisen aikana

Kirjoittaminen alkaa latinalaisessa tilassa.

| Näppäin | Mitä se tekee |
| --- | --- |
| `Super + I` | Siirtyy seuraavaan syöttömenetelmään tai näppäimistöasetteluun |
| `Super + Shift + I` | Siirtyy takaisin, joten kolmen määritetyn menetelmän kanssa voit liikkua kahden naapurin välillä |
| Napauta `Shift` yksinään | Astuu ulos syöttömenetelmästä, kuten Pinyinista, latinalaisiin kirjaimiin ja takaisin seuraavalla napautuksella, niin kuin Sogou, Microsoft Pinyin ja macOS toimivat. `Shift` plus kirjain kirjoittaa silti ison kirjaimen. |
| 全角/半角 (japanilaiset näppäimistöt) | Japanilaisen syötön avaaminen/sulkeminen |
| 変換 / 無変換 (japanilaiset näppäimistöt) | Japanilaisen syötön kytkeminen päälle / pois |
| 한/영 (Korean) | Hangulin kytkeminen päälle ja pois |
| 한자 (Korean) | Muuntaa Hanjaksi |

Korean kanssa 한/영 ja 한자 toimivat riippumatta siitä, onko näppäimistössäsi niille omistetut näppäimet vai lähettääkö se niille Right Alt ja Right Ctrl, kuten monet kannettavat tekevät. Siksi Right Alt ja Right Ctrl eivät ole siellä pelkkiä muokkausnäppäimiä, ja sanelu kytketään sen sijaan näppäimillä `Alt + Space`.

Näppäimistöilmaisin ilmestyy yläpalkin oikealle puolelle, kun sinulla on useampi kuin yksi näppäimistöasettelu tai syöttömenetelmä. Napsauta sitä vaihtaaksesi syöttökieliä; Japanese näyttää hiraganalle あ. Jos sinulla on myös useampi näppäimistöasettelu, napsauta ilmaisinta hiiren oikealla painikkeella vaihtaaksesi niiden välillä.

Valitaksesi japanilaisten merkkivaihtoehtojen välillä vaihda Japaneseen, kirjoita sana, kuten `nihongo`, ja paina sitten `Space` kahdesti. Paina `Enter` hyväksyäksesi valintasi.

### Hyvä tietää

- Hangul-, Zhuyin- ja Cangjie-näppäimet pysyvät tavanomaisilla paikoillaan, vaikka kirjoittaisit latinalaisia kirjaimia Dvorakilla, Colemakilla tai AZERTYllä. Jos omasi eivät pysy, koska lisäsit Hangulin tai Chewingin Omarchyn vanhemmalla versiolla, poista sen valinta ja valitse se uudelleen kohdassa _Setup > Keyboard > Input Methods_ siirtääksesi sen näppäimet sinne. Omarchy jättää rauhaan moottorin, jolla jo kirjoitat.
- `Ctrl + Space` pysyy Tmuxin ja Herdrin käytettävissä, ja `Shift + CapsLock` pysyy compose-näppäimenä.
- `Super + I` toimii kaikkien jo käyttämiesi Fcitx-vaihtonäppäinten rinnalla, ja mukautetut vaihtonäppäimesi säilytetään. Voit ohittaa pikanäppäimen kohdassa _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy ja Array tulevat samassa paketissa kuin Cangjie ja näkyvät _Input Methods_ -valitsimessa.
- Syöttömenetelmät ja compose-näppäin toimivat molemmat joka istunnossa jo käynnissä olevalla [Fcitx5](https://fcitx-im.org/)-palvelulla. Asenna vaihtoehtoisia moottorin asetteluja tai näppäimiä varten sen asetustyökalu komennolla `omarchy pkg add fcitx5-configtool` ja käynnistä se terminaalista.

### Terminaalista

`omarchy setup keyboard` ja `omarchy setup input` avaavat samat valitsimet kuin valikko. Lisätäksesi yhden kielen suoraan käytä komentoa `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` tai `cangjie5`.
