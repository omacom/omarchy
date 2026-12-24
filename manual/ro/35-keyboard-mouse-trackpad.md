# Tastatură, mouse, trackpad

Aspectele de tastatură și limbile de introducere se aleg din meniul Omarchy (`Super + Space`), la _Setup > Keyboard_. Tot ce e mai fin, cum ar fi viteza de repetare a tastelor, sensibilitatea indicatorului, derularea naturală și gesturile de pe trackpad, se setează la _Setup > Input_, care îți deschide setările de introducere în editor. Orice setezi acolo înlocuiește valorile implicite Omarchy.

## Aspecte de tastatură

Alege aspectele cu care tastezi, cum ar fi engleză și franceză, la _Setup > Keyboard > Layouts_. Opțiunile sunt aceleași pe care ți le-a oferit programul de instalare. Dacă ai mai multe, apasă `Super + I` ca să treci ciclic prin ele și `Super + Shift + I` ca să te întorci, sau folosește indicatorul de tastatură care apare în dreapta barei de sus.

## Reglarea tastaturii, mouse-ului și trackpadului

Hyprland îți permite să configurezi toate intrările în mare detaliu. Poți schimba repetarea tastaturii ca să fie supersonică sau poți face trackpadul să folosească derularea naturală. Iată un exemplu cu ce să pui la _Setup > Input_:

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

