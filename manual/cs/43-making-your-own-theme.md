# Vytvoření vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, který Omarchy promění v odpovídající konfigurace pro každou aplikaci, které dává vzhled. Dokud je váš motiv v této složce, je obsažený v nabídce pro výběr motivu.

Jsou tři způsoby, jak jeden vytvořit:

- **S agentem.** V panelu agentů zvolte _Vibe Studios > Theme_, z spouštěče aplikací otevřete Theme Studio, nebo spusťte `omarchy studio theme`, a popište vzhled, náladu nebo místo. Theme Studio motiv vykresluje jako plochu, zatímco na něm váš agent pracuje. Přepínejte ho mezi okny, nabídkou a panely a pouze tapetou, sami změňte jakoukoli barvu nebo tapetu a stiskněte _Apply theme_, když se vám líbí. Zvolte _Full theme_, abyste dostali motiv se vším, co motiv může obsahovat: světlý a tmavý režim, rohy oken, mezery a okraje, animace, průhledné terminály, nabídky, kurzory a loga. _Add to this theme_ přidá to, co motivu chybí, takže jednoduchý motiv může později vyrůst.
- **Ručně.** Jako základ zkopírujte jeden ze stávajících motivů (podívejte se do `/usr/share/omarchy/themes`) a pak ho dolaďte k své radosti.
- **S Aether.** Přiložená aplikace Aether vám umožní vytvořit nový motiv pomocí příjemného GUI, ve kterém si můžete hrát s barvami a hledat pozadí. Spusťte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Čemu určuje vzhled colors.toml

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celý shell Omarchy (horní lištu, nabídku, oznámení, OSD a zamykací obrazovku) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikace Qt, ikony aplikací, metodu zadávání a výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv ve světlém režimu, nastavte na začátek svého `colors.toml` hodnotu `mode = "light"`. Pak se automaticky spáruje se světlým režimem pro všechny aplikace. (Funguje také vložení prázdného souboru s názvem `light.mode` do kořene vašeho motivu.)

### Obrazovky spouštění a přihlášení

Obrazovka, která při spouštění žádá heslo k disku, a přihlašovací obrazovka vykreslují logo Omarchy v barvě `accent` vašeho motivu na jeho `background`, s polem pro heslo v jeho `foreground` a s `red` pro špatné heslo. Pro ně nemusíte dodávat nic navíc, ale motiv může: soubor `splash/unlock.png` zaujme místo loga a soubor `splash/shutdown.png` ikonu obrazovky vypnutí. Malé obrázky do 320 na 200 pixelů se považují za pixel art a zvětšují se v celých krocích; větší obrázky se vykreslují plynule v plném rozlišení (až 1920 na 1200 pro odemknutí a 960 na 540 pro vypnutí). Aby se obrázek hýbal, přidejte vedle něj jeho další snímky jako `unlock-2.png`, `unlock-3.png` a tak dále (nebo `shutdown-2.png`), až 16 snímků stejné velikosti: obrázek pro odemknutí se přehrává, zatímco se disk odemyká, a obrázek pro vypnutí, dokud se počítač nevypne. Soubor `unlock.png` nebo `preview-unlock.png` vedle `colors.toml` se nepoužívá. Na počítačích Mac s Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

### Zvuk při spuštění

Motiv vás může při přihlášení přivítat zvukem. Do kořene svého motivu přidejte soubor `startup.mp3`, `startup.ogg` nebo `startup.wav` o délce asi dvou sekund; cokoli přes dvě a půl sekundy se ořízne. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v _Appearance > Sounds > Startup_, kde se také přehraje zvuk aktuálního motivu, abyste si ho mohli poslechnout. Chcete-li si ho poslechnout znovu, spusťte `omarchy theme startup sound play`.

### Ikony, kurzory, spořič obrazovky a písma

Motiv může jít nad rámec barev a přinést si vlastní motiv od každého z nich. Zobrazují se, dokud je váš motiv zapnutý, a to, co si lidé vybrali sami, se vrátí s dalším motivem:

