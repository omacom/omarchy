# Tipkovnica, miš i dodirna pločica

Rasporedi tipkovnice i jezici unosa biraju se iz izbornika Omarchy (`Super + Space`), pod _Setup > Keyboard_. Sve finije postavke, poput brzine ponavljanja tipki, osjetljivosti pokazivača, prirodnog pomicanja i gesti dodirne pločice, postavljaju se pod _Setup > Input_, čime se vaše postavke unosa otvaraju u vašem uređivaču. Sve što tamo postavite zamjenjuje zadane postavke sustava Omarchy.

## Rasporedi tipkovnice

Rasporede kojima tipkate, poput engleskog i francuskog, odaberite pod _Setup > Keyboard > Keyboard Inputs_. Izbori su isti oni koje je ponudio program za instalaciju. Kad ih imate više od jednog, pritisnite `Super + I` za kruženje kroz njih i `Super + Shift + I` za povratak ili upotrijebite pokazatelj tipkovnice koji se pojavljuje desno na gornjoj traci.

## Podešavanje tipkovnice, miša i dodirne pločice

Hyprland vam omogućuje da sve svoje unose konfigurirate do najsitnijih detalja. Ponavljanje tipkovnice možete učiniti nadzvučno brzim ili dodirnu pločicu postaviti na prirodno pomicanje. Evo primjera onoga što treba staviti pod _Setup > Input_:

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

