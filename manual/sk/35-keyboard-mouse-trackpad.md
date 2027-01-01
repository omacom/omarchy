# Klávesnica, myš, trackpad

Rozloženia klávesnice a vstupné jazyky sa vyberajú z menu Omarchy (`Super + Space`) v časti _Setup > Keyboard_. Všetko podrobnejšie, ako je rýchlosť opakovania klávesnice, citlivosť ukazovateľa, prirodzené posúvanie a gestá trackpadu, sa nastavuje v časti _Setup > Hardware > Input_, ktorá otvorí vaše nastavenia vstupu vo vašom editore. Čokoľvek tam nastavíte, nahrádza predvolené nastavenia Omarchy.

## Rozloženia klávesnice

Rozloženia, s ktorými píšete, napríklad anglické a francúzske, si vyberiete v časti _Setup > Keyboard > Layouts_. Ponuka je rovnaká, akú ponúkal inštalátor. Ak ich máte viac než jedno, stlačením `Super + I` ich budete cyklicky prepínať a stlačením `Super + Shift + I` sa vrátite späť, alebo použite indikátor klávesnice, ktorý sa zobrazí na pravej strane horného panela.

## Doladenie klávesnice, myši a trackpadu

Hyprland vám umožňuje nakonfigurovať všetky vaše vstupy do veľkých detailov. Opakovanie klávesnice môžete nastaviť tak, aby bolo nadzvukovo rýchle, alebo môžete trackpadu zapnúť prirodzené posúvanie. Tu je príklad toho, čo vložiť do časti _Setup > Hardware > Input_:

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

