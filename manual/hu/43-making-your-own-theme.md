# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` könyvtárban. A szíve egyetlen színfájl, a `colors.toml`, amelyből az Omarchy minden általa témázott alkalmazáshoz hozzáillő konfigurációkat készít. Amíg a témád ebben a mappában van, megjelenik a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Egy ügynökkel.** Válaszd a _Vibe Studios > Theme_ lehetőséget az ügynökök paneljén, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ügynököd dolgozik rajta. Váltsd át az ablakok, a menü és a panelek, illetve csak a háttérkép között, módosíts bármilyen színt vagy háttérképet magad, és nyomd meg az _Apply theme_ gombot, amikor tetszik. Válaszd a _Full theme_ lehetőséget, ha olyat szeretnél, amely mindent tartalmaz, amit egy téma tartalmazhat: világos és sötét módot, ablaksarkokat, réseket és szegélyeket, animációkat, átlátszó terminálokat, menüket, kurzorokat és logókat. Az _Add to this theme_ hozzáadja azt, ami egy témából hiányzik, így egy egyszerű téma később is bővülhet.
- **Kézzel.** Másolj le egy meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` mappában), aztán alakítsd kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással egy kedves GUI segítségével hozhatsz létre új témát, játszhatsz a színekkel és kereshetsz háttereket. Indítsd el az alkalmazásrácsból a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amelyet módosítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből konfigurációk készülnek a következőkhöz:

- A teljes Omarchy shell (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- Neovim, Helix, VSCode és Obsidian
- Qt alkalmazások, az alkalmazásikonok, a beviteli mód és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Több AI eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután automatikusan világos móddal párosul minden alkalmazásnál. (Az is működik, ha egy üres, `light.mode` nevű fájlt teszel a témád gyökerébe.)

### Indítási és bejelentkezési képernyők

Az indításkor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő a témád `accent` színével rajzolja ki az Omarchy logót a `background` színén, a jelszómező a `foreground` színt használja, a hibás jelszó pedig a `red` színt. Ezekhez semmi extrát nem kell mellékelni, de egy téma megteheti: egy `splash/unlock.png` lép a logó helyébe, egy `splash/shutdown.png` pedig a leállítási képernyő ikonjának helyébe. A legfeljebb 320-szor 200 pixeles kis képeket pixel artként kezeli a rendszer, és egész lépésekben nagyítja fel őket; a nagyobb képek simán, teljes felbontásban jelennek meg (feloldáskor legfeljebb 1920-szor 1200, leállításkor legfeljebb 960-szor 540 felbontásban). Ha mozgatni szeretnél egyet, tedd mellé a következő képkockáit `unlock-2.png`, `unlock-3.png` és így tovább néven (vagy `shutdown-2.png` néven), legfeljebb 16 azonos méretű képkockáig: a feloldási kép addig játszódik, amíg a meghajtó feloldódik, a leállítási kép pedig addig, amíg a gép ki nem kapcsol. A `colors.toml` melletti `unlock.png` vagy `preview-unlock.png` fájlt nem használja a rendszer. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Indítási hang

Egy téma hanggal is üdvözölhet, amikor bejelentkezel. Adj hozzá egy körülbelül két másodperces `startup.mp3`, `startup.ogg` vagy `startup.wav` fájlt a témád gyökeréhez; ami két és fél másodpercnél hosszabb, azt levágja a rendszer. Az indítási hangok ki vannak kapcsolva, amíg be nem kapcsolod őket az _Appearance > Sounds > Startup_ alatt, ahol az aktuális téma hangja is lejátszódik, hogy meghallgathasd. Ha újra meg szeretnéd hallgatni, futtasd az `omarchy theme startup sound play` parancsot.

### Ikonok, kurzorok, képernyővédő és betűtípusok

Egy téma túlmehet a színeken, és mindegyikből hozhat sajátot is. Ezek addig látszanak, amíg a témád aktív, és amit az emberek maguk választottak, az a következő témával visszajön:

- Az `icons/` mappa alkalmazásikonokat tartalmaz, [egy ikonkészlet](39-themes.md) elrendezéséhez hasonlóan. Ha olyan készletet szeretnél használni, amellyel az Omarchy már rendelkezik, inkább a `theme.toml` fájlban nevezd meg: `name = "Cutout"` az `[icons]` alatt. Ha mindkettő megvan, a te ikonjaid kerülnek az adott készlet fölé.
- A `cursors/` mappa egérkurzorokat tartalmaz, egy kurzorkészlet elrendezéséhez hasonlóan.
- A `screensaver/` mappa egy hurkolódó `screensaver.mp4` fájlt, vagy egy `screensaver.frag` shadert tartalmaz, amelyet a grafikus kártya rajzol ki.
- A `fonts/` mappa a sáv, a menük és az értesítések betűtípusait tartalmazza. A `family`, a betűtípus neve, és a `file`, a mappában lévő fájlja választ ki egyet: a `[font]` alatt a `shell.toml` fájlban egy `colors.toml` fájllal rendelkező témánál, vagy a `[shell.font]` alatt egy `theme.toml` fájllal rendelkező témánál, amely az egész témát tartalmazza, és a `colors.toml` helyébe lép. A terminál megtartja az emberek által választott betűtípust, kivéve, ha egy `theme.toml` fájlban a `[terminal]` alatt szerepel egy `font`.

### Olyan alkalmazások témázása, amelyekre az Omarchy nem terjed ki

Ha olyan alkalmazást használsz, amely nem szerepel a fenti listában, magad is megtaníthatod az Omarchynak, hogyan témázza azt egy sablonnal. Tegyél egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa generált konfigurációról nevezz el, plusz egy `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` és `{{ color15 }}` közötti helyőrzőkkel, valamint a paletta többi részével helyőrzőkként. Minden témaváltáskor a fájl újra generálódik az adott téma színeivel.

Van egy teljesen kommentált `alacritty.toml.tpl.sample` abban a mappában, amelyből másolhatsz. Felsorol minden használható változót, valamint a `_strip` és `_rgb` módosítókat azokhoz az alkalmazásokhoz, amelyek a színeiket `#` nélkül vagy decimális RGB formátumban kérik. A sablonjaid elsőbbséget élveznek az Omarchy saját sablonjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános git szerverre, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menü _Appearance > Theme > Install_ menüpontjával (`Super + Space`) azzal az URL-lel.

