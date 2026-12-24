# Tastatură, mouse, trackpad

Dispunerile de tastatură și limbile de introducere se aleg din meniul Omarchy (`Super + Space`), la _Setup > Keyboard_. Tot ce este mai detaliat, cum ar fi viteza de repetare a tastelor, sensibilitatea indicatorului, derularea naturală și gesturile pe trackpad, se setează la _Setup > Input_, care îți deschide setările de introducere în editor. Orice setezi acolo înlocuiește valorile implicite Omarchy.

## Dispuneri de tastatură

Alege dispunerile cu care tastezi, cum ar fi engleză și franceză, la _Setup > Keyboard > Keyboard Inputs_. Opțiunile sunt aceleași cu cele oferite de programul de instalare. Dacă ai mai multe, apasă `Super + I` pentru a trece ciclic prin ele și `Super + Shift + I` pentru a merge înapoi sau folosește indicatorul de tastatură care apare în dreapta barei superioare.

## Reglarea tastaturii, mouse-ului și trackpadului

Hyprland îți permite să configurezi toate dispozitivele de introducere în mare detaliu. Poți face repetarea tastelor supersonică de rapidă sau poți face trackpadul să folosească derularea naturală. Iată un exemplu despre ce să pui la _Setup > Input_:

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

Poți [vedea toate opțiunile de introducere](https://wiki.hypr.land/Configuring/Basics/Variables/#input) pe wiki-ul Hyprland.

### Tasta compose

CapsLock funcționează ca un Caps Lock normal, iar `Shift + CapsLock` este tasta compose, tasta care pornește [emoji-urile rapide](10-hotkeys.md#quick-emojis) și [alte completări](10-hotkeys.md#quick-completions). Dacă preferi să ai tasta compose în altă parte, înlocuiește `omarchy:shift_caps_compose` în `kb_options`. De exemplu, aceasta mută tasta compose pe Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Folosirea Alt ca Super

Pe unele tastaturi, nu este convenabil să folosești tasta Windows sau Cmd ca Super. O poți schimba cu Alt folosind această modificare:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Taste funcționale

Rândul de sus al tastaturii unui laptop trimite implicit tastele media (volum, luminozitate și așa mai departe), iar dacă ții apăsat `Fn` obții F1-F12. `Fn + Esc` blochează comportamentul invers până când apeși din nou combinația.

Majoritatea tastaturilor rețin ele însele această blocare. Laptopurile ASUS și tastaturile în stil Apple o lasă în seama Linux, care le pornește cu tastele media la fiecare pornire. Pentru ca ele să pornească în schimb cu F1-F12, rulează `omarchy device keyboard toprow fnkeys` (și `omarchy device keyboard toprow mediakeys` pentru a reveni). Pe unele laptopuri, modificarea intră în vigoare după o repornire. Mac-urile Apple Silicon își păstrează propria setare.

## Gesturi pe trackpad

Glisează pe trackpad pentru a te mișca pe desktop:

| Gest | Acțiune |
| --- | --- |
| Trei degete la stânga / la dreapta | Spațiul de lucru anterior / următor, inclusiv cele goale |
| Trei degete în sus | Comută consola AI |
| Trei degete în jos | Deschide meniul Omarchy |
| Patru degete la stânga / la dreapta | Mută fereastra activă în spațiul de lucru anterior / următor |
| Patru degete în jos | Comută modul ecran complet |

Pentru a schimba unul, dezactivează-l la _Setup > Input_ înainte să îl adaugi pe al tău ca [gest pe trackpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), deoarece Hyprland nu acceptă două gesturi cu aceleași degete și în aceeași direcție:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Pentru a dezactiva toate gesturile Omarchy, setează `omarchy_default_gestures = false` aproape de începutul fișierului `~/.config/hypr/hyprland.lua`, înainte să se încarce valorile implicite Omarchy.

Pe laptopurile Dell XPS cu touchpad haptic, poți seta și intensitatea clicului la scăzută, medie sau ridicată la _Trigger > Hardware > Touchpad Haptics_.

## Tastarea în chineză, japoneză și coreeană

Aceste limbi se tastează printr-o metodă de introducere: tastezi sunete sau trăsături pe o tastatură obișnuită, iar metoda de introducere le transformă în caractere. Omarchy îți configurează una și oferă fiecărei limbi aceleași taste rapide de comutare.

### Configurarea

La instalare, selectează Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) sau Hong Kong (Cangjie) atunci când programul de instalare te întreabă despre tastatură. Omarchy configurează automat tastatura și metoda de introducere corespunzătoare, inclusiv în timpul configurării offline de la prima pornire.

| Opțiunea din programul de instalare | Metoda de introducere |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc cu o dispunere de tastatură US |
| Korean | Hangul standard cu două seturi |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, în aranjamentul său standard Zhuyin |
| Hong Kong (Cangjie) | Cangjie, cu formele caracterelor din Hong Kong |

După instalare, adaugă sau elimină metode de introducere la _Setup > Keyboard > Input Methods_. Ca și _Keyboard Inputs_, selectorul se deschide în meniul Omarchy, cu selecțiile tale curente bifate. Dă clic sau apasă `Enter` pentru a comuta o opțiune, iar fiecare modificare se aplică imediat. Deselectarea unei metode de introducere o elimină din ciclu fără să o dezinstaleze, iar dispunerea de tastatură rămâne disponibilă.

Selectarea unei limbi de introducere nu schimbă limba desktopului. Invers, alegerea Japanese, Korean sau Chinese la _Setup > Region > Language_ adaugă metoda sa de introducere atunci când nu ai încă niciuna.

### Comutarea în timp ce tastezi

Tastarea începe în modul latin.

| Tastă | Ce face |
| --- | --- |
| `Super + I` | Trece ciclic la următoarea metodă de introducere sau dispunere de tastatură |
| `Super + Shift + I` | Trece ciclic înapoi, astfel încât, cu trei configurate, te poți mișca între doi vecini |
| Apeși `Shift` de unul singur | Ieși dintr-o metodă de introducere precum Pinyin către litere latine și revii la următoarea apăsare, așa cum funcționează Sogou, Microsoft Pinyin și macOS. `Shift` plus o literă tastează în continuare o majusculă. |
| 全角/半角 (Japanese keyboards) | Comută introducerea în Japanese |
| 変換 / 無変換 (Japanese keyboards) | Pornește / oprește introducerea în Japanese |
| 한/영 (Korean) | Activează și dezactivează Hangul |
| 한자 (Korean) | Convertește în Hanja |

Cu Korean, 한/영 și 한자 funcționează indiferent dacă tastatura ta are taste dedicate sau trimite Right Alt și Right Ctrl pentru ele, așa cum fac multe laptopuri. Așadar, acolo Right Alt și Right Ctrl nu sunt modificatori simpli, iar dictarea se comută în schimb cu `Alt + Space`.

Indicatorul de tastatură apare în dreapta barei superioare de îndată ce ai mai multe dispuneri de tastatură sau metode de introducere. Dă clic pe el pentru a comuta limbile de introducere; Japanese afișează あ pentru hiragana. Dacă ai și mai multe dispuneri de tastatură, dă clic dreapta pe indicator pentru a trece ciclic prin ele.

Pentru a alege între opțiunile de caractere în Japanese, comută la Japanese, tastează un cuvânt precum `nihongo`, apoi apasă `Space` de două ori. Apasă `Enter` pentru a accepta alegerea.

### Bine de știut

- Tastele Hangul, Zhuyin și Cangjie rămân în pozițiile lor standard chiar și atunci când tastezi litere latine cu Dvorak, Colemak sau AZERTY. Dacă ale tale nu rămân, pentru că ai adăugat Hangul sau Chewing pe o versiune mai veche de Omarchy, deselectează și reselectionează opțiunea la _Setup > Keyboard > Input Methods_ pentru a-i muta tastele acolo. Omarchy lasă în pace un motor cu care tastezi deja.
- `Ctrl + Space` rămâne disponibil pentru Tmux și Herdr, iar `Shift + CapsLock` rămâne tasta compose.
- `Super + I` funcționează alături de orice taste de comutare Fcitx pe care le folosești deja, iar tastele tale personalizate de comutare sunt păstrate. Poți suprascrie tasta rapidă la _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy și Array vin în același pachet ca Cangjie și apar în selectorul _Input Methods_.
- Metodele de introducere și tasta compose rulează ambele pe serviciul [Fcitx5](https://fcitx-im.org/) care rulează deja în fiecare sesiune. Pentru dispuneri sau taste alternative ale motorului, instalează instrumentul său de setări cu `omarchy pkg add fcitx5-configtool` și lansează-l dintr-un terminal.

### Din terminal

`omarchy setup keyboard` și `omarchy setup input` deschid aceleași selectoare ca meniul. Pentru a adăuga direct o limbă, folosește `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` sau `cangjie5`.
