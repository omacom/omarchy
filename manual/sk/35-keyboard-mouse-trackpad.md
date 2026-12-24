# Klávesnica, myš, trackpad

Rozloženia klávesnice a vstupné jazyky si vyberieš z menu Omarchy (`Super + Space`), v časti _Setup > Keyboard_. Všetko podrobnejšie, ako je rýchlosť opakovania kláves, citlivosť ukazovateľa, prirodzené posúvanie a gestá trackpadu, sa nastavuje v časti _Setup > Input_, ktorá otvorí tvoje nastavenia vstupu v tvojom editore. Čokoľvek tam nastavíš, nahradí predvolené nastavenia Omarchy.

## Rozloženia klávesnice

Rozloženia, s ktorými píšeš, napríklad anglické a francúzske, si vyberieš v časti _Setup > Keyboard > Layouts_. Možnosti sú tie isté, ktoré ponúkal inštalátor. Ak ich máš viac než jedno, stlačením `Super + I` medzi nimi prechádzaš dopredu a stlačením `Super + Shift + I` dozadu, alebo použi indikátor klávesnice, ktorý sa zobrazí vpravo na hornom paneli.

## Ladenie klávesnice, myši a trackpadu

Hyprland ti umožňuje podrobne nakonfigurovať všetky tvoje vstupy. Opakovanie klávesnice môžeš nastaviť na nadzvukovo rýchle, alebo môžeš trackpadu nastaviť prirodzené posúvanie. Tu je príklad toho, čo vložiť do _Setup > Input_:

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

