# Klávesnice, myš a trackpad

Rozvržení klávesnice a vstupní jazyky vybíráte v menu Omarchy (`Super + Space`) pod _Setup > Keyboard_. Vše jemnější, jako je rychlost opakování kláves, citlivost ukazatele, přirozené posouvání a gesta trackpadu, se nastavuje pod _Setup > Input_, kde se vaše nastavení vstupu otevře v editoru. Cokoli tam nastavíte, nahradí výchozí nastavení Omarchy.

## Rozvržení klávesnice

Rozvržení, se kterými píšete, například English a French, si vyberte pod _Setup > Keyboard > Layouts_. Nabídka je stejná jako ta, kterou nabízel instalátor. Pokud jich máte víc než jedno, stisknutím `Super + I` mezi nimi přepínáte vpřed a `Super + Shift + I` zpět, nebo použijte indikátor klávesnice, který se zobrazí vpravo na horní liště.

## Ladění klávesnice, myši a trackpadu

Hyprland vám umožní nakonfigurovat všechny vstupy do velkých podrobností. Opakování kláves můžete zrychlit na nadzvukovou rychlost nebo trackpadu nastavit přirozené posouvání. Tady je příklad toho, co vložit do _Setup > Input_:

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

Všechny možnosti vstupu si můžete [zobrazit](https://wiki.hypr.land/Configuring/Basics/Variables/#input) na wiki Hyprland.

### Klávesa compose

CapsLock funguje jako běžný Caps Lock a `Shift + CapsLock` je klávesa compose, tedy klávesa, která spouští [rychlé emoji](10-hotkeys.md#quick-emojis) a [další doplňování](10-hotkeys.md#quick-completions). Pokud chcete mít klávesu compose jinde, nahraďte v `kb_options` hodnotu `omarchy:shift_caps_compose`. Tímto se například klávesa compose přesune na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Použití Alt jako Super

Na některých klávesnicích není pohodlné používat klávesu Windows nebo Cmd jako Super. Pomocí této změny si ji můžete prohodit s Alt:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkční klávesy

Horní řada klávesnice notebooku ve výchozím nastavení odesílá multimediální klávesy (hlasitost, jas a tak dále) a podržením `Fn` získáte F1-F12. `Fn + Esc` to uzamkne opačným způsobem, dokud to znovu nestisknete.

Většina klávesnic si toto uzamknutí pamatuje sama. Notebooky ASUS a klávesnice ve stylu Apple to nechávají na Linuxu, který je při každém spuštění nastaví na multimediální klávesy. Pokud mají místo toho začínat na F1-F12, spusťte `omarchy device keyboard toprow fnkeys` (a `omarchy device keyboard toprow mediakeys` pro návrat zpět). Na některých noteboocích se to projeví až po restartu. Macy s Apple Silicon si ponechávají vlastní nastavení.

## Gesta trackpadu

Přejetím po trackpadu se pohybujete po ploše:

| Gesto | Akce |
| --- | --- |
| Tři prsty doleva / doprava | Předchozí / další pracovní plocha, včetně prázdných |
| Tři prsty nahoru | Přepnout konzoli AI |
| Tři prsty dolů | Otevřít menu Omarchy |
| Čtyři prsty doleva / doprava | Přesunout aktivní okno na předchozí / další pracovní plochu |
| Čtyři prsty dolů | Přepnout režim celé obrazovky |

Pokud chcete některé gesto změnit, nejprve ho zrušte pod _Setup > Input_ a teprve potom přidejte vlastní [gesto trackpadu](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), protože Hyprland nepřijme dvě gesta pro stejné prsty a stejný směr:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Pokud chcete všechna gesta Omarchy vypnout, nastavte `omarchy_default_gestures = false` poblíž začátku souboru `~/.config/hypr/hyprland.lua`, ještě předtím, než se načte výchozí nastavení Omarchy.

Na noteboocích Dell XPS s haptickým touchpadem můžete také nastavit sílu kliknutí na nízkou, střední nebo vysokou pod _Trigger > Hardware > Touchpad Haptics_.

## Psaní v čínštině, japonštině a korejštině

Tyto jazyky se píšou přes vstupní metodu: na běžné klávesnici píšete zvuky nebo tahy a vstupní metoda je převádí na znaky. Omarchy vám jednu nastaví a všem jazykům dává stejné klávesové zkratky pro přepínání.

### Nastavení

Při instalaci vyberte Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) nebo Hong Kong (Cangjie), když se instalátor zeptá na vaši klávesnici. Omarchy klávesnici a odpovídající vstupní metodu nakonfiguruje automaticky, včetně offline nastavení při prvním spuštění.

| Volba v instalátoru | Vstupní metoda |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc s rozvržením klávesnice US |
| Korean | Standardní dvousadový Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing ve standardním uspořádání Zhuyin |
| Hong Kong (Cangjie) | Cangjie s hongkongskými tvary znaků |

Po instalaci přidáte nebo odeberete vstupní metody pod _Setup > Keyboard > Input Methods_. Stejně jako u _Layouts_ se výběr otevře uvnitř menu Omarchy a vaše aktuální volby budou zaškrtnuté. Kliknutím nebo stisknutím `Enter` volbu přepnete a každá změna se projeví okamžitě. Zrušením výběru vstupní metody ji odeberete z cyklu, aniž byste ji odinstalovali, a rozvržení klávesnice zůstane k dispozici.

Výběr vstupního jazyka nemění jazyk plochy. Naopak volba japonštiny, korejštiny nebo čínštiny pod _Setup > Region > Language_ přidá příslušnou vstupní metodu, pokud ještě žádnou nemáte.

### Přepínání během psaní

Psaní začíná v latinkovém režimu.

| Klávesa | Co dělá |
| --- | --- |
| `Super + I` | Přepne na další vstupní metodu nebo rozvržení klávesnice |
| `Super + Shift + I` | Přepne zpět, takže se třemi nakonfigurovanými můžete přecházet mezi dvěma sousedními |
| Samotné ťuknutí na `Shift` | Vyskočí ze vstupní metody, jako je Pinyin, do latinky a dalším ťuknutím zase zpět, stejně jako fungují Sogou, Microsoft Pinyin a macOS. `Shift` plus písmeno stále píše velké písmeno. |
| 全角/半角 (japonské klávesnice) | Přepíná japonský vstup |
| 変換 / 無変換 (japonské klávesnice) | Zapíná / vypíná japonský vstup |
| 한/영 (Korean) | Zapíná a vypíná Hangul |
| 한자 (Korean) | Převádí na Hanja |

U korejštiny fungují 한/영 a 한자 bez ohledu na to, zda má vaše klávesnice vyhrazené klávesy, nebo pro ně odesílá Right Alt a Right Ctrl, jak to dělá mnoho notebooků. Right Alt a Right Ctrl tam tedy nejsou obyčejné modifikátory a diktování se místo toho přepíná pomocí `Alt + Space`.

Indikátor klávesnice se zobrazí vpravo na horní liště, jakmile máte víc než jedno rozvržení klávesnice nebo vstupní metodu. Kliknutím na něj přepnete vstupní jazyky; japonština zobrazuje あ pro hiraganu. Pokud máte také více rozvržení klávesnice, kliknutím pravým tlačítkem na indikátor mezi nimi přepínáte.

Pokud chcete vybrat mezi variantami japonských znaků, přepněte na japonštinu, napište slovo, například `nihongo`, a poté dvakrát stiskněte `Space`. Stisknutím `Enter` volbu potvrdíte.

### Dobré vědět

- Klávesy pro Hangul, Zhuyin a Cangjie zůstávají na svých standardních pozicích, i když píšete latinkou pomocí Dvorak, Colemak nebo AZERTY. Pokud vaše nezůstávají, protože jste Hangul nebo Chewing přidali ve starší verzi Omarchy, zrušte jeho výběr a znovu ho vyberte pod _Setup > Keyboard > Input Methods_, aby se jeho klávesy přesunuly tam. Omarchy nechá engine, se kterým už píšete, na pokoji.
- `Ctrl + Space` zůstává k dispozici pro Tmux a Herdr a `Shift + CapsLock` zůstává klávesou compose.
- `Super + I` funguje vedle všech přepínacích kláves Fcitx, které už používáte, a vaše vlastní přepínací klávesy zůstanou zachovány. Klávesovou zkratku můžete přepsat pod _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy a Array jsou ve stejném balíčku jako Cangjie a zobrazují se ve výběru _Input Methods_.
- Vstupní metody i klávesa compose běží na službě [Fcitx5](https://fcitx-im.org/), která už běží v každé relaci. Pro alternativní rozvržení nebo klávesy enginu nainstalujte jeho nástroj pro nastavení pomocí `omarchy pkg add fcitx5-configtool` a spusťte ho z terminálu.

### Z terminálu

`omarchy setup keyboard` a `omarchy setup input` otevřou stejné výběry jako menu. Pokud chcete přidat jeden jazyk přímo, použijte `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` nebo `cangjie5`.