Na wiki Hyprlandu si môžete [pozrieť všetky možnosti vstupu](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Kláves compose

CapsLock funguje ako bežný Caps Lock a `Shift + CapsLock` je kláves compose, kláves, ktorý spúšťa [rýchle emoji](10-hotkeys.md#quick-emojis) a [ďalšie dopĺňania](10-hotkeys.md#quick-completions). Ak chcete mať kláves compose radšej inde, nahraďte `omarchy:shift_caps_compose` v `kb_options`. Tento príklad napríklad presunie kláves compose na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Používanie Alt ako Super

Na niektorých klávesniciach nie je pohodlné používať kláves Windows alebo Cmd ako Super. Touto zmenou ho môžete vymeniť za Alt:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkčné klávesy

Horný rad klávesnice notebooku predvolene odosiela multimediálne klávesy (hlasitosť, jas a podobne) a podržaním `Fn` získate F1-F12. `Fn + Esc` to uzamkne opačným spôsobom, kým to znova nestlačíte.

Väčšina klávesníc si tento zámok pamätá sama. Notebooky ASUS a klávesnice v štýle Apple to nechávajú na Linux, ktorý ich pri každom spustení nastaví na multimediálne klávesy. Ak chcete, aby namiesto toho začínali na F1-F12, spustite `omarchy device keyboard toprow fnkeys` (a `omarchy device keyboard toprow mediakeys`, ak sa chcete vrátiť späť). Na niektorých notebookoch sa to prejaví až po reštarte. Počítače Apple Silicon Mac si ponechávajú svoje vlastné nastavenie.

## Gestá trackpadu

Potiahnutím po trackpade sa pohybujete po pracovnej ploche:

| Gesto | Akcia |
| --- | --- |
| Tri prsty doľava / doprava | Predchádzajúca / nasledujúca pracovná plocha vrátane prázdnych |
| Tri prsty nahor | Prepnutie konzoly AI |
| Tri prsty nadol | Otvorenie menu Omarchy |
| Štyri prsty doľava / doprava | Presun aktívneho okna na predchádzajúcu / nasledujúcu pracovnú plochu |
| Štyri prsty nadol | Prepnutie režimu celej obrazovky |

Ak chcete niektoré gesto zmeniť, pred pridaním vlastného [gesta trackpadu](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) mu zrušte nastavenie v časti _Setup > Hardware > Input_, pretože Hyprland neprijme dve gestá pre rovnaké prsty a rovnaký smer:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Ak chcete vypnúť všetky gestá Omarchy, nastavte `omarchy_default_gestures = false` blízko hornej časti súboru `~/.config/hypr/hyprland.lua`, ešte pred načítaním predvolených nastavení Omarchy.

Na notebookoch Dell XPS s haptickým touchpadom môžete v časti _Trigger > Hardware > Touchpad Haptics_ nastaviť aj silu kliknutia na nízku, strednú alebo vysokú.

## Písanie v čínštine, japončine a kórejčine

Tieto jazyky sa píšu prostredníctvom metódy vstupu: na bežnej klávesnici píšete zvuky alebo ťahy a metóda vstupu ich premení na znaky. Omarchy vám jednu nastaví a všetkým jazykom dá rovnaké klávesové skratky na prepínanie.

### Nastavenie

Pri inštalácii vyberte japončinu, kórejčinu, čínštinu (zjednodušenú, Pinyin), Taiwan (Zhuyin) alebo Hong Kong (Cangjie), keď sa vás inštalátor opýta na klávesnicu. Omarchy automaticky nakonfiguruje klávesnicu a zodpovedajúcu metódu vstupu, a to aj počas offline nastavenia pri prvom spustení.

| Voľba v inštalátore | Metóda vstupu |
| --- | --- |
| Japončina | Mozc |
| Japončina (americká klávesnica) | Mozc s rozložením americkej klávesnice |
| Kórejčina | Štandardný Hangul s dvoma sadami |
| Čínština (zjednodušená, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing v štandardnom rozložení Zhuyin |
| Hong Kong (Cangjie) | Cangjie s hongkonskými tvarmi znakov |

Po inštalácii môžete metódy vstupu pridávať alebo odoberať v časti _Setup > Keyboard > Input Methods_. Podobne ako _Layouts_ sa tento výber otvára v menu Omarchy a vaše aktuálne voľby sú začiarknuté. Voľbu prepnete kliknutím alebo stlačením `Enter` a každá zmena sa uplatní okamžite. Zrušením výberu metódy vstupu ju odstránite z cyklu bez toho, aby ste ju odinštalovali, a rozloženie klávesnice zostane k dispozícii.

Výber vstupného jazyka nezmení jazyk pracovnej plochy. Naopak, výber japončiny, kórejčiny alebo čínštiny v časti _Setup > Region > Language_ pridá jej metódu vstupu, ak ešte žiadnu nemáte.

### Prepínanie počas písania

Písanie začína v latinskom režime.

| Kláves | Čo robí |
| --- | --- |
| `Super + I` | Cyklicky prepne na nasledujúcu metódu vstupu alebo rozloženie klávesnice |
| `Super + Shift + I` | Cyklicky prepne späť, takže pri troch nakonfigurovaných sa môžete pohybovať medzi dvoma susedmi |
| Samostatné klepnutie na `Shift` | Vystúpi z metódy vstupu, ako je Pinyin, do latinských písmen a ďalším klepnutím sa vráti späť, tak ako fungujú Sogou, Microsoft Pinyin a macOS. `Shift` spolu s písmenom stále napíše veľké písmeno. |
| 全角/半角 (japonské klávesnice) | Prepína japonský vstup |
| 変換 / 無変換 (japonské klávesnice) | Zapne / vypne japonský vstup |
| 한/영 (kórejčina) | Zapne a vypne Hangul |
| 한자 (kórejčina) | Prevedie na Hanja |

V kórejčine fungujú 한/영 a 한자 bez ohľadu na to, či má vaša klávesnica vyhradené klávesy, alebo pre ne odosiela Right Alt a Right Ctrl, ako to robí mnoho notebookov. Right Alt a Right Ctrl tam teda nie sú obyčajné modifikátory a diktovanie sa namiesto toho prepína pomocou `Alt + Space`.

Indikátor klávesnice sa zobrazí na pravej strane horného panela, keď máte viac než jedno rozloženie klávesnice alebo metódu vstupu. Kliknutím naň prepnete vstupné jazyky; japončina zobrazuje あ pre hiraganu. Ak máte aj viacero rozložení klávesnice, kliknutím pravým tlačidlom na indikátor ich budete cyklicky prepínať.

Ak si chcete vybrať z ponuky japonských znakov, prepnite na japončinu, napíšte slovo, napríklad `nihongo`, a potom dvakrát stlačte `Space`. Stlačením `Enter` svoju voľbu potvrdíte.

### Dobré vedieť

- Klávesy Hangul, Zhuyin a Cangjie zostávajú na svojich štandardných pozíciách aj vtedy, keď latinské písmená píšete pomocou Dvorak, Colemak alebo AZERTY. Ak vaše nezostávajú, pretože ste Hangul alebo Chewing pridali v staršej verzii Omarchy, zrušte jeho výber a znova ho vyberte v časti _Setup > Keyboard > Input Methods_, aby sa jeho klávesy presunuli tam. Engine, s ktorým už píšete, nechá Omarchy na pokoji.
- `Ctrl + Space` zostáva k dispozícii pre Tmux a Herdr a `Shift + CapsLock` zostáva klávesom compose.
- `Super + I` funguje popri akýchkoľvek prepínacích klávesoch Fcitx, ktoré už používate, a vaše vlastné prepínacie klávesy zostanú zachované. Klávesovú skratku môžete prepísať v časti _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy a Array sú v rovnakom balíku ako Cangjie a zobrazujú sa vo výbere _Input Methods_.
- Metódy vstupu aj kláves compose bežia na službe [Fcitx5](https://fcitx-im.org/), ktorá už beží v každej relácii. Pre alternatívne rozloženia alebo klávesy enginu nainštalujte jeho nástroj na nastavenia pomocou `omarchy pkg add fcitx5-configtool` a spustite ho z terminálu.

### Z terminálu

`omarchy setup keyboard` a `omarchy setup input` otvoria rovnaké výbery ako menu. Ak chcete pridať jeden jazyk priamo, použite `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` alebo `cangjie5`.
