# Jak vytvořit vlastní téma

Téma je složka v `~/.config/omarchy/themes`. Jejím srdcem je jeden soubor barev, `colors.toml`, který Omarchy promění v odpovídající konfigurace pro každou aplikaci, kterou tematizuje. Dokud je vaše téma v této složce, je součástí nabídky pro výběr témat.

Existují tři způsoby, jak nějaké vytvořit:

- **S agentem.** Vyberte _Vibe Studios > Téma_ v panelu agentů, otevřete Theme Studio ze spouštěče aplikací, nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio téma kreslí jako plochu, zatímco na něm váš agent pracuje. Klikněte na plochu, abyste viděli nabídku a panely, a znovu, abyste viděli jen tapetu, sami změňte libovolnou barvu nebo tapetu a stiskněte _Použít téma_, až se vám bude líbit. Zaškrtněte _Úplné téma_, abyste získali téma se vším, co téma může obsahovat: světlou i tmavou variantu, rohy oken, mezery a okraje, animace, průhledné terminály, nabídky, kurzory a loga. _V tomto tématu_ ukazuje, co téma obsahuje, a přidává, co mu chybí, takže jednoduché téma může později vyrůst.
- **Ručně.** Zkopírujte si některé z existujících témat jako základ (hledejte v `/usr/share/omarchy/themes`) a pak laděte podle libosti.
- **S Aether.** Přiložená aplikace Aether vám umožní vytvořit nové téma pomocí půvabného GUI, ve kterém si můžete hrát s barvami a vyhledávat pozadí. Spusťte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Co tematizuje colors.toml

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- Celé prostředí Omarchy (horní lišta, nabídka, oznámení, OSD a zamykací obrazovka) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Aplikace Qt, ikony aplikací, metodu vstupu a výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte téma ve světlém režimu, nastavte `mode = "light"` na začátku svého `colors.toml`. Pak bude automaticky spárováno se světlým režimem pro všechny aplikace. (Funguje také vložení prázdného souboru s názvem `light.mode` do kořene vašeho tématu.)

### Obrazovky při spouštění a přihlášení

Obrazovka, která při spouštění žádá heslo k disku, a přihlašovací obrazovka kreslí logo Omarchy v barvě `accent` vašeho tématu na jeho `background`, s polem pro heslo v jeho `foreground` a `red` pro špatné heslo. Pro ně není třeba dodávat nic navíc, ale téma může: `splash/unlock.png` nahrazuje logo a `splash/shutdown.png` ikonu obrazovky vypnutí. Malé obrázky do 320 na 200 pixelů se považují za pixel art a zvětšují se v celých krocích; větší obrázky se vykreslují plynule v plném rozlišení (až 1920 na 1200 pro odemknutí a 960 na 540 pro vypnutí). Soubor `unlock.png` nebo `preview-unlock.png` vedle `colors.toml` se nepoužívá. Na počítačích Mac s Apple Silicon si obrazovka s heslem k disku zachovává výchozí vzhled Omarchy bez ohledu na téma.

### Zvuk při spuštění

Téma vás při přihlášení může přivítat zvukem. Přidejte do kořene svého tématu soubor `startup.mp3`, `startup.ogg` nebo `startup.wav` o délce přibližně dvou sekund; cokoli po dvou a půl sekundách se odřízne. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v _Vzhled > Zvuky > Při spuštění_, kde se také přehraje zvuk aktuálního tématu, abyste si ho mohli poslechnout. Chcete-li ho slyšet znovu, spusťte `omarchy theme startup sound play`.

### Ikony, kurzory, spořič obrazovky a písma

Téma může jít nad rámec barev a přinést si vlastní od každého z nich. Zobrazují se, dokud je vaše téma zapnuté, a to, co si lidé vybrali sami, se vrátí s dalším tématem:

- `icons/` obsahuje ikony aplikací, uspořádané jako [sada ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, uspořádané jako sada kurzorů.
- `screensaver/` obsahuje soubor `screensaver.mp4`, který se přehrává ve smyčce, nebo shader `screensaver.frag`, který má vykreslit grafická karta.
- `fonts/` obsahuje písma pro lištu, nabídky a oznámení. `family`, název písma, a `file`, jeho soubor ve složce, vybírají jedno: pod `[font]` v `shell.toml` u tématu s `colors.toml`, nebo pod `[shell.font]` u tématu s `theme.toml`, které obsahuje celé téma a nahrazuje `colors.toml`. Terminál si zachovává písmo, které si lidé vybrali, pokud `theme.toml` nemá `font` pod `[terminal]`.

### Tematizace aplikací, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy sami naučit tematizovat ji pomocí šablony. Vložte soubor do `~/.config/omarchy/themed/` pojmenovaný podle konfigurace, kterou generuje, plus příponu `.tpl`, a napište konfiguraci s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety jako zástupnými symboly. Při každém přepnutí témat se soubor znovu vygeneruje s barvami daného tématu.

V této složce je plně komentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete kopírovat. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desetinné RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže je můžete použít i k přepsání způsobu, jakým se tematizuje vestavěná aplikace.

### Distribuce vašeho tématu

Chcete-li své téma sdílet, umístěte ho na veřejný git server, například GitHub. Lidé si ho pak mohou nainstalovat pomocí _Vzhled > Téma > Instalovat_ v nabídce Omarchy (`Super + Space`) s danou URL.

Pojmenujte repo `omarchy-[themename]-theme` a téma se po instalaci v nabídce pro výběr témat správně zobrazí jen jako `[themename]`. Toto `[themename]` se stane názvem adresáře tématu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, například mezera, uvozovka nebo neanglický znak, se při instalaci odmítne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` a `omarchy-c++-theme` se všechny nainstalují bez problémů.

Své téma můžete nechat přidat na [stránku s dalšími tématy](https://omarchy.org/themes/) odesláním pull requestu do [repa omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může nainstalované téma obsahovat

Instalace cizího tématu by měla změnit vzhled vaší plochy, nikdy to, co spouští. Omarchy proto zachází s oběma druhy témat odlišně:

- **Téma, které si sami napíšete** v `~/.config/omarchy/themes` může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy použije všechno z něj.
- **Téma nainstalované z cizího repa** pomocí `omarchy theme install` si zachová vše, co je barva, a ztratí hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného tématu zahodí a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Jakýkoli soubor `.lua` | Soubor `hyprland.lua` tématu je Lua, který váš kompozitor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu určuje program, který váš terminál spouští |
| `vscode.json` | Určuje rozšíření VSCode, které se má nainstalovat |

Pokud téma nemá `theme.toml`, vše ostatní stále funguje přesně tak, jak to autor tématu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí, náhledy a veškeré ikony, kurzory, spořič obrazovky a písma zůstávají zachovány. Pouze to, co bylo zahozeno, se na vašem počítači znovu vygeneruje z `colors.toml`. Pokud tedy téma distribuujete, nestavte ho na těchto souborech. Místo toho vložte stejný vzhled do `theme.toml` a bude fungovat pro každého, kdo si ho nainstaluje.

Omarchy oba druhy rozlišuje podle toho, zda má téma uvnitř vlastní git repo, což je to, co `omarchy theme install` zanechá po klonování.

## Jeden soubor pro celé téma

Soubor `theme.toml` může obsahovat vše: barvy, míru průhlednosti terminálů, rozložení oken, mezery, rohy, stíny, animace, záhlaví oken a rámečky obrázků, lištu, nabídku a panely, kurzory myši a logo v části O aplikaci. Může také uspořádat lištu, dock a ikony na ploše a vaše nastavení se vrátí, když přepnete na jiné téma. Pak vedle něj sedí jen obrázky a starší soubory se ignorují. Může obsahovat i světlou a tmavou verzi tématu:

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
