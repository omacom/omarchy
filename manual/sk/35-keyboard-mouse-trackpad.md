# Klávesnica, myš, trackpad

Rozloženia klávesnice a vstupné jazyky sa vyberajú z menu Omarchy (`Super + Space`), v časti _Setup > Keyboard_. Všetko jemnejšie, ako je rýchlosť opakovania klávesov, citlivosť ukazovateľa, prirodzené posúvanie a gestá trackpadu, sa nastavuje v časti _Setup > Input_, ktorá otvorí vaše nastavenia vstupu vo vašom editore. Čokoľvek tam nastavíte, nahradí predvolené nastavenia Omarchy.

## Rozloženia klávesnice

Rozloženia, s ktorými píšete, napríklad angličtinu a francúzštinu, vyberte v časti _Setup > Keyboard > Keyboard Inputs_. Na výber sú tie isté možnosti, ktoré ponúkal inštalátor. Ak ich máte viac ako jedno, stláčaním `Super + I` ich budete cyklicky prepínať a pomocou `Super + Shift + I` ísť späť, alebo použite indikátor klávesnice, ktorý sa zobrazí vpravo na hornom paneli.

## Ladenie klávesnice, myši a trackpadu

Hyprland vám umožňuje nakonfigurovať všetky vaše vstupy do veľkých detailov. Môžete zmeniť opakovanie klávesnice tak, aby bolo nadzvukovo rýchle, alebo nastaviť trackpad na prirodzené posúvanie. Tu je príklad toho, čo vložiť do časti _Setup > Input_:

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

