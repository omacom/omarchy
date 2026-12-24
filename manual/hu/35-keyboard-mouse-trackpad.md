# Billentyűzet, egér, érintőpad

A billentyűzetkiosztásokat és a beviteli nyelveket az Omarchy menüből (`Super + Space`) választhatod ki, a _Setup > Keyboard_ alatt. Minden finomabb dolgot, például a billentyűismétlés sebességét, a mutató érzékenységét, a természetes görgetést és az érintőpad-gesztusokat a _Setup > Input_ alatt állíthatsz be, amely megnyitja a beviteli beállításaidat a szerkesztődben. Amit ott beállítasz, az felváltja az Omarchy alapértelmezéseit.

## Billentyűzetkiosztások

A _Setup > Keyboard > Layouts_ alatt válaszd ki azokat a kiosztásokat, amelyekkel gépelsz, például az angolt és a franciát. A választék ugyanaz, amelyet a telepítő is felkínált. Ha egynél több van, a `Super + I` billentyűkombinációval léphetsz előre közöttük, a `Super + Shift + I` kombinációval pedig vissza, vagy használhatod a billentyűzetjelzőt, amely a felső sáv jobb oldalán jelenik meg.

## A billentyűzet, az egér és az érintőpad finomhangolása

A Hyprland részletesen konfigurálhatóvá teszi az összes beviteli eszközödet. Szuperszonikusan gyorssá teheted a billentyűismétlést, vagy természetes görgetést állíthatsz be az érintőpadhoz. Íme egy példa arra, mit érdemes a _Setup > Input_ alá tenned:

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

