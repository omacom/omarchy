# Vytvoření vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, ze kterého Omarchy vytvoří odpovídající konfiguraci pro každou aplikaci, na kterou motiv aplikuje. Dokud je váš motiv v této složce, najdete ho v nabídce pro výběr motivu.

Existují tři způsoby, jak jeden vytvořit:

- **Pomocí agenta.** Vyberte _Vibe Studios > Motiv_ v panelu agentů, otevřete Theme Studio ze spouštěče aplikací nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio motiv během práce vašeho agenta vykresluje jako plochu. Kliknutím na plochu zobrazíte nabídku a panely, dalším kliknutím jen tapetu, sami můžete změnit libovolnou barvu nebo tapetu a stisknout _Použít motiv_, až se vám bude líbit. Zaškrtnutím _Kompletní motiv_ získáte motiv se vším, co motiv může obsahovat: světlou i tmavou variantu, rohy oken, mezery a okraje, animace, průhledné terminály, nabídky, kurzory a loga. _V tomto motivu_ ukazuje, co motiv obsahuje, a přidává, co mu chybí, takže jednoduchý motiv může později vyrůst.
- **Ručně.** Zkopírujte si některý z existujících motivů jako základ (podívejte se do `/usr/share/omarchy/themes`) a pak ho upravujte podle libosti.
- **Pomocí aplikace Aether.** Přiložená aplikace Aether vám umožní vytvořit nový motiv v příjemném grafickém rozhraní, kde si můžete hrát s barvami a vyhledávat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Čemu soubor `colors.toml` určuje motiv

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celý shell Omarchy (horní lišta, nabídka, oznámení, OSD a zamykací obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikace Qt, ikony aplikací, způsob zadávání textu a nástroj pro výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv se světlým režimem, nastavte na začátek souboru `colors.toml` hodnotu `mode = "light"`. Poté se automaticky spáruje se světlým režimem pro všechny aplikace. (Funguje také vložení prázdného souboru s názvem `light.mode` do kořene motivu.)

### Obrazovky při spuštění a přihlášení

Obrazovka, která při spuštění požaduje heslo k disku, a přihlašovací obrazovka vykreslují logo Omarchy v barvě `accent` vašeho motivu na jeho pozadí `background`, přičemž pole pro heslo používá barvu `foreground` a barvu `red` pro nesprávné heslo. Nemusíte pro ně dodávat nic navíc a soubory `unlock.png` ani `preview-unlock.png` motivu se nepoužívají. Na počítačích Mac s čipem Apple Silicon si obrazovka pro heslo k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

### Zvuk při spuštění

Motiv vás může při přihlášení přivítat zvukem. Přidejte do kořenu motivu soubor `startup.mp3`, `startup.ogg` nebo `startup.wav` o délce přibližně dvou sekund; vše po dvou a půl sekundách se ořízne. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v nabídce _Vzhled > Zvuky > Při spuštění_, kde si také můžete přehrát zvuk aktuálního motivu a poslechnout si ho. Pokud si ho chcete poslechnout znovu, spusťte příkaz `omarchy theme startup sound play`.

### Ikony, kurzory, spořič obrazovky a písma

Motiv může jít nad rámec barev a přinést si vlastní variantu každého z nich. Zobrazují se, dokud je váš motiv aktivní, a s dalším motivem se vrátí to, co si lidé vybrali sami:

- `icons/` obsahuje ikony aplikací, uspořádané jako [sada ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, uspořádané jako sada kurzorů.
- `screensaver/` obsahuje soubor `screensaver.mp4`, který se přehrává ve smyčce, nebo shader `screensaver.frag`, který vykresluje grafická karta.
- `fonts/` obsahuje písma pro lištu, nabídky a oznámení. Jedno písmo vyberou položky `family`, název písma, a `file`, jeho soubor ve složce: pod `[font]` v souboru `shell.toml` u motivu se souborem `colors.toml`, nebo pod `[shell.font]` u motivu se souborem `theme.toml`, který obsahuje celý motiv a nahrazuje soubor `colors.toml`. Terminál si zachová písmo, které si lidé vybrali.

### Aplikace motivů na aplikace, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit aplikovat na ni motiv sami pomocí šablony. Vložte do složky `~/.config/omarchy/themed/` soubor pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a konfiguraci napište se zástupnými symboly `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a se zbytkem palety. Při každém přepnutí motivu se soubor znovu vygeneruje s barvami daného motivu.

V této složce najdete soubor `alacritty.toml.tpl.sample` s podrobnými komentáři, ze kterého můžete vycházet. Uvádí všechny proměnné, které můžete použít, a také modifikátory `_strip` a `_rgb` pro aplikace, které chtějí barvy bez znaku `#` nebo jako desítkové hodnoty RGB. Vaše šablony mají přednost před šablonami Omarchy, takže je můžete použít i k přepsání způsobu, jakým se motiv aplikuje na vestavěnou aplikaci.

### Distribuce vašeho motivu

Chcete-li motiv sdílet, umístěte ho na veřejný server git, například GitHub. Lidé si ho pak mohou nainstalovat pomocí nabídky _Vzhled > Motiv > Instalovat_ v nabídce Omarchy (`Super + Space`) zadáním této adresy URL.

Repozitář pojmenujte `omarchy-[themename]-theme` a motiv se po instalaci v nabídce pro výběr motivu správně zobrazí jen jako `[themename]`. Z tohoto `[themename]` se stane název adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, například mezera, uvozovka nebo neanglický znak, se při instalaci odmítne.

Takže motivy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se bez problémů nainstalují.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) odesláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může nainstalovaný motiv obsahovat

Instalace cizího motivu by měla změnit vzhled vaší plochy, nikdy to, co se na ní spouští. Omarchy proto zachází s oběma druhy motivů odlišně:

- **Motiv, který si napíšete sami** ve složce `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije všechno z něj.
- **Motiv nainstalovaný z cizího repozitáře** příkazem `omarchy theme install` si zachová vše, co se týká barev, a přijde o několik souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného motivu zahazuje a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Libovolný soubor `.lua` | Soubor `hyprland.lua` motivu je kód v jazyce Lua, který váš kompozitor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu určuje program, který váš terminál spouští |
| `vscode.json` | Určuje rozšíření VSCode, které se má nainstalovat |

Pokud motiv nemá soubor `theme.toml`, vše ostatní nadále funguje přesně tak, jak to autor motivu napsal: soubory `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí, náhledy i veškeré ikony, kurzory, spořič obrazovky a písma zůstanou zachovány. Znovu se z vašeho souboru `colors.toml` na vašem počítači vygeneruje jen to, co bylo zahozeno. Pokud tedy motiv distribuujete, nestavte ho na těchto souborech. Místo toho vložte stejný vzhled do souboru `theme.toml` a bude fungovat všem, kdo si ho nainstalují.

Omarchy oba druhy rozlišuje podle toho, zda motiv uvnitř obsahuje vlastní repozitář git, což je to, co příkaz `omarchy theme install` zanechá po klonování.

## Jeden soubor pro celý motiv

Soubor `theme.toml` může obsahovat vše: barvy, průhlednost terminálů, rozložení oken, mezery, rohy, stíny a animace, lištu, nabídku a panely, kurzory myši a logo v části About. Vedle něj pak leží už jen obrázky a starší soubory se ignorují. Může obsahovat také světlou i tmavou verzi motivu:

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

Mezi nimi můžete přepínat příkazy `omarchy theme mode light` a `omarchy theme mode dark`. [Všechna nastavení jsou uvedena zde](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
