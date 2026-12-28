# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` könyvtárban. A szíve egyetlen színfájl, a `colors.toml`, amelyből az Omarchy minden általa témázott alkalmazáshoz illő konfigurációkat készít. Amíg a témád ebben a mappában van, szerepel a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Ügynökkel.** Válaszd a _Vibe Studios > Téma_ lehetőséget az ügynökpanelen, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra, hogy lásd a menüt és a paneleket, majd kattints újra, hogy csak a háttérképet lásd, változtass meg magad bármilyen színt vagy háttérképet, és ha tetszik, nyomd meg a _Téma alkalmazása_ gombot. Jelöld be az _Egy teljes téma_ lehetőséget, hogy olyat kapj, amelyben minden benne van, amit egy téma tartalmazhat: világos és sötét változat, ablaksarkok, hézagok és keretek, animációk, átlátszó terminálok, menük, kurzorok és logók. Az _Ebben a témában_ megmutatja, mi van egy témában, és hozzáadja, ami hiányzik belőle, így egy egyszerű téma később tovább nőhet.
- **Kézzel.** Másold le az egyik meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` könyvtárban), majd alakítsd át kedved szerint.
- **Aetherrel.** A mellékelt Aether alkalmazással szép GUI segítségével játszhatsz a színekkel és kereshetsz háttereket, amikor új témát hozol létre. Az alkalmazásrácsból indíthatod a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amelyet át kell alakítanod, a `colors.toml`. Azt a színkészletet határozza meg, amelyből konfigurációk készülnek a következőkhöz:

- Az egész Omarchy felület (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- A Qt alkalmazások, az alkalmazásikonok, a beviteli módszer és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Több AI-eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután automatikusan világos móddal párosul minden alkalmazásnál. (Az is működik, ha egy üres, `light.mode` nevű fájlt ejtesz a témád gyökerébe.)

### Indítási és bejelentkezési képernyők

Az indításkor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő a témád `accent` színével rajzolja ki az Omarchy logót a `background` hátterére, a jelszómezőt a `foreground` színével, hibás jelszó esetén pedig a `red` színnel. Semmi extrát nem kell mellékelni hozzájuk, de egy téma megteheti: egy `splash/unlock.png` veszi át a logó helyét, egy `splash/shutdown.png` pedig a leállítási képernyő ikonjáét. Legfeljebb 320 × 200 képpontos, 16 színű pixelgrafikaként rajzold meg őket. A nagyobbakat erre a méretre zsugorítja a rendszer. A `colors.toml` mellett lévő `unlock.png` vagy `preview-unlock.png` fájlt nem használja. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Indítási hang

Egy téma hanggal is üdvözölhet, amikor bejelentkezel. Tegyél egy körülbelül két másodperces `startup.mp3`, `startup.ogg` vagy `startup.wav` fájlt a témád gyökerébe; ami két és fél másodpercnél hosszabb, azt levágja. Az indítási hangok ki vannak kapcsolva, amíg be nem kapcsolod őket a _Megjelenés > Hangok > Indítás_ alatt, ami le is játssza az aktuális téma hangját, hogy meghallgathasd. Ha újra meg akarod hallgatni, futtasd az `omarchy theme startup sound play` parancsot.

### Ikonok, kurzorok, képernyővédő és betűtípusok

Egy téma túlmutathat a színeken, és mindegyikből hozhatja a sajátját. Addig jelennek meg, amíg a témád aktív, és a következő témával visszatér, amit az emberek maguk választottak:

- Az `icons/` alkalmazásikonokat tartalmaz, [egy ikonkészlethez](39-themes.md) hasonlóan elrendezve.
- A `cursors/` egérkurzorokat tartalmaz, kurzorkészletként elrendezve.
- A `screensaver/` egy ismételten lejátszott `screensaver.mp4` fájlt, vagy egy `screensaver.frag` shadert tartalmaz, amelyet a grafikus kártya rajzol meg.
- A `fonts/` a sáv, a menük és az értesítések betűtípusait tartalmazza. A `family`, a betűtípus neve, és a `file`, annak mappában lévő fájlja választ ki egyet: a `[font]` alatt a `shell.toml` fájlban egy `colors.toml` fájllal rendelkező témánál, vagy a `[shell.font]` alatt egy `theme.toml` fájllal rendelkezőnél, amely az egész témát tartalmazza, és a `colors.toml` helyét veszi át. A terminál megtartja azt a betűtípust, amelyet az emberek választottak.

### Olyan alkalmazások témázása, amelyeket az Omarchy nem fed le

Ha olyan alkalmazást használsz, amely nem szerepel a fenti listában, magad is megtaníthatod az Omarchynak, hogyan témázza, egy sablonnal. Ejts egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa létrehozott konfigurációról neveztél el, `.tpl` kiterjesztéssel kiegészítve, és írd meg a konfigurációt a `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` és `{{ color15 }}` közötti helyőrzőkkel, valamint a paletta többi elemével. Minden alkalommal, amikor témát váltasz, a fájl újra létrejön az adott téma színeivel.

Ebben a mappában van egy részletesen kommentelt `alacritty.toml.tpl.sample`, amelyről másolhatsz. Felsorolja az összes használható változót, valamint a `_strip` és `_rgb` módosítókat azokhoz az alkalmazásokhoz, amelyek `#` nélkül vagy decimális RGB formátumban kérik a színeiket. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános gitkiszolgálóra, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menü _Megjelenés > Téma > Telepítés_ pontjában (`Super + Space`) azzal az URL-lel.

