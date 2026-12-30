# Lyklaborð, mús, snertiflötur

Lyklaborðsuppsetningar og inntakstungumál eru valin í Omarchy-valmyndinni (`Super + Space`), undir _Setup > Keyboard_. Allt sem þarf fínni stillingar, eins og hraði endurtekningar lykla, næmi bendils, náttúruleg skrunun og bendingar á snertifleti, er stillt undir _Setup > Hardware > Input_, sem opnar inntaksstillingarnar þínar í ritlinum þínum. Allt sem þú stillir þar kemur í stað sjálfgefinna stillinga Omarchy.

## Lyklaborðsuppsetningar

Veldu uppsetningarnar sem þú skrifar með, eins og ensku og frönsku, undir _Setup > Keyboard > Layouts_. Valkostirnir eru þeir sömu og uppsetningarforritið bauð upp á. Ef þú ert með fleiri en eina skaltu ýta á `Super + I` til að skipta á milli þeirra og `Super + Shift + I` til að fara til baka, eða nota lyklaborðsvísinn sem birtist hægra megin á efstu stikunni.

## Að stilla lyklaborð, mús og snertiflötur

Hyprland gerir þér kleift að stilla öll inntökin þín í miklum smáatriðum. Þú getur gert endurtekningu lyklaborðsins hraðari en hljóðið eða látið snertiflötinn nota náttúrulega skrunun. Hér er dæmi um hvað á að setja undir _Setup > Hardware > Input_:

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

