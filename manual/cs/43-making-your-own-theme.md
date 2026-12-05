# Tvorba vlastního motivu

Vlastní motivy můžete přidat do `~/.config/omarchy/themes`. Stačí si jako základ zkopírovat některý z existujících (najdete je v `/usr/share/omarchy/themes`) a pak si ho upravit podle libosti. Dokud bude váš motiv v této složce, bude se zobrazovat v nabídce pro výběr motivu.

Hlavní soubor, který musíte upravit, je `colors.toml`. Ten definuje sadu barev, z níž se pak generují konfigurace pro terminál (Foot/Alacritty/Ghostty/Kitty), btop, Chrome a další prohlížeče Chromium, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt aplikace, podsvícení klávesnice, metodu zadávání, výběr pro sdílení obrazovky, ikony aplikací, několik AI nástrojů (Claude, Pi, Hermes, T3 Code, Herdr) a celé prostředí Omarchy (horní lištu, nabídku, oznámení, OSD a zamykací obrazovku).

Nový motiv můžete vytvořit také pomocí přiložené aplikace Aether, která nabízí příjemné GUI rozhraní, v němž si můžete hrát s barvami a vyhledávat pozadí. Stačí ji spustit z mřížky aplikací klávesami `Super + Alt + Space`.

### Co může nainstalovaný motiv obsahovat

Motiv, který si sami vytvoříte v `~/.config/omarchy/themes`, může obsahovat, co chcete — je to váš stroj a váš soubor a Omarchy použije vše.

Motiv, který si nainstalujete z cizího repozitáře příkazem `omarchy theme install`, si ponechá vše, co je barva, a přijde o hrstku souborů, které by na vašem stroji spouštěly kód: jakýkoli soubor `.lua`, konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) a `vscode.json`. Soubor `hyprland.lua` motivu je Lua, kterou váš compositor spouští při přihlášení, konfigurace terminálu určuje program, který váš terminál spustí, a `vscode.json` určuje rozšíření VSCode, které se má nainstalovat. Instalace něčího motivu by měla změnit, jak vaše pracovní plocha vypadá, nikdy ne to, co spouští.

Vše ostatní dál funguje přesně tak, jak to autor motivu napsal — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí i náhledy zůstanou zachované. Jen to, co bylo odstraněno, se na vašem stroji znovu vygeneruje z `colors.toml`.

Omarchy ty dva případy rozlišuje podle toho, zda motiv uvnitř sebe obsahuje vlastní git repozitář, což je právě to, co `omarchy theme install` zanechá po klonování. Motiv, který jste si napsali sami, tak zůstane váš a motiv stažený z internetu zůstane jen barvami.

### Světlý režim

Pokud vytváříte motiv ve světlém režimu, nastavte na začátek souboru `colors.toml` hodnotu `mode = "light"`. Pak se automaticky spáruje se světlým režimem pro všechny aplikace. (Starý způsob, tedy vložení prázdného souboru s názvem `light.mode` do kořenu vašeho motivu, nadále funguje také.)

### Spouštěcí a přihlašovací obrazovky

Obrazovka, která při spuštění žádá heslo k disku, a přihlašovací obrazovka kreslí logo Omarchy v barvě `accent` vašeho motivu na jeho `background`, s polem pro heslo v barvě `foreground` a s `red` pro špatné heslo. Nemusíte pro ně dodávat nic navíc: Omarchy už nepoužívá soubory `unlock.png` ani `preview-unlock.png` motivu. Na počítačích Apple Silicon Mac si obrazovka pro heslo k disku bez ohledu na motiv zachovává výchozí vzhled Omarchy.

### Motivy pro aplikace, které Omarchy nepokrývá

Pokud používáte aplikaci, která v tomto seznamu není, můžete Omarchy naučit upravovat její motiv sami pomocí šablony. Vložte do `~/.config/omarchy/themed/` soubor pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a konfiguraci napište s použitím `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytku palety jako zástupných symbolů. Pokaždé, když přepnete motiv, soubor se znovu vygeneruje s barvami daného motivu.

V této složce najdete plně okomentovaný soubor `alacritty.toml.tpl.sample`, z něhož můžete vycházet — uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako decimální RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže je můžete použít i k přepsání způsobu, jakým se upravuje motiv některé z vestavěných aplikací.

### Distribuce vašeho motivu

Pokud chcete svůj motiv distribuovat, aby ho mohli používat ostatní, musíte ho umístit na veřejný git server, například GitHub. Pak si ho lidé mohou nainstalovat pomocí _Install > Style > Theme_ v nabídce Omarchy s použitím této URL. Doporučuje se dodržet konvenci pojmenování `omarchy-[themename]-theme`, protože motiv se pak po instalaci v nabídce pro výběr motivu správně zobrazí jen jako `[themename]`.

Tento zbylý `[themename]` se stane názvem adresáře motivu, takže musí být takový, se kterým může Omarchy bezpečně zacházet: musí začínat písmenem, číslicí nebo podtržítkem a zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`. Velká písmena za vás převedeme na malá, ale cokoli jiného — mezera, uvozovka, neanglický znak — bude při instalaci odmítnuto, místo aby se z toho stal název adresáře. Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se nainstalují bez problémů.

Pamatujte, že jakmile je motiv nainstalován z repozitáře, všechny soubory `.lua`, konfigurace terminálu nebo `vscode.json`, které obsahuje, budou odstraněny, takže na nich motiv nestavte.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) tím, že pošlete pull request do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).
