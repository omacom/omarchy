# Tipkovnica, miška, sledilna ploščica

Postavitve tipkovnice in jezike vnosa izberete v meniju Omarchy (`Super + Space`), pod _Nastavitve > Tipkovnica_. Vse podrobnejše nastavitve, kot so hitrost ponavljanja tipk, občutljivost kazalca, naravno drsenje in geste sledilne ploščice, nastavite pod _Nastavitve > Vnos_, kar odpre vaše nastavitve vnosa v vašem urejevalniku. Vse, kar tam nastavite, nadomesti privzete nastavitve Omarchy.

## Postavitve tipkovnice

Izberite postavitve, s katerimi tipkate, na primer angleško in francosko, pod _Nastavitve > Tipkovnica > Vnosi s tipkovnico_. Izbire so enake tistim, ki jih je ponudil namestitveni program. Če jih imate več kot eno, pritisnite `Super + I` za preklapljanje med njimi naprej in `Super + Shift + I` za nazaj ali uporabite kazalnik tipkovnice, ki se prikaže na desni strani zgornje vrstice.

## Prilagajanje tipkovnice, miške in sledilne ploščice

Hyprland vam omogoča zelo podrobno konfiguriranje vseh vnosov. Ponovni pritisk tipke lahko pospešite do nadzvočne hitrosti ali pa nastavite, da sledilna ploščica uporablja naravno drsenje. Tukaj je primer, kaj vstaviti pod _Nastavitve > Vnos_:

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

