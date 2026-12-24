# Lyklaborð, mús, snertiflötur

Lyklaborðsuppsetningar og inntakstungumál eru valin í Omarchy-valmyndinni (`Super + Space`), undir _Setup > Keyboard_. Allt fínna, eins og endurtekningarhraði lykla, næmi bendils, náttúruleg skrunun og bendingar á snertifleti, er stillt undir _Setup > Input_, sem opnar inntaksstillingarnar þínar í ritlinum þínum. Allt sem þú stillir þar kemur í stað sjálfgefna stillinga Omarchy.

## Lyklaborðsuppsetningar

Veldu uppsetningarnar sem þú skrifar með, eins og ensku og frönsku, undir _Setup > Keyboard > Layouts_. Valkostirnir eru þeir sömu og uppsetningarforritið bauð upp á. Ef þú ert með fleiri en eina skaltu ýta á `Super + I` til að skipta á milli þeirra og `Super + Shift + I` til að fara til baka, eða nota lyklaborðsvísinn sem birtist hægra megin á efstu stikunni.

## Að fínstilla lyklaborð, mús og snertiflöt

Hyprland gerir þér kleift að stilla öll inntökin þín mjög nákvæmlega. Þú getur breytt endurtekningu lyklaborðsins svo hún verði ofurhljóðshröð eða látið snertiflötinn nota náttúrulega skrunun. Hér er dæmi um hvað á að setja undir _Setup > Input_:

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

