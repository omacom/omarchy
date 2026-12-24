# Klaviatuur, hiir, puuteplaat

Klaviatuuripaigutused ja sisestuskeeled valitakse Omarchy menüüst (`Super + Space`), jaotisest _Setup > Keyboard_. Kõik peenem, nagu klahvivajutuse korduskiirus, kursori tundlikkus, loomulik kerimine ja puuteplaadi liigutused, määratakse jaotises _Setup > Input_, mis avab sinu sisestussätted sinu redaktoris. Kõik, mis sa seal määrad, asendab Omarchy vaikesätted.

## Klaviatuuripaigutused

Vali paigutused, millega sa trükid, näiteks inglise ja prantsuse keel, jaotisest _Setup > Keyboard > Keyboard Inputs_. Valikud on samad, mida paigaldaja pakkus. Kui paigutusi on rohkem kui üks, vajuta nende vahel edasi liikumiseks `Super + I` ja tagasi liikumiseks `Super + Shift + I` või kasuta klaviatuuriindikaatorit, mis ilmub ülariba paremale küljele.

## Klaviatuuri, hiire ja puuteplaadi häälestamine

Hyprland võimaldab kõiki sisestusseadmeid väga üksikasjalikult seadistada. Saad muuta klaviatuuri korduse ülihelikiireks või panna puuteplaadi kasutama loomulikku kerimist. Siin on näide sellest, mida panna jaotise _Setup > Input_ alla:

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

