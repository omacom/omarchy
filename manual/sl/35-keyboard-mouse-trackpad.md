# Tipkovnica, miška, sledilna ploščica

Postavitve tipkovnice in jezike vnosa izberete v meniju Omarchy (`Super + Space`), pod _Setup > Keyboard_. Vse podrobnejše stvari, kot so hitrost ponavljanja tipk, občutljivost kazalca, naravno drsenje in poteze sledilne ploščice, nastavite pod _Setup > Input_, kar odpre vaše nastavitve vnosa v vašem urejevalniku. Kar koli tam nastavite, nadomesti privzete nastavitve Omarchy.

## Postavitve tipkovnice

Postavitve, s katerimi tipkate, na primer angleško in francosko, izberite pod _Setup > Keyboard > Layouts_. Izbire so iste, kot jih je ponudil namestitveni program. Če jih imate več kot eno, pritisnite `Super + I` za kroženje med njimi in `Super + Shift + I` za nazaj, ali uporabite kazalnik tipkovnice, ki se prikaže na desni strani zgornje vrstice.

## Uravnavanje tipkovnice, miške in sledilne ploščice

Hyprland omogoča zelo podrobno konfiguracijo vseh vaših vnosov. Ponovitev tipkovnice lahko nastavite na nadzvočno hitrost ali pa sledilno ploščico nastavite na naravno drsenje. Tukaj je primer, kaj vstaviti pod _Setup > Input_:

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

