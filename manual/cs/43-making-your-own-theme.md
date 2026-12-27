# Vytvoření vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, který Omarchy přemění na odpovídající konfigurace pro každou aplikaci, které určuje vzhled. Dokud je váš motiv uvnitř této složky, je zahrnutý v nabídce pro výběr motivů.

Vytvořit ho můžete třemi způsoby:

- **Pomocí agenta.** V panelu agentů zvolte _Vibe Studios > Theme_, otevřete Theme Studio ze spouštěče aplikací nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio vykresluje motiv jako plochu, zatímco na něm váš agent pracuje. Kliknutím na plochu zobrazíte nabídku a panely a dalším kliknutím jen tapetu, sami změníte libovolnou barvu nebo tapetu a stisknete _Použít motiv_, když se vám bude líbit. Zaškrtnutím _Úplný motiv_ získáte motiv se vším, co může motiv obsahovat: světlou i tmavou variantu, rohy oken, mezery a okraje, animace, průhledné terminály, nabídky, kurzory a loga. _V tomto motivu_ ukazuje, co motiv má, a přidává, co mu chybí, takže jednoduchý motiv může později vyrůst.
- **Ručně.** Zkopírujte jeden ze stávajících motivů jako základ (najdete je v `/usr/share/omarchy/themes`) a pak si ho libovolně dolaďte.
- **Pomocí Aether.** Přiložená aplikace Aether vám umožní vytvořit nový motiv v příjemném grafickém rozhraní, kde si můžete hrát s barvami a vyhledávat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Čemu colors.toml určuje vzhled

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- celé prostředí Omarchy (horní lištu, nabídku, oznámení, OSD a zamykací obrazovku) a Hyprland
- terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- aplikace Qt, ikony aplikací, metodu zadávání a výběr sdílení obrazovky
- podsvícení klávesnice
- několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv ve světlém režimu, nastavte na začátek souboru `colors.toml` hodnotu `mode = "light"`. Pak se automaticky spáruje se světlým režimem pro všechny aplikace. (Funguje i to, když do kořene motivu vložíte prázdný soubor s názvem `light.mode`.)

### Obrazovky při spuštění a přihlášení

Obrazovka, která při spuštění žádá heslo k disku, a přihlašovací obrazovka vykreslují logo Omarchy v barvě `accent` motivu na jeho pozadí `background`, s polem pro heslo v barvě `foreground` a s barvou `red` pro nesprávné heslo. Nemusíte pro ně dodávat nic navíc, ale motiv může: soubor `splash/unlock.png` nahradí logo a soubor `splash/shutdown.png` ikonu obrazovky vypnutí. Vytvořte je jako pixel art o velikosti až 320 na 200 pixelů a 16 barev. Větší obrázky se na tuto velikost zmenší. Soubor `unlock.png` nebo `preview-unlock.png` vedle souboru `colors.toml` se nepoužívá. Na počítačích Mac s čipem Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

### Zvuk při spuštění

Motiv vás může při přihlášení přivítat zvukem. Přidejte do kořene motivu soubor `startup.mp3`, `startup.ogg` nebo `startup.wav` o délce přibližně dvou sekund; cokoli přes dvě a půl sekundy se ořízne. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v části _Vzhled > Zvuky > Při spuštění_, kde se také přehraje zvuk aktuálního motivu, abyste si ho mohli poslechnout. Chcete-li si ho poslechnout znovu, spusťte `omarchy theme startup sound play`.

### Ikony, kurzory, spořič obrazovky a písma

Motiv může jít nad rámec barev a přinést si vlastní od každého z nich. Zobrazují se, dokud je váš motiv aktivní, a to, co si lidé vybrali sami, se vrátí s dalším motivem:

- `icons/` obsahuje ikony aplikací, uspořádané jako [sada ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, uspořádané jako sada kurzorů.
- `screensaver/` obsahuje soubor `screensaver.mp4`, který se přehrává ve smyčce, nebo shader `screensaver.frag`, který má vykreslit grafická karta.
- `fonts/` obsahuje písma pro lištu, nabídky a oznámení. Písmo vyberete pomocí `family`, názvu písma, a `file`, jeho souboru ve složce: v části `[font]` v souboru `shell.toml` u motivu se souborem `colors.toml`, nebo v části `[shell.font]` u motivu se souborem `theme.toml`, který obsahuje celý motiv a nahrazuje soubor `colors.toml`. Terminál si ponechává písmo, které si lidé vybrali sami.

### Nastavování vzhledu aplikací, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit určovat její vzhled sami pomocí šablony. Vložte do složky `~/.config/omarchy/themed/` soubor pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a napište konfiguraci se zástupnými prvky `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety. Pokaždé, když přepnete motivy, se soubor znovu vygeneruje s barvami daného motivu.

V této složce je plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete vycházet. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez znaku `#` nebo jako desetinné hodnoty RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže to můžete použít i k přepsání způsobu, jakým se určuje vzhled vestavěné aplikace.

### Distribuce vašeho motivu

Chcete-li svůj motiv sdílet, umístěte ho na veřejný git server, jako je GitHub. Lidé si ho pak mohou nainstalovat pomocí _Vzhled > Motiv > Instalovat_ v nabídce Omarchy (`Super + Space`) zadáním této adresy URL.

Pojmenujte repozitář `omarchy-[themename]-theme` a motiv se po instalaci v nabídce pro výběr motivů správně zobrazí jen jako `[themename]`. Toto `[themename]` se stane názvem adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se za vás převedou na malá.
- Cokoli jiného, například mezera, uvozovka nebo neanglický znak, se při instalaci odmítne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se nainstalují bez problémů.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) odesláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může obsahovat nainstalovaný motiv

Instalace cizího motivu by měla změnit, jak vaše plocha vypadá, nikdy ne to, co spouští. Omarchy proto zachází s oběma druhy motivů odlišně:

- **Motiv, který si napíšete sami** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije všechno.
- **Motiv nainstalovaný z cizího repozitáře** pomocí `omarchy theme install` si zachová vše, co se týká barev, a ztratí hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného motivu zahazuje a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Jakýkoli soubor `.lua` | Soubor `hyprland.lua` motivu je kód v jazyce Lua, který váš kompozitor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu určuje program, který váš terminál spouští |
| `vscode.json` | Určuje rozšíření VSCode, které se má nainstalovat |

Pokud motiv nemá soubor `theme.toml`, vše ostatní stále funguje přesně tak, jak to autor motivu napsal: soubory `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí, náhledy a veškeré ikony, kurzory, spořič obrazovky a písma se zachovají. Pouze to, co bylo zahozeno, se na vašem počítači znovu vygeneruje ze souboru `colors.toml`. Pokud tedy motiv distribuujete, nestavte ho na těchto souborech. Místo toho vložte stejný vzhled do souboru `theme.toml` a bude fungovat každému, kdo si ho nainstaluje.

Omarchy oba druhy od sebe pozná podle toho, zda má motiv uvnitř vlastní repozitář git, který za sebou zanechává příkaz `omarchy theme install`, když repozitář klonuje.

## Celý motiv v jednom souboru

Soubor `theme.toml` může obsahovat všechno: barvy, míru průhlednosti terminálů, rozložení oken, mezery, rohy, stíny a animace, lištu, nabídku a panely, kurzory myši a logo v části O aplikaci. Pak vedle něj leží už jen obrázky a starší soubory se ignorují. Může obsahovat i světlou a tmavou verzi motivu:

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

Mezi nimi přepnete pomocí `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavení je uvedené zde](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
