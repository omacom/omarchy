# Saját téma készítése

Egy téma egy mappa a `~/.config/omarchy/themes` könyvtárban. A lelke egyetlen színfájl, a `colors.toml`, amelyből az Omarchy minden általa témázott alkalmazáshoz illeszkedő konfigurációt készít. Amíg a témád abban a mappában van, megjelenik a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Egy ügynökkel.** Válaszd a _Vibe Studios > Theme_ lehetőséget az ügynökpanelen, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra a menü és a panelek megtekintéséhez, majd újra, hogy csak a háttérképet lásd, változtass meg bármilyen színt vagy háttérképet magad, és nyomd meg az _Apply theme_ gombot, ha tetszik. Jelöld be az _A full theme_ lehetőséget, hogy olyat kapj, amelyben minden benne van, amit egy téma tartalmazhat: világos és sötét mód, ablaklekerekítések, térközök és keretek, animációk, áttetsző terminálok, menük, kurzorok és logók. Az _In this theme_ megmutatja, mi van egy témában, és hozzáadja, ami hiányzik belőle, így egy egyszerű téma később tovább bővülhet.
- **Kézzel.** Másolj le egy meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` mappában), majd alakítsd kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással új témát hozhatsz létre egy kellemes GUI segítségével, ahol játszhatsz a színekkel és háttérképeket kereshetsz. Indítsd el az alkalmazásrácsból a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amelyet módosítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből a következőkhöz készülnek konfigurációk:

- Az egész Omarchy felület (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- Qt alkalmazások, az alkalmazásikonok, a beviteli módszer és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Több AI eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután automatikusan világos móddal lesz párosítva minden alkalmazásnál. (Az is működik, ha egy üres, `light.mode` nevű fájlt teszel a témád gyökerébe.)

### Indítási és bejelentkezési képernyők

Az indításkor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő a témád `accent` színével rajzolja ki az Omarchy logót annak `background` színén, a jelszómezőt pedig a `foreground` színével, hibás jelszó esetén pedig a `red` színnel. Semmi extrát nem kell mellékelni hozzájuk, de egy téma megteheti: egy `splash/unlock.png` lép a logó helyébe, egy `splash/shutdown.png` pedig a leállítási képernyő ikonjának helyébe. A legfeljebb 320-szor 200 pixeles kis képeket a rendszer pixel artként kezeli és egész lépésekben nagyítja; a nagyobb képek simán, teljes felbontásban jelennek meg (feloldásnál legfeljebb 1920-szor 1200, leállításnál 960-szor 540). Ha mozgatni szeretnél egyet, tedd mellé a következő képkockáit `unlock-2.png`, `unlock-3.png` és így tovább néven (vagy `shutdown-2.png`), legfeljebb 16 azonos méretű képkockáig: a feloldási kép addig játszódik, amíg a meghajtó feloldódik, a leállítási kép pedig addig, amíg a gép ki nem kapcsol. A `colors.toml` mellett lévő `unlock.png` vagy `preview-unlock.png` nincs használatban. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Indítási hang

Egy téma hanggal üdvözölhet, amikor bejelentkezel. Adj egy körülbelül két másodperces `startup.mp3`, `startup.ogg` vagy `startup.wav` fájlt a témád gyökeréhez; ami két és fél másodpercnél hosszabb, azt a rendszer levágja. Az indítási hangok ki vannak kapcsolva, amíg be nem kapcsolod őket az _Appearance > Sounds > Startup_ alatt, ahol az aktuális téma hangját is lejátssza, hogy meghallgathasd. Ha újra meg szeretnéd hallgatni, futtasd az `omarchy theme startup sound play` parancsot.

### Ikonok, kurzorok, képernyővédő és betűtípusok

Egy téma túlmutathat a színeken, és mindegyikből hozhatja a sajátját. Ezek addig látszanak, amíg a témád aktív, és amit az emberek maguk választottak, a következő témával visszajön:

- Az `icons/` alkalmazásikonokat tartalmaz, [egy ikonkészlet](39-themes.md) mintájára elrendezve. Ha olyan készletet szeretnél használni, amellyel az Omarchy már rendelkezik, inkább nevezd meg a `theme.toml` fájlban: `name = "Cutout"` az `[icons]` alatt. Ha mindkettő megvan, a saját ikonjaid kerülnek az adott készlet fölé.
- A `cursors/` egérkurzorokat tartalmaz, egy kurzorkészlet mintájára elrendezve.
- A `screensaver/` egy folyamatosan ismétlődő `screensaver.mp4` fájlt, vagy egy `screensaver.frag` shadert tartalmaz, amelyet a grafikus kártya rajzol ki.
- A `fonts/` a sáv, a menük és az értesítések betűtípusait tartalmazza. A `family`, a betűtípus neve, és a `file`, annak fájlja a mappában választ ki egyet: a `[font]` alatt a `shell.toml` fájlban egy `colors.toml` fájllal rendelkező témánál, vagy a `[shell.font]` alatt egy `theme.toml` fájllal rendelkezőnél, amely az egész témát tartalmazza és a `colors.toml` helyét veszi át. A terminál megtartja az emberek által választott betűtípust, kivéve, ha egy `theme.toml` fájlban a `[terminal]` alatt szerepel egy `font`.

### Olyan alkalmazások témázása, amelyeket az Omarchy nem fed le

Ha olyan alkalmazást használsz, amely nincs a fenti listában, sablonnal magad is megtaníthatod az Omarchyt a témázására. Tegyél egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa generált konfigurációról nevezz el, plusz egy `.tpl` kiterjesztéssel, és írd meg a konfigurációt `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`-tól `{{ color15 }}`-ig és a paletta többi részével helyőrzőkként. Minden témaváltáskor a fájl újra generálódik az adott téma színeivel.

Abban a mappában van egy teljesen kommentezett `alacritty.toml.tpl.sample`, amelyből másolhatsz. Felsorolja minden használható változót, plusz a `_strip` és `_rgb` módosítókat azokhoz az alkalmazásokhoz, amelyek a színeiket `#` nélkül vagy decimális RGB formában kérik. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános git szerverre, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menüben (`Super + Space`) az _Appearance > Theme > Install_ lehetőséggel, azzal az URL-lel.

