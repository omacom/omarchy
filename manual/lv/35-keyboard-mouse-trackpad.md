# Tastatūra, pele, skārienpaliktnis

Tastatūras izkārtojumus un ievades valodas izvēlas Omarchy izvēlnē (`Super + Space`), sadaļā _Setup > Keyboard_. Visam smalkākam, piemēram, taustiņu atkārtošanās ātrumam, rādītāja jutīgumam, dabiskajai ritināšanai un skārienpaliktņa žestiem, ir sadaļa _Setup > Input_, kas jūsu redaktorā atver jūsu ievades iestatījumus. Viss, ko tur iestatāt, aizstāj Omarchy noklusējumus.

## Tastatūras izkārtojumi

Izkārtojumus, ar kuriem rakstāt, piemēram, angļu un franču valodu, izvēlieties sadaļā _Setup > Keyboard > Keyboard Inputs_. Izvēles ir tās pašas, ko piedāvāja instalētājs. Ja ir vairāk nekā viens, nospiediet `Super + I`, lai cikliski pārslēgtos starp tiem, un `Super + Shift + I`, lai dotos atpakaļ, vai izmantojiet tastatūras indikatoru, kas parādās augšējās joslas labajā pusē.

## Tastatūras, peles un skārienpaliktņa noskaņošana

Hyprland ļauj ļoti detalizēti konfigurēt visu jūsu ievadi. Varat mainīt tastatūras atkārtošanos uz virsskaņas ātru vai likt skārienpaliktnim izmantot dabisko ritināšanu. Šeit ir piemērs tam, ko ievietot sadaļā _Setup > Input_:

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

