# Tipkovnica, miš, dodirna pločica

Rasporedi tipkovnice i jezici unosa biraju se iz izbornika Omarchy (`Super + Space`), pod _Setup > Keyboard_. Sve finije postavke, poput brzine ponavljanja tipki, osjetljivosti pokazivača, prirodnog pomicanja i gesti dodirne pločice, postavljaju se pod _Setup > Input_, čime se vaše postavke unosa otvaraju u vašem uređivaču. Sve što tamo postavite zamjenjuje zadane postavke sustava Omarchy.

## Rasporedi tipkovnice

Odaberite rasporede kojima tipkate, poput engleskog i francuskog, pod _Setup > Keyboard > Layouts_. Izbori su isti oni koje je ponudio program za instalaciju. Ako ih imate više od jednog, pritisnite `Super + I` za kruženje kroz njih i `Super + Shift + I` za povratak ili upotrijebite indikator tipkovnice koji se pojavljuje na desnoj strani gornje trake.

## Podešavanje tipkovnice, miša i dodirne pločice

Hyprland vam omogućuje da sve svoje unose konfigurirate do najsitnijih detalja. Ponavljanje tipkovnice možete učiniti nadzvučno brzim ili postaviti dodirnu pločicu da koristi prirodno pomicanje. Evo primjera što staviti pod _Setup > Input_:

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

