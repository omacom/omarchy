# Tipkovnica, miška, sledilna ploščica

Postavitve tipkovnice in jezike vnosa izberete v meniju Omarchy (`Super + Space`) pod _Setup > Keyboard_. Vse podrobnejše, kot so hitrost ponavljanja tipk, občutljivost kazalca, naravno drsenje in poteze na sledilni ploščici, nastavite pod _Setup > Hardware > Input_, kar vaše nastavitve vnosa odpre v vašem urejevalniku. Kar koli tam nastavite, nadomesti privzete nastavitve Omarchy.

## Postavitve tipkovnice

Postavitve, s katerimi tipkate, na primer angleško in francosko, izberete pod _Setup > Keyboard > Layouts_. Izbire so iste, kot jih je ponudil namestitveni program. Če jih imate več kot eno, pritisnite `Super + I`, da krožite med njimi, in `Super + Shift + I`, da greste nazaj, ali pa uporabite kazalnik tipkovnice, ki se prikaže na desni strani zgornje vrstice.

## Uglaševanje tipkovnice, miške in sledilne ploščice

Hyprland vam omogoča, da vse svoje vnose konfigurirate do podrobnosti. Ponavljanje tipkovnice lahko naredite nadzvočno hitro ali pa sledilno ploščico nastavite na naravno drsenje. Tukaj je primer, kaj vnesti pod _Setup > Hardware > Input_:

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

