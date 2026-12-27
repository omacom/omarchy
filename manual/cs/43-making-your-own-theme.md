# Tvorba vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, který Omarchy promění v odpovídající konfigurace pro každou aplikaci, pro kterou vytváří motiv. Dokud je váš motiv uvnitř této složky, je zahrnutý v nabídce pro výběr motivu.

Existují tři způsoby, jak ho vytvořit:

- **S agentem.** Zvolte _Vibe Studios > Theme_ v panelu agentů, otevřete Theme Studio ze spouštěče aplikací nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio motiv vykreslí jako plochu, zatímco na něm váš agent pracuje. Kliknutím na plochu uvidíte tapetu bez oken, sami si můžete změnit libovolnou barvu nebo tapetu, a až se vám bude líbit, stiskněte _Apply theme_.
- **Ručně.** Zkopírujte si jako základ jeden ze stávajících motivů (najdete je v `/usr/share/omarchy/themes`) a pak si ho dolaďte podle libosti.
- **S Aether.** Přiložená aplikace Aether vám umožní vytvořit nový motiv v příjemném GUI, ve kterém si můžete hrát s barvami a vyhledávat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Co colors.toml tematizuje

Hlavním souborem, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- celé prostředí Omarchy (horní lištu, nabídku, oznámení, OSD a zamykací obrazovku) a Hyprland
- terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- aplikace Qt, ikony aplikací, metodu zadávání a výběr sdílení obrazovky
- podsvícení klávesnice
- několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv ve světlém režimu, nastavte na začátek svého `colors.toml` hodnotu `mode = "light"`. Pak se automaticky spáruje se světlým režimem pro všechny aplikace. (Funguje také vložení prázdného souboru s názvem `light.mode` do kořene vašeho motivu.)

### Obrazovky při spouštění a přihlašování

Obrazovka, která při spouštění žádá heslo k disku, a přihlašovací obrazovka vykreslují logo Omarchy v barvě `accent` vašeho motivu na jeho `background`, s polem pro heslo v jeho `foreground` a s `red` pro nesprávné heslo. Nemusíte pro ně dodávat nic navíc a `unlock.png` ani `preview-unlock.png` motivu se nepoužívá. Na počítačích Mac s Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

### Motivy pro aplikace, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy sami naučit, jak pro ni vytvářet motiv, pomocí šablony. Vložte do `~/.config/omarchy/themed/` soubor pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a napište konfiguraci s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety jako zástupnými symboly. Při každém přepnutí motivu se soubor znovu vygeneruje s barvami daného motivu.

V této složce je plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete vycházet. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desetinné RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže tímto způsobem můžete také přepsat, jak se vytváří motiv pro vestavěnou aplikaci.

### Šíření vašeho motivu

Chcete-li svůj motiv sdílet, umístěte ho na veřejný git server, jako je GitHub. Lidé si ho pak mohou nainstalovat pomocí _Appearance > Theme > Install_ v nabídce Omarchy (`Super + Space`) s použitím této URL.

Repozitář pojmenujte `omarchy-[themename]-theme` a motiv se po instalaci v nabídce pro výběr motivu správně zobrazí jen jako `[themename]`. Z tohoto `[themename]` se stane název adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, například mezera, uvozovka nebo neanglický znak, bude při instalaci odmítnuto.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se nainstalují bez problémů.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) odesláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může obsahovat nainstalovaný motiv

Instalace cizího motivu by měla změnit vzhled vaší plochy, nikdy to, co se na ní spouští. Proto Omarchy zachází s oběma druhy motivů odlišně:

- **Motiv, který si sami napíšete** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije všechno z něj.
- **Motiv nainstalovaný z cizího repozitáře** pomocí `omarchy theme install` si zachová vše, co je barvou, a ztratí hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného motivu zahazuje a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Libovolný soubor `.lua` | `hyprland.lua` motivu je Lua, kterou váš kompozitor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu určuje program, který váš terminál spouští |
| `vscode.json` | Určuje rozšíření VSCode, které se má nainstalovat |

Pokud motiv nemá `theme.toml`, vše ostatní stále funguje přesně tak, jak to autor motivu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí i náhledy zůstanou zachovány. Znovu se z `colors.toml` na vašem počítači vygeneruje jen to, co bylo zahozeno. Pokud tedy motiv šíříte, nestavte ho na těchto souborech. Místo toho vložte stejný vzhled do `theme.toml` a bude fungovat každému, kdo si ho nainstaluje.

Omarchy oba druhy od sebe rozlišuje podle toho, zda má motiv uvnitř vlastní git repozitář, což je to, co po sobě `omarchy theme install` při klonování zanechává.

## Jeden soubor pro celý motiv

`theme.toml` může obsahovat všechno: barvy, průhlednost terminálů, rozložení oken, mezery, rohy, stíny a animace, lištu, nabídku a panely, kurzory myši i logo v části About. Vedle něj pak leží už jen obrázky a starší soubory se ignorují. Může obsahovat i světlou a tmavou verzi motivu:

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
