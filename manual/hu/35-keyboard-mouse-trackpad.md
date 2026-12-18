# Billentyűzet, egér, trackpad

A billentyűzetkiosztásokat és a beviteli nyelveket az Omarchy menüből (`Super + Space`) választhatod ki, a _Beállítás > Billentyűzet_ alatt. Minden finomabb beállítás, például a billentyűismétlés sebessége, a mutató érzékenysége, a természetes görgetés és a trackpad gesztusai, a _Beállítás > Bevitel_ alatt található, amely megnyitja a bemeneti beállításaidat a szerkesztődben. Amit ott beállítasz, az felülírja az Omarchy alapértelmezéseit.

## Billentyűzetkiosztások

Válaszd ki a kiosztásokat, amelyekkel gépelsz, például az angolt és a franciát, a _Beállítás > Billentyűzet > Billentyűzeti bevitelek_ alatt. A lehetőségek ugyanazok, amelyeket a telepítő is felajánlott. Ha egynél több van, a `Super + I` billentyűkombinációval léphetsz végig rajtuk, a `Super + Shift + I` kombinációval pedig visszafelé, vagy használd a billentyűzetjelzőt, amely a felső sáv jobb oldalán jelenik meg.

## A billentyűzet, az egér és a trackpad finomhangolása

A Hyprland lehetővé teszi, hogy minden bemeneti eszközödet részletesen konfiguráld. Szuperszonikusan gyorsra állíthatod a billentyűismétlést, vagy természetes görgetést használhatsz a trackpaden. Íme egy példa arra, hogy mit írj a _Beállítás > Bevitel_ alá:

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