Na wikiju za Hyprland možete [pogledati sve mogućnosti unosa](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Tipka compose

CapsLock radi kao običan Caps Lock, a `Shift + CapsLock` je tipka compose, tipka koja pokreće [brze emojije](10-hotkeys.md#quick-emojis) i [ostala dovršavanja](10-hotkeys.md#quick-completions). Ako biste radije tipku compose imali negdje drugdje, zamijenite `omarchy:shift_caps_compose` u `kb_options`. Na primjer, ovime se tipka compose premješta na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Korištenje tipke Alt kao Super

Na nekim tipkovnicama nije praktično koristiti tipku Windows ili Cmd kao Super. Možete je zamijeniti s Alt ovom promjenom:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkcijske tipke

Gornji red tipkovnice prijenosnog računala prema zadanim postavkama šalje medijske tipke (glasnoću, svjetlinu i tako dalje), a držanjem tipke `Fn` dobivate F1-F12. `Fn + Esc` to zaključava u obrnutom redoslijedu dok je ponovno ne pritisnete.

Većina tipkovnica sama pamti to zaključavanje. Prijenosna računala ASUS i tipkovnice u stilu Applea to prepuštaju Linuxu, koji ih pri svakom pokretanju pokreće na medijskim tipkama. Kako bi umjesto toga počinjale na F1-F12, pokrenite `omarchy device keyboard toprow fnkeys` (i `omarchy device keyboard toprow mediakeys` za povratak). Na nekim prijenosnim računalima to stupa na snagu nakon ponovnog pokretanja. Računala Apple Silicon Mac zadržavaju vlastitu postavku.

## Geste dodirne pločice

Prijeđite prstima po dodirnoj pločici za kretanje po radnoj površini:

| Gesta | Radnja |
| --- | --- |
| Tri prsta lijevo / desno | Prethodni / sljedeći radni prostor, uključujući prazne |
| Tri prsta gore | Uključivanje/isključivanje AI konzole |
| Tri prsta dolje | Otvaranje izbornika Omarchy |
| Četiri prsta lijevo / desno | Premještanje aktivnog prozora na prethodni / sljedeći radni prostor |
| Četiri prsta dolje | Uključivanje/isključivanje cijelog zaslona |

Kako biste promijenili neku gestu, uklonite je pod _Setup > Input_ prije nego što dodate vlastitu [gestu dodirne pločice](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), jer Hyprland neće prihvatiti dvije geste na istim prstima i u istom smjeru:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Kako biste isključili sve geste sustava Omarchy, postavite `omarchy_default_gestures = false` pri vrhu datoteke `~/.config/hypr/hyprland.lua`, prije nego što se učitaju zadane postavke sustava Omarchy.

Na prijenosnim računalima Dell XPS s haptičkom dodirnom pločicom snagu klika možete postaviti i na nisku, srednju ili visoku pod _Trigger > Hardware > Touchpad Haptics_.

## Tipkanje na kineskom, japanskom i korejskom

Ti se jezici tipkaju putem metode unosa: na običnoj tipkovnici tipkate zvukove ili poteze, a metoda unosa pretvara ih u znakove. Omarchy jednu postavlja za vas i svim jezicima daje iste tipkovničke prečace za prebacivanje.

### Postavljanje

Prilikom instalacije odaberite japanski, korejski, kineski (pojednostavljeni, Pinyin), Taiwan (Zhuyin) ili Hong Kong (Cangjie) kada vas program za instalaciju pita za tipkovnicu. Omarchy automatski konfigurira tipkovnicu i odgovarajuću metodu unosa, uključujući tijekom izvanmrežnog postavljanja pri prvom pokretanju.

| Izbor u programu za instalaciju | Metoda unosa |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc s rasporedom američke tipkovnice |
| Korean | Standardni Hangul u dva seta |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, u svom standardnom rasporedu Zhuyin |
| Hong Kong (Cangjie) | Cangjie, s oblicima znakova za Hong Kong |

Nakon instalacije metode unosa dodajte ili uklonite pod _Setup > Keyboard > Input Methods_. Poput _Keyboard Inputs_, birač se otvara unutar izbornika Omarchy s označenim vašim trenutačnim odabirima. Kliknite ili pritisnite `Enter` za uključivanje ili isključivanje izbora, a svaka se promjena primjenjuje odmah. Poništavanjem odabira metode unosa uklanjate je iz ciklusa bez deinstalacije, a raspored tipkovnice ostaje dostupan.

Odabir jezika unosa ne mijenja jezik radne površine. Obrnuto, odabirom japanskog, korejskog ili kineskog pod _Setup > Region > Language_ dodaje se njegova metoda unosa kada još nemate nijednu.

### Prebacivanje tijekom tipkanja

Tipkanje počinje u latiničnom načinu.

| Tipka | Što radi |
| --- | --- |
| `Super + I` | Prelazi na sljedeću metodu unosa ili raspored tipkovnice |
| `Super + Shift + I` | Vraća se unatrag, pa se s tri konfigurirane možete kretati između dva susjeda |
| Dodirnite sam `Shift` | Izlazi iz metode unosa poput Pinyin u latinična slova i ponovnim se dodirom vraća, onako kako rade Sogou, Microsoft Pinyin i macOS. `Shift` plus slovo i dalje tipka veliko slovo. |
| 全角/半角 (Japanese keyboards) | Uključuje/isključuje japanski unos |
| 変換 / 無変換 (Japanese keyboards) | Uključuje / isključuje japanski unos |
| 한/영 (Korean) | Uključuje i isključuje Hangul |
| 한자 (Korean) | Pretvara u Hanja |

Kod korejskog, 한/영 i 한자 rade bez obzira na to ima li vaša tipkovnica namjenske tipke ili za njih šalje Right Alt i Right Ctrl, kao što to čine mnoga prijenosna računala. Zato Right Alt i Right Ctrl tamo nisu obični modifikatori, a diktiranje se umjesto toga uključuje i isključuje pomoću `Alt + Space`.

Pokazatelj tipkovnice pojavljuje se desno na gornjoj traci čim imate više od jednog rasporeda tipkovnice ili metode unosa. Kliknite ga za prebacivanje jezika unosa; japanski prikazuje あ za hiraganu. Ako imate i više rasporeda tipkovnice, kliknite pokazatelj desnom tipkom za kruženje kroz njih.

Kako biste birali između japanskih znakova, prebacite se na japanski, upišite riječ poput `nihongo`, a zatim dvaput pritisnite `Space`. Pritisnite `Enter` za prihvaćanje svog izbora.

### Dobro je znati

- Tipke za Hangul, Zhuyin i Cangjie ostaju na svojim standardnim položajima čak i kada latinična slova tipkate s Dvorak, Colemak ili AZERTY. Ako vaše ne ostaju, jer ste Hangul ili Chewing dodali na starijoj verziji sustava Omarchy, poništite njegov odabir i ponovno ga odaberite pod _Setup > Keyboard > Input Methods_ kako bi se njegove tipke premjestile tamo. Omarchy ostavlja na miru pogon kojim već tipkate.
- `Ctrl + Space` ostaje dostupan za Tmux i Herdr, a `Shift + CapsLock` ostaje tipka compose.
- `Super + I` radi uz sve tipke za prebacivanje u Fcitx koje već koristite, a vaše prilagođene tipke za prebacivanje ostaju sačuvane. Tipkovnički prečac možete nadjačati pod _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy i Array dolaze u istom paketu kao Cangjie i pojavljuju se u biraču _Input Methods_.
- Metode unosa i tipka compose rade na servisu [Fcitx5](https://fcitx-im.org/) koji već radi u svakoj sesiji. Za alternativne rasporede ili tipke pogona instalirajte njegov alat za postavke pomoću `omarchy pkg add fcitx5-configtool` i pokrenite ga iz terminala.

### Iz terminala

`omarchy setup keyboard` i `omarchy setup input` otvaraju iste birače kao izbornik. Za izravno dodavanje jednog jezika upotrijebite `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ili `cangjie5`.
