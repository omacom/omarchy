# Vytvoření vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, ze kterého Omarchy vytvoří odpovídající konfigurace pro každou aplikaci, kterou tematizuje. Dokud je váš motiv v této složce, je zahrnut v nabídce výběru motivů.

Existují tři způsoby, jak jej vytvořit:

- **S agentem.** Vyberte _Vibe Studios > Theme_ v panelu agentů, otevřete Theme Studio ze spouštěče aplikací nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio vykresluje motiv jako plochu, zatímco na něm váš agent pracuje. Kliknutím na plochu zobrazíte nabídku a panely a dalším kliknutím jen tapetu, sami změníte libovolnou barvu nebo tapetu a stisknete _Apply theme_, když se vám líbí. Zaškrtněte _A full theme_, abyste získali motiv se vším, co motiv může obsahovat: světlý a tmavý režim, rohy oken, mezery a okraje, animace, průhledné terminály, nabídky, kurzory a loga. _In this theme_ ukazuje, co motiv má, a přidává, co mu chybí, takže jednoduchý motiv může později vyrůst.
- **Ručně.** Zkopírujte jeden ze stávajících motivů jako základ (hledejte v `/usr/share/omarchy/themes`) a pak si jej upravte podle libosti.
- **S Aether.** Přiložená aplikace Aether vám umožní vytvořit nový motiv pomocí příjemného GUI, ve kterém si můžete hrát s barvami a vyhledávat pozadí. Spusťte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Co `colors.toml` tematizuje

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celé prostředí Omarchy (horní lišta, nabídka, oznámení, OSD a zamykací obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikace Qt, ikony aplikací, metodu zadávání a výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv světlého režimu, nastavte `mode = "light"` na začátek svého `colors.toml`. Pak bude automaticky spárován se světlým režimem pro všechny aplikace. (Funguje také vložení prázdného souboru s názvem `light.mode` do kořene vašeho motivu.)

### Obrazovky spouštění a přihlášení

Obrazovka, která při spouštění žádá heslo k disku, a přihlašovací obrazovka vykreslují logo Omarchy v barvě `accent` vašeho motivu na jeho `background`, s polem pro heslo v jeho `foreground` a `red` pro špatné heslo. Nemusíte pro ně dodávat nic navíc, ale motiv může: `splash/unlock.png` nahradí logo a `splash/shutdown.png` ikonu obrazovky vypnutí. Malé obrázky do 320 na 200 pixelů jsou považovány za pixel art a zvětšovány v celých krocích; větší obrázky se vykreslují plynule v plném rozlišení (až 1920 na 1200 pro odemknutí a 960 na 540 pro vypnutí). Chcete-li některý rozpohybovat, přidejte vedle něj jeho další snímky jako `unlock-2.png`, `unlock-3.png` a tak dále (nebo `shutdown-2.png`), až 16 snímků stejné velikosti: obrázek odemknutí se přehrává, zatímco se disk odemyká, a obrázek vypnutí, dokud se počítač nevypne. Soubor `unlock.png` nebo `preview-unlock.png` vedle `colors.toml` se nepoužije. Na počítačích Mac s Apple Silicon si obrazovka hesla k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

### Zvuk při spuštění

Motiv vás může při přihlášení pozdravit zvukem. Přidejte do kořene svého motivu soubor `startup.mp3`, `startup.ogg` nebo `startup.wav` o délce přibližně dvou sekund; cokoli přes dvě a půl sekundy bude oříznuto. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v _Appearance > Sounds > Startup_, kde se také přehraje zvuk aktuálního motivu, abyste si jej mohli poslechnout. Chcete-li si jej poslechnout znovu, spusťte `omarchy theme startup sound play`.

### Ikony, kurzory, spořič obrazovky a písma

Motiv může jít nad rámec barev a přinést si vlastní od každého z nich. Zobrazují se, dokud je váš motiv zapnutý, a to, co si lidé vybrali sami, se vrátí s dalším motivem:

- `icons/` obsahuje ikony aplikací, uspořádané jako [sada ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, uspořádané jako sada kurzorů.
- `screensaver/` obsahuje soubor `screensaver.mp4`, který se přehrává ve smyčce, nebo shader `screensaver.frag`, který má vykreslit grafická karta.
- `fonts/` obsahuje písma pro lištu, nabídky a oznámení. `family`, název písma, a `file`, jeho soubor ve složce, vybírají jedno písmo: v `[font]` v `shell.toml` pro motiv s `colors.toml`, nebo v `[shell.font]` pro motiv s `theme.toml`, který obsahuje celý motiv a nahrazuje `colors.toml`. Terminál si zachovává písmo, které si lidé vybrali, pokud nemá `theme.toml` písmo `font` v `[terminal]`.

### Tematizace aplikací, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit, aby ji tematizovala, sami pomocí šablony. Vložte soubor do `~/.config/omarchy/themed/` pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a napište konfiguraci s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety jako zástupnými symboly. Při každém přepnutí motivů se soubor znovu vygeneruje s barvami daného motivu.

V této složce je plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete kopírovat. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako decimální RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže je můžete použít také k přepsání způsobu, jakým se tematizuje vestavěná aplikace.

### Distribuce vašeho motivu

Chcete-li sdílet svůj motiv, umístěte jej na veřejný git server, jako je GitHub. Pak si jej lidé mohou nainstalovat pomocí _Appearance > Theme > Install_ v nabídce Omarchy (`Super + Space`) s danou URL.

Pojmenujte repozitář `omarchy-[themename]-theme` a motiv se po instalaci v nabídce výběru motivů správně zobrazí jen jako `[themename]`. Toto `[themename]` se stane názvem adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, jako je mezera, uvozovka nebo znak mimo angličtinu, bude při instalaci odmítnuto.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` se všechny nainstalují bez problémů.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) zasláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může obsahovat nainstalovaný motiv

Instalace cizího motivu by měla změnit to, jak vaše plocha vypadá, nikdy to, co spouští. Omarchy proto zachází s oběma druhy motivů odlišně:

- **Motiv, který si sami napíšete** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije vše.
- **Motiv nainstalovaný z repozitáře někoho jiného** pomocí `omarchy theme install` si zachová vše, co se týká barev, a ztratí hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného motivu zahodí a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Jakýkoli soubor `.lua` | `hyprland.lua` motivu je Lua, kterou váš compositor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu pojmenovává program, který váš terminál spouští |
| `vscode.json` | Pojmenovává rozšíření VSCode, které se má nainstalovat |

Pokud motiv nemá `theme.toml`, vše ostatní stále funguje přesně tak, jak to autor motivu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí, náhledy a veškeré ikony, kurzory, spořič obrazovky a písma se zachovají. Znovu se z `colors.toml` na vašem počítači vygeneruje jen to, co bylo zahozeno. Pokud tedy distribuujete motiv, nestavte jej na těchto souborech. Místo toho vložte stejný vzhled do `theme.toml` a bude fungovat pro každého, kdo si jej nainstaluje.

Omarchy oba druhy rozlišuje podle toho, zda má motiv uvnitř vlastní git repozitář, což je to, co `omarchy theme install` zanechá po klonování.

## Jeden soubor pro celý motiv

Soubor `theme.toml` může obsahovat vše: barvy, průhlednost terminálů, rozložení oken, mezery, rohy, stíny, animace, titulkové pruhy a rámy obrázků, lištu, nabídku a panely, kurzory myši a logo v About. Může také uspořádat lištu, dock a ikony na ploše, a vaše se vrátí, když přepnete na jiný motiv. Pak vedle něj sedí jen obrázky a starší soubory se ignorují. Může obsahovat také světlou a tmavou verzi motivu:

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

Přepínejte mezi nimi pomocí `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavení je uvedeno zde](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
