# Vytvoření vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, který Omarchy promění v odpovídající konfigurace pro každou aplikaci, u níž nastavuje vzhled. Dokud je váš motiv uvnitř této složky, je zahrnutý v nabídce pro výběr motivu.

Existují dva způsoby, jak ho vytvořit:

- **Ručně.** Zkopírujte si jako základ jeden ze stávajících motivů (hledejte v `/usr/share/omarchy/themes`), pak si ho dolaďte podle libosti.
- **Pomocí Aether.** Přiložená aplikace Aether vám umožní vytvořit nový motiv v půvabném GUI, kde si můžete hrát s barvami a vyhledávat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Na co colors.toml nastavuje motiv

Hlavní soubor, který musíte doladit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celé prostředí Omarchy (horní lišta, nabídka, oznámení, OSD a zamykací obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Qt aplikace, ikony aplikací, vstupní metodu a výběr pro sdílení obrazovky
- Podsvícení klávesnice
- Několik AI nástrojů (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv se světlým režimem, nastavte na začátek svého `colors.toml` hodnotu `mode = "light"`. Pak se automaticky spáruje se světlým režimem pro všechny aplikace. (Funguje i vložení prázdného souboru s názvem `light.mode` do kořene vašeho motivu.)

### Spouštěcí a přihlašovací obrazovky

Obrazovka, která při spouštění žádá heslo k disku, a přihlašovací obrazovka kreslí logo Omarchy v barvě `accent` vašeho motivu na jeho `background`, s polem pro heslo v jeho `foreground` a s `red` pro špatné heslo. Nemusíte pro ně dodávat nic navíc a soubor `unlock.png` ani `preview-unlock.png` motivu se nepoužívá. Na počítačích Mac s Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

### Nastavení motivu u aplikací, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit, aby u ní nastavovalo motiv samo, pomocí šablony. Vložte do `~/.config/omarchy/themed/` soubor pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a konfiguraci napište se zástupnými hodnotami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a se zbytkem palety. Při každém přepnutí motivu se soubor znovu vygeneruje s barvami daného motivu.

V této složce najdete plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete vycházet. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí barvy bez `#` nebo jako desítkové RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže tak můžete přepsat i způsob, jakým se nastavuje motiv u vestavěné aplikace.

### Šíření vašeho motivu

Chcete-li svůj motiv sdílet, umístěte ho na veřejný git server, jako je GitHub. Pak si ho lidé mohou nainstalovat pomocí _Install > Style > Theme_ v nabídce Omarchy (`Super + Space`) zadáním dané URL.

Repozitář pojmenujte `omarchy-[themename]-theme` a motiv se po instalaci v nabídce pro výběr motivu správně zobrazí jen jako `[themename]`. Toto `[themename]` se stává názvem adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se za vás převedou na malá.
- Cokoli jiného, například mezera, uvozovka nebo znak mimo angličtinu, se při instalaci odmítne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se nainstalují bez problémů.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) odesláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může obsahovat nainstalovaný motiv

Instalace cizího motivu má změnit to, jak vaše plocha vypadá, nikdy to, co spouští. Omarchy proto zachází s oběma druhy motivů odlišně:

- **Motiv, který si sami napíšete** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy z něj použije všechno.
- **Motiv nainstalovaný z cizího repozitáře** pomocí `omarchy theme install` si zachová všechno, co se týká barev, a přijde o hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného motivu zahazuje a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Libovolný soubor `.lua` | Soubor `hyprland.lua` motivu je Lua, kterou váš compositor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu určuje program, který váš terminál spouští |
| `vscode.json` | Určuje rozšíření VSCode, které se má nainstalovat |

Všechno ostatní dál funguje přesně tak, jak to autor motivu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí i náhledy zůstávají zachovány. Pouze to, co bylo zahozeno, se na vašem počítači znovu vygeneruje z `colors.toml`. Pokud tedy motiv šíříte, nestavte ho na těchto souborech.

Omarchy oba druhy rozlišuje podle toho, zda má motiv uvnitř vlastní git repozitář, což je to, co za sebou `omarchy theme install` zanechá při klonování.