Jūs varat [skatīt visas ievades opcijas](https://wiki.hypr.land/Configuring/Basics/Variables/#input) Hyprland wiki.

### Salikšanas taustiņš

CapsLock darbojas kā parasts Caps Lock, un `Shift + CapsLock` ir salikšanas taustiņš — taustiņš, kas sāk [ātrās emocijzīmes](10-hotkeys.md#quick-emojis) un [citus pabeigšanas variantus](10-hotkeys.md#quick-completions). Ja vēlaties salikšanas taustiņu citur, aizstājiet `omarchy:shift_caps_compose` vienumā `kb_options`. Piemēram, tas pārvieto salikšanas taustiņu uz Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt izmantošana Super vietā

Dažās tastatūrās nav ērti izmantot Windows vai Cmd taustiņu kā Super. Varat to apmainīt ar Alt, veicot šādu izmaiņu:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkciju taustiņi

Klēpjdatora tastatūras augšējā rinda pēc noklusējuma sūta multivides taustiņus (skaļumu, spilgtumu un tā tālāk), un, turot `Fn`, iegūstat F1-F12. `Fn + Esc` to nofiksē pretējā režīmā, līdz to nospiežat vēlreiz.

Lielākā daļa tastatūru šo fiksāciju atceras pašas. ASUS klēpjdatori un Apple stila tastatūras to atstāj Linux ziņā, kas katrā sāknēšanas reizē tās startē multivides taustiņu režīmā. Lai tā vietā tās startētu F1-F12 režīmā, palaidiet `omarchy device keyboard toprow fnkeys` (un `omarchy device keyboard toprow mediakeys`, lai atgrieztos). Dažos klēpjdatoros tas stājas spēkā pēc pārstartēšanas. Apple Silicon Mac datoriem ir savs iestatījums.

## Skārienpaliktņa žesti

Velciet pa skārienpaliktni, lai pārvietotos pa darbvirsmu:

| Žests | Darbība |
| --- | --- |
| Trīs pirksti pa kreisi / pa labi | Iepriekšējā / nākamā darbvieta, ieskaitot tukšās |
| Trīs pirksti uz augšu | Pārslēgt AI konsoli |
| Trīs pirksti uz leju | Atvērt Omarchy izvēlni |
| Četri pirksti pa kreisi / pa labi | Pārvietot aktīvo logu uz iepriekšējo / nākamo darbvietu |
| Četri pirksti uz leju | Pārslēgt pilnekrāna režīmu |

Lai mainītu kādu, vispirms atiestatiet to sadaļā _Setup > Input_, pirms pievienojat savu [skārienpaliktņa žestu](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), jo Hyprland nepieņems divus žestus ar vienādu pirkstu skaitu un virzienu:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Lai izslēgtu visus Omarchy žestus, iestatiet `omarchy_default_gestures = false` netālu no `~/.config/hypr/hyprland.lua` augšas, pirms tiek ielādēti Omarchy noklusējumi.

Dell XPS klēpjdatoros ar haptisko skārienpaliktni klikšķa stiprumu var iestatīt arī uz zemu, vidēju vai augstu sadaļā _Trigger > Hardware > Touchpad Haptics_.

## Rakstīšana ķīniešu, japāņu un korejiešu valodā

Šīs valodas raksta, izmantojot ievades metodi: jūs rakstāt skaņas vai vilcienus parastā tastatūrā, un ievades metode tos pārvērš rakstzīmēs. Omarchy jums vienu uzstāda un visām valodām piešķir vienādus pārslēgšanas karsttaustiņus.

### Uzstādīšana

Instalēšanas laikā, kad instalētājs prasa jūsu tastatūru, izvēlieties Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) vai Hong Kong (Cangjie). Omarchy automātiski konfigurē tastatūru un atbilstošo ievades metodi, tostarp bezsaistes pirmās sāknēšanas uzstādīšanas laikā.

| Instalētāja izvēle | Ievades metode |
| --- | --- |
| Japāņu | Mozc |
| Japāņu (US keyboard) | Mozc ar US keyboard izkārtojumu |
| Korejiešu | Standarta divu komplektu Hangul |
| Ķīniešu (Simplified, Pinyin) | Pinyin |
| Taivānas (Zhuyin) | Chewing, tā standarta Zhuyin izkārtojumā |
| Honkongas (Cangjie) | Cangjie, ar Honkongas rakstzīmju formām |

Pēc instalēšanas pievienojiet vai noņemiet ievades metodes sadaļā _Setup > Keyboard > Input Methods_. Tāpat kā _Keyboard Inputs_, izvēlne atveras Omarchy izvēlnē, un jūsu pašreizējās izvēles ir atzīmētas. Noklikšķiniet vai nospiediet `Enter`, lai pārslēgtu izvēli, un katra izmaiņa stājas spēkā nekavējoties. Ievades metodes atlases atcelšana to izņem no cikla, to neatinstalējot, un tastatūras izkārtojums paliek pieejams.

Ievades valodas izvēle nemaina darbvirsmas valodu. Pretēji, izvēloties japāņu, korejiešu vai ķīniešu valodu sadaļā _Setup > Region > Language_, tiek pievienota tās ievades metode, ja jums vēl nav nevienas.

### Pārslēgšana rakstīšanas laikā

Rakstīšana sākas latīņu režīmā.

| Taustiņš | Ko tas dara |
| --- | --- |
| `Super + I` | Cikliski pārslēdzas uz nākamo ievades metodi vai tastatūras izkārtojumu |
| `Super + Shift + I` | Cikliski pārslēdzas atpakaļ, tāpēc ar trim konfigurētām iespējām varat pārvietoties starp diviem kaimiņiem |
| Vienkārši pieskarieties `Shift` atsevišķi | Iziet no tādas ievades metodes kā Pinyin latīņu burtos un ar nākamo pieskārienu atkal atgriežas, tāpat kā darbojas Sogou, Microsoft Pinyin un macOS. `Shift` plus burts joprojām raksta lielo burtu. |
| 全角/半角 (japāņu tastatūrās) | Pārslēdz japāņu ievadi |
| 変換 / 無変換 (japāņu tastatūrās) | Ieslēdz / izslēdz japāņu ievadi |
| 한/영 (korejiešu) | Ieslēdz un izslēdz Hangul |
| 한자 (korejiešu) | Pārvērš par Hanja |

Korejiešu valodā 한/영 un 한자 darbojas neatkarīgi no tā, vai jūsu tastatūrai ir īpaši taustiņi vai tā tiem sūta Right Alt un Right Ctrl, kā to dara daudzi klēpjdatori. Tāpēc Right Alt un Right Ctrl tur nav parasti modifikatori, un diktēšana tā vietā pārslēdzas ar `Alt + Space`.

Tastatūras indikators parādās augšējās joslas labajā pusē, tiklīdz jums ir vairāk nekā viens tastatūras izkārtojums vai ievades metode. Noklikšķiniet uz tā, lai pārslēgtu ievades valodas; japāņu valodai hiraganai tiek rādīts あ. Ja jums ir arī vairāki tastatūras izkārtojumi, noklikšķiniet uz indikatora ar labo pogu, lai cikliski pārslēgtos starp tiem.

Lai izvēlētos starp japāņu rakstzīmju variantiem, pārslēdzieties uz japāņu valodu, ierakstiet kādu vārdu, piemēram, `nihongo`, pēc tam divreiz nospiediet `Space`. Nospiediet `Enter`, lai apstiprinātu savu izvēli.

### Vērts zināt

- Hangul, Zhuyin un Cangjie taustiņi paliek savās standarta vietās pat tad, ja latīņu burtus rakstāt ar Dvorak, Colemak vai AZERTY. Ja jūsu taustiņi tā nav, jo Hangul vai Chewing pievienojāt vecākā Omarchy versijā, atceliet un atkārtoti izvēlieties to sadaļā _Setup > Keyboard > Input Methods_, lai pārvietotu tās taustiņus tur. Omarchy neaiztiek dzinēju, ar kuru jūs jau rakstāt.
- `Ctrl + Space` paliek pieejams Tmux un Herdr, un `Shift + CapsLock` paliek salikšanas taustiņš.
- `Super + I` darbojas līdzās jebkādiem Fcitx pārslēgšanas taustiņiem, ko jau lietojat, un jūsu pielāgotie pārslēgšanas taustiņi tiek saglabāti. Varat nomainīt karsttaustiņu sadaļā _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy un Array nāk vienā paketē ar Cangjie un parādās _Input Methods_ atlasītājā.
- Gan ievades metodes, gan salikšanas taustiņš darbojas ar [Fcitx5](https://fcitx-im.org/) pakalpojumu, kas jau darbojas katrā sesijā. Alternatīviem dzinēja izkārtojumiem vai taustiņiem instalējiet tā iestatījumu rīku ar `omarchy pkg add fcitx5-configtool` un palaidiet to no termināļa.

### No termināļa

`omarchy setup keyboard` un `omarchy setup input` atver tās pašas izvēlnes kā izvēlne. Lai tieši pievienotu vienu valodu, izmantojiet `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` vai `cangjie5`.