Možete [vidjeti sve opcije unosa](https://wiki.hypr.land/Configuring/Basics/Variables/#input) na wikiju sustava Hyprland.

### Tipka compose

CapsLock radi kao obični Caps Lock, a `Shift + CapsLock` je tipka compose, tipka koja pokreće [brze emojije](10-hotkeys.md#quick-emojis) i [druga dovršavanja](10-hotkeys.md#quick-completions). Ako biste tipku compose radije imali drugdje, zamijenite `omarchy:shift_caps_compose` u `kb_options`. Na primjer, ovo pomiče tipku compose na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Korištenje tipke Alt kao Super

Na nekim tipkovnicama nije praktično koristiti tipku Windows ili Cmd kao Super. Možete je zamijeniti s tipkom Alt ovom promjenom:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkcijske tipke

Gornji red tipkovnice prijenosnog računala prema zadanim postavkama šalje medijske tipke (glasnoću, svjetlinu i tako dalje), a držanjem tipke `Fn` dobivate F1-F12. `Fn + Esc` zaključava to na obrnuti način dok je ponovno ne pritisnete.

Većina tipkovnica sama pamti to zaključavanje. Prijenosna računala ASUS i tipkovnice u stilu Applea to prepuštaju Linuxu, koji ih pri svakom pokretanju postavlja na medijske tipke. Da bi umjesto toga počinjale s F1-F12, pokrenite `omarchy device keyboard toprow fnkeys` (i `omarchy device keyboard toprow mediakeys` za povratak). Na nekim prijenosnim računalima to stupa na snagu nakon ponovnog pokretanja. Macovi s Apple Silicon zadržavaju vlastitu postavku.

## Geste dodirne pločice

Prijeđite prstom po dodirnoj pločici za kretanje po radnoj površini:

| Gesta | Radnja |
| --- | --- |
| Tri prsta lijevo / desno | Prethodni / sljedeći radni prostor, uključujući prazne |
| Tri prsta gore | Prebacivanje AI konzole |
| Tri prsta dolje | Otvaranje izbornika Omarchy |
| Četiri prsta lijevo / desno | Premještanje aktivnog prozora na prethodni / sljedeći radni prostor |
| Četiri prsta dolje | Prebacivanje cijelog zaslona |

Da biste promijenili jednu, poništite je pod _Setup > Input_ prije dodavanja vlastite [geste dodirne pločice](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), jer Hyprland neće prihvatiti dvije geste na istim prstima i u istom smjeru:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Da biste isključili sve geste sustava Omarchy, postavite `omarchy_default_gestures = false` pri vrhu datoteke `~/.config/hypr/hyprland.lua`, prije nego što se učitaju zadane postavke sustava Omarchy.

Na prijenosnim računalima Dell XPS s haptičkom dodirnom pločicom možete pod _Trigger > Hardware > Touchpad Haptics_ postaviti i jačinu klika na nisku, srednju ili visoku.

## Tipkanje na kineskom, japanskom i korejskom

Ti se jezici tipkaju putem metode unosa: na običnoj tipkovnici tipkate zvukove ili poteze, a metoda unosa pretvara ih u znakove. Omarchy jednu postavlja za vas i svakom jeziku daje iste prečace za prebacivanje.

### Postavljanje

Prilikom instalacije odaberite japanski, korejski, kineski (pojednostavljeni, Pinyin), Taiwan (Zhuyin) ili Hong Kong (Cangjie) kada vas program za instalaciju pita za tipkovnicu. Omarchy automatski konfigurira tipkovnicu i odgovarajuću metodu unosa, uključujući tijekom izvanmrežnog postavljanja pri prvom pokretanju.

| Odabir u programu za instalaciju | Metoda unosa |
| --- | --- |
| Japanski | Mozc |
| Japanski (američka tipkovnica) | Mozc s američkim rasporedom tipkovnice |
| Korejski | Standardni Hangul s dva skupa |
| Kineski (pojednostavljeni, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, u svojem standardnom rasporedu Zhuyin |
| Hong Kong (Cangjie) | Cangjie, s hongkonškim oblicima znakova |

Nakon instalacije dodajte ili uklonite metode unosa pod _Setup > Keyboard > Input Methods_. Poput _Layouts_, birač se otvara unutar izbornika Omarchy s označenim vašim trenutačnim odabirima. Kliknite ili pritisnite `Enter` za prebacivanje odabira i svaka se promjena primjenjuje odmah. Poništavanje odabira metode unosa uklanja je iz ciklusa bez deinstalacije, a raspored tipkovnice ostaje dostupan.

Odabir jezika unosa ne mijenja jezik radne površine. Obrnuto, odabir japanskog, korejskog ili kineskog pod _Setup > Region > Language_ dodaje njegovu metodu unosa ako je još nemate.

### Prebacivanje tijekom tipkanja

Tipkanje počinje u latiničnom načinu.

| Tipka | Što radi |
| --- | --- |
| `Super + I` | Kruži na sljedeću metodu unosa ili raspored tipkovnice |
| `Super + Shift + I` | Kruži unatrag, pa se s tri konfigurirane možete kretati između dva susjeda |
| Dodirnite sam `Shift` | Izlazi iz metode unosa poput Pinyin u latinična slova i vraća se natrag sljedećim dodirom, onako kako rade Sogou, Microsoft Pinyin i macOS. `Shift` plus slovo i dalje tipka veliko slovo. |
| 全角/半角 (japanske tipkovnice) | Prebacuje japanski unos |
| 変換 / 無変換 (japanske tipkovnice) | Uključuje / isključuje japanski unos |
| 한/영 (korejski) | Uključuje i isključuje Hangul |
| 한자 (korejski) | Pretvara u Hanja |

Kod korejskog, 한/영 i 한자 rade bez obzira ima li vaša tipkovnica namjenske tipke ili za njih šalje Right Alt i Right Ctrl, kao što to čine mnoga prijenosna računala. Zato Right Alt i Right Ctrl tamo nisu obični modifikatori, a diktiranje se umjesto toga prebacuje s `Alt + Space`.

Indikator tipkovnice pojavljuje se na desnoj strani gornje trake čim imate više od jednog rasporeda tipkovnice ili metode unosa. Kliknite ga za prebacivanje jezika unosa; japanski prikazuje あ za hiraganu. Ako imate i više rasporeda tipkovnice, desnom tipkom kliknite indikator za kruženje kroz njih.

Da biste birali između japanskih prijedloga znakova, prebacite se na japanski, upišite riječ poput `nihongo`, zatim dvaput pritisnite `Space`. Pritisnite `Enter` za prihvaćanje svojeg odabira.

### Dobro je znati

- Tipke Hangul, Zhuyin i Cangjie ostaju na svojim standardnim položajima čak i kada latinična slova tipkate s Dvorak, Colemak ili AZERTY. Ako vaše ne ostaju, jer ste Hangul ili Chewing dodali na starijoj verziji sustava Omarchy, poništite odabir i ponovno ga odaberite pod _Setup > Keyboard > Input Methods_ da biste njegove tipke premjestili tamo. Omarchy ne dira mehanizam kojim već tipkate.
- `Ctrl + Space` ostaje dostupan za Tmux i Herdr, a `Shift + CapsLock` ostaje tipka compose.
- `Super + I` radi uz sve tipke za prebacivanje Fcitx koje već koristite, a vaše prilagođene tipke za prebacivanje ostaju sačuvane. Prečac možete nadjačati pod _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy i Array dolaze u istom paketu kao Cangjie i pojavljuju se u biraču _Input Methods_.
- Metode unosa i tipka compose obje rade na usluzi [Fcitx5](https://fcitx-im.org/) koja već radi u svakoj sesiji. Za alternativne rasporede ili tipke mehanizma instalirajte njegov alat za postavke s `omarchy pkg add fcitx5-configtool` i pokrenite ga iz terminala.

### Iz terminala

`omarchy setup keyboard` i `omarchy setup input` otvaraju iste birače kao izbornik. Da biste izravno dodali jedan jezik, upotrijebite `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ili `cangjie5`.
