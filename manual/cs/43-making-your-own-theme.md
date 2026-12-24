# Vytvoření vlastního tématu

Téma je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor s barvami, `colors.toml`, ze kterého Omarchy vytvoří odpovídající konfigurace pro každou aplikaci, kterou tématuje. Dokud je vaše téma v této složce, objeví se v nabídce pro výběr témat.

Jsou tři způsoby, jak si jedno vytvořit:

- **S agentem.** Vyberte _Vytvořit něco cool > Téma_ v panelu agentů, otevřete Theme Studio ze spouštěče aplikací, nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio téma vykresluje jako plochu, zatímco na něm váš agent pracuje. Kliknutím na plochu uvidíte tapetu bez oken, můžete si sami změnit libovolnou barvu nebo tapetu a stisknout _Použít téma_, když se vám bude líbit.
- **Ručně.** Zkopírujte si některé z existujících témat jako základ (najdete je v `/usr/share/omarchy/themes`) a pak laďte podle libosti.
- **S Aether.** Přiložená aplikace Aether vám umožní vytvořit nové téma pomocí příjemného GUI, ve kterém si můžete hrát s barvami a vyhledávat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Co `colors.toml` tématuje

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celý shell Omarchy (horní lišta, nabídka, oznámení, OSD a zamykací obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Qt aplikace, ikony aplikací, vstupní metodu a nástroj pro výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik AI nástrojů (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte téma se světlým režimem, nastavte na začátek svého `colors.toml` `mode = "light"`. Pak bude automaticky spárováno se světlým režimem pro všechny aplikace. (Funguje také, když do kořene svého tématu vložíte prázdný soubor s názvem `light.mode`.)

### Obrazovky při startu a přihlášení

Obrazovka, která při startu žádá heslo k disku, a přihlašovací obrazovka kreslí logo Omarchy v barvě `accent` vašeho tématu na jeho `background`, s polem pro heslo v jeho `foreground` a `red` pro špatné heslo. Nemusíte pro ně dodávat nic navíc a soubor `unlock.png` nebo `preview-unlock.png` tématu se nepoužívá. Na Macích s Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na téma.

### Témata pro aplikace, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit tématovat ji sami pomocí šablony. Vložte soubor do `~/.config/omarchy/themed/` pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a napište konfiguraci s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety jako zástupnými symboly. Pokaždé, když přepnete témata, soubor se znovu vygeneruje s barvami daného tématu.

V té složce je plně okomentovaný `alacritty.toml.tpl.sample`, ze kterého můžete vycházet. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desítkové RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže je můžete použít také k přepsání způsobu, jakým se tématuje vestavěná aplikace.

### Sdílení vašeho tématu

Chcete-li své téma sdílet, umístěte ho na veřejný gitový server, jako je GitHub. Pak si ho lidé mohou nainstalovat pomocí _Instalovat > Styl > Téma_ v nabídce Omarchy (`Super + Space`) s danou URL adresou.

Repozitář pojmenujte `omarchy-[themename]-theme` a téma se po instalaci v nabídce pro výběr témat správně zobrazí jen jako `[themename]`. Toto `[themename]` se stane názvem adresáře tématu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, jako mezera, uvozovka nebo neanglický znak, se při instalaci odmítne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` se všechny nainstalují bez problémů.

Své téma můžete nechat přidat na [stránku s dalšími tématy](https://omarchy.org/themes/) odesláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může obsahovat nainstalované téma

Instalace cizího tématu by měla změnit, jak vaše plocha vypadá, nikdy to, co spouští. Omarchy proto zachází s oběma druhy témat odlišně:

- **Téma, které si napíšete sami** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije všechno.
- **Téma nainstalované z cizího repozitáře** pomocí `omarchy theme install` si zachová vše, co je barva, a přijde o hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného tématu zahodí a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Jakýkoli soubor `.lua` | Soubor `hyprland.lua` tématu je Lua, kterou váš compositor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu určuje program, který váš terminál spouští |
| `vscode.json` | Určuje rozšíření VSCode, které se má nainstalovat |

Vše ostatní dál funguje přesně tak, jak to autor tématu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí a náhledy se všechny zachovají. Pouze to, co bylo zahozeno, se na vašem počítači znovu vygeneruje z `colors.toml`. Pokud tedy téma distribuujete, nestavte ho na těchto souborech.

Omarchy oba druhy odlišuje podle toho, zda má téma uvnitř vlastní gitový repozitář, což je to, co `omarchy theme install` po naklonování zanechá.
