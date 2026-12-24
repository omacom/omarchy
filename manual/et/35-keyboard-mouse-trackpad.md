# Klaviatuur, hiir ja puuteplaat

Klaviatuuripaigutused ja sisestuskeeled valitakse Omarchy menüüst (`Super + Space`), _Setup > Keyboard_ alt. Kõik peenem, nagu klahvivajutuse korduskiirus, kursori tundlikkus, loomulik kerimine ja puuteplaadi žestid, seatakse _Setup > Input_ alt, mis avab sinu sisestusseaded sinu redaktoris. Kõik, mis sa seal sead, asendab Omarchy vaikeseaded.

## Klaviatuuripaigutused

Vali paigutused, millega sa trükid, näiteks inglise ja prantsuse keel, _Setup > Keyboard > Layouts_ alt. Valikud on samad, mida paigaldaja pakkus. Kui sul on rohkem kui üks, vajuta `Super + I`, et nende vahel edasi liikuda, ja `Super + Shift + I`, et tagasi minna, või kasuta klaviatuurinäidikut, mis ilmub ülemise riba paremasse serva.

## Klaviatuuri, hiire ja puuteplaadi häälestamine

Hyprland võimaldab sul kõiki oma sisendeid väga üksikasjalikult seadistada. Saad muuta klaviatuuri korduse ülehelikiiruseliselt kiireks või panna puuteplaadi kasutama loomulikku kerimist. Siin on näide sellest, mida _Setup > Input_ alla panna:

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