Na vikiju Hyprland si lahko [ogledate vse možnosti vnosa](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Tipka Compose

CapsLock deluje kot običajna tipka Caps Lock, `Shift + CapsLock` pa je tipka Compose, tipka, ki zažene [hitre emodžije](10-hotkeys.md#quick-emojis) in [druga dopolnjevanja](10-hotkeys.md#quick-completions). Če želite tipko Compose imeti drugje, zamenjajte `omarchy:shift_caps_compose` v `kb_options`. Ta primer na primer premakne tipko Compose na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Uporaba tipke Alt kot Super

Na nekaterih tipkovnicah ni priročno uporabljati tipke Windows ali Cmd kot Super. S to spremembo jo lahko zamenjate s tipko Alt:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkcijske tipke

Zgornja vrstica tipkovnice prenosnika privzeto pošilja predstavnostne tipke (glasnost, svetlost in tako naprej), ob držanju tipke `Fn` pa dobite F1-F12. `Fn + Esc` to zaklene v obratno smer, dokler je ne pritisnete znova.

Večina tipkovnic si ta zaklep zapomni sama. Prenosniki ASUS in tipkovnice v slogu Apple to prepustijo Linuxu, ki jih ob vsakem zagonu zažene s predstavnostnimi tipkami. Če želite, da se namesto tega zaženejo s F1-F12, zaženite `omarchy device keyboard toprow fnkeys` (in `omarchy device keyboard toprow mediakeys`, če želite nazaj). Na nekaterih prenosnikih začne veljati po ponovnem zagonu. Računalniki Apple Silicon Mac ohranijo svojo nastavitev.

## Geste sledilne ploščice

Podrsajte po sledilni ploščici za premikanje po namizju:

| Gesta | Dejanje |
| --- | --- |
| Trije prsti levo / desno | Prejšnji / naslednji delovni prostor, vključno s praznimi |
| Trije prsti navzgor | Preklopi konzolo AI |
| Trije prsti navzdol | Odpri meni Omarchy |
| Štirje prsti levo / desno | Premakni aktivno okno na prejšnji / naslednji delovni prostor |
| Štirje prsti navzdol | Preklopi celozaslonski način |

Če želite eno spremeniti, jo pod _Nastavitve > Vnos_ najprej odstranite, preden dodate svojo [gesto sledilne ploščice](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), saj Hyprland ne bo sprejel dveh gest z istimi prsti in v isti smeri:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Če želite izklopiti vse geste Omarchy, nastavite `omarchy_default_gestures = false` blizu vrha `~/.config/hypr/hyprland.lua`, preden se naložijo privzete nastavitve Omarchy.

Pri prenosnikih Dell XPS s haptično sledilno ploščico lahko pod _Sprožilec > Strojna oprema > Haptika sledilne ploščice_ nastavite tudi moč klika na nizko, srednjo ali visoko.

## Tipkanje v kitajščini, japonščini in korejščini

Te jezike tipkate prek načina vnosa: na običajni tipkovnici tipkate zvoke ali poteze, način vnosa pa jih spremeni v znake. Omarchy vam enega nastavi in vsem jezikom dodeli iste bližnjice za preklapljanje.

### Nastavitev

Ob namestitvi izberite japonščino, korejščino, kitajščino (poenostavljeno, Pinyin), Tajvan (Zhuyin) ali Hongkong (Cangjie), ko vas namestitveni program vpraša po tipkovnici. Omarchy samodejno konfigurira tipkovnico in ustrezni način vnosa, tudi med nastavitvijo brez povezave ob prvem zagonu.

| Izbira v namestitvenem programu | Način vnosa |
| --- | --- |
| Japonščina | Mozc |
| Japonščina (tipkovnica US) | Mozc s postavitvijo tipkovnice US |
| Korejščina | Standardni dvonaborni Hangul |
| Kitajščina (poenostavljena, Pinyin) | Pinyin |
| Tajvan (Zhuyin) | Chewing, v svoji standardni postavitvi Zhuyin |
| Hongkong (Cangjie) | Cangjie, s hongkonškimi oblikami znakov |

Po namestitvi dodajte ali odstranite načine vnosa pod _Nastavitve > Tipkovnica > Načini vnosa_. Tako kot _Vnosi s tipkovnico_ se izbirnik odpre v meniju Omarchy z označenimi vašimi trenutnimi izbirami. Kliknite ali pritisnite `Enter`, da preklopite izbiro, in vsaka sprememba začne veljati takoj. Če način vnosa odznačite, ga odstranite iz cikla, ne da bi ga odstranili iz sistema, postavitev tipkovnice pa ostane na voljo.

Izbira jezika vnosa ne spremeni jezika namizja. Obratno pa izbira japonščine, korejščine ali kitajščine pod _Nastavitve > Območje > Jezik_ doda njen način vnosa, kadar ga še nimate.

### Preklapljanje med tipkanjem

Tipkanje se začne v latinskem načinu.

| Tipka | Kaj naredi |
| --- | --- |
| `Super + I` | Preklopi na naslednji način vnosa ali postavitev tipkovnice |
| `Super + Shift + I` | Preklopi nazaj, tako da se lahko pri treh konfiguriranih premikate med dvema sosedoma |
| Samostojen dotik tipke `Shift` | Stopi iz načina vnosa, kot je Pinyin, v latinske črke in ob naslednjem dotiku nazaj, tako kot delujejo Sogou, Microsoft Pinyin in macOS. `Shift` skupaj s črko še vedno vpiše veliko črko. |
| 全角/半角 (japonske tipkovnice) | Preklopi japonski vnos |
| 変換 / 無変換 (japonske tipkovnice) | Vklopi / izklopi japonski vnos |
| 한/영 (korejščina) | Vklopi in izklopi Hangul |
| 한자 (korejščina) | Pretvori v Hanja |

Pri korejščini tipki 한/영 in 한자 delujeta ne glede na to, ali ima vaša tipkovnica namenski tipki ali zanju pošilja Right Alt in Right Ctrl, kot to počnejo številni prenosniki. Zato Right Alt in Right Ctrl tam nista navadni modifikacijski tipki, narekovanje pa se namesto tega preklaplja z `Alt + Space`.

Kazalnik tipkovnice se prikaže na desni strani zgornje vrstice, ko imate več kot eno postavitev tipkovnice ali način vnosa. Kliknite ga za preklop jezikov vnosa; japonščina prikaže あ za hiragano. Če imate tudi več postavitev tipkovnice, z desnim klikom na kazalnik preklapljate med njimi.

Če želite izbirati med japonskimi možnostmi znakov, preklopite na japonščino, vtipkajte besedo, kot je `nihongo`, nato dvakrat pritisnite `Space`. Pritisnite `Enter`, da potrdite svojo izbiro.

### Dobro je vedeti

- Tipke Hangul, Zhuyin in Cangjie ostanejo na svojih standardnih položajih, tudi ko latinske črke tipkate z Dvorak, Colemak ali AZERTY. Če vaše ne ostanejo, ker ste Hangul ali Chewing dodali v starejši različici Omarchy, ga pod _Nastavitve > Tipkovnica > Načini vnosa_ odznačite in znova izberite, da njegove tipke premaknete tja. Omarchy pusti pogon, s katerim že tipkate, pri miru.
- `Ctrl + Space` ostane na voljo za Tmux in Herdr, `Shift + CapsLock` pa ostane tipka Compose.
- `Super + I` deluje skupaj z vsemi tipkami za preklapljanje Fcitx, ki jih že uporabljate, vaše tipke za preklapljanje po meri pa se ohranijo. Bližnjico lahko preglasite pod _Nastavitve > Tipkovnica > Bližnjice na tipkovnici_.
- Quick, Boshiamy in Array so v istem paketu kot Cangjie in se prikažejo v izbirniku _Načini vnosa_.
- Načini vnosa in tipka Compose delujejo na storitvi [Fcitx5](https://fcitx-im.org/), ki že deluje v vsaki seji. Za alternativne postavitve ali tipke pogona namestite njegovo orodje za nastavitve z `omarchy pkg add fcitx5-configtool` in ga zaženite iz terminala.

### Iz terminala

`omarchy setup keyboard` in `omarchy setup input` odpreta ista izbirnika kot meni. Če želite neposredno dodati en jezik, uporabite `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ali `cangjie5`.
