# Klaviatuur, hiir, puuteplaat

Klaviatuuripaigutused ja sisestuskeeled valitakse Omarchy menüüst (`Super + Space`), jaotisest _Seadistus > Klaviatuur_. Kõik peenem, nagu klahvivajutuse korduskiirus, kursori tundlikkus, loomulik kerimine ja puuteplaadi žestid, määratakse jaotises _Seadistus > Riistvara > Sisend_, mis avab sisendiseaded sinu redaktoris. Kõik, mis sa seal määrad, asendab Omarchy vaikeseaded.

## Klaviatuuripaigutused

Vali paigutused, millega kirjutad, näiteks inglise ja prantsuse keel, jaotisest _Seadistus > Klaviatuur > Paigutused_. Valikud on samad, mida paigaldaja pakkus. Kui paigutusi on rohkem kui üks, vajuta nende vahel edasi liikumiseks `Super + I` ja tagasi liikumiseks `Super + Shift + I` või kasuta klaviatuuriindikaatorit, mis ilmub ülariba paremasse serva.

## Klaviatuuri, hiire ja puuteplaadi häälestamine

Hyprland võimaldab kõiki sisendeid väga üksikasjalikult seadistada. Saad muuta klahvivajutuse korduse ülehelikiiruseks või panna puuteplaadi kasutama loomulikku kerimist. Siin on näide sellest, mida panna jaotisse _Seadistus > Riistvara > Sisend_:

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

