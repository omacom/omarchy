# Vytvoření vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, který Omarchy převádí na odpovídající konfigurace pro každou aplikaci, pro kterou vytváří motiv. Dokud je váš motiv uvnitř této složky, je zahrnutý v nabídce pro výběr motivu.

Existují tři způsoby, jak jeden vytvořit:

- **S agentem.** Vyberte _Vibe Studios > Theme_ v panelu agentů, otevřete Theme Studio ze spouštěče aplikací nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio vykresluje motiv jako plochu, zatímco na něm váš agent pracuje. Kliknutím na plochu zobrazíte nabídku a panely a dalším kliknutím jen tapetu, sami změníte libovolnou barvu nebo tapetu a stisknete _Apply theme_, když se vám bude líbit. Zaškrtněte _A full theme_, abyste získali motiv se vším, co motiv může obsahovat: světlou i tmavou variantu, rohy oken, mezery a okraje, animace, průhledné terminály, nabídky, kurzory a loga. _In this theme_ ukazuje, co motiv má, a doplňuje to, co mu chybí, takže jednoduchý motiv může později vyrůst.
- **Ručně.** Zkopírujte jeden z existujících motivů jako základ (podívejte se do `/usr/share/omarchy/themes`) a pak ho upravujte podle libosti.
- **S Aether.** Přiložená aplikace Aether vám umožní vytvořit nový motiv pomocí půvabného GUI, ve kterém si můžete hrát s barvami a vyhledávat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Čemu určuje motiv colors.toml

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celé prostředí Omarchy (horní lištu, nabídku, oznámení, OSD a zamykací obrazovku) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikace Qt, ikony aplikací, metodu zadávání a výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv ve světlém režimu, nastavte na začátek svého `colors.toml` hodnotu `mode = "light"`. Pak bude automaticky spárován se světlým režimem pro všechny aplikace. (Funguje také vložení prázdného souboru s názvem `light.mode` do kořenu vašeho motivu.)

### Obrazovky při spuštění a přihlášení

Obrazovka, která při spuštění požaduje heslo k disku, a přihlašovací obrazovka kreslí logo Omarchy v barvě `accent` vašeho motivu na jeho `background`, s polem pro heslo v jeho `foreground` a s `red` pro špatné heslo. Nemusíte pro ně dodávat nic navíc, ale motiv může: soubor `splash/unlock.png` zaujme místo loga a soubor `splash/shutdown.png` ikony obrazovky vypnutí. Nakreslete je jako pixel art o velikosti až 320 na 200 pixelů a 16 barev. Větší obrázky se na tuto velikost zmenší. Soubor `unlock.png` nebo `preview-unlock.png` vedle `colors.toml` se nepoužívá. Na počítačích Mac s Apple Silicon si obrazovka pro heslo k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

### Zvuk při spuštění

Motiv vás může při přihlášení přivítat zvukem. Přidejte do kořenu svého motivu soubor `startup.mp3`, `startup.ogg` nebo `startup.wav` o délce přibližně dvou sekund; cokoli po dvou a půl sekundách se ořízne. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v _Appearance > Sounds > Startup_, kde se také přehraje zvuk aktuálního motivu, abyste si ho mohli poslechnout. Chcete-li si ho poslechnout znovu, spusťte `omarchy theme startup sound play`.

### Ikony, kurzory, spořič obrazovky a písma

Motiv může jít nad rámec barev a přinést si vlastní variantu každého z nich. Zobrazují se, dokud je váš motiv zapnutý, a to, co si lidé vybrali sami, se vrátí s dalším motivem:

- `icons/` obsahuje ikony aplikací, uspořádané jako [sada ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, uspořádané jako sada kurzorů.
- `screensaver/` obsahuje soubor `screensaver.mp4`, který se přehrává ve smyčce, nebo shader `screensaver.frag`, který má vykreslit grafická karta.
- `fonts/` obsahuje písma pro lištu, nabídky a oznámení. `family`, název písma, a `file`, jeho soubor ve složce, vyberou jedno: pod `[font]` v `shell.toml` u motivu s `colors.toml`, nebo pod `[shell.font]` u motivu s `theme.toml`, který obsahuje celý motiv a nahrazuje `colors.toml`. Terminál si ponechá písmo, které si lidé vybrali.

### Tvorba motivů pro aplikace, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit vytvářet pro ni motiv sami pomocí šablony. Vložte do `~/.config/omarchy/themed/` soubor pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a napište konfiguraci s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety jako zástupnými symboly. Pokaždé, když přepnete motivy, se soubor znovu vygeneruje s barvami daného motivu.

V této složce je plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete kopírovat. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desetinné RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže je můžete použít také k přepsání způsobu, jakým se vytváří motiv vestavěné aplikace.

### Šíření vašeho motivu

Chcete-li svůj motiv sdílet, umístěte ho na veřejný git server, jako je GitHub. Pak si ho lidé mohou nainstalovat pomocí _Appearance > Theme > Install_ v nabídce Omarchy (`Super + Space`) s danou URL.

Repozitář pojmenujte `omarchy-[themename]-theme` a motiv se po instalaci správně zobrazí v nabídce pro výběr motivu jen jako `[themename]`. Toto `[themename]` se stane názvem adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, jako je mezera, uvozovka nebo neanglický znak, se při instalaci odmítne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se nainstalují bez problémů.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) odesláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může nainstalovaný motiv obsahovat

Instalace něčího motivu by měla změnit to, jak vaše plocha vypadá, nikdy to, co spouští. Omarchy proto zachází s oběma druhy motivů odlišně:

- **Motiv, který si napíšete sami** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije všechno z něj.
- **Motiv nainstalovaný z cizího repozitáře** pomocí `omarchy theme install` si zachová vše, co je barvou, a ztratí hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného motivu vynechá a proč:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Pokud motiv nemá `theme.toml`, vše ostatní stále funguje přesně tak, jak to autor motivu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí, náhledy a veškeré ikony, kurzory, spořič obrazovky a písma zůstanou zachovány. Pouze to, co bylo vynecháno, se na vašem počítači znovu vygeneruje z `colors.toml`. Pokud tedy šíříte motiv, nestavte ho kolem těchto souborů. Místo toho vložte stejný vzhled do `theme.toml` a bude fungovat pro každého, kdo si ho nainstaluje.

Omarchy oba druhy od sebe odlišuje podle toho, zda má motiv uvnitř vlastní git repozitář, což je to, co `omarchy theme install` po klonování zanechá.

## Jeden soubor pro celý motiv

Soubor `theme.toml` může obsahovat všechno: barvy, míru průhlednosti terminálů, rozložení oken, mezery, rohy, stíny, animace, titulkové lišty a rámečky obrázků, lištu, nabídku a panely, kurzory myši a logo v části About. Pak vedle něj sedí už jen obrázky a starší soubory se ignorují. Může obsahovat také světlou a tmavou verzi motivu:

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
