# Klávesnice, myš, trackpad

Rozložení klávesnice a vstupní jazyky si vyberete z nabídky Omarchy (`Super + Space`) v části _Setup > Keyboard_. Vše jemnější, jako je rychlost opakování kláves, citlivost ukazatele, přirozené posouvání a gesta trackpadu, se nastavuje v části _Setup > Input_, která otevře vaše nastavení vstupu ve vašem editoru. Cokoli tam nastavíte, nahradí výchozí nastavení Omarchy.

## Rozložení klávesnice

Rozložení, se kterými píšete, například anglické a francouzské, si vyberete v části _Setup > Keyboard > Keyboard Inputs_. Nabídka je stejná jako ta, kterou nabídl instalátor. Pokud jich máte víc než jedno, stisknutím `Super + I` mezi nimi přepínáte vpřed a `Super + Shift + I` zpět, nebo použijte indikátor klávesnice, který se zobrazí vpravo na horní liště.

## Ladění klávesnice, myši a trackpadu

Hyprland vám umožňuje nakonfigurovat všechny vaše vstupy do velkých podrobností. Opakování kláves můžete nastavit nadzvukově rychlé nebo na trackpadu používat přirozené posouvání. Tady je příklad toho, co vložit do _Setup > Input_:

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

Můžete [zobrazit všechny možnosti vstupu](https://wiki.hypr.land/Configuring/Basics/Variables/#input) na wiki Hyprlandu.

### Klávesa compose

CapsLock funguje jako běžný Caps Lock a `Shift + CapsLock` je klávesa compose, klávesa, která spouští [rychlé emoji](10-hotkeys.md#quick-emojis) a [další doplňování](10-hotkeys.md#quick-completions). Pokud chcete mít klávesu compose raději jinde, nahraďte `omarchy:shift_caps_compose` v `kb_options`. Tímto se například klávesa compose přesune na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Použití Alt jako Super

Na některých klávesnicích není pohodlné používat klávesu Windows nebo Cmd jako Super. Můžete ji prohodit s Alt pomocí této změny:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkční klávesy

Horní řada klávesnice notebooku ve výchozím nastavení odesílá multimediální klávesy (hlasitost, jas a tak dále) a podržením `Fn` získáte F1-F12. `Fn + Esc` to uzamkne opačně, dokud to znovu nestisknete.

Většina klávesnic si toto uzamčení pamatuje sama. Notebooky ASUS a klávesnice ve stylu Apple to nechávají na Linuxu, který je při každém spuštění nastaví na multimediální klávesy. Pokud chcete, aby místo toho startovaly na F1-F12, spusťte `omarchy device keyboard toprow fnkeys` (a `omarchy device keyboard toprow mediakeys` pro návrat zpět). Na některých noteboocích se to projeví až po restartu. Počítače Apple Silicon Mac si zachovávají vlastní nastavení.

## Gesta trackpadu

Přejetím po trackpadu se pohybujete po ploše:

| Gesto | Akce |
| --- | --- |
| Tři prsty doleva / doprava | Předchozí / další pracovní plocha, včetně prázdných |
| Tři prsty nahoru | Přepnout konzoli AI |
| Tři prsty dolů | Otevřít nabídku Omarchy |
| Čtyři prsty doleva / doprava | Přesunout aktivní okno na předchozí / další pracovní plochu |
| Čtyři prsty dolů | Přepnout režim celé obrazovky |

Chcete-li některé gesto změnit, nejprve ho zrušte v části _Setup > Input_, než přidáte vlastní [gesto touchpadu](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), protože Hyprland nepřijme dvě gesta pro stejné prsty a stejný směr:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Chcete-li vypnout všechna gesta Omarchy, nastavte `omarchy_default_gestures = false` poblíž začátku souboru `~/.config/hypr/hyprland.lua`, ještě před načtením výchozího nastavení Omarchy.

Na noteboocích Dell XPS s haptickým touchpadem můžete také nastavit sílu kliknutí na nízkou, střední nebo vysokou v části _Trigger > Hardware > Touchpad Haptics_.

## Psaní v čínštině, japonštině a korejštině

Tyto jazyky se píšou přes vstupní metodu: na běžné klávesnici píšete zvuky nebo tahy a vstupní metoda je převádí na znaky. Omarchy vám jednu nastaví a všem jazykům dává stejné klávesové zkratky pro přepínání.

### Nastavení

Při instalaci vyberte japonštinu, korejštinu, čínštinu (zjednodušenou, Pinyin), Tchaj-wan (Zhuyin) nebo Hongkong (Cangjie), když se instalátor zeptá na vaši klávesnici. Omarchy automaticky nakonfiguruje klávesnici a odpovídající vstupní metodu, a to i během offline nastavení při prvním spuštění.

| Volba v instalátoru | Vstupní metoda |
| --- | --- |
| Japonština | Mozc |
| Japonština (americká klávesnice) | Mozc s rozložením americké klávesnice |
| Korejština | Standardní Hangul se dvěma sadami |
| Čínština (zjednodušená, Pinyin) | Pinyin |
| Tchaj-wan (Zhuyin) | Chewing ve svém standardním uspořádání Zhuyin |
| Hongkong (Cangjie) | Cangjie s hongkongskými formami znaků |

Po instalaci můžete vstupní metody přidávat nebo odebírat v části _Setup > Keyboard > Input Methods_. Stejně jako _Keyboard Inputs_ se výběr otevře uvnitř nabídky Omarchy s vašimi aktuálními volbami zaškrtnutými. Kliknutím nebo stisknutím `Enter` volbu přepnete a každá změna se projeví okamžitě. Zrušením výběru vstupní metody ji odeberete z cyklu, aniž byste ji odinstalovali, a rozložení klávesnice zůstane k dispozici.

Výběr vstupního jazyka nezmění jazyk plochy. Naopak výběr japonštiny, korejštiny nebo čínštiny v části _Setup > Region > Language_ přidá její vstupní metodu, pokud ještě žádnou nemáte.

### Přepínání během psaní

Psaní začíná v latinském režimu.

| Klávesa | Co dělá |
| --- | --- |
| `Super + I` | Přepne na další vstupní metodu nebo rozložení klávesnice |
| `Super + Shift + I` | Přepne zpět, takže se třemi nakonfigurovanými se můžete pohybovat mezi dvěma sousedními |
| Samotné klepnutí na `Shift` | Vystoupí ze vstupní metody, jako je Pinyin, do latinských písmen a dalším klepnutím zase zpět, tak jak fungují Sogou, Microsoft Pinyin a macOS. `Shift` plus písmeno stále napíše velké písmeno. |
| 全角/半角 (japonské klávesnice) | Přepíná japonský vstup |
| 変換 / 無変換 (japonské klávesnice) | Zapíná / vypíná japonský vstup |
| 한/영 (korejština) | Zapíná a vypíná Hangul |
| 한자 (korejština) | Převádí na Hanja |

U korejštiny fungují 한/영 a 한자 bez ohledu na to, zda má vaše klávesnice vyhrazené klávesy, nebo pro ně odesílá Right Alt a Right Ctrl, jak to dělá mnoho notebooků. Right Alt a Right Ctrl tam tedy nejsou obyčejné modifikátory a diktování se místo toho přepíná pomocí `Alt + Space`.

Indikátor klávesnice se zobrazí vpravo na horní liště, jakmile máte více než jedno rozložení klávesnice nebo vstupní metodu. Kliknutím na něj přepnete vstupní jazyky; japonština zobrazuje あ pro hiraganu. Pokud máte také více rozložení klávesnice, kliknutím pravým tlačítkem na indikátor mezi nimi přepnete.

Chcete-li si vybrat mezi japonskými variantami znaků, přepněte na japonštinu, napište slovo, například `nihongo`, a pak dvakrát stiskněte `Space`. Stisknutím `Enter` svou volbu potvrdíte.

### Dobré vědět

- Klávesy Hangul, Zhuyin a Cangjie zůstávají na svých standardních pozicích, i když píšete latinská písmena s rozložením Dvorak, Colemak nebo AZERTY. Pokud vaše nezůstávají, protože jste Hangul nebo Chewing přidali na starší verzi Omarchy, zrušte jeho výběr a znovu ho vyberte v části _Setup > Keyboard > Input Methods_, aby se jeho klávesy přesunuly tam. Engine, se kterým už píšete, nechává Omarchy na pokoji.
- `Ctrl + Space` zůstává k dispozici pro Tmux a Herdr a `Shift + CapsLock` zůstává klávesou compose.
- `Super + I` funguje vedle jakýchkoli přepínacích kláves Fcitx, které už používáte, a vaše vlastní přepínací klávesy zůstanou zachovány. Klávesovou zkratku můžete přepsat v části _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy a Array jsou ve stejném balíčku jako Cangjie a zobrazují se ve výběru _Input Methods_.
- Vstupní metody i klávesa compose běží na službě [Fcitx5](https://fcitx-im.org/), která už běží v každé relaci. Pro alternativní rozložení nebo klávesy enginů nainstalujte její nástroj pro nastavení pomocí `omarchy pkg add fcitx5-configtool` a spusťte ho z terminálu.

### Z terminálu

`omarchy setup keyboard` a `omarchy setup input` otevřou stejné výběry jako nabídka. Chcete-li přidat jeden jazyk přímo, použijte `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` nebo `cangjie5`.