Hyprlandi wikis [näed kõiki sisestusvalikuid](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Koosteklahv

CapsLock töötab tavalise Caps Lockina ja `Shift + CapsLock` on koosteklahv, klahv, mis käivitab [kiired emotikonid](10-hotkeys.md#quick-emojis) ja [muud täiendused](10-hotkeys.md#quick-completions). Kui eelistad koosteklahvi mujale, asenda `kb_options` valikus `omarchy:shift_caps_compose`. Näiteks liigutab see koosteklahvi paremale Alt-klahvile:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt-klahvi kasutamine Super-klahvina

Mõnel klaviatuuril pole Windowsi- või Cmd-klahvi Super-klahvina kasutada mugav. Saad selle Alt-klahviga vahetada selle muudatusega:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funktsiooniklahvid

Sülearvuti klaviatuuri ülemine rida saadab vaikimisi meediaklahve (helitugevus, heledus jne) ja `Fn` all hoidmine annab F1-F12. `Fn + Esc` lukustab selle teistpidi, kuni vajutad seda uuesti.

Enamik klaviatuure mäletab seda lukku ise. ASUSi sülearvutid ja Apple'i stiilis klaviatuurid jätavad selle Linuxi hooleks, mis käivitab need igal alglaadimisel meediaklahvidel. Et need käivituksid hoopis F1-F12 peal, käivita `omarchy device keyboard toprow fnkeys` (ja tagasi minemiseks `omarchy device keyboard toprow mediakeys`). Mõnel sülearvutil jõustub see pärast taaskäivitust. Apple Siliconiga Macid säilitavad oma seade.

## Puuteplaadi žestid

Libista puuteplaadil, et töölaual ringi liikuda:

| Žest | Toiming |
| --- | --- |
| Kolm sõrme vasakule / paremale | Eelmine / järgmine tööala, kaasa arvatud tühjad |
| Kolm sõrme üles | Lülita AI konsool sisse/välja |
| Kolm sõrme alla | Ava Omarchy menüü |
| Neli sõrme vasakule / paremale | Liiguta aktiivne aken eelmisele / järgmisele tööalale |
| Neli sõrme alla | Lülita täisekraan sisse/välja |

Ühe muutmiseks tühista see _Setup > Input_ all enne oma [puuteplaadi žesti](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) lisamist, sest Hyprland ei võta kahte žesti samade sõrmede ja suunaga:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Kõigi Omarchy žestide väljalülitamiseks sea `omarchy_default_gestures = false` faili `~/.config/hypr/hyprland.lua` ülaosa lähedale, enne kui Omarchy vaikeseaded laaditakse.

Dell XPS sülearvutitel haptilise puuteplaadiga saad klõpsu tugevuseks seada ka low, mid või high _Trigger > Hardware > Touchpad Haptics_ all.

## Hiina, jaapani ja korea keeles trükkimine

Neid keeli trükitakse sisestusmeetodi kaudu: trükid tavalisel klaviatuuril helisid või tõmbeid ja sisestusmeetod muudab need märkideks. Omarchy seab ühe sinu jaoks üles ja annab igale keelele samad vahetamise kiirklahvid.

### Selle üles seadmine

Paigaldamisel vali jaapani, korea, hiina (lihtsustatud, Pinyin), Taiwani (Zhuyin) või Hongkongi (Cangjie), kui paigaldaja küsib sinu klaviatuuri kohta. Omarchy seadistab klaviatuuri ja sobiva sisestusmeetodi automaatselt, kaasa arvatud võrguühenduseta esmakäivituse seadistuse ajal.

| Paigaldaja valik | Sisestusmeetod |
| --- | --- |
| Jaapani | Mozc |
| Jaapani (US keyboard) | Mozc USA klaviatuuripaigutusega |
| Korea | Standardne kahekomplektiline Hangul |
| Hiina (lihtsustatud, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, selle standardses Zhuyini paigutuses |
| Hongkong (Cangjie) | Cangjie, Hongkongi märgikujudega |

Pärast paigaldamist lisa või eemalda sisestusmeetodeid _Setup > Keyboard > Input Methods_ alt. Nagu _Layouts_, avaneb valija Omarchy menüü sees nii, et sinu praegused valikud on märgistatud. Klõpsa või vajuta `Enter`, et valikut sisse/välja lülitada, ja iga muudatus rakendub kohe. Sisestusmeetodi valiku tühistamine eemaldab selle tsüklist ilma seda desinstallimata ja klaviatuuripaigutus jääb endiselt kättesaadavaks.

Sisestuskeele valimine ei muuda töölaua keelt. Vastupidi, jaapani, korea või hiina keele valimine _Setup > Region > Language_ alt lisab selle sisestusmeetodi, kui sul veel ühtegi pole.

### Trükkimise ajal vahetamine

Trükkimine algab ladina režiimis.

| Klahv | Mida see teeb |
| --- | --- |
| `Super + I` | Liigub järgmisele sisestusmeetodile või klaviatuuripaigutusele |
| `Super + Shift + I` | Liigub tagasi, nii et kolme seadistatu korral saad kahe naabri vahel liikuda |
| Vajuta `Shift` eraldi | Astub sisestusmeetodist nagu Pinyin ladina tähtede juurde välja ja järgmisel vajutusel tagasi, nii nagu Sogou, Microsoft Pinyin ja macOS töötavad. `Shift` koos tähega trükib ikka suurtähe. |
| 全角/半角 (jaapani klaviatuurid) | Lülitab jaapani sisestuse sisse/välja |
| 変換 / 無変換 (jaapani klaviatuurid) | Lülitab jaapani sisestuse sisse / välja |
| 한/영 (Korean) | Lülitab Hanguli sisse ja välja |
| 한자 (Korean) | Teisendab Hanja märkideks |

Korea keele puhul töötavad 한/영 ja 한자 olenemata sellest, kas sinu klaviatuuril on eraldi klahvid või saadab see nende jaoks Right Alt ja Right Ctrl, nagu paljud sülearvutid teevad. Nii et Right Alt ja Right Ctrl pole seal tavalised modifikaatorid ja dikteerimine lülitub hoopis `Alt + Space` abil.

Klaviatuurinäidik ilmub ülemise riba paremasse serva, kui sul on rohkem kui üks klaviatuuripaigutus või sisestusmeetod. Klõpsa seda, et sisestuskeeli vahetada; jaapani keel kuvab hiragana jaoks あ. Kui sul on ka mitu klaviatuuripaigutust, paremklõpsa näidikut, et nende vahel liikuda.

Jaapani märgivalikute vahel valimiseks vaheta jaapani keelele, trüki sõna nagu `nihongo`, seejärel vajuta kaks korda `Space`. Oma valiku kinnitamiseks vajuta `Enter`.

### Hea teada

- Hanguli, Zhuyini ja Cangjie klahvid püsivad oma standardsetes asendites ka siis, kui trükid ladina tähti Dvoraki, Colemaki või AZERTYga. Kui sinu omad ei püsi, sest lisasid Hanguli või Chewingu Omarchy vanemas versioonis, tühista selle valik ja vali see uuesti _Setup > Keyboard > Input Methods_ alt, et selle klahvid sinna liigutada. Omarchy jätab mootori, millega sa juba trükid, rahule.
- `Ctrl + Space` jääb Tmuxi ja Herdr jaoks kättesaadavaks ja `Shift + CapsLock` jääb koosteklahviks.
- `Super + I` töötab kõrvuti kõigi Fcitx vahetusklahvidega, mida sa juba kasutad, ja sinu kohandatud vahetusklahvid säilitatakse. Saad kiirklahvi _Setup > Keyboard > Keybindings_ alt üle määrata.
- Quick, Boshiamy ja Array tulevad Cangjiega samas paketis ja ilmuvad _Input Methods_ valijas.
- Sisestusmeetodid ja koosteklahv töötavad mõlemad [Fcitx5](https://fcitx-im.org/) teenusel, mis juba igas sessioonis töötab. Alternatiivsete mootoripaigutuste või klahvide jaoks paigalda selle seadistustööriist käsuga `omarchy pkg add fcitx5-configtool` ja käivita see terminalist.

### Terminalist

`omarchy setup keyboard` ja `omarchy setup input` avavad samad valijad mis menüü. Ühe keele otse lisamiseks kasuta `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` või `cangjie5`.
