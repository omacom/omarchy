# Vytvoření vlastního tématu

Téma je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, ze kterého Omarchy vytvoří sladěné konfigurace pro každou aplikaci, jejíž vzhled upravuje. Dokud je vaše téma v této složce, objeví se v nabídce pro výběr tématu.

Existují tři způsoby, jak si téma vytvořit:

- **S agentem.** V panelu agentů vyber _Vytvoř něco cool > Téma_, otevři Theme Studio ze spouštěče aplikací nebo spusť `omarchy studio theme` a popiš vzhled, náladu nebo místo. Theme Studio téma během práce tvého agenta vykresluje jako plochu. Kliknutím na plochu uvidíš tapetu bez oken, můžeš si sám změnit libovolnou barvu i tapetu a stisknout _Použít téma_, když se ti bude líbit.
- **Ručně.** Jako základ zkopíruj jedno z existujících témat (hledej v `/usr/share/omarchy/themes`) a pak si ho uprav podle libosti.
- **S Aether.** Přiložená aplikace Aether ti umožní vytvořit nové téma v příjemném GUI, kde si můžeš hrát s barvami a hledat pozadí. Spustíš ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Co `colors.toml` ovlivňuje

Hlavní soubor, který musíš upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celé prostředí Omarchy (horní lištu, nabídku, oznámení, OSD a zamykací obrazovku) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikace Qt, ikony aplikací, metodu zadávání a výběr pro sdílení obrazovky
- Podsvícení klávesnice
- Několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud tvoříš téma se světlým režimem, nastav na začátek souboru `colors.toml` hodnotu `mode = "light"`. Potom se automaticky spáruje se světlým režimem ve všech aplikacích. (Funguje i vložení prázdného souboru s názvem `light.mode` do kořene tvého tématu.)

### Spouštěcí a přihlašovací obrazovky

Obrazovka, která při spuštění požaduje heslo k disku, a přihlašovací obrazovka kreslí logo Omarchy v barvě `accent` tvého tématu na jeho pozadí `background`, přičemž pole pro heslo používá barvu `foreground` a barvu `red` pro nesprávné heslo. Nemusíš pro ně dodávat nic navíc a soubory `unlock.png` ani `preview-unlock.png` tématu se nepoužívají. Na počítačích Mac s Apple Silicon si obrazovka pro heslo k disku zachovává výchozí vzhled Omarchy bez ohledu na téma.

### Nastavení vzhledu aplikací, které Omarchy nepokrývá

Pokud používáš aplikaci, která není ve výše uvedeném seznamu, můžeš Omarchy naučit upravovat její vzhled pomocí šablony. Vlož do `~/.config/omarchy/themed/` soubor pojmenovaný podle konfigurace, kterou generuje, s příponou `.tpl` a konfiguraci napiš se zástupnými symboly `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a se zbytkem palety. Při každém přepnutí tématu se soubor znovu vygeneruje s barvami daného tématu.

V této složce najdeš plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžeš vycházet. Uvádí všechny proměnné, které můžeš použít, a také modifikátory `_strip` a `_rgb` pro aplikace, které chtějí barvy bez znaku `#` nebo jako desítkové RGB. Tvé šablony mají přednost před šablonami Omarchy, takže tímto způsobem můžeš také přepsat, jak se upravuje vzhled některé z vestavěných aplikací.

### Distribuce tvého tématu

Chceš-li své téma sdílet, umísti ho na veřejný server git, například GitHub. Lidé si ho pak budou moci nainstalovat pomocí _Vzhled > Téma > Instalovat_ v nabídce Omarchy (`Super + Space`) zadáním této URL adresy.

Repozitář pojmenuj `omarchy-[themename]-theme` a téma se po instalaci v nabídce pro výběr tématu správně zobrazí jen jako `[themename]`. Z tohoto `[themename]` se stane název adresáře tématu, proto pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se za tebe převedou na malá.
- Cokoli jiného, například mezera, uvozovka nebo neanglický znak, bude při instalaci odmítnuto.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se nainstalují bez problémů.

Své téma můžeš nechat přidat na [stránku s dalšími tématy](https://omarchy.org/themes/) odesláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může nainstalované téma obsahovat

Instalace cizího tématu má změnit vzhled tvé plochy, nikdy to, co se na ní spouští. Omarchy proto zachází se dvěma druhy témat odlišně:

- **Téma, které sis napsal sám** v `~/.config/omarchy/themes`, může obsahovat cokoli chceš. Je to tvůj počítač a tvůj soubor a Omarchy použije všechno.
- **Téma nainstalované z cizího repozitáře** příkazem `omarchy theme install` si zachová vše, co se týká barev, a přijde o hrstku souborů, které by na tvém počítači spouštěly kód.

Co se z nainstalovaného tématu zahodí a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Libovolný soubor `.lua` | Soubor `hyprland.lua` tématu je Lua, kterou tvůj kompozitor spustí při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu určuje program, který tvůj terminál spouští |
| `vscode.json` | Určuje rozšíření VSCode, které se má nainstalovat |

Vše ostatní dál funguje přesně tak, jak to autor tématu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí i náhledy zůstanou zachovány. Pouze to, co bylo zahozeno, se na tvém počítači znovu vygeneruje ze souboru `colors.toml`. Pokud tedy téma distribuuješ, nestav ho na těchto souborech.

Omarchy oba druhy odlišuje podle toho, zda má téma uvnitř vlastní repozitář git, což je to, co po sobě příkaz `omarchy theme install` po klonování zanechá.