Hyprlandi vikis saad [vaadata kõiki sisendivalikuid](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Koosteklahv

CapsLock töötab tavalise Caps Lockina ja `Shift + CapsLock` on koosteklahv, klahv, mis käivitab [kiiremotikonid](10-hotkeys.md#quick-emojis) ja [muud täiendused](10-hotkeys.md#quick-completions). Kui eelistad koosteklahvi mujale, asenda `kb_options`is `omarchy:shift_caps_compose`. Näiteks liigutab see koosteklahvi klahvile Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alti kasutamine Superina

Mõnel klaviatuuril pole Windowsi või Cmd klahvi Superina kasutada mugav. Saad selle selle muudatusega Altiga vahetada:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funktsiooniklahvid

Sülearvuti klaviatuuri ülemine rida saadab vaikimisi meediaklahve (helitugevus, heledus jne) ja `Fn` all hoidmine annab klahvid F1-F12. `Fn + Esc` lukustab selle teistpidi, kuni vajutad seda uuesti.

Enamik klaviatuure jätab selle luku ise meelde. ASUSi sülearvutid ja Apple'i stiilis klaviatuurid jätavad selle Linuxi hooleks, mis käivitab need igal alglaadimisel meediaklahvidega. Et need käivituksid hoopis klahvidega F1-F12, käivita `omarchy device keyboard toprow fnkeys` (ja tagasiminemiseks `omarchy device keyboard toprow mediakeys`). Mõnel sülearvutil jõustub see pärast taaskäivitust. Apple Siliconiga Macid säilitavad oma seade.

## Puuteplaadi žestid

Pühka puuteplaadil, et töölaual ringi liikuda:

| Žest | Toiming |
| --- | --- |
| Kolm sõrme vasakule / paremale | Eelmine / järgmine tööala, sealhulgas tühjad |
| Kolm sõrme üles | AI-konsooli sisse-/väljalülitamine |
| Kolm sõrme alla | Ava Omarchy menüü |
| Neli sõrme vasakule / paremale | Liiguta aktiivne aken eelmisele / järgmisele tööalale |
| Neli sõrme alla | Täisekraani sisse-/väljalülitamine |

Ühe muutmiseks tühista see jaotises _Seadistus > Riistvara > Sisend_, enne kui lisad oma [puuteplaadi žesti](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), sest Hyprland ei võta vastu kahte žesti samade sõrmede ja suunaga:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Kõigi Omarchy žestide väljalülitamiseks määra `omarchy_default_gestures = false` faili `~/.config/hypr/hyprland.lua` ülaosa lähedale, enne kui Omarchy vaikeseaded laaditakse.

Haptilise puuteplaadiga Dell XPS sülearvutitel saad klõpsu tugevuse määrata ka madalaks, keskmiseks või kõrgeks jaotises _Trigger > Hardware > Touchpad Haptics_.

## Hiina, jaapani ja korea keeles kirjutamine

Neid keeli kirjutatakse sisestusmeetodi kaudu: kirjutad tavalisel klaviatuuril häälikuid või tõmbeid ja sisestusmeetod muudab need märkideks. Omarchy seadistab selle sinu eest ja annab igale keelele samad vahetamise kiirklahvid.

### Seadistamine

Paigaldamisel vali jaapani, korea, hiina (lihtsustatud, Pinyin), Taiwani (Zhuyin) või Hongkongi (Cangjie) keel, kui paigaldaja küsib sinu klaviatuuri kohta. Omarchy seadistab klaviatuuri ja sobiva sisestusmeetodi automaatselt, sealhulgas võrguühenduseta esmakäivituse seadistuse ajal.

| Paigaldaja valik | Sisestusmeetod |
| --- | --- |
| Jaapani keel | Mozc |
| Jaapani keel (US keyboard) | Mozc koos US keyboard paigutusega |
| Korea keel | Standardne kahese komplektiga Hangul |
| Hiina keel (lihtsustatud, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, selle standardses Zhuyini paigutuses |
| Hongkong (Cangjie) | Cangjie, Hongkongi märgivormidega |

Pärast paigaldamist lisa või eemalda sisestusmeetodeid jaotises _Seadistus > Klaviatuur > Sisestusmeetodid_. Nagu _Paigutused_, avaneb valija Omarchy menüüs ja sinu praegused valikud on märgitud. Klõpsa või vajuta valiku sisse-/väljalülitamiseks `Enter` ja iga muudatus rakendub kohe. Sisestusmeetodi valiku tühistamine eemaldab selle tsüklist ilma seda desinstallimata ja klaviatuuripaigutus jääb kättesaadavaks.

Sisestuskeele valimine ei muuda töölaua keelt. Vastupidi, jaapani, korea või hiina keele valimine jaotises _Seadistus > Piirkond > Keel_ lisab selle sisestusmeetodi, kui sul seda veel pole.

### Kirjutamise ajal vahetamine

Kirjutamine algab ladina režiimis.

| Klahv | Mida see teeb |
| --- | --- |
| `Super + I` | Liigub järgmise sisestusmeetodi või klaviatuuripaigutuse juurde |
| `Super + Shift + I` | Liigub tagasi, nii et kolme seadistatu korral saad liikuda kahe naabri vahel |
| Vajuta üksi klahvi `Shift` | Astub sisestusmeetodist nagu Pinyin välja ladina tähtede juurde ja järgmisel vajutusel tagasi, nii nagu töötavad Sogou, Microsoft Pinyin ja macOS. `Shift` koos tähega kirjutab ikka suurtähe. |
| 全角/半角 (jaapani klaviatuurid) | Lülitab jaapani sisestuse sisse või välja |
| 変換 / 無変換 (jaapani klaviatuurid) | Lülitab jaapani sisestuse sisse / välja |
| 한/영 (korea keel) | Lülitab Hanguli sisse ja välja |
| 한자 (korea keel) | Teisendab Hanjaks |

Korea keele puhul töötavad 한/영 ja 한자 olenemata sellest, kas sinu klaviatuuril on spetsiaalsed klahvid või saadab see nende asemel klahve Right Alt ja Right Ctrl, nagu paljud sülearvutid teevad. Nii et Right Alt ja Right Ctrl pole seal tavalised muuteklahvid ja dikteerimine lülitub hoopis klahvidega `Alt + Space`.

Klaviatuuriindikaator ilmub ülariba paremasse serva, kui sul on rohkem kui üks klaviatuuripaigutus või sisestusmeetod. Klõpsa seda sisestuskeelte vahetamiseks; jaapani keel kuvab hiragana jaoks あ. Kui sul on ka mitu klaviatuuripaigutust, paremklõpsa indikaatorit nende vahel liikumiseks.

Jaapani märgivalikute vahel valimiseks lülitu jaapani keelele, kirjuta sõna, näiteks `nihongo`, ja vajuta siis kaks korda `Space`. Valiku kinnitamiseks vajuta `Enter`.

### Hea teada

- Hanguli, Zhuyini ja Cangjie klahvid püsivad oma standardsetel kohtadel ka siis, kui kirjutad ladina tähti paigutustega Dvorak, Colemak või AZERTY. Kui sinu omad ei püsi, sest lisasid Hanguli või Chewingu Omarchy vanemas versioonis, tühista selle valik ja vali see uuesti jaotises _Seadistus > Klaviatuur > Sisestusmeetodid_, et selle klahvid sinna liigutada. Omarchy jätab mootori, millega sa juba kirjutad, rahule.
- `Ctrl + Space` jääb Tmuxi ja Herdri jaoks kättesaadavaks ja `Shift + CapsLock` jääb koosteklahviks.
- `Super + I` töötab koos kõigi Fcitx vahetamisklahvidega, mida juba kasutad, ja sinu kohandatud vahetamisklahvid säilivad. Saad kiirklahvi alistada jaotises _Seadistus > Klaviatuur > Klahviseosed_.
- Quick, Boshiamy ja Array on samas paketis kui Cangjie ja ilmuvad _Sisestusmeetodite_ valijas.
- Nii sisestusmeetodid kui ka koosteklahv töötavad [Fcitx5](https://fcitx-im.org/) teenusel, mis juba töötab igas seansis. Alternatiivsete mootoripaigutuste või klahvide jaoks paigalda selle seadistustööriist käsuga `omarchy pkg add fcitx5-configtool` ja käivita see terminalist.

### Terminalist

`omarchy setup keyboard` ja `omarchy setup input` avavad samad valijad mis menüü. Ühe keele otse lisamiseks kasuta käsku `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` või `cangjie5`.