Saad [vaadata kõiki sisestusvalikuid](https://wiki.hypr.land/Configuring/Basics/Variables/#input) Hyprlandi wikis.

### Koosteklahv

CapsLock töötab tavalise Caps Lockina ja `Shift + CapsLock` on koosteklahv, klahv, mis käivitab [kiiremotikonid](10-hotkeys.md#quick-emojis) ja [muud täiendused](10-hotkeys.md#quick-completions). Kui eelistad koosteklahvi mujal, asenda `kb_options`-is `omarchy:shift_caps_compose`. Näiteks viib see koosteklahvi Right Altile:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alti kasutamine Superina

Mõnel klaviatuuril ei ole mugav kasutada Windowsi või Cmd klahvi Superina. Saad selle Altiga vahetada selle muudatusega:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funktsiooniklahvid

Sülearvuti klaviatuuri ülemine rida saadab vaikimisi meediaklahve (helitugevus, heledus ja nii edasi) ja `Fn` all hoidmine annab F1-F12. `Fn + Esc` lukustab selle teistpidi, kuni vajutad seda uuesti.

Enamik klaviatuure jätab selle luku ise meelde. ASUSi sülearvutid ja Apple'i stiilis klaviatuurid jätavad selle Linuxi hooleks, mis käivitab need iga käivituse ajal meediaklahvidega. Et need käivituksid hoopis F1-F12-ga, käivita `omarchy device keyboard toprow fnkeys` (ja tagasi minemiseks `omarchy device keyboard toprow mediakeys`). Mõnel sülearvutil jõustub see pärast taaskäivitust. Apple Silicon Macid säilitavad oma sätte.

## Puuteplaadi liigutused

Töölaual liikumiseks pühki puuteplaadil:

| Liigutus | Tegevus |
| --- | --- |
| Kolm sõrme vasakule / paremale | Eelmine / järgmine tööruum, sealhulgas tühjad |
| Kolm sõrme üles | Lülita AI-konsool sisse/välja |
| Kolm sõrme alla | Ava Omarchy menüü |
| Neli sõrme vasakule / paremale | Teisalda aktiivne aken eelmisele / järgmisele tööruumile |
| Neli sõrme alla | Lülita täisekraan sisse/välja |

Ühe muutmiseks tühista see jaotises _Setup > Input_, enne kui lisad oma [puuteplaadi liigutuse](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), sest Hyprland ei võta vastu kahte liigutust sama sõrmede arvu ja suunaga:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Kõigi Omarchy liigutuste väljalülitamiseks määra `omarchy_default_gestures = false` faili `~/.config/hypr/hyprland.lua` ülaosa lähedale, enne Omarchy vaikesätete laadimist.

Dell XPS sülearvutitel, millel on haptiline puuteplaat, saad määrata ka klõpsu tugevuseks madala, keskmise või kõrge jaotises _Trigger > Hardware > Touchpad Haptics_.

## Trükkimine hiina, jaapani ja korea keeles

Neid keeli trükitakse sisestusmeetodi kaudu: trükid tavalisel klaviatuuril häälikuid või tõmbeid ja sisestusmeetod muudab need märkideks. Omarchy seadistab selle sinu eest ja annab igale keelele samad vahetamise kiirklahvid.

### Seadistamine

Paigaldamisel vali jaapani, korea, hiina (lihtsustatud, Pinyin), Taiwani (Zhuyin) või Hongkongi (Cangjie), kui paigaldaja küsib sinu klaviatuuri kohta. Omarchy seadistab klaviatuuri ja sobiva sisestusmeetodi automaatselt, sealhulgas võrguühenduseta esmakäivituse seadistuse ajal.

| Paigaldaja valik | Sisestusmeetod |
| --- | --- |
| Jaapani | Mozc |
| Jaapani (USA klaviatuur) | Mozc koos USA klaviatuuripaigutusega |
| Korea | Standardne kahekomplektiline Hangul |
| Hiina (lihtsustatud, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, selle standardses Zhuyini paigutuses |
| Hongkong (Cangjie) | Cangjie, Hongkongi märgivormidega |

Pärast paigaldamist lisa või eemalda sisestusmeetodeid jaotises _Setup > Keyboard > Input Methods_. Nagu _Keyboard Inputs_, avaneb valija Omarchy menüü sees nii, et sinu praegused valikud on märgistatud. Valiku lülitamiseks klõpsa või vajuta `Enter` ja iga muudatus rakendub kohe. Sisestusmeetodi valiku tühistamine eemaldab selle tsüklist ilma seda desinstallimata ja klaviatuuripaigutus jääb kättesaadavaks.

Sisestuskeele valimine ei muuda töölaua keelt. Vastupidi, jaapani, korea või hiina keele valimine jaotises _Setup > Region > Language_ lisab selle sisestusmeetodi, kui sul seda veel ei ole.

### Vahetamine trükkimise ajal

Trükkimine algab ladina režiimis.

| Klahv | Mida see teeb |
| --- | --- |
| `Super + I` | Liigub järgmisele sisestusmeetodile või klaviatuuripaigutusele |
| `Super + Shift + I` | Liigub tagasi, nii et kolme seadistatu korral saad liikuda kahe naabri vahel |
| Koputa `Shift` eraldi | Astub sisestusmeetodist nagu Pinyin välja ladina tähtedele ja järgmisel koputusel tagasi, nii nagu Sogou, Microsoft Pinyin ja macOS töötavad. `Shift` koos tähega trükib endiselt suurtähe. |
| 全角/半角 (jaapani klaviatuurid) | Lülitab jaapani sisestust sisse/välja |
| 変換 / 無変換 (jaapani klaviatuurid) | Lülitab jaapani sisestuse sisse / välja |
| 한/영 (korea) | Lülitab Hanguli sisse ja välja |
| 한자 (korea) | Muudab Hanjaks |

Korea keele puhul töötavad 한/영 ja 한자 olenemata sellest, kas sinu klaviatuuril on eraldi klahvid või saadab see nende jaoks Right Alt ja Right Ctrl, nagu paljud sülearvutid teevad. Nii ei ole Right Alt ja Right Ctrl seal tavalised modifikaatorid ja dikteerimine lülitub hoopis `Alt + Space`-iga.

Klaviatuuriindikaator ilmub ülariba paremale küljele, kui sul on rohkem kui üks klaviatuuripaigutus või sisestusmeetod. Sisestuskeelte vahetamiseks klõpsa seda; jaapani keel kuvab hiragana jaoks あ. Kui sul on ka mitu klaviatuuripaigutust, paremklõpsa indikaatorit nende vahel liikumiseks.

Jaapani märgivalikute vahel valimiseks lülitu jaapani keelele, trüki sõna nagu `nihongo`, seejärel vajuta kaks korda `Space`. Valiku kinnitamiseks vajuta `Enter`.

### Hea teada

- Hanguli, Zhuyini ja Cangjie klahvid jäävad oma standardkohtadele isegi siis, kui trükid ladina tähti Dvoraki, Colemaki või AZERTYga. Kui sinu omad ei jää, sest lisasid Hanguli või Chewingu Omarchy vanemas versioonis, tühista selle valik ja vali see uuesti jaotises _Setup > Keyboard > Input Methods_, et selle klahvid sinna viia. Omarchy jätab mootori, millega sa juba trükid, rahule.
- `Ctrl + Space` jääb Tmuxi ja Herdri jaoks kättesaadavaks ja `Shift + CapsLock` jääb koosteklahviks.
- `Super + I` töötab kõrvuti kõigi Fcitx vahetusklahvidega, mida juba kasutad, ja sinu kohandatud vahetusklahvid säilivad. Saad kiirklahvi alistada jaotises _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy ja Array on samas paketis nagu Cangjie ja ilmuvad _Input Methods_ valijas.
- Sisestusmeetodid ja koosteklahv töötavad mõlemad [Fcitx5](https://fcitx-im.org/) teenusel, mis juba töötab igas seansis. Alternatiivsete mootoripaigutuste või klahvide jaoks paigalda selle sätete tööriist käsuga `omarchy pkg add fcitx5-configtool` ja käivita see terminalist.

### Terminalist

`omarchy setup keyboard` ja `omarchy setup input` avavad samad valijad nagu menüü. Ühe keele otse lisamiseks kasuta `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` või `cangjie5`.