Þú getur [séð alla inntaksvalkostina](https://wiki.hypr.land/Configuring/Basics/Variables/#input) á Hyprland-wikinu.

### Samsetningarlykillinn

CapsLock virkar sem venjulegt Caps Lock og `Shift + CapsLock` er samsetningarlykillinn, lykillinn sem byrjar [skynditákn](10-hotkeys.md#quick-emojis) og [aðrar útfyllingar](10-hotkeys.md#quick-completions). Ef þú vilt frekar hafa samsetningarlykilinn annars staðar skaltu skipta út `omarchy:shift_caps_compose` í `kb_options`. Til dæmis færir þetta samsetningarlykilinn yfir á Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Að nota Alt sem Super

Á sumum lyklaborðum er ekki þægilegt að nota Windows- eða Cmd-lykilinn sem Super. Þú getur víxlað honum við Alt með þessari breytingu:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Falllyklar

Efsta röðin á lyklaborði fartölvu sendir margmiðlunarlyklana (hljóðstyrk, birtustig og svo framvegis) sjálfgefið og með því að halda inni `Fn` færðu F1-F12. `Fn + Esc` læsir því öfugt þar til þú ýtir aftur á það.

Flest lyklaborð muna eftir þeirri læsingu sjálf. ASUS-fartölvur og lyklaborð í Apple-stíl skilja hana eftir fyrir Linux, sem byrjar þau á margmiðlunarlyklunum við hverja ræsingu. Til að þau byrji á F1-F12 í staðinn skaltu keyra `omarchy device keyboard toprow fnkeys` (og `omarchy device keyboard toprow mediakeys` til að fara til baka). Á sumum fartölvum tekur þetta gildi eftir endurræsingu. Apple Silicon Mac-tölvur halda sinni eigin stillingu.

## Bendingar á snertifleti

Strjúktu á snertifletinum til að fara um skjáborðið:

| Bending | Aðgerð |
| --- | --- |
| Þrír fingur til vinstri / hægri | Fyrra / næsta vinnusvæði, þar á meðal tóm |
| Þrír fingur upp | Kveikja eða slökkva á AI console |
| Þrír fingur niður | Opna Omarchy-valmyndina |
| Fjórir fingur til vinstri / hægri | Færa virka gluggann yfir á fyrra / næsta vinnusvæði |
| Fjórir fingur niður | Kveikja eða slökkva á fullum skjá |

Til að breyta einni skaltu afstilla hana undir _Setup > Hardware > Input_ áður en þú bætir við þinni eigin [bendingu fyrir snertiflötur](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), þar sem Hyprland tekur ekki við tveimur bendingum með sömu fingrum og í sömu átt:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Til að slökkva á öllum bendingum Omarchy skaltu stilla `omarchy_default_gestures = false` nálægt efsta hluta `~/.config/hypr/hyprland.lua`, áður en sjálfgefnar stillingar Omarchy hlaðast inn.

Á Dell XPS-fartölvum með haptic snertifleti geturðu líka stillt styrk smellanna á low, mid eða high undir _Trigger > Hardware > Touchpad Haptics_.

## Að skrifa á kínversku, japönsku og kóresku

Þessi tungumál eru skrifuð með inntaksaðferð: þú skrifar hljóð eða strik á venjulegu lyklaborði og inntaksaðferðin breytir þeim í stafi. Omarchy setur eina upp fyrir þig og gefur öllum tungumálum sömu flýtilykla til að skipta.

### Uppsetning

Við uppsetningu skaltu velja japönsku, kóresku, kínversku (einfaldaða, Pinyin), Taívan (Zhuyin) eða Hong Kong (Cangjie) þegar uppsetningarforritið spyr um lyklaborðið þitt. Omarchy stillir lyklaborðið og samsvarandi inntaksaðferð sjálfkrafa, þar á meðal við uppsetningu án nettengingar við fyrstu ræsingu.

| Val í uppsetningarforriti | Inntaksaðferð |
| --- | --- |
| Japanska | Mozc |
| Japanska (bandarískt lyklaborð) | Mozc með bandarískri lyklaborðsuppsetningu |
| Kóreska | Staðlað Hangul með tveimur settum |
| Kínverska (einfölduð, Pinyin) | Pinyin |
| Taívan (Zhuyin) | Chewing, í staðlaðri Zhuyin-uppsetningu sinni |
| Hong Kong (Cangjie) | Cangjie, með stafformum frá Hong Kong |

Eftir uppsetningu bætirðu við eða fjarlægir inntaksaðferðir undir _Setup > Keyboard > Input Methods_. Eins og _Layouts_ opnast valið inni í Omarchy-valmyndinni með núverandi val þitt merkt. Smelltu eða ýttu á `Enter` til að kveikja eða slökkva á vali og hver breyting tekur gildi strax. Ef þú afvelur inntaksaðferð er hún fjarlægð úr hringnum án þess að henni sé eytt upp og lyklaborðsuppsetningin er áfram tiltæk.

Að velja inntakstungumál breytir ekki tungumáli skjáborðsins. Öfugt við það bætir það að velja japönsku, kóresku eða kínversku undir _Setup > Region > Language_ við inntaksaðferð hennar þegar þú ert ekki enn með neina.

### Að skipta á meðan þú skrifar

Skrif byrja í latneskum ham.

| Lykill | Hvað hann gerir |
| --- | --- |
| `Super + I` | Skiptir yfir í næstu inntaksaðferð eða lyklaborðsuppsetningu |
| `Super + Shift + I` | Skiptir til baka, þannig að með þremur stilltum geturðu farið á milli tveggja nágranna |
| Ýta á `Shift` eitt og sér | Stígur út úr inntaksaðferð eins og Pinyin yfir í latneska stafi og til baka aftur við næstu ýtingu, eins og Sogou, Microsoft Pinyin og macOS gera. `Shift` plús bókstafur skrifar samt hástaf. |
| 全角/半角 (japönsk lyklaborð) | Kveikir eða slökkvir á japönsku inntaki |
| 変換 / 無変換 (japönsk lyklaborð) | Kveikir / slökkvir á japönsku inntaki |
| 한/영 (kóreskt) | Skiptir Hangul á og af |
| 한자 (kóreskt) | Breytir í Hanja |

Með kóresku virka 한/영 og 한자 hvort sem lyklaborðið þitt hefur sérstaka lykla eða sendir Right Alt og Right Ctrl fyrir þá, eins og margar fartölvur gera. Þannig að Right Alt og Right Ctrl eru ekki venjulegir breytilyklar þar og talinnslátturinn kveikist og slökkvist með `Alt + Space` í staðinn.

Lyklaborðsvísirinn birtist hægra megin á efstu stikunni þegar þú ert með fleiri en eina lyklaborðsuppsetningu eða inntaksaðferð. Smelltu á hann til að skipta um inntakstungumál; japanska sýnir あ fyrir hiragana. Ef þú ert líka með margar lyklaborðsuppsetningar skaltu hægrismella á vísinn til að skipta á milli þeirra.

Til að velja á milli japanskra stafavalskosta skaltu skipta yfir í japönsku, skrifa orð eins og `nihongo` og ýta svo tvisvar á `Space`. Ýttu á `Enter` til að samþykkja valið þitt.

### Gott að vita

- Hangul, Zhuyin og Cangjie-lyklar haldast í stöðluðum stöðum sínum jafnvel þegar þú skrifar latneska stafi með Dvorak, Colemak eða AZERTY. Ef þínir gera það ekki, vegna þess að þú bættir við Hangul eða Chewing á eldri útgáfu af Omarchy, skaltu afvelja og velja það aftur undir _Setup > Keyboard > Input Methods_ til að færa lykla þess þangað. Omarchy lætur vél sem þú skrifar nú þegar með vera í friði.
- `Ctrl + Space` er áfram tiltækt fyrir Tmux og Herdr og `Shift + CapsLock` er áfram samsetningarlykillinn.
- `Super + I` virkar samhliða öllum Fcitx-skiptilyklum sem þú notar nú þegar og sérsniðnir skiptilyklar þínir varðveitast. Þú getur hnekkt flýtilyklinum undir _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy og Array koma í sama pakka og Cangjie og birtast í _Input Methods_-valinu.
- Inntaksaðferðir og samsetningarlykillinn keyra báðir á [Fcitx5](https://fcitx-im.org/) þjónustunni sem er nú þegar í gangi í hverri setu. Fyrir aðrar uppsetningar eða lykla véla skaltu setja upp stillingartólið hennar með `omarchy pkg add fcitx5-configtool` og ræsa það úr skel.

### Úr skelinni

`omarchy setup keyboard` og `omarchy setup input` opna sömu val og valmyndin. Til að bæta við einu tungumáli beint skaltu nota `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` eða `cangjie5`.