Nevezd el a repót `omarchy-[themename]-theme` névre, és a téma a telepítés után helyesen, egyszerűen `[themename]` néven jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számjeggyel vagy aláhúzással kell kezdődnie.
- A többi része betűket, számjegyeket, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűket a rendszer kisbetűssé alakítja helyetted.
- Minden mást, például szóközt, idézőjelet vagy nem angol karaktert a rendszer elutasít a telepítéskor.

Így az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Felvetetheted a témádat [az extra témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Valaki témájának telepítése azt változtathatja meg, hogyan néz ki az asztalod, azt soha, hogy mit futtat. Ezért az Omarchy másként kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában bármit tartalmazhat, amit csak szeretnél. Ez a te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.
- **Egy más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszíti azt a maroknyi fájlt, amely kódot futtatna a gépeden.

Mi kerül ki egy telepített témából, és miért:

| Fájl | Miért kerül ki |
| --- | --- |
| Bármely `.lua` fájl | Egy téma `hyprland.lua` fájlja olyan Lua, amelyet a kompozitorod futtat bejelentkezéskor |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Egy terminálkonfiguráció nevezi meg azt a programot, amelyet a terminálod indít |
| `vscode.json` | Egy telepítendő VSCode bővítményt nevez meg |

Hacsak a témának nincs `theme.toml` fájlja, minden más pontosan úgy működik továbbra is, ahogyan a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek, az előnézetek, valamint minden ikon, kurzor, képernyővédő és betűtípus megmarad. Csak az, ami kikerült, generálódik újra a `colors.toml` fájlból a gépeden. Tehát ha témát terjesztesz, ne azokra a fájlokra építs. Tedd ugyanezt a megjelenést inkább egy `theme.toml` fájlba, és mindenkinek működni fog, aki telepíti.

Az Omarchy aszerint különbözteti meg a két fajtát, hogy van-e a témának saját git repója magában, amit az `omarchy theme install` hagy hátra klónozáskor.

## Egy fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire áttetszők a terminálok, az ablakok elrendezését, a térközöket, a lekerekítéseket, az árnyékokat, az animációkat, a címsorokat és képkereteket, a sávot, a menüt és a paneleket, az egérkurzorokat, valamint a Névjegyben szereplő logót. Elrendezheti a sávot, a dokkot és az asztalon lévő ikonokat is, és a tieid visszajönnek, amikor másik témára váltasz. Ezután csak a képek vannak mellette, és a régebbi fájlokat a rendszer figyelmen kívül hagyja. A téma világos és sötét változatát is tartalmazhatja:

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

Válts közöttük az `omarchy theme mode light` és az `omarchy theme mode dark` paranccsal. [Minden beállítás itt van felsorolva](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
