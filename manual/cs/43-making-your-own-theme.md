# Vytvoření vlastního tématu

Téma je složka v `~/.config/omarchy/themes`. Jeho srdcem je jediný soubor s barvami, `colors.toml`, ze kterého Omarchy vytváří odpovídající konfigurace pro každou aplikaci, kterou tematizuje. Dokud je vaše téma v této složce, je zahrnuto v nabídce pro výběr tématu.

Existují tři způsoby, jak jedno vytvořit:

- **S agentem.** V panelu agentů zvolte _Vibe Studios > Theme_, otevřete Theme Studio ze spouštěče aplikací nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio téma vykresluje jako plochu, zatímco na něm váš agent pracuje. Kliknutím na plochu zobrazíte tapetu bez oken, sami můžete změnit jakoukoli barvu nebo tapetu, a až se vám bude líbit, stiskněte _Apply theme_.
- **Ručně.** Zkopírujte si některé z existujících témat jako základ (hledejte v `/usr/share/omarchy/themes`) a pak si ho upravte k vlastní radosti.
- **S Aether.** Přiložená aplikace Aether vám umožní vytvořit nové téma pomocí půvabného GUI, ve kterém si můžete hrát s barvami a vyhledávat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Co tematizuje `colors.toml`

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celé prostředí Omarchy (horní lišta, nabídka, oznámení, OSD a zamykací obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikace Qt, ikony aplikací, metodu zadávání a výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte téma ve světlém režimu, nastavte na začátek svého `colors.toml` `mode = "light"`. Pak bude automaticky spárováno se světlým režimem pro všechny aplikace. (Funguje také vložení prázdného souboru s názvem `light.mode` do kořene vašeho tématu.)

### Obrazovky spouštění a přihlášení

Obrazovka, která při spouštění žádá heslo k disku, a přihlašovací obrazovka vykreslují logo Omarchy v barvě `accent` vašeho tématu na jeho `background`, s polem pro heslo v jeho `foreground` a s `red` pro nesprávné heslo. Nemusíte pro ně dodávat nic navíc a `unlock.png` ani `preview-unlock.png` tématu se nepoužívá. Na počítačích Mac s Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na téma.

### Tematizování aplikací, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit tematizovat ji sami pomocí šablony. Vložte do `~/.config/omarchy/themed/` soubor pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a konfiguraci napište se zástupnými symboly `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety. Při každém přepnutí tématu se soubor znovu vygeneruje s barvami daného tématu.

V této složce najdete plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete vycházet. Uvádí všechny proměnné, které můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desítkové RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže je můžete použít také k přepsání způsobu, jakým se tematizuje vestavěná aplikace.

### Šíření vašeho tématu

Chcete-li své téma sdílet, umístěte ho na veřejný git server, například GitHub. Lidé si ho pak budou moci nainstalovat pomocí _Appearance > Theme > Install_ v nabídce Omarchy (`Super + Space`) s danou URL.

Pojmenujte repozitář `omarchy-[themename]-theme` a téma se po instalaci v nabídce pro výběr tématu správně zobrazí jen jako `[themename]`. Toto `[themename]` se stane názvem adresáře tématu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, například mezera, uvozovka nebo neanglický znak, bude při instalaci odmítnuto.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se všechny nainstalují bez problémů.

Své téma můžete nechat přidat na [stránku s dalšími tématy](https://omarchy.org/themes/) zasláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může nainstalované téma obsahovat

Instalace cizího tématu by měla změnit, jak vaše plocha vypadá, nikdy ne to, co spouští. Omarchy proto oba druhy témat posuzuje odlišně:

- **Téma, které napíšete sami** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije všechno z něj.
- **Téma nainstalované z cizího repozitáře** pomocí `omarchy theme install` si zachová vše, co je barva, a přijde o hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného tématu odstraňuje a proč:

| Soubor | Proč se odstraňuje |
| --- | --- |
| Jakýkoli soubor `.lua` | `hyprland.lua` tématu je Lua, kterou váš kompozitor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu pojmenovává program, který váš terminál spouští |
| `vscode.json` | Pojmenovává rozšíření VSCode, které se má nainstalovat |

Vše ostatní stále funguje přesně tak, jak to autor tématu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí i náhledy zůstávají zachovány. Pouze to, co bylo odstraněno, se na vašem počítači znovu vygeneruje z `colors.toml`. Pokud tedy téma šíříte, nestavte ho na těchto souborech.

Omarchy oba druhy rozlišuje podle toho, zda má téma uvnitř vlastní git repozitář, což je to, co `omarchy theme install` po klonování zanechá.
