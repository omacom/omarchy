# Tipkovnica, miš i touchpad

Rasporedi tipkovnice i jezici unosa biraju se iz izbornika Omarchy (`Super + Space`), pod _Postavke > Tipkovnica_. Sve finije postavke, poput brzine ponavljanja tipki, osjetljivosti pokazivača, prirodnog pomicanja i gesti touchpada, postavljaju se pod _Postavke > Hardver > Unos_, što vaše postavke unosa otvara u vašem uređivaču. Sve što tamo postavite zamjenjuje zadane postavke sustava Omarchy.

## Rasporedi tipkovnice

Odaberite rasporede kojima tipkate, poput engleskog i francuskog, pod _Postavke > Tipkovnica > Rasporedi_. Izbori su isti oni koje je ponudio instalacijski program. Ako ih imate više od jednog, pritisnite `Super + I` za kruženje kroz njih i `Super + Shift + I` za povratak ili upotrijebite pokazatelj tipkovnice koji se pojavljuje na desnoj strani gornje trake.

## Podešavanje tipkovnice, miša i touchpada

Hyprland vam omogućuje da sve svoje unose konfigurirate do najsitnijih detalja. Ponavljanje tipkovnice možete ubrzati do nadzvučne brzine ili natjerati touchpad da koristi prirodno pomicanje. Evo primjera onoga što treba staviti pod _Postavke > Hardver > Unos_:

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