Všetky možnosti vstupu si môžeš [pozrieť](https://wiki.hypr.land/Configuring/Basics/Variables/#input) na wiki Hyprlandu.

### Kláves compose

CapsLock funguje ako bežný Caps Lock a `Shift + CapsLock` je kláves compose, teda kláves, ktorý spúšťa [rýchle emoji](10-hotkeys.md#quick-emojis) a [ďalšie dokončovania](10-hotkeys.md#quick-completions). Ak chceš mať kláves compose radšej inde, nahraď `omarchy:shift_caps_compose` v `kb_options`. Takto napríklad presunieš kláves compose na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Používanie Alt ako Super

Na niektorých klávesniciach nie je pohodlné používať kláves Windows alebo Cmd ako Super. Touto zmenou ho môžeš vymeniť za Alt:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkčné klávesy

Horný rad klávesnice notebooku predvolene odosiela mediálne klávesy (hlasitosť, jas a podobne) a podržaním `Fn` získaš F1-F12. `Fn + Esc` to uzamkne opačným spôsobom, kým to znova nestlačíš.

Väčšina klávesníc si tento zámok pamätá sama. Notebooky ASUS a klávesnice v štýle Apple to nechávajú na Linux, ktorý ich pri každom spustení nastaví na mediálne klávesy. Ak chceš, aby namiesto toho začínali na F1-F12, spusti `omarchy device keyboard toprow fnkeys` (a `omarchy device keyboard toprow mediakeys`, ak sa chceš vrátiť späť). Na niektorých notebookoch sa to prejaví až po reštarte. Macy s Apple Silicon si zachovávajú vlastné nastavenie.

## Gestá trackpadu

Prejdením prstami po trackpade sa pohybuješ po pracovnej ploche:

| Gesto | Akcia |
| --- | --- |
| Tri prsty doľava / doprava | Predchádzajúci / nasledujúci pracovný priestor vrátane prázdnych |
| Tri prsty nahor | Prepnúť konzolu AI |
| Tri prsty nadol | Otvoriť menu Omarchy |
| Štyri prsty doľava / doprava | Presunúť aktívne okno na predchádzajúci / nasledujúci pracovný priestor |
| Štyri prsty nadol | Prepnúť režim celej obrazovky |

Ak chceš niektoré gesto zmeniť, najprv ho zruš v časti _Setup > Input_ a až potom pridaj vlastné [gesto touchpadu](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), pretože Hyprland neprijme dve gestá s rovnakými prstami a rovnakým smerom:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Ak chceš vypnúť všetky gestá Omarchy, nastav `omarchy_default_gestures = false` blízko začiatku súboru `~/.config/hypr/hyprland.lua`, ešte pred načítaním predvolených nastavení Omarchy.

Na notebookoch Dell XPS s haptickým touchpadom môžeš tiež nastaviť silu kliknutia na nízku, strednú alebo vysokú v časti _Trigger > Hardware > Touchpad Haptics_.

## Písanie v čínštine, japončine a kórejčine

Tieto jazyky sa píšu prostredníctvom vstupnej metódy: na bežnej klávesnici píšeš zvuky alebo ťahy a vstupná metóda ich premieňa na znaky. Omarchy ti jednu nastaví a všetkým jazykom dá rovnaké klávesové skratky na prepínanie.

### Nastavenie

Pri inštalácii vyber japončinu, kórejčinu, čínštinu (zjednodušenú, Pinyin), Taiwan (Zhuyin) alebo Hongkong (Cangjie), keď sa ťa inštalátor opýta na tvoju klávesnicu. Omarchy automaticky nakonfiguruje klávesnicu aj zodpovedajúcu vstupnú metódu, a to aj počas offline nastavenia pri prvom spustení.

| Voľba v inštalátore | Vstupná metóda |
| --- | --- |
| Japončina | Mozc |
| Japončina (americká klávesnica) | Mozc s rozložením americkej klávesnice |
| Kórejčina | Štandardný Hangul s dvoma sadami |
| Čínština (zjednodušená, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing v štandardnom rozložení Zhuyin |
| Hongkong (Cangjie) | Cangjie s hongkonskými formami znakov |

Po inštalácii môžeš vstupné metódy pridávať alebo odoberať v časti _Setup > Keyboard > Input Methods_. Rovnako ako _Layouts_ sa aj tento výber otvára vnútri menu Omarchy, pričom tvoje aktuálne voľby sú začiarknuté. Kliknutím alebo stlačením `Enter` voľbu prepneš a každá zmena sa použije okamžite. Zrušenie výberu vstupnej metódy ju odstráni z cyklu bez toho, aby ju odinštalovalo, a rozloženie klávesnice zostane k dispozícii.

Výber vstupného jazyka nezmení jazyk pracovnej plochy. Naopak, výber japončiny, kórejčiny alebo čínštiny v časti _Setup > Region > Language_ pridá jej vstupnú metódu, ak ešte žiadnu nemáš.

### Prepínanie počas písania

Písanie začína v latinskom režime.

| Kláves | Čo robí |
| --- | --- |
| `Super + I` | Prejde na nasledujúcu vstupnú metódu alebo rozloženie klávesnice |
| `Super + Shift + I` | Prejde späť, takže pri troch nakonfigurovaných môžeš prechádzať medzi dvoma susednými |
| Ťuknutie na samotný `Shift` | Vystúpi zo vstupnej metódy, ako je Pinyin, do latinských písmen a ďalším ťuknutím sa vráti späť, tak ako fungujú Sogou, Microsoft Pinyin a macOS. `Shift` plus písmeno stále napíše veľké písmeno. |
| 全角/半角 (japonské klávesnice) | Prepína japonský vstup |
| 変換 / 無変換 (japonské klávesnice) | Zapína / vypína japonský vstup |
| 한/영 (kórejčina) | Zapína a vypína Hangul |
| 한자 (kórejčina) | Konvertuje na Hanja |

Pri kórejčine fungujú 한/영 a 한자 bez ohľadu na to, či má tvoja klávesnica vyhradené klávesy, alebo pre ne odosiela Right Alt a Right Ctrl, ako to robí veľa notebookov. Right Alt a Right Ctrl tam teda nie sú obyčajné modifikátory a diktovanie sa namiesto toho prepína pomocou `Alt + Space`.

Indikátor klávesnice sa zobrazí vpravo na hornom paneli, keď máš viac než jedno rozloženie klávesnice alebo vstupnú metódu. Kliknutím naň prepneš vstupné jazyky; japončina zobrazuje あ pre hiraganu. Ak máš aj viacero rozložení klávesnice, kliknutím pravým tlačidlom na indikátor budeš prechádzať medzi nimi.

Ak si chceš vybrať medzi japonskými možnosťami znakov, prepni na japončinu, napíš slovo, napríklad `nihongo`, a potom dvakrát stlač `Space`. Stlačením `Enter` svoj výber potvrdíš.

### Dobré vedieť

- Klávesy Hangul, Zhuyin a Cangjie zostávajú na svojich štandardných pozíciách, aj keď latinské písmená píšeš pomocou Dvorak, Colemak alebo AZERTY. Ak tvoje nezostávajú, pretože si Hangul alebo Chewing pridal v staršej verzii Omarchy, zruš ich výber a znova ich vyber v časti _Setup > Keyboard > Input Methods_, aby sa ich klávesy presunuli na tieto pozície. Vstupný mechanizmus, ktorý už používaš na písanie, nechá Omarchy bez zmeny.
- `Ctrl + Space` zostáva k dispozícii pre Tmux a Herdr a `Shift + CapsLock` zostáva klávesom compose.
- `Super + I` funguje popri akýchkoľvek prepínacích klávesoch Fcitx, ktoré už používaš, a tvoje vlastné prepínacie klávesy zostanú zachované. Klávesovú skratku môžeš prepísať v časti _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy a Array prichádzajú v rovnakom balíku ako Cangjie a zobrazujú sa vo výbere _Input Methods_.
- Vstupné metódy aj kláves compose bežia na službe [Fcitx5](https://fcitx-im.org/), ktorá už beží v každej relácii. Ak chceš alternatívne rozloženia alebo klávesy mechanizmov, nainštaluj si jej nástroj na nastavenie pomocou `omarchy pkg add fcitx5-configtool` a spusti ho z terminálu.

### Z terminálu

`omarchy setup keyboard` a `omarchy setup input` otvoria rovnaké výbery ako menu. Ak chceš pridať jeden jazyk priamo, použi `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` alebo `cangjie5`.
