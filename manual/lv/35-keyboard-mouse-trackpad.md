# Tastatūra, pele, skārienpaliktnis

Tastatūras izkārtojumus un ievades valodas izvēlas Omarchy izvēlnē (`Super + Space`) sadaļā _Setup > Keyboard_. Visu smalkāko, piemēram, taustiņu atkārtošanās ātrumu, rādītāja jutību, dabisko ritināšanu un skārienpaliktņa žestus, iestata sadaļā _Setup > Hardware > Input_, kas atver ievades iestatījumus jūsu redaktorā. Viss, ko tur iestatīsiet, aizstāj Omarchy noklusējumus.

## Tastatūras izkārtojumi

Izkārtojumus, ar kuriem rakstāt, piemēram, angļu un franču, izvēlieties sadaļā _Setup > Keyboard > Layouts_. Izvēles ir tās pašas, ko piedāvāja instalētājs. Ja to ir vairāk nekā viens, spiediet `Super + I`, lai pārslēgtos starp tiem cikliski, un `Super + Shift + I`, lai dotos atpakaļ, vai izmantojiet tastatūras indikatoru, kas parādās augšējās joslas labajā pusē.

## Tastatūras, peles un skārienpaliktņa pielāgošana

Hyprland ļauj ļoti detalizēti konfigurēt visas ievades ierīces. Varat padarīt tastatūras atkārtošanos virsskaņas ātru vai likt skārienpaliktnim izmantot dabisko ritināšanu. Šeit ir piemērs tam, ko ierakstīt sadaļā _Setup > Hardware > Input_:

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