[Vse možnosti vnosa si lahko ogledate](https://wiki.hypr.land/Configuring/Basics/Variables/#input) na wikiju Hyprland.

### Tipka compose

CapsLock deluje kot običajna tipka Caps Lock, `Shift + CapsLock` pa je tipka compose, tipka, ki začne [hitre emojije](10-hotkeys.md#quick-emojis) in [druga dopolnjevanja](10-hotkeys.md#quick-completions). Če želite tipko compose raje drugje, zamenjajte `omarchy:shift_caps_compose` v `kb_options`. Ta primer na primer premakne tipko compose na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Uporaba tipke Alt kot Super

Na nekaterih tipkovnicah tipke Windows ali Cmd ni priročno uporabljati kot Super. Zamenjate jo lahko z Alt s to spremembo:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkcijske tipke

Zgornja vrsta tipkovnice na prenosniku privzeto pošilja predstavnostne tipke (glasnost, svetlost in tako naprej), držanje `Fn` pa da F1-F12. `Fn + Esc` to zaklene v obratni smeri, dokler je znova ne pritisnete.

Večina tipkovnic si ta zaklep zapomni sama. Prenosniki ASUS in tipkovnice v slogu Apple to prepustijo Linuxu, ki jih ob vsakem zagonu zažene na predstavnostnih tipkah. Če želite, da se namesto tega začnejo na F1-F12, zaženite `omarchy device keyboard toprow fnkeys` (in `omarchy device keyboard toprow mediakeys` za vrnitev nazaj). Pri nekaterih prenosnikih začne veljati po ponovnem zagonu. Maci z Apple Silicon ohranijo svojo nastavitev.

## Poteze sledilne ploščice

Podrsajte po sledilni ploščici za premikanje po namizju:

| Poteza | Dejanje |
| --- | --- |
| Trije prsti levo / desno | Prejšnji / naslednji delovni prostor, vključno s praznimi |
| Trije prsti navzgor | Preklop konzole AI |
| Trije prsti navzdol | Odpre meni Omarchy |
| Štirje prsti levo / desno | Premakne aktivno okno na prejšnji / naslednji delovni prostor |
| Štirje prsti navzdol | Preklop celozaslonskega načina |

Če želite eno spremeniti, jo pod _Setup > Input_ odstranite, preden dodate svojo [potezo sledilne ploščice](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), saj Hyprland ne bo sprejel dveh potez z istimi prsti in v isti smeri:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Če želite izklopiti vse poteze Omarchy, nastavite `omarchy_default_gestures = false` blizu vrha `~/.config/hypr/hyprland.lua`, preden se naložijo privzete nastavitve Omarchy.

Pri prenosnikih Dell XPS s haptično sledilno ploščico lahko moč klika nastavite tudi na nizko, srednjo ali visoko pod _Trigger > Hardware > Touchpad Haptics_.

## Tipkanje v kitajščini, japonščini in korejščini

Te jezike tipkate prek metode vnosa: na navadni tipkovnici tipkate zvoke ali poteze, metoda vnosa pa jih pretvori v znake. Omarchy eno nastavi za vas in vsem jezikom dodeli iste bližnjične tipke za preklapljanje.

### Nastavitev

Ob namestitvi izberite japonščino, korejščino, kitajščino (poenostavljeno, Pinyin), Tajvan (Zhuyin) ali Hongkong (Cangjie), ko vas namestitveni program vpraša po vaši tipkovnici. Omarchy samodejno konfigurira tipkovnico in ustrezno metodo vnosa, tudi med nastavitvijo ob prvem zagonu brez povezave.

| Izbira v namestitvenem programu | Metoda vnosa |
| --- | --- |
| Japonščina | Mozc |
| Japonščina (ameriška tipkovnica) | Mozc s postavitvijo ameriške tipkovnice |
| Korejščina | Standardni dvonaborni Hangul |
| Kitajščina (poenostavljena, Pinyin) | Pinyin |
| Tajvan (Zhuyin) | Chewing, v svoji standardni razporeditvi Zhuyin |
| Hongkong (Cangjie) | Cangjie, s hongkonškimi oblikami znakov |

Po namestitvi dodajajte ali odstranjujte metode vnosa pod _Setup > Keyboard > Input Methods_. Tako kot se _Layouts_, se izbirnik odpre znotraj menija Omarchy z vašimi trenutnimi izbirami označenimi. Kliknite ali pritisnite `Enter`, da preklopite izbiro, in vsaka sprememba začne veljati takoj. Preklic izbire metode vnosa jo odstrani iz kroga, ne da bi jo odstranil iz sistema, postavitev tipkovnice pa ostane na voljo.

Izbira jezika vnosa ne spremeni jezika namizja. Obratno pa izbira japonščine, korejščine ali kitajščine pod _Setup > Region > Language_ doda njeno metodo vnosa, kadar je še nimate.

### Preklapljanje med tipkanjem

Tipkanje se začne v latinskem načinu.

| Tipka | Kaj naredi |
| --- | --- |
| `Super + I` | Preklopi na naslednjo metodo vnosa ali postavitev tipkovnice |
| `Super + Shift + I` | Preklopi nazaj, tako da se lahko pri treh konfiguriranih premikate med dvema sosednjima |
| Pritisnite samo `Shift` | Izstopi iz metode vnosa, kot je Pinyin, v latinske črke in ob naslednjem pritisku nazaj, tako kot delujejo Sogou, Microsoft Pinyin in macOS. `Shift` skupaj s črko še vedno vpiše veliko črko. |
| 全角/半角 (japonske tipkovnice) | Preklopi japonski vnos |
| 変換 / 無変換 (japonske tipkovnice) | Vklopi / izklopi japonski vnos |
| 한/영 (korejščina) | Vklopi in izklopi Hangul |
| 한자 (korejščina) | Pretvori v Hanja |

Pri korejščini 한/영 in 한자 delujeta, ne glede na to, ali ima vaša tipkovnica namenske tipke ali zanje pošilja Right Alt in Right Ctrl, kot to počnejo številni prenosniki. Zato Right Alt in Right Ctrl tam nista navadna modifikatorja, narekovanje pa namesto tega preklapljate z `Alt + Space`.

Kazalnik tipkovnice se prikaže na desni strani zgornje vrstice, ko imate več kot eno postavitev tipkovnice ali metodo vnosa. Kliknite ga za preklop jezikov vnosa; japonščina prikaže あ za hiragano. Če imate tudi več postavitev tipkovnice, z desno tipko kliknite kazalnik, da krožite med njimi.

Če želite izbirati med japonskimi možnostmi znakov, preklopite na japonščino, vtipkajte besedo, kot je `nihongo`, nato dvakrat pritisnite `Space`. Pritisnite `Enter`, da sprejmete svojo izbiro.

### Dobro je vedeti

- Tipke Hangul, Zhuyin in Cangjie ostanejo na svojih standardnih položajih, tudi ko latinske črke tipkate z Dvorak, Colemak ali AZERTY. Če vaše ne ostanejo, ker ste Hangul ali Chewing dodali v starejši različici Omarchy, prekličite izbiro in jo znova izberite pod _Setup > Keyboard > Input Methods_, da se njene tipke premaknejo tja. Omarchy motor, s katerim že tipkate, pusti pri miru.
- `Ctrl + Space` ostane na voljo za Tmux in Herdr, `Shift + CapsLock` pa ostane tipka compose.
- `Super + I` deluje skupaj z vsemi tipkami za preklapljanje Fcitx, ki jih že uporabljate, vaše tipke za preklapljanje po meri pa so ohranjene. Bližnjico lahko preglasite pod _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy in Array so v istem paketu kot Cangjie in se prikažejo v izbirniku _Input Methods_.
- Metode vnosa in tipka compose obe delujeta na storitvi [Fcitx5](https://fcitx-im.org/), ki že teče v vsaki seji. Za alternativne postavitve ali tipke motorja namestite njegovo orodje za nastavitve z `omarchy pkg add fcitx5-configtool` in ga zaženite iz terminala.

### Iz terminala

`omarchy setup keyboard` in `omarchy setup input` odpreta ista izbirnika kot meni. Če želite en jezik dodati neposredno, uporabite `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ali `cangjie5`.
