# Jak si vytvořit vlastní téma

Téma je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, který Omarchy proměňuje v odpovídající konfigurace pro každou aplikaci, kterou témuje. Dokud je vaše téma v této složce, je zahrnuto v nabídce pro výběr tématu.

Existují tři způsoby, jak si jedno vytvořit:

- **S agentem.** V panelu agentů zvolte _Vibe Studios > Theme_, ze spouštěče aplikací otevřete Theme Studio, nebo spusťte `omarchy studio theme`, a popište vzhled, náladu nebo místo. Theme Studio vykresluje téma jako plochu, zatímco na něm váš agent pracuje. Kliknutím na plochu zobrazíte nabídku a panely, dalším kliknutím pak jen tapetu, sami si změňte libovolnou barvu nebo tapetu, a až se vám bude líbit, stiskněte _Apply theme_. Zaškrtnutím _A full theme_ získáte téma se vším, co téma může obsahovat: světlým a tmavým režimem, rohy oken, mezerami a okraji, animacemi, průhlednými terminály, nabídkami, kurzory a logy. _In this theme_ ukazuje, co téma má, a přidává, co mu chybí, takže jednoduché téma může později dorůst.
- **Ručně.** Jako základ si zkopírujte jedno ze stávajících témat (podívejte se do `/usr/share/omarchy/themes`) a pak si ho upravte k vlastní radosti.
- **S Aether.** Přiložená aplikace Aether vám umožní vytvořit nové téma pomocí příjemného GUI, kde si můžete hrát s barvami a hledat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Co colors.toml témuje

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, ze které se generují konfigurace pro:

- Celý shell Omarchy (horní lištu, nabídku, oznámení, OSD a zamykací obrazovku) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Qt aplikace, ikony aplikací, vstupní metodu a výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik AI nástrojů (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte téma se světlým režimem, nastavte na začátku svého `colors.toml` hodnotu `mode = "light"`. Pak se automaticky spáruje se světlým režimem pro všechny aplikace. (Funguje i to, když do kořene svého tématu vložíte prázdný soubor s názvem `light.mode`.)

### Obrazovky při spuštění a přihlašovací obrazovka

Obrazovka, která při spuštění požaduje heslo k disku, a přihlašovací obrazovka kreslí logo Omarchy v barvě `accent` vašeho tématu na jeho `background`, přičemž pole pro heslo je v jeho `foreground` a `red` pro nesprávné heslo. Nemusíte pro ně dodávat nic navíc, ale téma může: `splash/unlock.png` nahradí logo a `splash/shutdown.png` ikonu na obrazovce vypnutí. Malé obrázky do 320 na 200 pixelů jsou brány jako pixel art a zvětšují se v celých krocích; větší obrázky se vykreslují plynule v plném rozlišení (až 1920 na 1200 pro odemykání a 960 na 540 pro vypnutí). Aby se obrázek pohyboval, přidejte k němu jeho další snímky jako `unlock-2.png`, `unlock-3.png` a tak dále (nebo `shutdown-2.png`), až 16 snímků stejné velikosti: obrázek pro odemykání se přehrává, zatímco se disk odemyká, a obrázek pro vypnutí, dokud není stroj vypnutý. `unlock.png` nebo `preview-unlock.png` vedle `colors.toml` se nepoužívá. Na počítačích Apple Silicon Mac si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na téma.

### Zvuk při spuštění

Téma vás může při přihlášení přivítat zvukem. Do kořene svého tématu přidejte soubor `startup.mp3`, `startup.ogg` nebo `startup.wav` o délce asi dvou sekund; vše, co přesáhne dvě a půl sekundy, se ořízne. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v _Appearance > Sounds > Startup_, kde se také přehraje zvuk aktuálního tématu, abyste si ho mohli poslechnout. Pro jeho opětovné přehrání spusťte `omarchy theme startup sound play`.

### Ikony, kurzory, spořič obrazovky a písma

Téma může jít nad rámec barev a přinést si od každého své vlastní. Zobrazují se, dokud je vaše téma aktivní, a to, co si lidé vybrali sami, se vrátí s dalším tématem:

- `icons/` obsahuje ikony aplikací, uspořádané jako [sada ikon](39-themes.md). Chcete-li použít sadu, kterou už Omarchy má, pojmenujte ji místo toho v `theme.toml`: `name = "Cutout"` pod `[icons]`.
- `cursors/` obsahuje kurzory myši, uspořádané jako sada kurzorů.
- `screensaver/` obsahuje soubor `screensaver.mp4`, který se přehrává ve smyčce, nebo shader `screensaver.frag`, který kreslí grafická karta.
- `fonts/` obsahuje písma pro lištu, nabídky a oznámení. Výběr určují `family`, název písma, a `file`, jeho soubor ve složce: pod `[font]` v `shell.toml` u tématu s `colors.toml`, nebo pod `[shell.font]` u tématu s `theme.toml`, které obsahuje celé téma a nahrazuje `colors.toml`. Terminál si ponechá písmo, které si lidé vybrali, pokud `theme.toml` nemá `font` pod `[terminal]`.

### Témování aplikací, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy sami naučit, jak ji témovat, pomocí šablony. Do `~/.config/omarchy/themed/` vložte soubor pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a napište konfiguraci s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety jako zástupnými proměnnými. Při každém přepnutí tématu se soubor znovu vygeneruje s barvami daného tématu.

V této složce je plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete vycházet. Uvádí všechny proměnné, které můžete použít, a také modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desítkové RGB. Vaše šablony mají přednost před těmi od Omarchy, takže takto můžete přepsat i způsob, jakým se témuje vestavěná aplikace.

### Distribuce vašeho tématu

Chcete-li své téma sdílet, umístěte ho na veřejný git server, například GitHub. Lidé si ho pak mohou nainstalovat z nabídky Omarchy (`Super + Space`) pomocí _Appearance > Theme > Install_ a této URL.

Repozitář pojmenujte `omarchy-[themename]-theme` a téma se po instalaci v nabídce pro výběr tématu zobrazí správně jen jako `[themename]`. Toto `[themename]` se stává názvem adresáře tématu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, například mezera, uvozovka nebo znak mimo angličtinu, bude při instalaci odmítnuto.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se všechny nainstalují bez problémů.

Vaše téma můžete nechat přidat na [stránku s dalšími tématy](https://omarchy.org/themes/) tím, že pošlete pull request do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může obsahovat nainstalované téma

Instalace cizího tématu by měla změnit to, jak vaše plocha vypadá, nikdy to, co spouští. Omarchy proto zachází s oběma druhy témat odlišně:

- **Téma, které si sami napíšete** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš stroj a váš soubor a Omarchy použije všechno.
- **Téma nainstalované z cizího repozitáře** pomocí `omarchy theme install` si ponechá vše, co je jen barva, a přijde o těch pár souborů, které by na vašem stroji spustily kód.

Co se z nainstalovaného tématu zahazuje a proč:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Pokud téma nemá `theme.toml`, vše ostatní stále funguje přesně tak, jak to autor tématu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí, náhledy a veškeré ikony, kurzory, spořič obrazovky a písma se zachovají. Znovu se na vašem stroji z `colors.toml` vygeneruje jen to, co bylo zahozeno. Pokud tedy téma distribuujete, nestavte ho na těchto souborech. Stejný vzhled místo toho vložte do `theme.toml` a bude fungovat všem, kdo si ho nainstalují.

Omarchy oba druhy rozlišuje podle toho, zda má téma uvnitř vlastní git repozitář, což je to, co `omarchy theme install` zanechá, když repozitář klonuje.

## Jeden soubor pro celé téma

Soubor `theme.toml` může obsahovat vše: barvy, míru průhlednosti terminálů, rozložení oken, mezery, rohy, stíny, animace, titulkové pruhy a rámy obrázků, lištu, nabídku a panely, kurzory myši a logo v About. Může také uspořádat lištu, dock a ikony na ploše, a vaše uspořádání se vrátí, když přepnete na jiné téma. Vedle něj pak sedí jen obrázky a starší soubory jsou ignorovány. Může obsahovat i světlou a tmavou verzi tématu:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Mezi nimi můžete přepínat pomocí `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavení je uvedeno zde](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