Na wikiju Hyprland si lahko [ogledate vse možnosti vnosa](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Tipka za sestavljanje

CapsLock deluje kot običajna tipka Caps Lock, `Shift + CapsLock` pa je tipka za sestavljanje, tipka, ki začne [hitre emojije](10-hotkeys.md#quick-emojis) in [druga dopolnjevanja](10-hotkeys.md#quick-completions). Če želite tipko za sestavljanje raje drugje, v `kb_options` zamenjajte `omarchy:shift_caps_compose`. Na primer, s tem tipko za sestavljanje premaknete na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Uporaba tipke Alt kot Super

Na nekaterih tipkovnicah ni priročno uporabljati tipke Windows ali Cmd kot Super. Z naslednjo spremembo jo lahko zamenjate s tipko Alt:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkcijske tipke

Zgornja vrsta tipkovnice prenosnika privzeto pošilja predstavnostne tipke (glasnost, svetlost itd.), ob držanju tipke `Fn` pa dobite F1-F12. `Fn + Esc` to zaklene v obratno smer, dokler je ne pritisnete znova.

Večina tipkovnic si ta zaklep zapomni sama. Prenosniki ASUS in tipkovnice v slogu Apple to prepustijo Linuxu, ki jih ob vsakem zagonu zažene s predstavnostnimi tipkami. Če želite, da se namesto tega zaženejo s F1-F12, zaženite `omarchy device keyboard toprow fnkeys` (za vrnitev pa `omarchy device keyboard toprow mediakeys`). Pri nekaterih prenosnikih začne veljati šele po ponovnem zagonu. Računalniki Mac z Apple Silicon ohranijo svojo nastavitev.

## Poteze na sledilni ploščici

Podrsajte po sledilni ploščici za premikanje po namizju:

| Poteza | Dejanje |
| --- | --- |
| Trije prsti levo / desno | Prejšnji / naslednji delovni prostor, vključno s praznimi |
| Trije prsti navzgor | Preklopi konzolo AI |
| Trije prsti navzdol | Odpri meni Omarchy |
| Štirje prsti levo / desno | Premakni aktivno okno na prejšnji / naslednji delovni prostor |
| Štirje prsti navzdol | Preklopi celozaslonski način |

Če želite eno spremeniti, jo pod _Setup > Hardware > Input_ najprej odstranite, nato pa dodajte svojo [potezo na sledilni ploščici](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), saj Hyprland ne bo sprejel dveh potez z istim številom prstov in v isto smer:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Če želite izklopiti vse poteze Omarchy, nastavite `omarchy_default_gestures = false` blizu vrha `~/.config/hypr/hyprland.lua`, še preden se naložijo privzete nastavitve Omarchy.

Pri prenosnikih Dell XPS s haptično sledilno ploščico lahko pod _Trigger > Hardware > Touchpad Haptics_ nastavite tudi moč klika na nizko, srednjo ali visoko.

## Tipkanje v kitajščini, japonščini in korejščini

Te jezike tipkate prek načina vnosa: na običajni tipkovnici tipkate glasove ali poteze, način vnosa pa jih spremeni v znake. Omarchy enega nastavi namesto vas in vsem jezikom dodeli iste bližnjice za preklapljanje.

### Nastavitev

Med namestitvijo izberite Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) ali Hong Kong (Cangjie), ko vas namestitveni program vpraša po tipkovnici. Omarchy samodejno konfigurira tipkovnico in ustrezni način vnosa, tudi med nastavitvijo ob prvem zagonu brez povezave.

| Izbira v namestitvenem programu | Način vnosa |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc s postavitvijo tipkovnice US |
| Korean | Standardni Hangul z dvema naboroma |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing v svoji standardni postavitvi Zhuyin |
| Hong Kong (Cangjie) | Cangjie z oblikami znakov za Hong Kong |

Po namestitvi načine vnosa dodate ali odstranite pod _Setup > Keyboard > Input Methods_. Tako kot _Layouts_ se tudi ta izbirnik odpre v meniju Omarchy, vaše trenutne izbire pa so označene. Kliknite ali pritisnite `Enter`, da preklopite izbiro, vsaka sprememba pa začne veljati takoj. Če način vnosa odznačite, ga odstranite iz kroženja, ne da bi ga odstranili iz sistema, postavitev tipkovnice pa ostane na voljo.

Izbira jezika vnosa ne spremeni jezika namizja. Obratno pa velja, da izbira japonščine, korejščine ali kitajščine pod _Setup > Region > Language_ doda njen način vnosa, če ga še nimate.

### Preklapljanje med tipkanjem

Tipkanje se začne v latinskem načinu.

| Tipka | Kaj naredi |
| --- | --- |
| `Super + I` | Kroži na naslednji način vnosa ali postavitev tipkovnice |
| `Super + Shift + I` | Kroži nazaj, tako da se lahko pri treh konfiguriranih premikate med dvema sosedoma |
| Samostojen dotik tipke `Shift` | Iz načina vnosa, kot je Pinyin, stopi v latinske črke in ob naslednjem dotiku nazaj, tako kot delujejo Sogou, Microsoft Pinyin in macOS. `Shift` skupaj s črko še vedno vpiše veliko črko. |
| 全角/半角 (japonske tipkovnice) | Preklopi japonski vnos |
| 変換 / 無変換 (japonske tipkovnice) | Vklopi / izklopi japonski vnos |
| 한/영 (korejska) | Vklopi in izklopi Hangul |
| 한자 (korejska) | Pretvori v Hanja |

Pri korejščini 한/영 in 한자 delujeta ne glede na to, ali ima vaša tipkovnica namenski tipki ali zanju pošilja Right Alt in Right Ctrl, kot to počnejo številni prenosniki. Zato Right Alt in Right Ctrl tam nista navadna modifikatorja, narekovanje pa se namesto tega preklaplja z `Alt + Space`.

Kazalnik tipkovnice se prikaže na desni strani zgornje vrstice, ko imate več kot eno postavitev tipkovnice ali način vnosa. Kliknite ga, da preklopite jezike vnosa; japonščina za hiragano prikaže あ. Če imate tudi več postavitev tipkovnice, z desnim klikom na kazalnik krožite med njimi.

Če želite izbrati med japonskimi možnostmi znakov, preklopite na japonščino, vtipkajte besedo, kot je `nihongo`, nato dvakrat pritisnite `Space`. Pritisnite `Enter`, da potrdite izbiro.

### Dobro je vedeti

- Tipke za Hangul, Zhuyin in Cangjie ostanejo na svojih standardnih mestih, tudi ko latinske črke tipkate z Dvorak, Colemak ali AZERTY. Če vaše ne ostanejo, ker ste Hangul ali Chewing dodali v starejši različici Omarchy, ga pod _Setup > Keyboard > Input Methods_ odznačite in znova izberite, da njegove tipke premaknete tja. Omarchy pusti mehanizem, s katerim že tipkate, pri miru.
- `Ctrl + Space` ostane na voljo za Tmux in Herdr, `Shift + CapsLock` pa ostane tipka za sestavljanje.
- `Super + I` deluje skupaj z vsemi tipkami za preklapljanje Fcitx, ki jih že uporabljate, vaše tipke za preklapljanje po meri pa so ohranjene. Bližnjico lahko nadomestite pod _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy in Array so v istem paketu kot Cangjie in se prikažejo v izbirniku _Input Methods_.
- Načini vnosa in tipka za sestavljanje delujejo na storitvi [Fcitx5](https://fcitx-im.org/), ki že teče v vsaki seji. Za alternativne postavitve ali tipke mehanizmov namestite njegovo orodje za nastavitve z `omarchy pkg add fcitx5-configtool` in ga zaženite iz terminala.

### Iz terminala

`omarchy setup keyboard` in `omarchy setup input` odpreta ista izbirnika kot meni. Če želite en jezik dodati neposredno, uporabite `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ali `cangjie5`.
