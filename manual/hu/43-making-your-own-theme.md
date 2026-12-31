# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` helyen. A szíve egyetlen színfájl, a `colors.toml`, amelyből az Omarchy minden általa témázott apphoz illeszkedő konfigurációkat készít. Amíg a témád ebben a mappában van, szerepel a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Egy ágenssel.** Válaszd a _Vibe Studios > Theme_ lehetőséget az ágensek paneljén, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ágensed dolgozik rajta. Kattints az asztalra a menü és a panelek megtekintéséhez, majd újra, hogy csak a háttérképet lásd, változtass meg bármilyen színt vagy háttérképet magad, és ha tetszik, nyomd meg az _Apply theme_ gombot. Pipáld ki az _A full theme_ lehetőséget, ha olyat szeretnél, amely mindent tartalmaz, amit egy téma tartalmazhat: világos és sötét módot, ablagsarkokat, réseket és szegélyeket, animációkat, átlátszó terminálokat, menüket, kurzorokat és logókat. Az _In this theme_ megmutatja, mi van egy témában, és hozzáadja, ami hiányzik belőle, így egy egyszerű téma később is bővülhet.
- **Kézzel.** Másold le az egyik meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` mappában), majd alakítsd kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással egy kedves GUI segítségével hozhatsz létre új témát, játszhatsz a színekkel és kereshetsz háttereket. Indítsd el az appok rácsából a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amelyet módosítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből a következők konfigurációi készülnek:

- A teljes Omarchy shell (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- A Qt appok, az appikonok, a beviteli módszer és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Számos AI-eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután minden appnál automatikusan a világos móddal lesz párosítva. (Az is működik, ha egy üres, `light.mode` nevű fájlt teszel a témád gyökerébe.)

### Indítási és bejelentkezési képernyők

A rendszerindításkor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő a témád `accent` színével rajzolja az Omarchy logót annak `background` színére, a jelszómező pedig a `foreground` színét, a `red` színt pedig a rossz jelszóhoz használja. Ezekhez semmi extrát nem kell mellékelni, de egy téma megteheti: egy `splash/unlock.png` lép a logó helyébe, egy `splash/shutdown.png` pedig a leállítási képernyő ikonja helyébe. A legfeljebb 320x200 pixeles kis képeket pixel artként kezeli a rendszer, és egész lépésekben nagyítja őket; a nagyobb képek teljes felbontásban, simán jelennek meg (legfeljebb 1920x1200 az unlock és 960x540 a shutdown esetében). Ha azt szeretnéd, hogy mozogjon, tedd mellé a következő képkockáit `unlock-2.png`, `unlock-3.png` és így tovább (vagy `shutdown-2.png`) néven, legfeljebb 16 azonos méretű képig: az unlock kép a meghajtó feloldása közben játszik, a shutdown kép pedig addig, amíg a gép ki nem kapcsol. A `colors.toml` mellett lévő `unlock.png` vagy `preview-unlock.png` nincs használatban. Apple Silicon Maceken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Indulási hang

Egy téma hanggal is köszönthet bejelentkezéskor. Adj hozzá egy körülbelül két másodperces `startup.mp3`, `startup.ogg` vagy `startup.wav` fájlt a témád gyökeréhez; ami két és fél másodpercnél hosszabb, azt levágja. Az indulási hangok ki vannak kapcsolva, amíg be nem kapcsolod őket az _Appearance > Sounds > Startup_ alatt, ahol az aktuális téma hangját is lejátssza, hogy meghallgathasd. Ha újra meg szeretnéd hallgatni, futtasd az `omarchy theme startup sound play` parancsot.

### Ikonok, kurzorok, képernyővédő és betűtípusok

Egy téma a színeken túl a sajátját is hozhatja mindegyikből. Ezek addig látszanak, amíg a témád aktív, és amit az emberek maguk választottak, az a következő témával visszatér:

- Az `icons/` appikonokat tartalmaz, [egy ikonkészlet](39-themes.md) elrendezése szerint. Ha egy olyan készletet szeretnél használni, amely már megvan az Omarchyban, inkább a `theme.toml` fájlban nevezd meg: `name = "Cutout"` az `[icons]` alatt.
- A `cursors/` egérkurzorokat tartalmaz, egy kurzorkészlet elrendezése szerint.
- A `screensaver/` egy végtelenítve játszott `screensaver.mp4` fájlt, vagy egy `screensaver.frag` shadert tartalmaz, amelyet a grafikus kártya rajzol.
- A `fonts/` a sáv, a menük és az értesítések betűtípusait tartalmazza. A `family`, a betűtípus neve, és a `file`, a mappában lévő fájlja választ ki egyet: a `[font]` alatt a `shell.toml` fájlban egy `colors.toml` fájllal rendelkező témánál, vagy a `[shell.font]` alatt egy `theme.toml` fájllal rendelkezőnél, amely a teljes témát tartalmazza, és a `colors.toml` helyébe lép. A terminál megtartja az emberek által választott betűtípust, kivéve, ha egy `theme.toml` tartalmaz egy `font` értéket a `[terminal]` alatt.

### Olyan appok témázása, amelyeket az Omarchy nem fed le

Ha olyan appot használsz, amely nem szerepel a fenti listában, magad is megtaníthatod az Omarchyt a témázására egy sablonnal. Tegyél egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa generált konfigurációról neveztél el, `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` - `{{ color15 }}` és a paletta többi része helyőrzőkkel. Minden témaváltáskor a fájl újra elkészül az adott téma színeivel.

Van egy teljesen kommentált `alacritty.toml.tpl.sample` abban a mappában, amelyből másolhatsz. Felsorol minden használható változót, valamint a `_strip` és `_rgb` módosítókat azokhoz az appokhoz, amelyek a színeiket `#` nélkül vagy decimális RGB formában kérik. A sablonjaid előnyt élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített app.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános git szerverre, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menü _Appearance > Theme > Install_ lehetőségével (`Super + Space`) azzal az URL-lel.

