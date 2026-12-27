# Vytvoření vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, který Omarchy promění v odpovídající konfigurace pro každou aplikaci, kterou tematicky upravuje. Dokud je váš motiv uvnitř této složky, je zahrnutý v nabídce pro výběr motivu.

Existují tři způsoby, jak jeden vytvořit:

- **S agentem.** V panelu agentů zvolte _Vibe Studios > Theme_, otevřete Theme Studio ze spouštěče aplikací, nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio vykresluje motiv jako plochu, zatímco na něm váš agent pracuje. Kliknutím na plochu uvidíte tapetu bez oken, sami si změňte libovolnou barvu nebo tapetu a stiskněte _Použít motiv_, až se vám bude líbit.
- **Ručně.** Zkopírujte si některý z existujících motivů jako základ (podívejte se do `/usr/share/omarchy/themes`) a pak si ho upravte podle libosti.
- **Pomocí Aether.** Přiložená aplikace Aether vám umožňuje vytvořit nový motiv pomocí příjemného GUI, ve kterém si můžete hrát s barvami a vyhledávat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Co colors.toml upravuje

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celý shell Omarchy (horní lišta, nabídka, oznámení, OSD a zamykací obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikace Qt, ikony aplikací, vstupní metodu a výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv se světlým režimem, nastavte na začátek svého `colors.toml` `mode = "light"`. Poté se automaticky spáruje se světlým režimem pro všechny aplikace. (Funguje také, když do kořene svého motivu vložíte prázdný soubor s názvem `light.mode`.)

### Obrazovky při spuštění a přihlášení

Obrazovka, která při spuštění požaduje heslo k disku, a přihlašovací obrazovka kreslí logo Omarchy v barvě `accent` vašeho motivu na jeho `background`, přičemž pole pro heslo je v jeho `foreground` a `red` pro špatné heslo. Není pro ně třeba dodávat nic navíc a soubory `unlock.png` nebo `preview-unlock.png` motivu se nepoužívají. Na počítačích Mac s Apple Silicon si obrazovka pro heslo k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

### Zvuk při spuštění

Motiv vás může při přihlášení pozdravit zvukem. Přidejte do kořene svého motivu soubor `startup.mp3`, `startup.ogg` nebo `startup.wav` o délce přibližně dvou sekund; cokoli přes dvě a půl sekundy se ořízne. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v části _Vzhled > Zvuky > Zvuk při spuštění_, která také přehraje zvuk aktuálního motivu, abyste si ho mohli poslechnout. Chcete-li si ho poslechnout znovu, spusťte `omarchy theme startup sound play`.

### Tematická úprava aplikací, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit upravovat ji sami pomocí šablony. Vložte soubor do `~/.config/omarchy/themed/` pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a napište konfiguraci s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety jako zástupnými symboly. Pokaždé, když přepnete motivy, soubor se znovu vygeneruje s barvami daného motivu.

V té složce je plně komentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete kopírovat. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desetinné RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže to můžete použít také k přepsání způsobu, jakým se upravuje vestavěná aplikace.

### Distribuce vašeho motivu

Chcete-li svůj motiv sdílet, umístěte ho na veřejný gitový server, jako je GitHub. Pak si ho lidé mohou nainstalovat pomocí _Vzhled > Motiv > Instalovat_ v nabídce Omarchy (`Super + Space`) s danou URL.

Pojmenujte repozitář `omarchy-[themename]-theme` a motiv se po instalaci v nabídce pro výběr motivu správně zobrazí jen jako `[themename]`. Toto `[themename]` se stane názvem adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, jako mezera, uvozovka nebo neanglický znak, se při instalaci odmítne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se nainstalují bez problémů.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) odesláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může nainstalovaný motiv obsahovat

Instalace cizího motivu by měla změnit vzhled vaší plochy, nikdy to, co spouští. Omarchy proto zachází s oběma druhy motivů odlišně:

- **Motiv, který si sami napíšete** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije všechno z něj.
- **Motiv nainstalovaný z cizího repozitáře** příkazem `omarchy theme install` si ponechá vše, co je barvou, a ztratí hrstku souborů, které by na vašem počítači spustily kód.

Co se z nainstalovaného motivu zahodí a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Libovolný soubor `.lua` | Soubor `hyprland.lua` motivu je Lua, kterou váš compositor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu určuje program, který váš terminál spouští |
| `vscode.json` | Určuje rozšíření VSCode, které se má nainstalovat |

Pokud motiv nemá soubor `theme.toml`, vše ostatní stále funguje přesně tak, jak autor motivu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí a náhledy zůstanou zachovány. Pouze to, co bylo zahozeno, se na vašem počítači znovu vygeneruje z `colors.toml`. Pokud tedy distribuujete motiv, nestavte ho na těchto souborech. Místo toho vložte stejný vzhled do souboru `theme.toml` a bude fungovat pro každého, kdo si ho nainstaluje.

Omarchy oba druhy odlišuje podle toho, zda má motiv uvnitř vlastní repozitář git, což je to, co za sebou zanechá `omarchy theme install`, když klonuje.

## Jeden soubor pro celý motiv

Soubor `theme.toml` může obsahovat vše: barvy, průhlednost terminálů, rozložení oken, mezery, rohy, stíny a animace, lištu, nabídku a panely, kurzory myši a logo v části About. Pak vedle něj sedí jen obrázky a starší soubory se ignorují. Může obsahovat také světlou a tmavou verzi motivu:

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

Přepínejte mezi nimi pomocí `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavení je uvedené zde](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
