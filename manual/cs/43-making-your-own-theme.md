# Vytvoření vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, který Omarchy přemění na odpovídající konfigurace pro každou aplikaci, jejíž vzhled nastavuje. Dokud je váš motiv uvnitř této složky, je zahrnut do nabídky pro výběr motivu.

Existují tři způsoby, jak jeden vytvořit:

- **S agentem.** Vyberte _Vibe Studios > Theme_ v panelu agentů, otevřete Theme Studio ze spouštěče aplikací nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio vykresluje motiv jako plochu, zatímco na něm váš agent pracuje. Kliknutím na plochu zobrazíte nabídku a panely a dalším kliknutím jen tapetu, sami změníte libovolnou barvu nebo tapetu a stisknete _Apply theme_, až se vám bude líbit. Zaškrtnutím _A full theme_ získáte motiv se vším, co motiv může obsahovat: světlý i tmavý režim, rohy oken, mezery a okraje, animace, průhledné terminály, nabídky, kurzory a loga. _In this theme_ ukazuje, co motiv má, a přidává, co mu chybí, takže jednoduchý motiv může později vyrůst.
- **Ručně.** Zkopírujte jeden z existujících motivů jako základ (hledejte v `/usr/share/omarchy/themes`) a pak si ho upravte podle libosti.
- **S aplikací Aether.** Přiložená aplikace Aether vám umožní vytvořit nový motiv pomocí příjemného GUI, ve kterém si můžete hrát s barvami a vyhledávat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Co colors.toml ovlivňuje

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celé prostředí Omarchy (horní lištu, nabídku, oznámení, OSD a zamykací obrazovku) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikace Qt, ikony aplikací, metodu zadávání a výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv ve světlém režimu, nastavte `mode = "light"` na začátek svého `colors.toml`. Poté se automaticky spáruje se světlým režimem pro všechny aplikace. (Funguje také vložení prázdného souboru s názvem `light.mode` do kořene vašeho motivu.)

### Spouštěcí a přihlašovací obrazovky

Obrazovka, která při spuštění žádá heslo k disku, a přihlašovací obrazovka vykreslují logo Omarchy v barvě `accent` vašeho motivu na jeho `background`, s polem pro heslo v jeho `foreground` a barvou `red` pro špatné heslo. Pro ně nemusíte dodávat nic navíc a soubory `unlock.png` nebo `preview-unlock.png` motivu se nepoužívají. Na počítačích Mac s Apple Silicon si obrazovka pro heslo k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

### Zvuk při spuštění

Motiv vás může při přihlášení přivítat zvukem. Přidejte `startup.mp3`, `startup.ogg` nebo `startup.wav` o délce přibližně dvou sekund do kořene vašeho motivu; cokoli přes dvě a půl sekundy se ořízne. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v části _Appearance > Sounds > Startup_, která také přehraje zvuk aktuálního motivu, abyste si ho mohli poslechnout. Chcete-li si ho poslechnout znovu, spusťte `omarchy theme startup sound play`.

### Nastavování vzhledu aplikací, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit, aby jí sama nastavovala vzhled pomocí šablony. Vložte soubor do `~/.config/omarchy/themed/` pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a napište konfiguraci s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety jako zástupnými symboly. Pokaždé, když přepnete motivy, soubor se znovu vygeneruje s barvami daného motivu.

V této složce je plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete kopírovat. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desítkové RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže je můžete použít také k přepsání způsobu, jakým se nastavuje vzhled vestavěné aplikace.

### Šíření vašeho motivu

Chcete-li svůj motiv sdílet, umístěte ho na veřejný git server, jako je GitHub. Lidé si ho pak mohou nainstalovat pomocí _Appearance > Theme > Install_ v nabídce Omarchy (`Super + Space`) s danou URL.

Repozitář pojmenujte `omarchy-[themename]-theme` a motiv se po instalaci správně zobrazí v nabídce pro výběr motivu pouze jako `[themename]`. Toto `[themename]` se stane názvem adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, jako je mezera, uvozovka nebo neanglický znak, bude při instalaci odmítnuto.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se všechny nainstalují bez problémů.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) odesláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může nainstalovaný motiv obsahovat

Instalace cizího motivu by měla změnit vzhled vaší plochy, nikdy to, co spouští. Omarchy proto zachází s oběma druhy motivů odlišně:

- **Motiv, který si sami napíšete** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije všechno.
- **Motiv nainstalovaný z repozitáře někoho jiného** pomocí `omarchy theme install` si zachová vše, co se týká barev, a ztratí hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného motivu vyřadí a proč:

| Soubor | Proč se vyřazuje |
| --- | --- |
| Jakýkoli soubor `.lua` | Soubor `hyprland.lua` motivu je Lua, kterou váš kompozitor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu určuje program, který váš terminál spouští |
| `vscode.json` | Určuje rozšíření VSCode, které se má nainstalovat |

Pokud motiv nemá `theme.toml`, všechno ostatní stále funguje přesně tak, jak to autor motivu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí i náhledy zůstávají zachovány. Pouze to, co bylo vyřazeno, se na vašem počítači znovu vygeneruje z `colors.toml`. Pokud tedy šíříte motiv, nestavte ho na těchto souborech. Místo toho vložte stejný vzhled do `theme.toml` a bude fungovat pro každého, kdo si ho nainstaluje.

Omarchy oba druhy rozlišuje podle toho, zda má motiv uvnitř vlastní git repozitář, což je to, co `omarchy theme install` zanechá po klonování.

## Jeden soubor pro celý motiv

Soubor `theme.toml` může obsahovat všechno: barvy, míru průhlednosti terminálů, rozložení oken, mezery, rohy, stíny a animace, lištu, nabídku a panely, kurzory myši a logo v části About. Pak vedle něj leží pouze obrázky a starší soubory se ignorují. Může obsahovat také světlou a tmavou verzi motivu:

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

Mezi nimi přepínáte pomocí `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavení je uvedeno zde](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