- `icons/` obsahuje ikony aplikací, uspořádané jako [sada ikon](39-themes.md). Chcete-li použít sadu, kterou Omarchy už má, místo toho ji pojmenujte v `theme.toml`: `name = "Cutout"` v sekci `[icons]`. Pokud máte obojí, vaše ikony jdou přes tuto sadu.
- `cursors/` obsahuje kurzory myši, uspořádané jako sada kurzorů.
- `screensaver/` obsahuje soubor `screensaver.mp4`, který se přehrává ve smyčce, nebo shader `screensaver.frag`, který má vykreslit grafická karta.
- `fonts/` obsahuje písma pro lištu, nabídky a oznámení. Jedno písmo vybírají `family`, název písma, a `file`, jeho soubor ve složce: v sekci `[font]` v souboru `shell.toml` pro motiv se souborem `colors.toml`, nebo v sekci `[shell.font]` pro motiv se souborem `theme.toml`, který obsahuje celý motiv a zaujímá místo souboru `colors.toml`. Terminál si uchovává písmo, které si lidé vybrali, pokud `theme.toml` nemá `font` v sekci `[terminal]`.

### Nastavení vzhledu aplikací, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit, aby jí dávalo vzhled samo, pomocí šablony. Do složky `~/.config/omarchy/themed/` vložte soubor pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a konfiguraci napište s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a se zbytkem palety jako zástupnými symboly. Pokaždé, když přepnete motivy, se soubor znovu vygeneruje s barvami daného motivu.

V této složce je plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete kopírovat. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desetinné RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže je můžete použít také k přepsání způsobu, jakým se dává vzhled vestavěné aplikaci.

### Šíření vašeho motivu

Chcete-li svůj motiv sdílet, umístěte ho na veřejný git server, jako je GitHub. Pak si ho lidé mohou nainstalovat pomocí _Appearance > Theme > Install_ v nabídce Omarchy (`Super + Space`) s danou adresou URL.

Repozitář pojmenujte `omarchy-[themename]-theme` a motiv se po instalaci v nabídce pro výběr motivu správně zobrazí jen jako `[themename]`. Tento `[themename]` se stane názvem adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se za vás převedou na malá.
- Cokoli jiného, jako mezera, uvozovka nebo znak mimo angličtinu, se při instalaci odmítne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se všechny nainstalují bez problémů.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) zasláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může obsahovat nainstalovaný motiv

Instalace cizího motivu by měla změnit, jak vaše plocha vypadá, nikdy ne to, co spouští. Omarchy proto zachází s oběma druhy motivů odlišně:

- **Motiv, který si sami napíšete** v `~/.config/omarchy/themes`, může obsahovat, cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije všechno z něj.
- **Motiv nainstalovaný z cizího repozitáře** pomocí `omarchy theme install` si uchová všechno, co je barvou, a ztratí hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného motivu zahazuje a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Jakýkoli soubor `.lua` | Soubor `hyprland.lua` motivu je Lua, kterou váš kompozitor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu pojmenovává program, který váš terminál spouští |
| `vscode.json` | Pojmenovává rozšíření VSCode, které se má nainstalovat |

Pokud motiv nemá `theme.toml`, všechno ostatní stále funguje přesně tak, jak to autor motivu napsal: soubory `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí, náhledy a jakékoli ikony, kurzory, spořič obrazovky a písma se všechny uchovají. Pouze to, co bylo zahozeno, se na vašem počítači znovu vygeneruje ze souboru `colors.toml`. Pokud tedy šíříte motiv, nestavte ho kolem těchto souborů. Místo toho vložte stejný vzhled do souboru `theme.toml` a bude fungovat každému, kdo si ho nainstaluje.

Omarchy oba druhy od sebe rozlišuje podle toho, zda motiv má uvnitř vlastní git repozitář, což je to, co `omarchy theme install` po klonování zanechá.

## Jeden soubor pro celý motiv

Soubor `theme.toml` může obsahovat všechno: barvy, jak průhledné jsou terminály, rozložení oken, mezery, rohy, stíny, animace, titulkové pruhy a rámečky obrázků, lištu, nabídku a panely, kurzory myši a logo v části About. Může také uspořádat lištu, dok a ikony na ploše a vaše uspořádání se vrátí, když přepnete na jiný motiv. Pak vedle něj sedí už jen obrázky a starší soubory se ignorují. Může obsahovat i světlou a tmavou verzi motivu:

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

Mezi nimi přepínejte pomocí `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavení je uvedené zde](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