Visas ievades opcijas varat [apskatīt](https://wiki.hypr.land/Configuring/Basics/Variables/#input) Hyprland wiki.

### Komponēšanas taustiņš

CapsLock darbojas kā parasts Caps Lock, un `Shift + CapsLock` ir komponēšanas taustiņš — taustiņš, kas sāk [ātrās emocijzīmes](10-hotkeys.md#quick-emojis) un [citrus papildinājumus](10-hotkeys.md#quick-completions). Ja vēlaties komponēšanas taustiņu citur, aizstājiet `omarchy:shift_caps_compose` parametrā `kb_options`. Piemēram, šādi komponēšanas taustiņš tiek pārvietots uz Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt izmantošana Super vietā

Dažās tastatūrās Windows vai Cmd taustiņu nav ērti izmantot kā Super. Varat to apmainīt ar Alt, veicot šādas izmaiņas:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkciju taustiņi

Klēpjdatora tastatūras augšējā rinda pēc noklusējuma sūta multivides taustiņus (skaļumu, spilgtumu un tamlīdzīgi), un, turot nospiestu `Fn`, iegūstat F1-F12. `Fn + Esc` to fiksē pretējā virzienā, līdz vēlreiz to nospiežat.

Lielākā daļa tastatūru šo fiksāciju atceras pašas. ASUS klēpjdatori un Apple stila tastatūras to atstāj Linux ziņā, kas katrā palaišanas reizē tās palaiž ar multivides taustiņiem. Lai tā vietā tās palaistu ar F1-F12, palaidiet `omarchy device keyboard toprow fnkeys` (un `omarchy device keyboard toprow mediakeys`, lai atgrieztos atpakaļ). Dažos klēpjdatoros tas stājas spēkā pēc pārstartēšanas. Apple Silicon Mac datoriem ir savs iestatījums.

## Skārienpaliktņa žesti

Velciet pa skārienpaliktni, lai pārvietotos pa darbvirsmu:

| Žests | Darbība |
| --- | --- |
| Trīs pirksti pa kreisi / pa labi | Iepriekšējā / nākamā darbvieta, ieskaitot tukšās |
| Trīs pirksti uz augšu | Pārslēgt AI konsoli |
| Trīs pirksti uz leju | Atvērt Omarchy izvēlni |
| Četri pirksti pa kreisi / pa labi | Pārvietot aktīvo logu uz iepriekšējo / nākamo darbvietu |
| Četri pirksti uz leju | Pārslēgt pilnekrāna režīmu |

Lai mainītu kādu žestu, vispirms atiestatiet to sadaļā _Setup > Hardware > Input_, pirms pievienojat savu [skārienpaliktņa žestu](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), jo Hyprland nepieņems divus žestus ar vienādu pirkstu skaitu un virzienu:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Lai izslēgtu visus Omarchy žestus, iestatiet `omarchy_default_gestures = false` faila `~/.config/hypr/hyprland.lua` augšdaļā, pirms tiek ielādēti Omarchy noklusējumi.

Dell XPS klēpjdatoros ar haptisko skārienpaliktni klikšķa stiprumu varat iestatīt arī uz zemu, vidēju vai augstu sadaļā _Trigger > Hardware > Touchpad Haptics_.

## Rakstīšana ķīniešu, japāņu un korejiešu valodā

Šīs valodas raksta ar ievades metodi: uz parastas tastatūras raksta skaņas vai vilcienus, un ievades metode tos pārvērš rakstzīmēs. Omarchy to iestata jūsu vietā un piešķir katrai valodai vienādus pārslēgšanās īsinājumtaustiņus.

### Iestatīšana

Instalēšanas laikā, kad instalētājs jautā par jūsu tastatūru, izvēlieties japāņu, korejiešu, ķīniešu (vienkāršotā, Pinyin), Taivānas (Zhuyin) vai Honkongas (Cangjie) valodu. Omarchy automātiski konfigurē tastatūru un atbilstošo ievades metodi, arī bezsaistes pirmās palaišanas iestatīšanas laikā.

| Instalētāja izvēle | Ievades metode |
| --- | --- |
| Japāņu | Mozc |
| Japāņu (ASV tastatūra) | Mozc ar ASV tastatūras izkārtojumu |
| Korejiešu | Standarta divu komplektu Hangul |
| Ķīniešu (vienkāršotā, Pinyin) | Pinyin |
| Taivānas (Zhuyin) | Chewing standarta Zhuyin izkārtojumā |
| Honkongas (Cangjie) | Cangjie ar Honkongas rakstzīmju formām |

Pēc instalēšanas ievades metodes pievienojiet vai noņemiet sadaļā _Setup > Keyboard > Input Methods_. Tāpat kā _Layouts_ gadījumā, izvēlne atveras Omarchy izvēlnē ar atzīmētām jūsu pašreizējām izvēlēm. Noklikšķiniet vai spiediet `Enter`, lai pārslēgtu izvēli, un katras izmaiņas stājas spēkā nekavējoties. Ievades metodes atlases noņemšana to izņem no cikla, to neatinstalējot, un tastatūras izkārtojums paliek pieejams.

Ievades valodas izvēle nemaina darbvirsmas valodu. Un otrādi — japāņu, korejiešu vai ķīniešu valodas izvēle sadaļā _Setup > Region > Language_ pievieno tās ievades metodi, ja jums vēl nav nevienas.

### Pārslēgšanās rakstīšanas laikā

Rakstīšana sākas latīņu režīmā.

| Taustiņš | Ko tas dara |
| --- | --- |
| `Super + I` | Pārslēdz cikliski uz nākamo ievades metodi vai tastatūras izkārtojumu |
| `Super + Shift + I` | Pārslēdz cikliski atpakaļ, tāpēc ar trim konfigurētām iespējām varat pārvietoties starp diviem kaimiņiem |
| Pieskarieties `Shift` atsevišķi | Iziet no tādas ievades metodes kā Pinyin uz latīņu burtiem un ar nākamo pieskārienu atgriežas atpakaļ — tā, kā darbojas Sogou, Microsoft Pinyin un macOS. `Shift` kopā ar burtu joprojām raksta lielo burtu. |
| 全角/半角 (japāņu tastatūrās) | Pārslēdz japāņu ievadi |
| 変換 / 無変換 (japāņu tastatūrās) | Ieslēdz / izslēdz japāņu ievadi |
| 한/영 (korejiešu) | Ieslēdz un izslēdz Hangul |
| 한자 (korejiešu) | Pārvērš par Hanja |

Korejiešu valodā 한/영 un 한자 darbojas neatkarīgi no tā, vai jūsu tastatūrai ir īpaši taustiņi vai tā to vietā sūta Right Alt un Right Ctrl, kā to dara daudzi klēpjdatori. Tāpēc Right Alt un Right Ctrl tur nav parasti modifikatori, un diktēšanu tā vietā pārslēdz ar `Alt + Space`.

Tastatūras indikators parādās augšējās joslas labajā pusē, tiklīdz jums ir vairāk nekā viens tastatūras izkārtojums vai ievades metode. Noklikšķiniet uz tā, lai pārslēgtu ievades valodas; japāņu valodā hiraganai tiek rādīts あ. Ja jums ir arī vairāki tastatūras izkārtojumi, ar labo pogu noklikšķiniet uz indikatora, lai pārslēgtos starp tiem cikliski.

Lai izvēlētos starp japāņu rakstzīmju variantiem, pārslēdzieties uz japāņu valodu, ierakstiet tādu vārdu kā `nihongo`, pēc tam divreiz spiediet `Space`. Spiediet `Enter`, lai apstiprinātu savu izvēli.

### Noderīgi zināt

- Hangul, Zhuyin un Cangjie taustiņi paliek standarta pozīcijās pat tad, ja latīņu burtus rakstāt ar Dvorak, Colemak vai AZERTY. Ja jūsu taustiņi tā nedara, jo Hangul vai Chewing pievienojāt vecākā Omarchy versijā, noņemiet atlasi un vēlreiz to izvēlieties sadaļā _Setup > Keyboard > Input Methods_, lai pārvietotu tā taustiņus tur. Omarchy liek mierā dzini, ar kuru jau rakstāt.
- `Ctrl + Space` paliek pieejams Tmux un Herdr, un `Shift + CapsLock` paliek komponēšanas taustiņš.
- `Super + I` darbojas līdzās jebkuriem Fcitx pārslēgšanās taustiņiem, ko jau izmantojat, un jūsu pielāgotie pārslēgšanās taustiņi tiek saglabāti. Īsinājumtaustiņu varat ignorēt sadaļā _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy un Array ir vienā pakotnē ar Cangjie un parādās _Input Methods_ izvēlnē.
- Gan ievades metodes, gan komponēšanas taustiņš darbojas ar [Fcitx5](https://fcitx-im.org/) pakalpojumu, kas jau darbojas katrā sesijā. Alternatīviem dziņa izkārtojumiem vai taustiņiem instalējiet tā iestatījumu rīku ar `omarchy pkg add fcitx5-configtool` un palaidiet to no termināļa.

### No termināļa

Komandas `omarchy setup keyboard` un `omarchy setup input` atver tās pašas izvēlnes, kas pieejamas izvēlnē. Lai tieši pievienotu vienu valodu, izmantojiet `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` vai `cangjie5`.
