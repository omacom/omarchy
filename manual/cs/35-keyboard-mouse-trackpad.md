# Klávesnice, myš a trackpad

Rozložení klávesnice a jazyky zadávání se vybírají z menu Omarchy (`Super + Space`) v části _Nastavení > Klávesnice_. Vše jemnější, jako je rychlost opakování kláves, citlivost ukazatele, přirozené posouvání a gesta trackpadu, se nastavuje v části _Nastavení > Hardware > Vstup_, která otevře vaše nastavení vstupu ve vašem editoru. Cokoli tam nastavíte, nahradí výchozí nastavení Omarchy.

## Rozložení klávesnice

Rozložení, se kterými píšete, například anglické a francouzské, si vyberete v části _Nastavení > Klávesnice > Rozložení_. Nabídka je stejná jako ta, kterou nabízel instalátor. Pokud jich máte víc než jedno, stisknutím `Super + I` mezi nimi přepínáte dopředu a `Super + Shift + I` zpět, nebo použijte indikátor klávesnice, který se zobrazí vpravo na horní liště.

## Ladění klávesnice, myši a trackpadu

Hyprland vám umožňuje nakonfigurovat všechny vaše vstupy do velkých detailů. Můžete změnit opakování klávesnice tak, aby bylo nadzvukově rychlé, nebo nastavit trackpad tak, aby používal přirozené posouvání. Tady je příklad toho, co zadat v části _Nastavení > Hardware > Vstup_:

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

