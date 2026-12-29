# Vytvoření vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jejím srdcem je jeden soubor barev, `colors.toml`, který Omarchy přemění na odpovídající konfigurace pro každou aplikaci, jejíž vzhled určuje. Dokud je váš motiv uvnitř této složky, je zahrnutý v nabídce pro výběr motivu.

Existují tři způsoby, jak jeden vytvořit:

- **S agentem.** Vyberte _Vibe Studios > Theme_ v panelu agentů, otevřete Theme Studio ze spouštěče aplikací nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio vykresluje motiv jako plochu, zatímco na něm váš agent pracuje. Kliknutím na plochu zobrazíte nabídku a panely a dalším kliknutím jen tapetu, sami změníte libovolnou barvu nebo tapetu a stisknete _Apply theme_, až se vám bude líbit. Zaškrtněte _A full theme_, abyste získali motiv se vším, co může obsahovat: světlou a tmavou variantu, rohy oken, mezery a rámečky, animace, průhledné terminály, nabídky, kurzory a loga. _In this theme_ ukazuje, co motiv má, a přidává, co mu chybí, takže jednoduchý motiv může později vyrůst.
- **Ručně.** Zkopírujte jeden z existujících motivů jako základ (podívejte se do `/usr/share/omarchy/themes`) a pak si ho upravte podle chuti.
- **S Aether.** Přiložená aplikace Aether vám umožní vytvořit nový motiv v příjemném GUI, kde si můžete hrát s barvami a hledat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Čemu colors.toml určuje vzhled

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celý shell Omarchy (horní lištu, nabídku, oznámení, OSD a zamykací obrazovku) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikace Qt, ikony aplikací, metodu zadávání a výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv ve světlém režimu, nastavte na začátek svého `colors.toml` hodnotu `mode = "light"`. Pak bude automaticky spárován se světlým režimem pro všechny aplikace. (Funguje také, když do kořene svého motivu vložíte prázdný soubor s názvem `light.mode`.)

### Spouštěcí a přihlašovací obrazovky

Obrazovka, která při spuštění žádá o heslo k disku, a přihlašovací obrazovka vykreslují logo Omarchy v barvě `accent` vašeho motivu na jeho `background`, s polem pro heslo v jeho `foreground` a s `red` pro špatné heslo. Nemusíte pro ně dodávat nic navíc, ale motiv může: soubor `splash/unlock.png` zaujme místo loga a soubor `splash/shutdown.png` místo ikony obrazovky vypnutí. Nakreslete je jako pixel art o velikosti až 320 na 200 pixelů a 16 barev. Větší obrázky se na tuto velikost zmenší. Soubor `unlock.png` nebo `preview-unlock.png` vedle `colors.toml` se nepoužívá. Na počítačích Mac s Apple Silicon si obrazovka pro heslo k disku zachovává výchozí vzhled Omarchy bez ohledu na motiv.

### Zvuk při spuštění

Motiv vás při přihlášení může přivítat zvukem. Přidejte do kořene svého motivu soubor `startup.mp3`, `startup.ogg` nebo `startup.wav` o délce přibližně dvou sekund; cokoli přes dvě a půl sekundy se ořízne. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v _Appearance > Sounds > Startup_, kde se také přehraje zvuk aktuálního motivu, abyste si ho mohli poslechnout. Chcete-li si ho poslechnout znovu, spusťte `omarchy theme startup sound play`.

### Ikony, kurzory, spořič obrazovky a písma

Motiv může jít nad rámec barev a přinést si od každého vlastní. Zobrazují se, dokud je váš motiv zapnutý, a co si lidé vybrali sami, se vrátí s dalším motivem:

- Ve složce `icons/` jsou ikony aplikací, uspořádané jako [sada ikon](39-themes.md).
- Ve složce `cursors/` jsou kurzory myši, uspořádané jako sada kurzorů.
- Ve složce `screensaver/` je soubor `screensaver.mp4`, který se přehrává ve smyčce, nebo shader `screensaver.frag`, který vykresluje grafická karta.
- Ve složce `fonts/` jsou písma pro lištu, nabídky a oznámení. Jedno vyberou hodnoty `family`, název písma, a `file`, jeho soubor ve složce: pod `[font]` v `shell.toml` pro motiv s `colors.toml`, nebo pod `[shell.font]` pro motiv s `theme.toml`, který obsahuje celý motiv a nahrazuje `colors.toml`. Terminál si ponechává písmo, které si lidé vybrali, pokud soubor `theme.toml` nemá pod `[terminal]` hodnotu `font`.

### Nastavení vzhledu aplikací, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit určovat její vzhled sami pomocí šablony. Vložte do `~/.config/omarchy/themed/` soubor pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a konfiguraci napište s použitím `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a ostatních barev palety jako zástupných výrazů. Při každém přepnutí motivu se soubor znovu vygeneruje s barvami daného motivu.

V této složce je plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete kopírovat. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desítkové RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže tímto způsobem můžete také přepsat, jak má vestavěná aplikace nastavený vzhled.

### Šíření vašeho motivu

Chcete-li svůj motiv sdílet, umístěte ho na veřejný server git, jako je GitHub. Pak si ho lidé mohou nainstalovat pomocí _Appearance > Theme > Install_ v nabídce Omarchy (`Super + Space`) s danou URL.

Pojmenujte repozitář `omarchy-[themename]-theme` a motiv se po instalaci v nabídce pro výběr motivu správně zobrazí jen jako `[themename]`. Tento `[themename]` se stane názvem adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, jako je mezera, uvozovka nebo znak mimo angličtinu, se při instalaci odmítne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` se nainstalují bez problémů.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) odesláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může nainstalovaný motiv obsahovat

Instalace něčího motivu by měla změnit, jak vaše plocha vypadá, nikdy to, co spouští. Omarchy proto zachází s oběma druhy motivů odlišně:

- **Motiv, který si napíšete sami** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije všechno z něj.
- **Motiv nainstalovaný z cizího repozitáře** pomocí `omarchy theme install` si ponechává všechno, co se týká barev, a ztrácí hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného motivu zahazuje a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Libovolný soubor `.lua` | Soubor `hyprland.lua` motivu je Lua, kterou váš compositor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu určuje program, který váš terminál spouští |
| `vscode.json` | Určuje rozšíření VSCode, které se má nainstalovat |

Pokud motiv nemá `theme.toml`, všechno ostatní stále funguje přesně tak, jak to autor motivu napsal: soubory `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí, náhledy a veškeré ikony, kurzory, spořič obrazovky a písma se zachovají. Pouze to, co bylo zahozeno, se na vašem počítači znovu vygeneruje z `colors.toml`. Pokud tedy motiv šíříte, nebudujte ho kolem těchto souborů. Místo toho vložte stejný vzhled do `theme.toml` a bude fungovat každému, kdo si ho nainstaluje.

Omarchy rozlišuje oba druhy podle toho, zda má motiv uvnitř vlastní repozitář git, což je to, co za sebou `omarchy theme install` zanechá při klonování.

## Jeden soubor pro celý motiv

Soubor `theme.toml` může obsahovat všechno: barvy, jak průhledné jsou terminály, rozložení oken, mezery, rohy, stíny, animace, titulkové pruhy a rámy obrázků, lištu, nabídku a panely, kurzory myši a logo v About. Může také uspořádat lištu, dock a ikony na ploše a vaše uspořádání se vrátí, když přepnete na jiný motiv. Pak vedle něj sedí už jen obrázky a starší soubory se ignorují. Může obsahovat také světlou a tmavou verzi motivu:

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

Mezi nimi přepínáte pomocí `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavení je uvedené zde](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