CapsLock funcționează ca un Caps Lock normal, iar `Shift + CapsLock` e tasta compose, tasta care pornește [emoji-urile rapide](10-hotkeys.md#quick-emojis) și [alte completări](10-hotkeys.md#quick-completions). Dacă preferi tasta compose în altă parte, înlocuiește `omarchy:shift_caps_compose` în `kb_options`. De exemplu, asta mută tasta compose pe Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Folosirea Alt ca Super

Pe unele tastaturi, nu e comod să folosești tasta Windows sau Cmd ca Super. O poți schimba cu Alt folosind această modificare:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Taste funcționale

Rândul de sus al unei tastaturi de laptop trimite implicit tastele media (volum, luminozitate și așa mai departe), iar dacă ții apăsat `Fn` obții F1-F12. `Fn + Esc` blochează invers până când îl apeși din nou.

Majoritatea tastaturilor rețin singure acea blocare. Laptopurile ASUS și tastaturile în stil Apple lasă asta în seama Linux, care le pornește la fiecare pornire cu tastele media. Ca să pornească în schimb cu F1-F12, rulează `omarchy device keyboard toprow fnkeys` (și `omarchy device keyboard toprow mediakeys` ca să revii). Pe unele laptopuri intră în vigoare după o repornire. Mac-urile Apple Silicon își păstrează propria setare.

## Gesturi pe trackpad

Glisează pe trackpad ca să te miști pe desktop:

| Gest | Acțiune |
| --- | --- |
| Trei degete spre stânga / dreapta | Spațiul de lucru anterior / următor, inclusiv cele goale |
| Trei degete în sus | Comută consola AI |
| Trei degete în jos | Deschide meniul Omarchy |
| Patru degete spre stânga / dreapta | Mută fereastra activă în spațiul de lucru anterior / următor |
| Patru degete în jos | Comută ecranul complet |

Ca să schimbi unul, dezactivează-l la _Setup > Input_ înainte să-l adaugi pe al tău [gest pentru touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), deoarece Hyprland nu acceptă două gesturi cu aceleași degete și aceeași direcție:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Ca să oprești toate gesturile Omarchy, setează `omarchy_default_gestures = false` aproape de începutul `~/.config/hypr/hyprland.lua`, înainte să se încarce valorile implicite Omarchy.

Pe laptopurile Dell XPS cu touchpad haptic, poți seta și intensitatea clicului la low, mid sau high la _Trigger > Hardware > Touchpad Haptics_.

## Tastarea în chineză, japoneză și coreeană

Aceste limbi se tastează printr-o metodă de introducere: tastezi sunete sau trăsături pe o tastatură obișnuită, iar metoda de introducere le transformă în caractere. Omarchy configurează una pentru tine și oferă fiecărei limbi aceleași taste rapide de comutare.

### Configurarea

La instalare, selectează japoneză, coreeană, chineză (simplificată, Pinyin), Taiwan (Zhuyin) sau Hong Kong (Cangjie) când programul de instalare te întreabă despre tastatură. Omarchy configurează automat tastatura și metoda de introducere corespunzătoare, inclusiv în timpul configurării inițiale offline la prima pornire.

| Opțiune la instalare | Metodă de introducere |
| --- | --- |
| Japoneză | Mozc |
| Japoneză (tastatură US) | Mozc cu un aspect de tastatură US |
| Coreeană | Hangul standard cu două seturi |
| Chineză (simplificată, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, în aranjamentul său Zhuyin standard |
| Hong Kong (Cangjie) | Cangjie, cu forme de caractere din Hong Kong |

După instalare, adaugă sau elimină metode de introducere la _Setup > Keyboard > Input Methods_. La fel ca _Layouts_, selectorul se deschide în meniul Omarchy cu selecțiile tale curente bifate. Dă clic sau apasă `Enter` ca să comuți o opțiune, iar fiecare modificare se aplică imediat. Deselectarea unei metode de introducere o elimină din ciclu fără să o dezinstaleze, iar aspectul de tastatură rămâne disponibil.

Selectarea unei limbi de introducere nu schimbă limba desktopului. Invers, alegerea limbii japoneze, coreene sau chineze la _Setup > Region > Language_ adaugă metoda ei de introducere atunci când nu ai încă niciuna.

### Comutarea în timp ce tastezi

Tastarea începe în modul latin.

| Tastă | Ce face |
| --- | --- |
| `Super + I` | Trece ciclic la următoarea metodă de introducere sau la următorul aspect de tastatură |
| `Super + Shift + I` | Trece ciclic înapoi, așa că, dacă ai trei configurate, te poți mișca între doi vecini |
| Atinge `Shift` singur | Iese dintr-o metodă de introducere precum Pinyin și trece la litere latine, apoi revine la următoarea atingere, așa cum funcționează Sogou, Microsoft Pinyin și macOS. `Shift` plus o literă tastează în continuare o literă mare. |
| 全角/半角 (tastaturi japoneze) | Comută introducerea în japoneză |
| 変換 / 無変換 (tastaturi japoneze) | Pornește / oprește introducerea în japoneză |
| 한/영 (coreeană) | Pornește și oprește Hangul |
| 한자 (coreeană) | Convertește în Hanja |

La coreeană, 한/영 și 한자 funcționează indiferent dacă tastatura ta are taste dedicate sau trimite pentru ele Right Alt și Right Ctrl, așa cum fac multe laptopuri. Așadar Right Alt și Right Ctrl nu sunt acolo modificatori obișnuiți, iar dictarea se comută în schimb cu `Alt + Space`.

Indicatorul de tastatură apare în dreapta barei de sus odată ce ai mai mult de un aspect de tastatură sau o metodă de introducere. Dă clic pe el ca să comuți limbile de introducere; japoneza afișează あ pentru hiragana. Dacă ai și mai multe aspecte de tastatură, dă clic dreapta pe indicator ca să treci ciclic prin ele.

Ca să alegi între opțiunile de caractere japoneze, comută la japoneză, tastează un cuvânt precum `nihongo`, apoi apasă `Space` de două ori. Apasă `Enter` ca să accepți alegerea.

### Bine de știut

- Hangul, Zhuyin și Cangjie rămân în pozițiile lor standard chiar și atunci când tastezi litere latine cu Dvorak, Colemak sau AZERTY. Dacă ale tale nu rămân, pentru că ai adăugat Hangul sau Chewing pe o versiune mai veche de Omarchy, deselectează și reselectează la _Setup > Keyboard > Input Methods_ ca să-i muți tastele acolo. Omarchy lasă în pace un motor cu care tastezi deja.
- `Ctrl + Space` rămâne disponibil pentru Tmux și Herdr, iar `Shift + CapsLock` rămâne tasta compose.
- `Super + I` funcționează alături de orice taste de comutare Fcitx folosești deja, iar tastele tale personalizate de comutare sunt păstrate. Poți suprascrie tasta rapidă la _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy și Array vin în același pachet ca Cangjie și apar în selectorul _Input Methods_.
- Metodele de introducere și tasta compose rulează ambele pe serviciul [Fcitx5](https://fcitx-im.org/) care rulează deja în fiecare sesiune. Pentru aspecte sau taste alternative ale motorului, instalează instrumentul său de setări cu `omarchy pkg add fcitx5-configtool` și lansează-l dintr-un terminal.

### Din terminal

`omarchy setup keyboard` și `omarchy setup input` deschid aceleași selectoare ca meniul. Ca să adaugi direct o limbă, folosește `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` sau `cangjie5`.