Na wiki Hyprland môžete [vidieť všetky možnosti vstupu](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Kláves compose

CapsLock funguje ako bežný Caps Lock a `Shift + CapsLock` je kláves compose, teda kláves, ktorý spúšťa [rýchle emodži](10-hotkeys.md#quick-emojis) a [ďalšie dopĺňania](10-hotkeys.md#quick-completions). Ak by ste radšej mali kláves compose inde, nahraďte `omarchy:shift_caps_compose` v `kb_options`. Tento príklad napríklad presunie kláves compose na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Používanie Alt ako Super

Na niektorých klávesniciach nie je pohodlné používať kláves Windows alebo Cmd ako Super. Pomocou tejto zmeny ho môžete vymeniť za Alt:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkčné klávesy

Horný rad klávesnice notebooku predvolene odosiela multimediálne klávesy (hlasitosť, jas a tak ďalej) a podržaním `Fn` získate F1-F12. `Fn + Esc` to uzamkne opačným smerom, kým ho znova nestlačíte.

Väčšina klávesníc si tento zámok pamätá sama. Notebooky ASUS a klávesnice v štýle Apple to nechávajú na Linux, ktorý ich pri každom spustení nastaví na multimediálne klávesy. Ak chcete, aby namiesto toho začínali na F1-F12, spustite `omarchy device keyboard toprow fnkeys` (a `omarchy device keyboard toprow mediakeys` na návrat späť). Na niektorých notebookoch sa to prejaví až po reštarte. Počítače Mac s Apple Silicon si ponechávajú vlastné nastavenie.

## Gestá trackpadu

Potiahnutím po trackpade sa pohybujete po pracovnej ploche:

| Gesture | Action |
| --- | --- |
| Three fingers left / right | Previous / next workspace, including empty ones |
| Three fingers up | Toggle the AI console |
| Three fingers down | Open the Omarchy menu |
| Four fingers left / right | Move the active window to the previous / next workspace |
| Four fingers down | Toggle fullscreen |

Ak chcete niektoré zmeniť, zrušte jeho nastavenie v časti _Setup > Input_ pred pridaním vlastného [gesta trackpadu](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), pretože Hyprland neprijme dve gestá na rovnakých prstoch a v rovnakom smere:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Ak chcete vypnúť všetky gestá Omarchy, nastavte `omarchy_default_gestures = false` blízko vrchu súboru `~/.config/hypr/hyprland.lua`, skôr než sa načítajú predvolené nastavenia Omarchy.

Na notebookoch Dell XPS s haptickým touchpadom môžete tiež nastaviť silu kliknutia na nízku, strednú alebo vysokú v časti _Trigger > Hardware > Touchpad Haptics_.

## Písanie v čínštine, japončine a kórejčine

Tieto jazyky sa píšu prostredníctvom metódy vstupu: na bežnej klávesnici píšete zvuky alebo ťahy a metóda vstupu ich premení na znaky. Omarchy vám jednu nastaví a všetkým jazykom poskytne rovnaké klávesové skratky na prepínanie.

### Nastavenie

Pri inštalácii vyberte japončinu, kórejčinu, čínštinu (zjednodušenú, Pinyin), Taiwan (Zhuyin) alebo Hong Kong (Cangjie), keď sa inštalátor opýta na vašu klávesnicu. Omarchy automaticky nakonfiguruje klávesnicu a zodpovedajúcu metódu vstupu, a to aj počas offline nastavenia pri prvom spustení.

| Voľba inštalátora | Metóda vstupu |
| --- | --- |
| Japončina | Mozc |
| Japončina (americká klávesnica) | Mozc s rozložením americkej klávesnice |
| Kórejčina | Štandardné Hangul s rozložením dvoch sád |
| Čínština (zjednodušená, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing vo svojom štandardnom usporiadaní Zhuyin |
| Hong Kong (Cangjie) | Cangjie s hongkonskými formami znakov |

Po inštalácii pridajte alebo odstráňte metódy vstupu v časti _Setup > Keyboard > Input Methods_. Rovnako ako _Keyboard Inputs_, aj tento výber sa otvorí vnútri menu Omarchy s vašimi aktuálnymi výbermi začiarknutými. Kliknutím alebo stlačením `Enter` prepnite voľbu a každá zmena sa použije okamžite. Zrušením výberu metódy vstupu ju odstránite z cyklu bez toho, aby ste ju odinštalovali, a rozloženie klávesnice zostáva k dispozícii.

Výber vstupného jazyka nemení jazyk pracovnej plochy. Naopak, výber japončiny, kórejčiny alebo čínštiny v časti _Setup > Region > Language_ pridá jej metódu vstupu, keď ešte žiadnu nemáte.

### Prepínanie počas písania

Písanie začína v latinskom režime.

| Kláves | Čo robí |
| --- | --- |
| `Super + I` | Cyklicky prepne na ďalšiu metódu vstupu alebo rozloženie klávesnice |
| `Super + Shift + I` | Cyklicky prepne späť, takže s tromi nakonfigurovanými možnosťami sa môžete pohybovať medzi dvoma susedmi |
| Samostatné ťuknutie na `Shift` | Vystúpi z metódy vstupu, ako je Pinyin, do latinských písmen a ďalším ťuknutím späť, tak ako fungujú Sogou, Microsoft Pinyin a macOS. `Shift` plus písmeno stále píše veľké písmeno. |
| 全角/半角 (japonské klávesnice) | Prepína japonský vstup |
| 変換 / 無変換 (japonské klávesnice) | Zapína / vypína japonský vstup |
| 한/영 (kórejčina) | Zapína a vypína Hangul |
| 한자 (kórejčina) | Prevádza na Hanja |

Pri kórejčine fungujú 한/영 a 한자 bez ohľadu na to, či má vaša klávesnica vyhradené klávesy, alebo pre ne odosiela Right Alt a Right Ctrl, ako to robí mnoho notebookov. Right Alt a Right Ctrl tam preto nie sú obyčajné modifikátory a diktovanie sa namiesto toho prepína pomocou `Alt + Space`.

Indikátor klávesnice sa zobrazí vpravo na hornom paneli, keď máte viac ako jedno rozloženie klávesnice alebo metódu vstupu. Kliknutím naň prepnite vstupné jazyky; japončina zobrazuje あ pre hiraganu. Ak máte aj viacero rozložení klávesnice, kliknutím pravým tlačidlom na indikátor budete cyklicky prepínať medzi nimi.

Ak chcete vybrať medzi japonskými možnosťami znakov, prepnite na japončinu, napíšte slovo, napríklad `nihongo`, a potom dvakrát stlačte `Space`. Stlačením `Enter` svoju voľbu potvrdíte.

### Dobré vedieť

- Klávesy Hangul, Zhuyin a Cangjie zostávajú na svojich štandardných pozíciách, aj keď píšete latinské písmená s Dvorak, Colemak alebo AZERTY. Ak vaše nezostávajú, pretože ste Hangul alebo Chewing pridali v staršej verzii Omarchy, zrušte jeho výber a znova ho vyberte v časti _Setup > Keyboard > Input Methods_, aby sa jeho klávesy presunuli tam. Omarchy nechá engine, s ktorým už píšete, na pokoji.
- `Ctrl + Space` zostáva k dispozícii pre Tmux a Herdr a `Shift + CapsLock` zostáva klávesom compose.
- `Super + I` funguje popri akýchkoľvek klávesoch na prepínanie Fcitx, ktoré už používate, a vaše vlastné klávesy na prepínanie sa zachovajú. Klávesovú skratku môžete prepísať v časti _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy a Array prichádzajú v rovnakom balíku ako Cangjie a zobrazujú sa vo výbere _Input Methods_.
- Metódy vstupu aj kláves compose bežia na službe [Fcitx5](https://fcitx-im.org/), ktorá už beží v každej relácii. Pre alternatívne rozloženia alebo klávesy engine nainštalujte jeho nástroj na nastavenia pomocou `omarchy pkg add fcitx5-configtool` a spustite ho z terminálu.

### Z terminálu

`omarchy setup keyboard` a `omarchy setup input` otvoria tie isté výbery ako menu. Ak chcete pridať jeden jazyk priamo, použite `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` alebo `cangjie5`.
