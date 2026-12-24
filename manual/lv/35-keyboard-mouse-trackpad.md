# Tastatūra, pele, skārienpaliktnis

Tastatūras izkārtojumi un ievades valodas tiek izvēlētas Omarchy izvēlnē (`Super + Space`) sadaļā _Setup > Keyboard_. Visam smalkākajam, piemēram, taustiņu atkārtošanas ātrumam, rādītāja jutībai, dabiskajai ritināšanai un skārienpaliktņa žestiem, ir sadaļa _Setup > Input_, kas jūsu redaktorā atver ievades iestatījumus. Viss, ko tur iestatāt, aizstāj Omarchy noklusējumus.

## Tastatūras izkārtojumi

Izkārtojumus, ar kuriem rakstāt, piemēram, English un French, izvēlieties sadaļā _Setup > Keyboard > Layouts_. Izvēles ir tās pašas, ko piedāvāja instalētājs. Ja ir vairāk nekā viens, nospiediet `Super + I`, lai pārslēgtos starp tiem ciklā, un `Super + Shift + I`, lai dotos atpakaļ, vai izmantojiet tastatūras indikatoru, kas parādās augšējās joslas labajā pusē.

## Tastatūras, peles un skārienpaliktņa pielāgošana

Hyprland ļauj ļoti detalizēti konfigurēt visas ievades ierīces. Varat padarīt tastatūras atkārtošanu virsskaņas ātru vai likt skārienpaliktnim izmantot dabisko ritināšanu. Lūk, piemērs tam, ko ievietot sadaļā _Setup > Input_:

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