A Hyprland wikin [megnézheted az összes bemeneti beállítást](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### A compose billentyű

A CapsLock normál Caps Lockként működik, a `Shift + CapsLock` pedig a compose billentyű, az a billentyű, amely elindítja a [gyors emojikat](10-hotkeys.md#quick-emojis) és az [egyéb kiegészítéseket](10-hotkeys.md#quick-completions). Ha inkább máshol szeretnéd a compose billentyűt, cseréld le az `omarchy:shift_caps_compose` értéket a `kb_options` beállításban. Ez például a Jobb Alt billentyűre teszi át a compose billentyűt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Az Alt használata Superként

Egyes billentyűzeteken nem kényelmes a Windows vagy a Cmd billentyűt Superként használni. Ezzel a változtatással felcserélheted az Alt billentyűvel:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkcióbillentyűk

A laptop billentyűzetének felső sora alapértelmezetten a médiabillentyűket küldi (hangerő, fényerő és így tovább), az `Fn` lenyomva tartásával pedig az F1-F12 billentyűket érheted el. Az `Fn + Esc` az ellenkező irányba rögzíti ezt, amíg újra meg nem nyomod.

A legtöbb billentyűzet maga megjegyzi ezt a zárolást. Az ASUS laptopok és az Apple-stílusú billentyűzetek a Linuxra hagyják, amely minden rendszerindításkor a médiabillentyűkkel indítja őket. Ha azt szeretnéd, hogy helyette az F1-F12 billentyűkkel induljanak, futtasd az `omarchy device keyboard toprow fnkeys` parancsot (a visszaállításhoz pedig az `omarchy device keyboard toprow mediakeys` parancsot). Egyes laptopokon csak újraindítás után lép érvénybe. Az Apple Silicon Mac gépek a saját beállításukat használják.

## Trackpad gesztusok

Húzd az ujjad a trackpaden, hogy mozogj az asztalon:

| Gesztus | Művelet |
| --- | --- |
| Három ujj balra / jobbra | Előző / következő munkaterület, beleértve az üreseket is |
| Három ujj felfelé | Az AI-konzol ki-/bekapcsolása |
| Három ujj lefelé | Az Omarchy menü megnyitása |
| Négy ujj balra / jobbra | Az aktív ablak áthelyezése az előző / következő munkaterületre |
| Négy ujj lefelé | A teljes képernyős mód ki-/bekapcsolása |

Ha egyet meg szeretnél változtatni, először szüntesd meg a _Beállítás > Bevitel_ alatt, mielőtt hozzáadod a saját [trackpad gesztusodat](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), mivel a Hyprland nem fogad el két gesztust ugyanazokra az ujjakra és irányra:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Az Omarchy összes gesztusának kikapcsolásához állítsd be az `omarchy_default_gestures = false` értéket a `~/.config/hypr/hyprland.lua` fájl teteje közelébe, még az Omarchy alapértelmezéseinek betöltődése elé.

A haptikus touchpaddel rendelkező Dell XPS laptopokon a kattintás erősségét is beállíthatod alacsonyra, közepesre vagy magasra a _Trigger > Hardver > Touchpad haptika_ alatt.

## Gépelés kínaiul, japánul és koreaiul

Ezeket a nyelveket beviteli módszeren keresztül gépelik: hangokat vagy vonásokat írsz be egy közönséges billentyűzeten, és a beviteli módszer karakterekké alakítja őket. Az Omarchy beállít neked egyet, és minden nyelvhez ugyanazokat a váltóbillentyűket adja.

### Beállítás

A telepítéskor válaszd a japánt, a koreait, a kínait (egyszerűsített, Pinyin), a tajvanit (Zhuyin) vagy a hongkongit (Cangjie), amikor a telepítő a billentyűzetedről kérdez. Az Omarchy automatikusan konfigurálja a billentyűzetet és a hozzá illő beviteli módszert, beleértve az offline első rendszerindítási beállítást is.

| Telepítői választás | Beviteli módszer |
| --- | --- |
| Japán | Mozc |
| Japán (US billentyűzet) | Mozc US billentyűzetkiosztással |
| Koreai | Szabványos, kétkészletes Hangul |
| Kínai (egyszerűsített, Pinyin) | Pinyin |
| Tajvan (Zhuyin) | Chewing, a szabványos Zhuyin elrendezésében |
| Hongkong (Cangjie) | Cangjie, hongkongi karakterformákkal |

A telepítés után a _Beállítás > Billentyűzet > Beviteli módszerek_ alatt adhatsz hozzá vagy távolíthatsz el beviteli módszereket. A _Billentyűzeti bevitelekhez_ hasonlóan a választó az Omarchy menün belül nyílik meg, a jelenlegi kiválasztásaid bejelölve. Kattints vagy nyomd meg az `Enter` billentyűt egy választás ki-/bekapcsolásához, és minden változás azonnal érvénybe lép. Egy beviteli módszer kiválasztásának törlése eltávolítja azt a körforgásból anélkül, hogy eltávolítaná, és a billentyűzetkiosztás továbbra is elérhető marad.

Egy beviteli nyelv kiválasztása nem változtatja meg az asztal nyelvét. Fordítva, ha a _Beállítás > Régió > Nyelv_ alatt japánt, koreait vagy kínait választasz, az hozzáadja annak beviteli módszerét, ha még nincs ilyened.

### Váltás gépelés közben

A gépelés latin módban indul.

| Billentyű | Mit csinál |
| --- | --- |
| `Super + I` | Átlép a következő beviteli módszerre vagy billentyűzetkiosztásra |
| `Super + Shift + I` | Visszafelé lép, így három beállított esetén két szomszéd között mozoghatsz |
| A `Shift` megnyomása önmagában | Kilép egy beviteli módszerből, például a Pinyinből, latin betűkre, majd a következő megnyomásra vissza, ahogyan a Sogou, a Microsoft Pinyin és a macOS működik. A `Shift` és egy betű együtt továbbra is nagybetűt ír. |
| 全角/半角 (japán billentyűzetek) | A japán bevitel ki-/bekapcsolása |
| 変換 / 無変換 (japán billentyűzetek) | A japán bevitel be-/kikapcsolása |
| 한/영 (koreai) | A Hangul be- és kikapcsolása |
| 한자 (koreai) | Átalakítás Hanja formára |

Koreai esetén a 한/영 és a 한자 akkor is működik, ha a billentyűzetednek külön billentyűi vannak hozzájuk, vagy a Jobb Alt és a Jobb Ctrl billentyűt küldi értük, ahogyan sok laptop teszi. Ott tehát a Jobb Alt és a Jobb Ctrl nem egyszerű módosítóbillentyűk, és a diktálás helyette az `Alt + Space` kombinációval kapcsolható.

A billentyűzetjelző a felső sáv jobb oldalán jelenik meg, amint egynél több billentyűzetkiosztásod vagy beviteli módszered van. Kattints rá a beviteli nyelvek váltásához; a japán a hiragana jelölésére az あ karaktert jeleníti meg. Ha több billentyűzetkiosztásod is van, kattints jobb gombbal a jelzőre azok végigléptetéséhez.

A japán karakterválaszték közötti választáshoz válts japánra, gépelj be egy szót, például `nihongo`, majd nyomd meg kétszer a `Space` billentyűt. A választás elfogadásához nyomd meg az `Enter` billentyűt.

### Jó tudni

- A Hangul, Zhuyin és Cangjie billentyűk a szabványos helyükön maradnak akkor is, ha latin betűket Dvorak, Colemak vagy AZERTY kiosztással gépelsz. Ha a tieid nem így vannak, mert a Hangult vagy a Chewingot az Omarchy egy régebbi verzióján adtad hozzá, töröld a kiválasztását, majd válaszd ki újra a _Beállítás > Billentyűzet > Beviteli módszerek_ alatt, hogy a billentyűi oda kerüljenek. Az Omarchy békén hagy egy olyan beviteli motort, amellyel már gépelsz.
- A `Ctrl + Space` továbbra is elérhető marad a Tmux és a Herdr számára, a `Shift + CapsLock` pedig továbbra is a compose billentyű.
- A `Super + I` az általad már használt Fcitx váltóbillentyűk mellett is működik, és az egyéni váltóbillentyűid megmaradnak. A gyorsbillentyűt a _Beállítás > Billentyűzet > Billentyűparancsok_ alatt írhatod felül.
- A Quick, a Boshiamy és az Array ugyanabban a csomagban érkezik, mint a Cangjie, és megjelenik a _Beviteli módszerek_ választóban.
- A beviteli módszerek és a compose billentyű is a minden munkamenetben már futó [Fcitx5](https://fcitx-im.org/) szolgáltatáson fut. Alternatív motorelrendezésekhez vagy billentyűkhöz telepítsd a beállítóeszközét az `omarchy pkg add fcitx5-configtool` paranccsal, és indítsd el egy terminálból.

### A terminálból

Az `omarchy setup keyboard` és az `omarchy setup input` ugyanazokat a választókat nyitja meg, mint a menü. Egy nyelv közvetlen hozzáadásához használd az `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` vagy `cangjie5` parancsot.