A Hyprland wikiben [megnézheted az összes beviteli beállítást](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### A compose billentyű

A CapsLock normál Caps Lockként működik, a `Shift + CapsLock` pedig a compose billentyű, az a billentyű, amely elindítja a [gyors emojikat](10-hotkeys.md#quick-emojis) és a [többi kiegészítést](10-hotkeys.md#quick-completions). Ha inkább máshová tennéd a compose billentyűt, cseréld le a `kb_options` értékében az `omarchy:shift_caps_compose` részt. Ez a példa például a Right Alt billentyűre helyezi át a compose billentyűt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Az Alt használata Superként

Egyes billentyűzeteken nem kényelmes a Windows vagy a Cmd billentyűt Superként használni. Ezzel a módosítással felcserélheted az Alt billentyűvel:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkcióbillentyűk

A laptopbillentyűzet felső sora alapértelmezetten a médiabillentyűket küldi (hangerő, fényerő és így tovább), az `Fn` lenyomva tartásával pedig az F1-F12 érhető el. Az `Fn + Esc` az ellenkező irányba rögzíti ezt, amíg újra meg nem nyomod.

A legtöbb billentyűzet maga megjegyzi ezt a rögzítést. Az ASUS laptopok és az Apple-stílusú billentyűzetek a Linuxra bízzák, amely minden rendszerindításkor a médiabillentyűkkel indítja őket. Ha azt szeretnéd, hogy helyettük az F1-F12 billentyűkkel induljanak, futtasd az `omarchy device keyboard toprow fnkeys` parancsot (a visszaállításhoz pedig az `omarchy device keyboard toprow mediakeys` parancsot). Egyes laptopokon újraindítás után lép érvénybe. Az Apple Silicon Mac számítógépek megtartják a saját beállításukat.

## Érintőpad-gesztusok

Húzd az ujjad az érintőpadon az asztalon való mozgáshoz:

| Gesztus | Művelet |
| --- | --- |
| Három ujj balra / jobbra | Előző / következő munkaterület, az üreseket is beleértve |
| Három ujj felfelé | Az AI-konzol ki-/bekapcsolása |
| Három ujj lefelé | Az Omarchy menü megnyitása |
| Négy ujj balra / jobbra | Az aktív ablak áthelyezése az előző / következő munkaterületre |
| Négy ujj lefelé | A teljes képernyős mód ki-/bekapcsolása |

Egy gesztus megváltoztatásához először vedd ki azt a _Setup > Input_ alatt, mielőtt hozzáadnád a saját [érintőpad-gesztusodat](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), mivel a Hyprland nem fogad el két gesztust ugyanazokra az ujjakra és irányra:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Az Omarchy összes gesztusának kikapcsolásához állítsd az `omarchy_default_gestures = false` értéket a `~/.config/hypr/hyprland.lua` fájl tetejének közelébe, még az Omarchy alapértelmezéseinek betöltése előtt.

A haptikus érintőpaddal rendelkező Dell XPS laptopokon a kattintás erősségét is beállíthatod alacsony, közepes vagy magas értékre a _Trigger > Hardware > Touchpad Haptics_ alatt.

## Gépelés kínaiul, japánul és koreaiul

Ezeket a nyelveket beviteli módszeren keresztül gépelik: hangokat vagy vonásokat írsz be egy hagyományos billentyűzeten, a beviteli módszer pedig karakterekké alakítja őket. Az Omarchy beállít neked egyet, és minden nyelvhez ugyanazokat a váltóbillentyűket adja.

### Beállítás

Telepítéskor válaszd a japán, a koreai, a kínai (egyszerűsített, Pinyin), a tajvani (Zhuyin) vagy a hongkongi (Cangjie) lehetőséget, amikor a telepítő a billentyűzetedről kérdez. Az Omarchy automatikusan konfigurálja a billentyűzetet és a hozzá illő beviteli módszert, az offline első indításos beállítás során is.

| Telepítőbeli választás | Beviteli módszer |
| --- | --- |
| Japán | Mozc |
| Japán (US billentyűzet) | Mozc US billentyűzetkiosztással |
| Koreai | Szabványos kétkészletű Hangul |
| Kínai (egyszerűsített, Pinyin) | Pinyin |
| Tajvan (Zhuyin) | Chewing, a szabványos Zhuyin elrendezésében |
| Hongkong (Cangjie) | Cangjie, hongkongi karakterformákkal |

Telepítés után a _Setup > Keyboard > Input Methods_ alatt adhatsz hozzá vagy távolíthatsz el beviteli módszereket. A _Layouts_ lehetőséghez hasonlóan a választó az Omarchy menün belül nyílik meg, a jelenlegi választásaid bejelölésével. Kattints vagy nyomd meg az `Enter` billentyűt egy választás ki-/bekapcsolásához, és minden módosítás azonnal érvénybe lép. Egy beviteli módszer kijelölésének megszüntetése eltávolítja azt a ciklusból anélkül, hogy eltávolítaná, a billentyűzetkiosztás pedig továbbra is elérhető marad.

Egy beviteli nyelv kiválasztása nem változtatja meg az asztal nyelvét. Fordítva, a japán, a koreai vagy a kínai kiválasztása a _Setup > Region > Language_ alatt hozzáadja annak beviteli módszerét, ha még nincs ilyened.

### Váltás gépelés közben

A gépelés latin módban indul.

| Billentyű | Mit csinál |
| --- | --- |
| `Super + I` | A következő beviteli módszerre vagy billentyűzetkiosztásra lép |
| `Super + Shift + I` | Visszafelé lép, így három beállított esetén két szomszéd között mozoghatsz |
| A `Shift` önmagában megérintve | Kilép egy beviteli módszerből, például a Pinyinból, latin betűkre, a következő megérintésre pedig vissza, ahogyan a Sogou, a Microsoft Pinyin és a macOS működik. A `Shift` és egy betű együtt továbbra is nagybetűt ír. |
| 全角/半角 (japán billentyűzeteken) | A japán bevitel ki-/bekapcsolása |
| 変換 / 無変換 (japán billentyűzeteken) | A japán bevitel be-/kikapcsolása |
| 한/영 (koreai) | A Hangul be- és kikapcsolása |
| 한자 (koreai) | Hanja karakterekké alakít |

Koreai esetén a 한/영 és a 한자 akkor is működik, ha a billentyűzetednek dedikált billentyűi vannak hozzájuk, vagy a Right Alt és a Right Ctrl billentyűt küldi értük, ahogyan sok laptop teszi. Ezért ott a Right Alt és a Right Ctrl nem egyszerű módosítóbillentyűk, és a diktálás helyettük az `Alt + Space` billentyűkombinációval kapcsolható.

A billentyűzetjelző akkor jelenik meg a felső sáv jobb oldalán, ha egynél több billentyűzetkiosztásod vagy beviteli módszered van. Kattints rá a beviteli nyelvek közötti váltáshoz; a japán a hiragana esetében az あ jelet jeleníti meg. Ha több billentyűzetkiosztásod is van, kattints a jobb gombbal a jelzőre azok közötti léptetéshez.

A japán karakterválaszték közötti választáshoz válts japánra, gépelj be egy szót, például a `nihongo` szót, majd nyomd meg kétszer a `Space` billentyűt. A választásod elfogadásához nyomd meg az `Enter` billentyűt.

### Jó tudni

- A Hangul, a Zhuyin és a Cangjie billentyűi a szabványos helyükön maradnak akkor is, ha Dvorak, Colemak vagy AZERTY kiosztással írsz latin betűket. Ha a tieid nem maradnak ott, mert a Hangul vagy a Chewing beviteli módszert az Omarchy egy régebbi verzióján adtad hozzá, szüntesd meg a kijelölését, majd jelöld ki újra a _Setup > Keyboard > Input Methods_ alatt, hogy a billentyűi oda kerüljenek. Az Omarchy békén hagy egy olyan motort, amellyel már gépelsz.
- A `Ctrl + Space` továbbra is elérhető a Tmux és a Herdr számára, a `Shift + CapsLock` pedig továbbra is a compose billentyű marad.
- A `Super + I` a már használt Fcitx váltóbillentyűid mellett is működik, az egyéni váltóbillentyűid pedig megmaradnak. A gyorsbillentyűt felülírhatod a _Setup > Keyboard > Keybindings_ alatt.
- A Quick, a Boshiamy és az Array ugyanabban a csomagban érkezik, mint a Cangjie, és megjelenik az _Input Methods_ választóban.
- A beviteli módszerek és a compose billentyű is a minden munkamenetben már futó [Fcitx5](https://fcitx-im.org/) szolgáltatáson fut. Alternatív motorkiosztásokhoz vagy billentyűkhöz telepítsd a beállítóeszközét az `omarchy pkg add fcitx5-configtool` paranccsal, és indítsd el egy terminálból.

### Terminálból

Az `omarchy setup keyboard` és az `omarchy setup input` ugyanazokat a választókat nyitja meg, mint a menü. Egy nyelv közvetlen hozzáadásához használd az `omarchy setup input mozc`, a `hangul`, a `pinyin`, a `chewing` vagy a `cangjie5` parancsot.