Visas ievades opcijas varat [skatīt Hyprland wiki](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Compose taustiņš

CapsLock darbojas kā parasts Caps Lock, un `Shift + CapsLock` ir compose taustiņš — taustiņš, kas sāk [ātrās emocijzīmes](10-hotkeys.md#quick-emojis) un [citas pabeigšanas](10-hotkeys.md#quick-completions). Ja compose taustiņu vēlaties citur, aizstājiet `omarchy:shift_caps_compose` parametrā `kb_options`. Piemēram, šis pārvieto compose taustiņu uz Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt lietošana kā Super

Dažās tastatūrās nav ērti izmantot Windows vai Cmd taustiņu kā Super. Varat to apmainīt ar Alt, izmantojot šīs izmaiņas:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkciju taustiņi

Klēpjdatora tastatūras augšējā rinda pēc noklusējuma sūta multivides taustiņus (skaļumu, spilgtumu un tā tālāk), un, turot nospiestu `Fn`, iegūstat F1-F12. `Fn + Esc` to nofiksē pretējā virzienā, līdz to nospiežat vēlreiz.

Lielākā daļa tastatūru šo fiksāciju atceras pašas. ASUS klēpjdatori un Apple stila tastatūras to atstāj Linux ziņā, kas katrā palaišanas reizē tās sāk ar multivides taustiņiem. Lai tās tā vietā sāktu ar F1-F12, palaidiet `omarchy device keyboard toprow fnkeys` (un `omarchy device keyboard toprow mediakeys`, lai atgrieztos). Dažos klēpjdatoros tas stājas spēkā pēc pārstartēšanas. Apple Silicon Mac datoriem ir pašiem savs iestatījums.

## Skārienpaliktņa žesti

Velciet pa skārienpaliktni, lai pārvietotos pa darbvirsmu:

| Žests | Darbība |
| --- | --- |
| Trīs pirksti pa kreisi / pa labi | Iepriekšējā / nākamā darbvieta, ieskaitot tukšās |
| Trīs pirksti uz augšu | Pārslēgt AI konsoli |
| Trīs pirksti uz leju | Atvērt Omarchy izvēlni |
| Četri pirksti pa kreisi / pa labi | Pārvietot aktīvo logu uz iepriekšējo / nākamo darbvietu |
| Četri pirksti uz leju | Pārslēgt pilnekrāna režīmu |

Lai mainītu kādu no tiem, atceliet to sadaļā _Setup > Input_, pirms pievienojat savu [skārienpaliktņa žestu](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), jo Hyprland nepieņems divus žestus ar vienādiem pirkstiem un virzienu:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Lai izslēgtu visus Omarchy žestus, iestatiet `omarchy_default_gestures = false` netālu no `~/.config/hypr/hyprland.lua` augšas, pirms tiek ielādēti Omarchy noklusējumi.

Dell XPS klēpjdatoros ar haptisko skārienpaliktni klikšķa stiprumu varat iestatīt arī uz low, mid vai high sadaļā _Trigger > Hardware > Touchpad Haptics_.

## Rakstīšana ķīniešu, japāņu un korejiešu valodā

Šajās valodās raksta, izmantojot ievades metodi: uz parastas tastatūras rakstāt skaņas vai vilcienus, un ievades metode tos pārvērš rakstzīmēs. Omarchy jums iestata vienu un katrai valodai piešķir vienus un tos pašus pārslēgšanas karstos taustiņus.

### Iestatīšana

Instalēšanas laikā, kad instalētājs jautā par jūsu tastatūru, izvēlieties Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) vai Hong Kong (Cangjie). Omarchy automātiski konfigurē tastatūru un atbilstošo ievades metodi, arī bezsaistes pirmās palaišanas iestatīšanas laikā.

| Instalētāja izvēle | Ievades metode |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc ar US tastatūras izkārtojumu |
| Korean | Standarta divu komplektu Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing tā standarta Zhuyin izkārtojumā |
| Hong Kong (Cangjie) | Cangjie ar Honkongas rakstzīmju formām |

Pēc instalēšanas pievienojiet vai noņemiet ievades metodes sadaļā _Setup > Keyboard > Input Methods_. Tāpat kā _Layouts_, izvēlne atveras Omarchy izvēlnes iekšpusē ar jūsu pašreizējām izvēlēm atzīmētām. Noklikšķiniet vai nospiediet `Enter`, lai pārslēgtu izvēli, un katra izmaiņa stājas spēkā nekavējoties. Ievades metodes izvēles atcelšana to noņem no cikla, neatinstalējot to, un tastatūras izkārtojums paliek pieejams.

Ievades valodas izvēle nemaina darbvirsmas valodu. Otrādi — Japanese, Korean vai Chinese izvēle sadaļā _Setup > Region > Language_ pievieno tās ievades metodi, ja jums vēl nevienas nav.

### Pārslēgšana rakstīšanas laikā

Rakstīšana sākas latīņu režīmā.

| Taustiņš | Ko tas dara |
| --- | --- |
| `Super + I` | Pārslēdz uz nākamo ievades metodi vai tastatūras izkārtojumu ciklā |
| `Super + Shift + I` | Pārslēdz atpakaļ ciklā, tāpēc ar trim konfigurētām varat pārvietoties starp diviem kaimiņiem |
| Pieskarieties `Shift` atsevišķi | Iziet no tādas ievades metodes kā Pinyin uz latīņu burtiem un ar nākamo pieskārienu atpakaļ, tāpat kā darbojas Sogou, Microsoft Pinyin un macOS. `Shift` kopā ar burtu joprojām raksta lielo burtu. |
| 全角/半角 (japāņu tastatūrās) | Pārslēdz japāņu ievadi |
| 変換 / 無変換 (japāņu tastatūrās) | Ieslēdz / izslēdz japāņu ievadi |
| 한/영 (korejiešu) | Ieslēdz un izslēdz Hangul |
| 한자 (korejiešu) | Pārvērš par Hanja |

Korejiešu valodā 한/영 un 한자 darbojas neatkarīgi no tā, vai jūsu tastatūrai ir īpaši taustiņi vai tā tiem sūta Right Alt un Right Ctrl, kā to dara daudzi klēpjdatori. Tāpēc Right Alt un Right Ctrl tur nav parasti modifikatori, un diktēšana tā vietā pārslēdzas ar `Alt + Space`.

Tastatūras indikators parādās augšējās joslas labajā pusē, tiklīdz jums ir vairāk nekā viens tastatūras izkārtojums vai ievades metode. Noklikšķiniet uz tā, lai pārslēgtu ievades valodas; japāņu valodā hiraganai tiek rādīts あ. Ja jums ir arī vairāki tastatūras izkārtojumi, ar peles labo pogu noklikšķiniet uz indikatora, lai pārslēgtos starp tiem ciklā.

Lai izvēlētos starp japāņu rakstzīmju variantiem, pārslēdzieties uz japāņu valodu, ierakstiet tādu vārdu kā `nihongo`, pēc tam divreiz nospiediet `Space`. Nospiediet `Enter`, lai apstiprinātu savu izvēli.

### Noderīgi zināt

- Hangul, Zhuyin un Cangjie taustiņi paliek savās standarta pozīcijās pat tad, ja latīņu burtus rakstāt ar Dvorak, Colemak vai AZERTY. Ja jūsu taustiņi tā nav, jo Hangul vai Chewing pievienojāt vecākā Omarchy versijā, atceliet un atkārtoti izvēlieties to sadaļā _Setup > Keyboard > Input Methods_, lai tā taustiņus pārvietotu tur. Omarchy atstāj mierā dzinēju, ar kuru jau rakstāt.
- `Ctrl + Space` paliek pieejams Tmux un Herdr, un `Shift + CapsLock` paliek compose taustiņš.
- `Super + I` darbojas līdzās visiem Fcitx pārslēgšanas taustiņiem, kurus jau izmantojat, un jūsu pielāgotie pārslēgšanas taustiņi tiek saglabāti. Karsto taustiņu varat pārdefinēt sadaļā _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy un Array ir vienā pakotnē ar Cangjie un parādās _Input Methods_ izvēlnē.
- Ievades metodes un compose taustiņš abi darbojas uz [Fcitx5](https://fcitx-im.org/) pakalpojuma, kas jau darbojas katrā sesijā. Alternatīviem dzinēja izkārtojumiem vai taustiņiem instalējiet tā iestatījumu rīku ar `omarchy pkg add fcitx5-configtool` un palaidiet to no termināļa.

### No termināļa

`omarchy setup keyboard` un `omarchy setup input` atver tās pašas izvēlnes kā izvēlne. Lai pievienotu vienu valodu tieši, izmantojiet `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` vai `cangjie5`.
