# Vytvoření vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor barev, `colors.toml`, který Omarchy promění v odpovídající konfigurace pro každou aplikaci, jejíž vzhled nastavuje. Dokud je váš motiv v této složce, je zahrnutý v menu pro výběr motivu.

Jsou tři způsoby, jak jeden vytvořit:

- **S agentem.** Vyberte _Vibe Studios > Theme_ v panelu agentů, otevřete Theme Studio ze spouštěče aplikací nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio vykresluje motiv jako plochu, zatímco na něm váš agent pracuje. Kliknutím na plochu zobrazíte menu a panely a dalším kliknutím jen tapetu, sami změníte libovolnou barvu nebo tapetu a stisknete _Apply theme_, až se vám bude líbit. Zaškrtněte _A full theme_, abyste získali motiv se vším, co motiv může obsahovat: světlý i tmavý režim, rohy oken, mezery a okraje, animace, průhledné terminály, menu, kurzory a loga. _In this theme_ ukazuje, co motiv obsahuje, a přidává, co mu chybí, takže jednoduchý motiv může později vyrůst.
- **Ručně.** Zkopírujte si některý z existujících motivů jako základ (podívejte se do `/usr/share/omarchy/themes`) a pak ho upravujte podle libosti.
- **S Aether.** Přiložená aplikace Aether vám umožní vytvořit nový motiv pomocí příjemného GUI, ve kterém si můžete hrát s barvami a vyhledávat pozadí. Spustíte ji z mřížky aplikací pomocí `Super + Alt + Space`.

### Co colors.toml nastavuje

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, ze které se generují konfigurace pro:

- Celé prostředí Omarchy (horní lištu, menu, oznámení, OSD a zamykací obrazovku) a Hyprland
- Terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- Qt aplikace, ikony aplikací, metodu zadávání a výběr sdílení obrazovky
- Podsvícení klávesnice
- Několik nástrojů AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv ve světlém režimu, nastavte na začátek svého `colors.toml` hodnotu `mode = "light"`. Pak bude automaticky spárovaný se světlým režimem pro všechny aplikace. (Funguje i vložení prázdného souboru s názvem `light.mode` do kořene vašeho motivu.)

### Obrazovky při spouštění a přihlášení

Obrazovka, která při spouštění žádá heslo k disku, a přihlašovací obrazovka kreslí logo Omarchy v barvě `accent` vašeho motivu na jeho pozadí `background`, přičemž pole pro heslo je v barvě `foreground` a barva `red` označuje špatné heslo. Nemusíte pro ně dodávat nic navíc, ale motiv může: soubor `splash/unlock.png` nahradí logo a soubor `splash/shutdown.png` ikonu na obrazovce vypnutí. Nakreslete je jako pixel art o velikosti až 320 na 200 pixelů a 16 barev. Větší se na tuto velikost zmenší. Soubor `unlock.png` nebo `preview-unlock.png` vedle `colors.toml` se nepoužije. Na počítačích Mac s Apple Silicon si obrazovka s heslem k disku ponechává výchozí vzhled Omarchy bez ohledu na motiv.

### Zvuk při spuštění

Motiv vás může při přihlášení přivítat zvukem. Přidejte do kořene svého motivu soubor `startup.mp3`, `startup.ogg` nebo `startup.wav` o délce přibližně dvou sekund; cokoli přes dvě a půl sekundy se ořízne. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v _Appearance > Sounds > Startup_, kde se také přehraje zvuk aktuálního motivu, abyste si ho mohli poslechnout. Chcete-li si ho poslechnout znovu, spusťte `omarchy theme startup sound play`.

### Ikony, kurzory, spořič obrazovky a písma

Motiv může jít nad rámec barev a přinést si vlastní od každého z nich. Zobrazují se, dokud je váš motiv aktivní, a to, co si lidé vybrali sami, se vrátí s dalším motivem:

- `icons/` obsahuje ikony aplikací, uspořádané jako [sada ikon](39-themes.md).
- `cursors/` obsahuje kurzory myši, uspořádané jako sada kurzorů.
- `screensaver/` obsahuje smyčkově přehrávaný soubor `screensaver.mp4` nebo shader `screensaver.frag`, který vykresluje grafická karta.
- `fonts/` obsahuje písma pro lištu, menu a oznámení. Jedno vyberou hodnoty `family`, název písma, a `file`, jeho soubor ve složce: pod `[font]` v `shell.toml` u motivu s `colors.toml`, nebo pod `[shell.font]` u motivu s `theme.toml`, který obsahuje celý motiv a nahrazuje `colors.toml`. Terminál si ponechává písmo, které si lidé vybrali, pokud soubor `theme.toml` neobsahuje `font` pod `[terminal]`.

### Nastavení vzhledu aplikací, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy sami naučit, jak jí nastavit vzhled, pomocí šablony. Vložte do `~/.config/omarchy/themed/` soubor pojmenovaný podle konfigurace, kterou generuje, s příponou `.tpl` navíc a napište konfiguraci s zástupnými výrazy `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety. Při každé změně motivu se soubor znovu vygeneruje s barvami daného motivu.

V této složce je plně okomentovaný soubor `alacritty.toml.tpl.sample`, ze kterého můžete kopírovat. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desítkové RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže je můžete použít také k přepsání způsobu, jakým se nastavuje vzhled integrované aplikace.

### Distribuce vašeho motivu

Chcete-li svůj motiv sdílet, umístěte ho na veřejný git server, například GitHub. Lidé si ho pak mohou nainstalovat pomocí _Appearance > Theme > Install_ v menu Omarchy (`Super + Space`) s daným URL.

Pojmenujte repozitář `omarchy-[themename]-theme` a motiv se po instalaci v menu pro výběr motivu správně zobrazí jen jako `[themename]`. Tento název `[themename]` se stane názvem adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, například mezera, uvozovka nebo znak mimo angličtinu, se při instalaci odmítne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se nainstalují bez problémů.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) odesláním pull requestu do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může nainstalovaný motiv obsahovat

Instalace cizího motivu by měla změnit, jak vaše plocha vypadá, nikdy ne to, co spouští. Omarchy proto zachází s oběma druhy motivů odlišně:

- **Motiv, který si sami napíšete** v `~/.config/omarchy/themes`, může obsahovat cokoli, co chcete. Je to váš počítač a váš soubor a Omarchy použije všechno.
- **Motiv nainstalovaný z cizího repozitáře** pomocí `omarchy theme install` si ponechá všechno, co je barvou, a ztratí hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného motivu zahazuje a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Libovolný soubor `.lua` | Soubor `hyprland.lua` motivu je Lua, kterou váš kompozitor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu určuje program, který váš terminál spouští |
| `vscode.json` | Určuje rozšíření VSCode, které se má nainstalovat |

Pokud motiv neobsahuje `theme.toml`, všechno ostatní stále funguje přesně tak, jak to autor motivu napsal: soubory `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí, náhledy a veškeré ikony, kurzory, spořič obrazovky a písma se zachovají. Z `colors.toml` se na vašem počítači znovu vygeneruje jen to, co bylo zahozeno. Pokud tedy motiv distribuujete, nestavte ho kolem těchto souborů. Místo toho stejný vzhled vložte do `theme.toml` a bude fungovat každému, kdo si ho nainstaluje.

Omarchy oba druhy odlišuje podle toho, zda motiv uvnitř sebe obsahuje vlastní git repozitář, což za sebou zanechává `omarchy theme install` při klonování.

## Jeden soubor pro celý motiv

Soubor `theme.toml` může obsahovat všechno: barvy, míru průhlednosti terminálů, rozložení oken, mezery, rohy, stíny, animace, titulkové lišty a rámečky obrázků, lištu, menu a panely, kurzory myši a logo v About. Pak vedle něj leží jen obrázky a starší soubory se ignorují. Může obsahovat také světlou a tmavou verzi motivu:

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

Mezi nimi přepínejte pomocí `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavení je uvedené zde](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
