# Billentyűzet, egér, érintőpad

A billentyűzetkiosztásokat és a beviteli nyelveket az Omarchy menüből (`Super + Space`) választhatod ki, a _Beállítás > Billentyűzet_ alatt. Minden finomabb dolgot, például a billentyűismétlés sebességét, a mutató érzékenységét, a természetes görgetést és az érintőpad-gesztusokat a _Beállítás > Hardver > Bevitel_ alatt állíthatsz be, ami megnyitja a beviteli beállításaidat a szerkesztődben. Bármi, amit ott beállítasz, felülírja az Omarchy alapértelmezéseit.

## Billentyűzetkiosztások

Válaszd ki azokat a kiosztásokat, amelyekkel gépelsz, például az angolt és a franciát, a _Beállítás > Billentyűzet > Kiosztások_ alatt. A lehetőségek ugyanazok, amelyeket a telepítő is felkínált. Ha egynél több van, a `Super + I` billentyűkombinációval lépkedhetsz közöttük előre, a `Super + Shift + I` kombinációval pedig visszafelé, vagy használd a billentyűzetjelzőt, amely a felső sáv jobb oldalán jelenik meg.

## Billentyűzet, egér és érintőpad finomhangolása

A Hyprland minden beviteli eszközödet nagy részletességgel konfigurálhatóvá teszi. Szuperszonikusan gyorssá teheted a billentyűismétlést, vagy természetes görgetésre állíthatod az érintőpadot. Íme egy példa arra, mit érdemes beírni a _Beállítás > Hardver > Bevitel_ alá:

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

### A Compose billentyű