CapsLock virkar sem venjulegur Caps Lock, og `Shift + CapsLock` er samsetningarlykillinn, lykillinn sem byrjar [flýtivísa fyrir emoji](10-hotkeys.md#quick-emojis) og [aðrar útfyllingar](10-hotkeys.md#quick-completions). Ef þú vilt frekar hafa samsetningarlykilinn annars staðar skaltu skipta út `omarchy:shift_caps_compose` í `kb_options`. Til dæmis færir þetta samsetningarlykilinn yfir á Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Að nota Alt sem Super

Á sumum lyklaborðum er ekki þægilegt að nota Windows- eða Cmd-lykilinn sem Super. Þú getur skipt honum út fyrir Alt með þessari breytingu:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Aðgerðarlyklar

Efsta röðin á fartölvulyklaborði sendir fjölmiðlalykla (hljóðstyrk, birtustig og svo framvegis) sjálfgefið, og með því að halda inni `Fn` færðu F1-F12. `Fn + Esc` læsir því í hina áttina þar til þú ýtir aftur á það.

Flest lyklaborð muna læsinguna sjálf. ASUS-fartölvur og lyklaborð í Apple-stíl láta Linux sjá um það, sem byrjar þau á fjölmiðlalyklunum við hverja ræsingu. Til að láta þau byrja á F1-F12 í staðinn skaltu keyra `omarchy device keyboard toprow fnkeys` (og `omarchy device keyboard toprow mediakeys` til að fara til baka). Á sumum fartölvum tekur það gildi eftir endurræsingu. Apple Silicon Mac-tölvur halda sinni eigin stillingu.

## Bendingar á snertifleti

Strjúktu á snertifletinum til að fara um skjáborðið:

| Bending | Aðgerð |
| --- | --- |
| Þrír fingur til vinstri / hægri | Fyrra / næsta vinnusvæði, þar með talin tóm |
| Þrír fingur upp | Víxla AI-stjórnborðinu |
| Þrír fingur niður | Opna Omarchy-valmyndina |
| Fjórir fingur til vinstri / hægri | Færa virka gluggann á fyrra / næsta vinnusvæði |
| Fjórir fingur niður | Víxla fullum skjá |

Til að breyta einni skaltu afstilla hana undir _Setup > Input_ áður en þú bætir við þinni eigin [bendingu fyrir snertiflöt](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), því Hyprland tekur ekki við tveimur bendingum með sömu fingrum og í sömu átt:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Til að slökkva á öllum bendingum Omarchy skaltu stilla `omarchy_default_gestures = false` nálægt efsta hluta `~/.config/hypr/hyprland.lua`, áður en sjálfgefnar stillingar Omarchy hlaðast inn.

Á Dell XPS-fartölvum með haptískum snertifleti geturðu líka stillt smellstyrkinn á lágan, miðlungs eða háan undir _Trigger > Hardware > Touchpad Haptics_.

## Að skrifa á kínversku, japönsku og kóresku

Þessi tungumál eru skrifuð með inntaksaðferð: þú slærð inn hljóð eða strik á venjulegu lyklaborði og inntaksaðferðin breytir þeim í stafi. Omarchy setur eina upp fyrir þig og gefur hverju tungumáli sömu flýtilykla til að skipta.

### Uppsetning

Við uppsetningu skaltu velja japönsku, kóresku, kínversku (Simplified, Pinyin), Taiwan (Zhuyin) eða Hong Kong (Cangjie) þegar uppsetningarforritið spyr um lyklaborðið þitt. Omarchy stillir lyklaborðið og samsvarandi inntaksaðferð sjálfkrafa, þar með talið við uppsetningu án nettengingar við fyrstu ræsingu.

| Val í uppsetningarforriti | Inntaksaðferð |
| --- | --- |
| Japanska | Mozc |
| Japanska (bandarískt lyklaborð) | Mozc með bandarískri lyklaborðsuppsetningu |
| Kóreska | Staðlað tveggja setta Hangul |
| Kínverska (einfölduð, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, í staðlaðri Zhuyin-uppsetningu |
| Hong Kong (Cangjie) | Cangjie, með stafformum frá Hong Kong |

Eftir uppsetningu skaltu bæta við eða fjarlægja inntaksaðferðir undir _Setup > Keyboard > Input Methods_. Eins og _Layouts_ opnast veljarinn inni í Omarchy-valmyndinni með núverandi val þitt merkt. Smelltu eða ýttu á `Enter` til að víxla vali, og hver breyting tekur gildi strax. Að afvelja inntaksaðferð fjarlægir hana úr hringnum án þess að fjarlægja hana, og lyklaborðsuppsetningin er áfram tiltæk.

Að velja inntakstungumál breytir ekki tungumáli skjáborðsins. Öfugt við það bætir það að velja japönsku, kóresku eða kínversku undir _Setup > Region > Language_ við inntaksaðferð þess þegar þú ert ekki með neina ennþá.

### Að skipta á meðan þú skrifar

Ritun byrjar í latneskum ham.

| Lykill | Hvað hann gerir |
| --- | --- |
| `Super + I` | Fer yfir í næstu inntaksaðferð eða lyklaborðsuppsetningu |
| `Super + Shift + I` | Fer til baka, þannig að með þremur stilltum geturðu farið á milli tveggja nágranna |
| Að ýta á `Shift` eitt og sér | Stígur út úr inntaksaðferð eins og Pinyin yfir í latneska stafi, og til baka aftur með næsta ýtingu, eins og Sogou, Microsoft Pinyin og macOS gera. `Shift` plús bókstafur skrifar samt hástaf. |
| 全角/半角 (japönsk lyklaborð) | Víxlar japönsku inntaki |
| 変換 / 無変換 (japönsk lyklaborð) | Kveikir / slökkir á japönsku inntaki |
| 한/영 (kóreskt) | Kveikir og slökkir á Hangul |
| 한자 (kóreskt) | Breytir í Hanja |

Með kóresku virka 한/영 og 한자 hvort sem lyklaborðið þitt hefur sérstaka lykla eða sendir Right Alt og Right Ctrl fyrir þá, eins og margar fartölvur gera. Svo Right Alt og Right Ctrl eru ekki venjulegir breytilyklar þar, og talritun víxlast í staðinn með `Alt + Space`.

Lyklaborðsvísirinn birtist hægra megin á efstu stikunni þegar þú ert með fleiri en eina lyklaborðsuppsetningu eða inntaksaðferð. Smelltu á hann til að skipta um inntakstungumál; japanska birtist sem あ fyrir hiragana. Ef þú ert líka með margar lyklaborðsuppsetningar skaltu hægrismella á vísinn til að skipta á milli þeirra.

Til að velja á milli japanskra stafavalkosta skaltu skipta yfir í japönsku, skrifa orð eins og `nihongo` og ýta síðan tvisvar á `Space`. Ýttu á `Enter` til að samþykkja valið þitt.

### Gott að vita

- Lyklar fyrir Hangul, Zhuyin og Cangjie haldast í stöðluðum stöðum sínum jafnvel þegar þú skrifar latneska stafi með Dvorak, Colemak eða AZERTY. Ef þínir gera það ekki, vegna þess að þú bættir við Hangul eða Chewing í eldri útgáfu af Omarchy, skaltu afvelja og velja það aftur undir _Setup > Keyboard > Input Methods_ til að færa lykla þess þangað. Omarchy lætur inntaksvél sem þú skrifar nú þegar með í friði.
- `Ctrl + Space` er áfram tiltækt fyrir Tmux og Herdr, og `Shift + CapsLock` er áfram samsetningarlykillinn.
- `Super + I` virkar samhliða öllum Fcitx-skiptilyklum sem þú notar nú þegar, og sérsniðnir skiptilyklar þínir haldast. Þú getur hnekkt flýtilyklinum undir _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy og Array koma í sama pakka og Cangjie og birtast í _Input Methods_-veljaranum.
- Inntaksaðferðir og samsetningarlykillinn keyra bæði á [Fcitx5](https://fcitx-im.org/) þjónustunni sem er þegar í gangi í hverri setu. Fyrir aðrar uppsetningar eða lykla fyrir vél skaltu setja upp stillingartól þess með `omarchy pkg add fcitx5-configtool` og ræsa það úr útstöð.

### Frá útstöðinni

`omarchy setup keyboard` og `omarchy setup input` opna sömu veljara og valmyndin. Til að bæta við einu tungumáli beint skaltu nota `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` eða `cangjie5`.