Na wiki Hyprlandu si můžete [zobrazit všechny možnosti vstupu](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Klávesa Compose

CapsLock funguje jako normální Caps Lock a `Shift + CapsLock` je klávesa Compose, tedy klávesa, která spouští [rychlé emoji](10-hotkeys.md#quick-emojis) a [další doplňování](10-hotkeys.md#quick-completions). Pokud chcete mít klávesu Compose raději jinde, nahraďte `omarchy:shift_caps_compose` v `kb_options`. Tento příklad například přesune klávesu Compose na pravý Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Používání Alt jako Super

Na některých klávesnicích není pohodlné používat klávesu Windows nebo Cmd jako Super. Pomocí této změny ji můžete prohodit s Alt:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkční klávesy

Horní řada klávesnice notebooku ve výchozím nastavení odesílá multimediální klávesy (hlasitost, jas a tak dále) a podržením `Fn` získáte F1-F12. `Fn + Esc` to uzamkne opačně, dokud to znovu nestisknete.

Většina klávesnic si tento zámek pamatuje sama. Notebooky ASUS a klávesnice ve stylu Apple to nechávají na Linuxu, který je při každém spouštění nastaví na multimediální klávesy. Pokud chcete, aby místo toho začínaly na F1-F12, spusťte `omarchy device keyboard toprow fnkeys` (a `omarchy device keyboard toprow mediakeys` pro návrat zpět). Na některých noteboocích se to projeví až po restartu. Macy s Apple Silicon si ponechávají vlastní nastavení.

## Gesta trackpadu

Přejetím po trackpadu se pohybujete po ploše:

| Gesto | Akce |
| --- | --- |
| Tři prsty doleva / doprava | Předchozí / další pracovní plocha, včetně prázdných |
| Tři prsty nahoru | Přepnout AI konzoli |
| Tři prsty dolů | Otevřít menu Omarchy |
| Čtyři prsty doleva / doprava | Přesunout aktivní okno na předchozí / další pracovní plochu |
| Čtyři prsty dolů | Přepnout režim celé obrazovky |

Pokud chcete některé gesto změnit, nejprve ho zrušte v části _Nastavení > Hardware > Vstup_ a poté přidejte vlastní [gesto trackpadu](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), protože Hyprland nepřijme dvě gesta pro stejný počet prstů a stejný směr:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Pokud chcete všechna gesta Omarchy vypnout, nastavte `omarchy_default_gestures = false` poblíž začátku souboru `~/.config/hypr/hyprland.lua`, ještě předtím, než se načte výchozí nastavení Omarchy.

Na noteboocích Dell XPS s haptickým touchpadem můžete také nastavit sílu kliknutí na nízkou, střední nebo vysokou v části _Trigger > Hardware > Touchpad Haptics_.

## Psaní v čínštině, japonštině a korejštině

Tyto jazyky se píší prostřednictvím metody zadávání: na běžné klávesnici píšete zvuky nebo tahy a metoda zadávání je převádí na znaky. Omarchy vám jednu nastaví a poskytne všem jazykům stejné zkratky pro přepínání.

### Nastavení

Při instalaci vyberte japonštinu, korejštinu, čínštinu (zjednodušená, Pinyin), Tchaj-wan (Zhuyin) nebo Hongkong (Cangjie), když se instalátor zeptá na vaši klávesnici. Omarchy nakonfiguruje klávesnici a odpovídající metodu zadávání automaticky, včetně offline nastavení při prvním spuštění.

| Volba v instalátoru | Metoda zadávání |
| --- | --- |
| Japonština | Mozc |
| Japonština (americká klávesnice) | Mozc s rozložením klávesnice US |
| Korejština | Standardní dvousadový Hangul |
| Čínština (zjednodušená, Pinyin) | Pinyin |
| Tchaj-wan (Zhuyin) | Chewing ve svém standardním uspořádání Zhuyin |
| Hongkong (Cangjie) | Cangjie s hongkongskými formami znaků |

Po instalaci můžete metody zadávání přidávat nebo odebírat v části _Nastavení > Klávesnice > Metody zadávání_. Stejně jako _Rozložení_ se výběr otevře uvnitř menu Omarchy s vašimi aktuálními volbami zaškrtnutými. Kliknutím nebo stisknutím `Enter` volbu přepnete a každá změna se projeví okamžitě. Zrušením výběru metody zadávání ji odeberete z cyklu, aniž byste ji odinstalovali, a rozložení klávesnice zůstane k dispozici.

Výběr jazyka zadávání nezmění jazyk plochy. Naopak, pokud v části _Nastavení > Oblast > Jazyk_ zvolíte japonštinu, korejštinu nebo čínštinu, přidá se její metoda zadávání, když ještě žádnou nemáte.

### Přepínání během psaní

Psaní začíná v režimu latinky.

| Klávesa | Co dělá |
| --- | --- |
| `Super + I` | Přepne na další metodu zadávání nebo rozložení klávesnice |
| `Super + Shift + I` | Přepne zpět, takže se třemi nakonfigurovanými můžete přepínat mezi dvěma sousedními |
| Samostatné klepnutí na `Shift` | Vyskočí z metody zadávání, jako je Pinyin, do latinských písmen a dalším klepnutím zase zpět, stejně jako fungují Sogou, Microsoft Pinyin a macOS. `Shift` plus písmeno stále napíše velké písmeno. |
| 全角/半角 (japonské klávesnice) | Přepíná japonské zadávání |
| 変換 / 無変換 (japonské klávesnice) | Zapíná / vypíná japonské zadávání |
| 한/영 (korejské) | Zapíná a vypíná Hangul |
| 한자 (korejské) | Převádí na Hanja |

U korejštiny fungují 한/영 a 한자 bez ohledu na to, zda má vaše klávesnice vyhrazené klávesy, nebo pro ně odesílá pravý Alt a pravý Ctrl, jak to dělá mnoho notebooků. Pravý Alt a pravý Ctrl tam tedy nejsou obyčejné modifikátory a diktování se místo toho přepíná pomocí `Alt + Space`.

Indikátor klávesnice se zobrazí vpravo na horní liště, jakmile máte více než jedno rozložení klávesnice nebo metodu zadávání. Kliknutím na něj přepnete jazyky zadávání; japonština zobrazuje あ pro hiraganu. Pokud máte také více rozložení klávesnice, kliknutím pravým tlačítkem na indikátor mezi nimi budete přepínat.

Pokud si chcete vybrat mezi možnostmi japonských znaků, přepněte na japonštinu, napište slovo, například `nihongo`, a poté dvakrát stiskněte `Space`. Stisknutím `Enter` svou volbu potvrdíte.

### Dobré vědět

- Klávesy pro Hangul, Zhuyin a Cangjie zůstávají ve svých standardních pozicích, i když píšete latinská písmena pomocí Dvorak, Colemak nebo AZERTY. Pokud ty vaše nezůstávají, protože jste Hangul nebo Chewing přidali ve starší verzi Omarchy, zrušte jejich výběr a znovu je vyberte v části _Nastavení > Klávesnice > Metody zadávání_, aby se jejich klávesy přesunuly tam. Omarchy nechá engine, se kterým už píšete, na pokoji.
- `Ctrl + Space` zůstává k dispozici pro Tmux a Herdr a `Shift + CapsLock` zůstává klávesou Compose.
- `Super + I` funguje vedle všech přepínacích kláves Fcitx, které už používáte, a vaše vlastní přepínací klávesy zůstanou zachovány. Zkratku můžete přepsat v části _Nastavení > Klávesnice > Klávesové zkratky_.
- Quick, Boshiamy a Array jsou ve stejném balíčku jako Cangjie a zobrazují se ve výběru _Metody zadávání_.
- Metody zadávání i klávesa Compose běží na službě [Fcitx5](https://fcitx-im.org/), která již běží v každé relaci. Pro alternativní rozložení nebo klávesy enginu si nainstalujte jeho konfigurační nástroj pomocí `omarchy pkg add fcitx5-configtool` a spusťte ho z terminálu.

### Z terminálu

`omarchy setup keyboard` a `omarchy setup input` otevřou stejné výběry jako menu. Pokud chcete přidat jeden jazyk přímo, použijte `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` nebo `cangjie5`.