Nevezd el a repót `omarchy-[themename]-theme` néven, és a téma telepítés után helyesen, csak `[themename]` formában jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számmal vagy aláhúzással kell kezdődnie.
- A többi része betűket, számokat, valamint `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűket kisbetűssé alakítja helyetted.
- Minden mást, például szóközt, idézőjelet vagy nem angol karaktert, elutasít a telepítéskor.

Tehát az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Felvetetheted a témádat [a további témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóhoz](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Valaki témájának telepítése azt változtassa meg, hogyan néz ki az asztalod, soha ne azt, mit futtat. Ezért az Omarchy másképp kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában bármit tartalmazhat, amit csak akarsz. Ez a te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.
- **Egy más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszíti azt a néhány fájlt, amely kódot futtatna a gépeden.

Mit dob el egy telepített témából, és miért:

| Fájl | Miért dobja el |
| --- | --- |
| Bármely `.lua` fájl | A téma `hyprland.lua` fájlja olyan Lua kód, amelyet a kompozitorod bejelentkezéskor futtat |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Egy terminálkonfiguráció megnevezi azt a programot, amelyet a terminálod elindít |
| `vscode.json` | Megnevez egy telepítendő VSCode-bővítményt |

Hacsak a témának nincs `theme.toml` fájlja, minden más pontosan úgy működik továbbra is, ahogyan a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek, az előnézetek, valamint minden ikon, kurzor, képernyővédő és betűtípus megmarad. Csak az kerül újra létrehozásra a `colors.toml` alapján a gépeden, amit eldobott. Ha tehát témát terjesztesz, ne ezekre a fájlokra építsd. Tedd ugyanezt a megjelenést inkább egy `theme.toml` fájlba, és mindenkinek működni fog, aki telepíti.

Az Omarchy abból különbözteti meg a két fajtát, hogy van-e a témának saját gitrepója önmagában, amit az `omarchy theme install` hagy hátra klónozáskor.

## Egyetlen fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire átlátszóak a terminálok, az ablakok elrendezését, a hézagokat, sarkokat, árnyékokat, animációkat, címsorokat és képkereteket, a sávot, a menüt és a paneleket, az egérkurzorokat, valamint a Névjegyben szereplő logót. Ezután csak a képek ülnek mellette, és a régebbi fájlokat figyelmen kívül hagyja. A téma világos és sötét változatát is tartalmazhatja:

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

Az `omarchy theme mode light` és az `omarchy theme mode dark` paranccsal válthatsz közöttük. [Minden beállítás itt van felsorolva](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