Nevezd el a repót `omarchy-[themename]-theme` néven, és a téma a telepítés után helyesen, csak `[themename]` formában jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számjeggyel vagy aláhúzással kell kezdődnie.
- A többi része betűket, számjegyeket, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűket kisbetűssé alakítja a rendszer helyetted.
- Minden mást, például egy szóközt, egy idézőjelet vagy egy nem angol karaktert, a telepítéskor elutasít a rendszer.

Tehát az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Felvetetheted a témádat [a további témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Valaki más témájának telepítése azt változtathatja meg, hogyan néz ki az asztalod, azt soha, hogy mit futtat. Ezért az Omarchy másként kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában bármit tartalmazhat, amit csak szeretnél. Ez a te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.
- **Egy valaki más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszíti azt a néhány fájlt, amely kódot futtatna a gépeden.

Mi kerül eldobásra egy telepített témából, és miért:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Hacsak a témának nincs `theme.toml` fájlja, minden más pontosan úgy működik továbbra is, ahogyan a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek, az előnézetek és minden ikon, kurzor, képernyővédő és betűtípus megmarad. Csak az kerül újra generálásra a `colors.toml` alapján a gépeden, amit eldobott a rendszer. Ha tehát témát terjesztesz, ne építsd ezekre a fájlokra. Tedd ugyanazt a megjelenést inkább egy `theme.toml` fájlba, és mindenkinél működni fog, aki telepíti.

Az Omarchy aszerint különbözteti meg a két fajtát, hogy van-e a témának saját git repója magán belül, amit az `omarchy theme install` hagy hátra, amikor klónoz.

## Egy fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire átlátszóak a terminálok, az ablakok elrendezését, a réseket, a sarkokat, az árnyékokat, az animációkat, a címsorokat és a képkereteket, a sávot, a menüt és a paneleket, az egérkurzorokat és az About logóját. Elrendezheti a sávot, a dockot és az asztalon lévő ikonokat is, és a tieid visszajönnek, amikor másik témára váltasz. Ezután csak a képek ülnek mellette, a régebbi fájlokat pedig figyelmen kívül hagyja a rendszer. Egy világos és egy sötét változatát is tartalmazhatja a témának:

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

Válts közöttük az `omarchy theme mode light` és az `omarchy theme mode dark` paranccsal. [Minden beállítás itt szerepel](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