Nevezd a repót `omarchy-[themename]-theme` néven, és a téma telepítés után helyesen, csak `[themename]` formában jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számmal vagy aláhúzással kell kezdődnie.
- A többi része betűket, számokat, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűket kisbetűssé alakítja neked.
- Minden mást, például szóközt, idézőjelet vagy nem angol karaktert visszautasít telepítéskor.

Tehát az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

A témádat felvetetheted [a további témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Valaki más témájának telepítése azt változtassa meg, hogyan néz ki az asztalod, soha ne azt, hogy mit futtat. Ezért az Omarchy másképp kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában azt tartalmazhat, amit csak szeretnél. Ez a te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.
- **Egy valaki más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszíti azt a néhány fájlt, amely kódot futtatna a gépeden.

Mi marad ki egy telepített témából, és miért:

| Fájl | Miért marad ki |
| --- | --- |
| Bármely `.lua` fájl | A téma `hyprland.lua` fájlja olyan Lua, amelyet a compositorod bejelentkezéskor futtat |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Egy terminálkonfiguráció nevezi meg azt a programot, amelyet a terminálod indít |
| `vscode.json` | Egy telepítendő VSCode bővítményt nevez meg |

Hacsak a témának nincs `theme.toml` fájlja, minden más pontosan úgy működik, ahogy a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek, az előnézetek, valamint minden ikon, kurzor, képernyővédő és betűtípus megmarad. Csak az, ami kimaradt, készül újra a `colors.toml` alapján a gépeden. Ha tehát témát terjesztesz, ne ezekre a fájlokra építsd. Tedd ugyanezt a megjelenést inkább egy `theme.toml` fájlba, és mindenkinél működni fog, aki telepíti.

Az Omarchy abból különbözteti meg a két fajtát, hogy van-e a témának saját git repója benne, amit az `omarchy theme install` hagy hátra klónozáskor.

## Egyetlen fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire átlátszóak a terminálok, az ablakok elrendezését, a réseket, sarkokat, árnyékokat, animációkat, címsorokat és képkereteket, a sávot, a menüt és a paneleket, az egérkurzorokat, valamint az About logóját. Az asztalon a sávot, a dokkot és az ikonokat is elrendezheti, és a tieid visszatérnek, amikor másik témára váltasz. Ezután csak a képek ülnek mellette, a régebbi fájlokat pedig figyelmen kívül hagyja. A téma világos és sötét változatát is tartalmazhatja:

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
