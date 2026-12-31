# Vytvoření vlastního motivu

Motiv je složka v `~/.config/omarchy/themes`. Jeho srdcem je jeden soubor s barvami, `colors.toml`, ze kterého Omarchy vytváří odpovídající konfigurace pro každou aplikaci, pro kterou motivy připravuje. Dokud je váš motiv v této složce, je součástí nabídky pro výběr motivu.

Způsoby, jak jeden vytvořit, jsou tři:

- **S agentem.** Vyberte _Vibe Studios > Theme_ v panelu agentů, otevřete Theme Studio ze spouštěče aplikací, nebo spusťte `omarchy studio theme` a popište vzhled, náladu nebo místo. Theme Studio motiv vykresluje jako plochu, zatímco na něm váš agent pracuje. Klikněte na plochu, abyste viděli nabídku a panely, a znovu, abyste viděli jen tapetu, sami změňte libovolnou barvu nebo tapetu a stiskněte _Použít motiv_, když se vám bude líbit. Zaškrtněte _Úplný motiv_, abyste získali motiv se vším, co motiv může obsahovat: světlou a tmavou variantu, rohy oken, mezery a okraje, animace, průhledné terminály, nabídky, kurzory a loga. _V tomto motivu_ ukazuje, co motiv má, a přidává, co mu chybí, takže jednoduchý motiv může později vyrůst.
- **Ručně.** Zkopírujte si některý z existujících motivů jako základ (podívejte se do `/usr/share/omarchy/themes`) a pak ho dolaďte podle libosti.
- **S Aether.** Přiložená aplikace Aether vám umožní vytvořit nový motiv pomocí příjemného GUI, ve kterém si můžete hrát s barvami a hledat pozadí. Spustíte ji z mřížky aplikací na `Super + Alt + Space`.

### Co `colors.toml` nastavuje motivem

Hlavní soubor, který musíte upravit, je `colors.toml`. Definuje sadu barev, která se používá ke generování konfigurací pro:

- celé prostředí Omarchy (horní lištu, nabídku, oznámení, OSD a zamykací obrazovku) a Hyprland
- terminál (Foot/Alacritty/Ghostty/Kitty) a btop
- Chrome a další prohlížeče Chromium
- Neovim, Helix, VSCode a Obsidian
- aplikace Qt, ikony aplikací, metodu zadávání a výběr sdílení obrazovky
- podsvícení klávesnice
- několik AI nástrojů (Claude, Pi, Hermes, T3 Code, Herdr)

### Světlý režim

Pokud vytváříte motiv se světlým režimem, nastavte na začátek svého `colors.toml` hodnotu `mode = "light"`. Pak bude automaticky spárován se světlým režimem pro všechny aplikace. (Funguje i to, když do kořene svého motivu vložíte prázdný soubor s názvem `light.mode`.)

### Obrazovky spouštění a přihlášení

Obrazovka, která při spouštění žádá heslo k disku, a přihlašovací obrazovka kreslí logo Omarchy v barvě `accent` vašeho motivu na jeho `background`, s polem pro heslo v jeho `foreground` a `red` pro špatné heslo. Nemusíte pro ně dodávat nic navíc, ale motiv může: `splash/unlock.png` zaujme místo loga a `splash/shutdown.png` ikony na obrazovce vypnutí. Malé obrázky do 320 x 200 pixelů se považují za pixel art a zvětšují se v celých násobcích; větší obrázky se vykreslují plynule v plném rozlišení (až 1920 x 1200 pro odemknutí a 960 x 540 pro vypnutí). Aby se obrázek hýbal, přidejte vedle něj jeho další snímky jako `unlock-2.png`, `unlock-3.png` a tak dále (nebo `shutdown-2.png`), až 16 ve stejné velikosti: obrázek pro odemknutí se přehrává, zatímco se disk odemyká, a obrázek pro vypnutí, dokud se počítač nevypne. Soubor `unlock.png` nebo `preview-unlock.png` vedle `colors.toml` se nepoužije. Na počítačích Mac s Apple Silicon si obrazovka pro heslo k disku zachovává výchozí vzhled Omarchy, ať je motiv jakýkoli.

### Zvuk při spuštění

Motiv vás může při přihlášení přivítat zvukem. Přidejte do kořene svého motivu `startup.mp3`, `startup.ogg` nebo `startup.wav` v délce asi dvou sekund; cokoli přes dvě a půl sekundy se ořízne. Zvuky při spuštění jsou vypnuté, dokud je nezapnete v _Vzhled > Zvuky > Při spuštění_, kde se také přehraje zvuk aktuálního motivu, abyste si ho mohli poslechnout. Abyste ho slyšeli znovu, spusťte `omarchy theme startup sound play`.

### Ikony, kurzory, spořič obrazovky a písma

Motiv může jít nad rámec barev a přinést si z každého vlastní. Zobrazují se, dokud je váš motiv zapnutý, a to, co si lidé vybrali sami, se vrátí s dalším motivem:

- `icons/` obsahuje ikony aplikací, uspořádané jako [sada ikon](39-themes.md). Pokud chcete použít sadu, kterou Omarchy už má, místo toho ji pojmenujte v `theme.toml`: `name = "Cutout"` pod `[icons]`. Když máte obojí, vaše ikony se použijí přes tu sadu.
- `cursors/` obsahuje kurzory myši, uspořádané jako sada kurzorů.
- `screensaver/` obsahuje `screensaver.mp4`, který se přehrává ve smyčce, nebo shader `screensaver.frag`, který vykresluje grafická karta.
- `fonts/` obsahuje písma pro lištu, nabídky a oznámení. Jedno vybere `family`, název písma, a `file`, jeho soubor ve složce: pod `[font]` v `shell.toml` u motivu s `colors.toml`, nebo pod `[shell.font]` u motivu s `theme.toml`, který obsahuje celý motiv a nahrazuje `colors.toml`. Terminál si ponechá písmo, které si lidé vybrali, ledaže má `theme.toml` hodnotu `font` pod `[terminal]`.

### Motivy pro aplikace, které Omarchy nepokrývá

Pokud používáte aplikaci, která není ve výše uvedeném seznamu, můžete Omarchy naučit, aby pro ni motiv připravovala sama, pomocí šablony. Vložte do `~/.config/omarchy/themed/` soubor pojmenovaný podle konfigurace, kterou generuje, s příponou `.tpl`, a konfiguraci napište s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` až `{{ color15 }}` a zbytkem palety jako zástupnými symboly. Pokaždé, když přepnete motivy, se soubor znovu vygeneruje s barvami daného motivu.

V této složce je plně okomentovaný `alacritty.toml.tpl.sample`, ze kterého můžete kopírovat. Uvádí každou proměnnou, kterou můžete použít, plus modifikátory `_strip` a `_rgb` pro aplikace, které chtějí své barvy bez `#` nebo jako desítkové RGB. Vaše šablony mají přednost před vlastními šablonami Omarchy, takže to můžete použít i k přepsání toho, jak se připravuje motiv pro vestavěnou aplikaci.

### Šíření vašeho motivu

Abyste svůj motiv mohli sdílet, umístěte ho na veřejný git server, jako je GitHub. Pak si ho lidé mohou nainstalovat pomocí _Vzhled > Motiv > Instalovat_ v nabídce Omarchy (`Super + Space`) s danou URL.

Repozitář pojmenujte `omarchy-[themename]-theme` a motiv se po instalaci bude v nabídce pro výběr motivu správně zobrazovat jen jako `[themename]`. Toto `[themename]` se stane názvem adresáře motivu, takže pro něj platí pravidla:

- Musí začínat písmenem, číslicí nebo podtržítkem.
- Zbytek může obsahovat písmena, číslice, `.`, `_`, `+` a `-`.
- Velká písmena se pro vás převedou na malá.
- Cokoli jiného, jako je mezera, uvozovka nebo znak mimo angličtinu, se při instalaci odmítne.

Takže `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` se nainstalují bez problémů.

Svůj motiv můžete nechat přidat na [stránku s dalšími motivy](https://omarchy.org/themes/) tím, že pošlete pull request do [repozitáře omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co může obsahovat nainstalovaný motiv

Instalace cizího motivu by měla změnit, jak vaše plocha vypadá, nikdy ne to, co spouští. Proto Omarchy zachází s oběma druhy motivů odlišně:

- **Motiv, který si sami napíšete** v `~/.config/omarchy/themes`, může obsahovat cokoli chcete. Je to váš počítač a váš soubor a Omarchy to všechno použije.
- **Motiv nainstalovaný z cizího repozitáře** příkazem `omarchy theme install` si ponechá všechno, co je barvou, a ztratí hrstku souborů, které by na vašem počítači spouštěly kód.

Co se z nainstalovaného motivu zahazuje a proč:

| Soubor | Proč se zahazuje |
| --- | --- |
| Jakýkoli soubor `.lua` | Soubor `hyprland.lua` motivu je Lua, kterou váš compositor spouští při přihlášení |
| Konfigurace terminálu (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfigurace terminálu pojmenovává program, který váš terminál spouští |
| `vscode.json` | Pojmenovává rozšíření VSCode, které se má nainstalovat |

Pokud motiv nemá `theme.toml`, všechno ostatní stále funguje přesně tak, jak to autor motivu napsal: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadí, náhledy a veškeré ikony, kurzory, spořič obrazovky i písma se zachovají. Jen to, co bylo zahozeno, se na vašem počítači znovu vygeneruje z `colors.toml`. Takže pokud motiv šíříte, nebudujte ho kolem těchto souborů. Místo toho dejte stejný vzhled do `theme.toml` a bude fungovat všem, kteří si ho nainstalují.

Omarchy oba druhy od sebe rozlišuje podle toho, zda má motiv uvnitř vlastní git repozitář, což je to, co tam `omarchy theme install` zanechá, když ho naklonuje.

## Jeden soubor pro celý motiv

Do `theme.toml` se vejde všechno: barvy, jak průhledné jsou terminály, rozložení oken, mezery, rohy, stíny, animace, titulkové pruhy a rámečky obrázků, lišta, nabídka a panely, kurzory myši a logo v části O aplikaci. Může také uspořádat lištu, dok a ikony na ploše a vaše nastavení se vrátí, když přepnete na jiný motiv. Pak vedle něj leží jen obrázky a starší soubory se ignorují. Může obsahovat i světlou a tmavou verzi motivu:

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

Mezi nimi přepínáte příkazy `omarchy theme mode light` a `omarchy theme mode dark`. [Každé nastavení je uvedené tady](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