Na wikiju sustava Hyprland možete [pogledati sve mogućnosti unosa](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Tipka Compose

CapsLock radi kao obični Caps Lock, a `Shift + CapsLock` je tipka Compose, tipka koja pokreće [brze emojije](10-hotkeys.md#quick-emojis) i [druga dovršavanja](10-hotkeys.md#quick-completions). Ako biste radije tipku Compose imali negdje drugdje, zamijenite `omarchy:shift_caps_compose` u `kb_options`. Ovaj primjer, primjerice, pomiče tipku Compose na desni Alt:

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

Gornji red tipkovnice prijenosnog računala prema zadanim postavkama šalje medijske tipke (glasnoću, svjetlinu i tako dalje), a držanje tipke `Fn` daje F1-F12. `Fn + Esc` to zaključava u obrnutom smjeru dok je ponovno ne pritisnete.

Većina tipkovnica sama pamti to zaključavanje. Prijenosna računala ASUS i tipkovnice u stilu Applea to prepuštaju Linuxu, koji ih pri svakom pokretanju postavlja na medijske tipke. Da bi umjesto toga počinjale s F1-F12, pokrenite `omarchy device keyboard toprow fnkeys` (i `omarchy device keyboard toprow mediakeys` za povratak). Na nekim prijenosnim računalima to stupa na snagu nakon ponovnog pokretanja. Računala Mac s procesorom Apple Silicon zadržavaju vlastitu postavku.

## Geste touchpada

Prijeđite prstima po touchpadu za kretanje po radnoj površini:

| Gesta | Radnja |
| --- | --- |
| Tri prsta lijevo / desno | Prethodni / sljedeći radni prostor, uključujući prazne |
| Tri prsta gore | Uključivanje/isključivanje AI konzole |
| Tri prsta dolje | Otvaranje izbornika Omarchy |
| Četiri prsta lijevo / desno | Premještanje aktivnog prozora na prethodni / sljedeći radni prostor |
| Četiri prsta dolje | Uključivanje/isključivanje cijelog zaslona |

Da biste neku gestu promijenili, prvo je poništite pod _Postavke > Hardver > Unos_ prije nego što dodate vlastitu [gestu touchpada](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), jer Hyprland neće prihvatiti dvije geste s istim prstima i smjerom:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Da biste isključili sve geste sustava Omarchy, postavite `omarchy_default_gestures = false` pri vrhu datoteke `~/.config/hypr/hyprland.lua`, prije nego što se učitaju zadane postavke sustava Omarchy.

Na prijenosnim računalima Dell XPS s haptičkim touchpadom jačinu klika možete postaviti na nisku, srednju ili visoku i pod _Okidač > Hardver > Haptika touchpada_.

## Tipkanje na kineskom, japanskom i korejskom

Ti se jezici tipkaju putem metode unosa: na običnoj tipkovnici tipkate zvukove ili poteze, a metoda unosa pretvara ih u znakove. Omarchy jednu postavlja za vas i svakom jeziku daje iste prečace za prebacivanje.

### Postavljanje

Prilikom instalacije odaberite japanski, korejski, kineski (pojednostavljeni, Pinyin), tajvanski (Zhuyin) ili hongkonški (Cangjie) kada vas instalacijski program upita za tipkovnicu. Omarchy automatski konfigurira tipkovnicu i odgovarajuću metodu unosa, uključujući tijekom izvanmrežnog postavljanja pri prvom pokretanju.

| Izbor u instalacijskom programu | Metoda unosa |
| --- | --- |
| Japanski | Mozc |
| Japanski (američka tipkovnica) | Mozc s američkim rasporedom tipkovnice |
| Korejski | Standardni Hangul s dva skupa |
| Kineski (pojednostavljeni, Pinyin) | Pinyin |
| Tajvanski (Zhuyin) | Chewing, u svom standardnom rasporedu Zhuyin |
| Hongkonški (Cangjie) | Cangjie, s hongkonškim oblicima znakova |

Nakon instalacije metode unosa dodajte ili uklonite pod _Postavke > Tipkovnica > Metode unosa_. Poput _Rasporeda_, birač se otvara unutar izbornika Omarchy s označenim vašim trenutačnim odabirima. Kliknite ili pritisnite `Enter` za uključivanje ili isključivanje izbora, a svaka se promjena primjenjuje odmah. Poništavanje odabira metode unosa uklanja je iz ciklusa bez deinstalacije, a raspored tipkovnice ostaje dostupan.

Odabir jezika unosa ne mijenja jezik radne površine. Obrnuto, odabir japanskog, korejskog ili kineskog pod _Postavke > Regija > Jezik_ dodaje njegovu metodu unosa kada još nemate nijednu.

### Prebacivanje tijekom tipkanja

Tipkanje počinje u latiničnom načinu.

| Tipka | Što radi |
| --- | --- |
| `Super + I` | Prelazi na sljedeću metodu unosa ili raspored tipkovnice |
| `Super + Shift + I` | Vraća se natrag, pa se s tri konfigurirane mogućnosti možete kretati između dva susjeda |
| Dodirnite sam `Shift` | Izlazi iz metode unosa poput Pinyin u latinična slova i vraća se natrag pri sljedećem dodiru, onako kako rade Sogou, Microsoft Pinyin i macOS. `Shift` plus slovo i dalje tipka veliko slovo. |
| 全角/半角 (japanske tipkovnice) | Uključuje/isključuje japanski unos |
| 変換 / 無変換 (japanske tipkovnice) | Uključuje / isključuje japanski unos |
| 한/영 (korejski) | Uključuje i isključuje Hangul |
| 한자 (korejski) | Pretvara u Hanjau |

Kod korejskog, 한/영 i 한자 rade bez obzira na to ima li vaša tipkovnica namjenske tipke ili za njih šalje desni Alt i desni Ctrl, kao što to čine mnoga prijenosna računala. Zato desni Alt i desni Ctrl ondje nisu obični modifikatori, a diktiranje se umjesto toga uključuje i isključuje s `Alt + Space`.

Pokazatelj tipkovnice pojavljuje se na desnoj strani gornje trake čim imate više od jednog rasporeda tipkovnice ili metode unosa. Kliknite ga za prebacivanje jezika unosa; japanski prikazuje あ za hiraganu. Ako imate i više rasporeda tipkovnice, desnom tipkom miša kliknite pokazatelj za kruženje kroz njih.

Da biste birali između japanskih znakova, prebacite se na japanski, utipkajte riječ poput `nihongo`, zatim dvaput pritisnite `Space`. Pritisnite `Enter` za prihvaćanje izbora.

### Dobro je znati

- Tipke Hangul, Zhuyin i Cangjie ostaju na svojim standardnim položajima čak i kada latinična slova tipkate s rasporedima Dvorak, Colemak ili AZERTY. Ako vaše ne ostaju, jer ste Hangul ili Chewing dodali na starijoj verziji sustava Omarchy, poništite njegov odabir i ponovno ga odaberite pod _Postavke > Tipkovnica > Metode unosa_ kako biste njegove tipke premjestili ondje. Omarchy ne dira mehanizam kojim već tipkate.
- `Ctrl + Space` ostaje dostupan za Tmux i Herdr, a `Shift + CapsLock` ostaje tipka Compose.
- `Super + I` radi uz sve tipke za prebacivanje Fcitx koje već koristite, a vaše prilagođene tipke za prebacivanje ostaju sačuvane. Prečac možete nadjačati pod _Postavke > Tipkovnica > Tipkovnički prečaci_.
- Quick, Boshiamy i Array dolaze u istom paketu kao Cangjie i pojavljuju se u biraču _Metode unosa_.
- Metode unosa i tipka Compose pokreću se na servisu [Fcitx5](https://fcitx-im.org/) koji je već pokrenut u svakoj sesiji. Za alternativne rasporede ili tipke mehanizma instalirajte njegov alat za postavke s `omarchy pkg add fcitx5-configtool` i pokrenite ga iz terminala.

### Iz terminala

`omarchy setup keyboard` i `omarchy setup input` otvaraju iste birače kao izbornik. Da biste izravno dodali jedan jezik, upotrijebite `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ili `cangjie5`.