A CapsLock normál Caps Lockként működik, a `Shift + CapsLock` pedig a Compose billentyű, az a billentyű, amely elindítja a [gyors emojikat](10-hotkeys.md#quick-emojis) és az [egyéb kiegészítéseket](10-hotkeys.md#quick-completions). Ha inkább máshová tennéd a Compose billentyűt, cseréld le az `omarchy:shift_caps_compose` értéket a `kb_options` beállításban. Ez például a jobb Alt billentyűre teszi a Compose billentyűt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Az Alt használata Superként

Egyes billentyűzeteken nem kényelmes a Windows vagy Cmd billentyűt Superként használni. Ezzel a módosítással felcserélheted az Alttal:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkcióbillentyűk

A laptop billentyűzetének felső sora alapértelmezetten a médiabillentyűket küldi (hangerő, fényerő és így tovább), az `Fn` lenyomva tartásával pedig az F1-F12 érhető el. Az `Fn + Esc` fordítva rögzíti ezt, amíg újra meg nem nyomod.

A legtöbb billentyűzet maga megjegyzi ezt a rögzítést. Az ASUS laptopok és az Apple-stílusú billentyűzetek a Linuxra hagyják, amely minden indításkor a médiabillentyűkkel indítja őket. Ha inkább az F1-F12 billentyűkkel szeretnéd indítani őket, futtasd az `omarchy device keyboard toprow fnkeys` parancsot (a visszaállításhoz pedig az `omarchy device keyboard toprow mediakeys` parancsot). Egyes laptopokon újraindítás után lép érvénybe. Az Apple Silicon Mac gépek megtartják a saját beállításukat.

## Érintőpad-gesztusok

Simíts az érintőpadon, hogy mozogj az asztalon:

| Gesztus | Művelet |
| --- | --- |
| Három ujj balra / jobbra | Előző / következő munkaterület, az üreseket is beleértve |
| Három ujj fel | Az AI-konzol átkapcsolása |
| Három ujj le | Az Omarchy menü megnyitása |
| Négy ujj balra / jobbra | Az aktív ablak áthelyezése az előző / következő munkaterületre |
| Négy ujj le | Teljes képernyős mód átkapcsolása |

Ha egyet meg szeretnél változtatni, szüntesd meg a _Beállítás > Hardver > Bevitel_ alatt, mielőtt hozzáadod a saját [érintőpad-gesztusodat](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), mivel a Hyprland nem fogad el két gesztust ugyanazokra az ujjakra és ugyanabba az irányba:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Ha az Omarchy összes gesztusát ki szeretnéd kapcsolni, állítsd az `omarchy_default_gestures = false` értéket a `~/.config/hypr/hyprland.lua` fájl teteje közelébe, még azelőtt, hogy az Omarchy alapértelmezései betöltődnének.

Haptikus érintőpaddal rendelkező Dell XPS laptopokon a kattintás erősségét is alacsonyra, közepesre vagy magasra állíthatod a _Trigger > Hardver > Érintőpad haptikája_ alatt.

## Gépelés kínaiul, japánul és koreaiul

Ezeket a nyelveket beviteli módszeren keresztül lehet gépelni: hangokat vagy vonásokat gépelsz egy szokványos billentyűzeten, a beviteli módszer pedig karakterekké alakítja őket. Az Omarchy beállít neked egyet, és minden nyelvnek ugyanazokat a váltóbillentyűket adja.

### Beállítás

Telepítéskor válaszd a japánt, a koreait, a kínait (egyszerűsített, Pinyin), a tajvanit (Zhuyin) vagy a hongkongit (Cangjie), amikor a telepítő a billentyűzetedről kérdez. Az Omarchy automatikusan konfigurálja a billentyűzetet és a hozzá illő beviteli módszer, az offline első indításos beállítás során is.

| A telepítőben választható lehetőség | Beviteli módszer |
| --- | --- |
| Japán | Mozc |
| Japán (amerikai billentyűzet) | Mozc amerikai billentyűzetkiosztással |
| Koreai | Szabványos kétkészletes Hangul |
| Kínai (egyszerűsített, Pinyin) | Pinyin |
| Tajvan (Zhuyin) | Chewing, a szabványos Zhuyin elrendezésében |
| Hongkong (Cangjie) | Cangjie, hongkongi karakterformákkal |

Telepítés után a _Beállítás > Billentyűzet > Beviteli módok_ alatt adhatsz hozzá vagy távolíthatsz el beviteli módokat. A _Kiosztások_hoz hasonlóan a választó az Omarchy menüben nyílik meg, az aktuális kiválasztásaid bejelölve. Kattints vagy nyomd meg az `Enter` billentyűt egy lehetőség átkapcsolásához, és minden változtatás azonnal érvénybe lép. Egy beviteli mód kijelölésének megszüntetése eltávolítja azt a ciklusból anélkül, hogy eltávolítaná a rendszerből, a billentyűzetkiosztás pedig továbbra is elérhető marad.

Egy beviteli nyelv kiválasztása nem változtatja meg az asztal nyelvét. Fordítva, ha japánt, koreait vagy kínait választasz a _Beállítás > Régió > Nyelv_ alatt, az hozzáadja annak beviteli módszerét, amikor még nincs neked egy sem.

### Váltás gépelés közben

A gépelés latin módban indul.

| Billentyű | Mit csinál |
| --- | --- |
| `Super + I` | A következő beviteli módra vagy billentyűzetkiosztásra lép |
| `Super + Shift + I` | Visszafelé lép, így három beállított esetén két szomszéd között mozoghatsz |
| A `Shift` önmagában történő megérintése | Kilép egy beviteli módból, például a Pinyinből a latin betűkhöz, a következő megérintésre pedig vissza, ahogyan a Sogou, a Microsoft Pinyin és a macOS működik. A `Shift` plusz egy betű továbbra is nagybetűt ír. |
| 全角/半角 (japán billentyűzeteken) | A japán bevitel átkapcsolása |
| 変換 / 無変換 (japán billentyűzeteken) | A japán bevitel be- / kikapcsolása |
| 한/영 (koreai) | A Hangul be- és kikapcsolása |
| 한자 (koreai) | Átalakítás Hanja írásra |

Koreai esetén a 한/영 és a 한자 akkor is működik, ha a billentyűzetednek külön billentyűi vannak rájuk, vagy a jobb Alt és a jobb Ctrl billentyűt küldi helyettük, ahogyan sok laptop teszi. Így a jobb Alt és a jobb Ctrl ott nem sima módosító billentyű, a diktálás pedig ehelyett az `Alt + Space` kombinációval kapcsolható.

A billentyűzetjelző a felső sáv jobb oldalán jelenik meg, amint egynél több billentyűzetkiosztásod vagy beviteli módod van. Kattints rá a beviteli nyelvek váltásához; a japán hiragana esetén あ jelenik meg. Ha több billentyűzetkiosztásod is van, kattints jobb gombbal a jelzőre, hogy közöttük lépkedj.

Ha a japán karakterlehetőségek közül szeretnél választani, válts japánra, gépelj be egy szót, például `nihongo`, majd nyomd meg kétszer a `Space` billentyűt. A választásod elfogadásához nyomd meg az `Enter` billentyűt.

### Jó tudni

- A Hangul, Zhuyin és Cangjie billentyűk a szabványos helyükön maradnak akkor is, ha latin betűket Dvorak, Colemak vagy AZERTY kiosztással gépelsz. Ha a tieid nem így vannak, mert régebbi Omarchy verzióban adtad hozzá a Hangult vagy a Chewingot, szüntesd meg a kijelölésüket, majd válaszd ki őket újra a _Beállítás > Billentyűzet > Beviteli módok_ alatt, hogy a billentyűik oda kerüljenek. Az Omarchy békén hagyja azt a motort, amellyel már gépelsz.
- A `Ctrl + Space` továbbra is elérhető marad a Tmux és a Herdr számára, a `Shift + CapsLock` pedig továbbra is a Compose billentyű marad.
- A `Super + I` minden általad már használt Fcitx váltóbillentyű mellett működik, az egyéni váltóbillentyűid pedig megmaradnak. A gyorsbillentyűt a _Beállítás > Billentyűzet > Billentyűparancsok_ alatt írhatod felül.
- A Quick, Boshiamy és Array ugyanabban a csomagban érkezik, mint a Cangjie, és megjelenik a _Beviteli módok_ választóban.
- A beviteli módok és a Compose billentyű is a minden munkamenetben már futó [Fcitx5](https://fcitx-im.org/) szolgáltatáson fut. Alternatív motorelrendezésekhez vagy billentyűkhöz telepítsd a beállítóeszközét az `omarchy pkg add fcitx5-configtool` paranccsal, és indítsd el egy terminálból.

### Terminálból

Az `omarchy setup keyboard` és az `omarchy setup input` ugyanazokat a választókat nyitja meg, mint a menü. Ha közvetlenül szeretnél hozzáadni egy nyelvet, használd az `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` vagy `cangjie5` parancsot.
