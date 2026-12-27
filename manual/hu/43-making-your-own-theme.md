# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` könyvtárban. A szíve egyetlen színfájl, a `colors.toml`, amelyből az Omarchy hozzáillő konfigurációkat készít minden általa témázott apphoz. Amíg a témád ebben a mappában van, megjelenik a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Ügynökkel.** Válaszd a _Vibe Studios > Theme_ lehetőséget az ügynökök paneljén, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra, ha ablakok nélkül akarod látni a háttérképet, változtass meg bármilyen színt vagy háttérképet magad, és nyomd meg az _Téma alkalmazása_ gombot, amikor tetszik.
- **Kézzel.** Másold le az egyik meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` mappában), majd alakítsd kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással új témát hozhatsz létre egy kedves GUI segítségével, amelyen játszhatsz a színekkel és kereshetsz háttereket. Az appok rácsából indíthatod a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amelyet módosítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből konfigurációk készülnek a következőkhöz:

- A teljes Omarchy-felület (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- A Qt appok, az appikonok, a beviteli módszer és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Számos AI eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután automatikusan a világos móddal lesz párosítva az összes appnál. (Az is működik, ha egy üres, `light.mode` nevű fájlt teszel a témád gyökerébe.)

### Indító- és bejelentkező képernyő

A rendszerindításkor a meghajtó jelszavát kérő képernyő és a bejelentkező képernyő az Omarchy logót a témád `accent` színével rajzolja ki annak `background` hátterén, a jelszómező pedig a `foreground` színt, hibás jelszó esetén pedig a `red` színt használja. Ezekhez semmi extrát nem kell mellékelned, és a téma `unlock.png` vagy `preview-unlock.png` fájlja nincs használatban. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Indítási hang

Egy téma hanggal is üdvözölhet bejelentkezéskor. Tegyél egy körülbelül két másodperces `startup.mp3`, `startup.ogg` vagy `startup.wav` fájlt a témád gyökerébe; két és fél másodperc után minden le lesz vágva. Az indítási hangok ki vannak kapcsolva, amíg be nem kapcsolod őket a _Megjelenés > Hangok > Indítás_ alatt, ahol az aktuális téma hangja is lejátszódik, hogy meghallgathasd. Ha újra hallani akarod, futtasd az `omarchy theme startup sound play` parancsot.

### Olyan appok témázása, amelyeket az Omarchy nem fed le

Ha olyan appot használsz, amely nem szerepel a fenti listában, magad is megtaníthatod az Omarchyt a témázására egy sablonnal. Tegyél egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa generált konfigurációról neveztél el, `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` – `{{ color15 }}` és a paletta többi része helyőrzőkkel. Minden témaváltáskor a fájl újra létrejön az adott téma színeivel.

Ebben a mappában van egy teljesen kommentált `alacritty.toml.tpl.sample`, amelyről másolhatsz. Felsorol minden használható változót, valamint a `_strip` és `_rgb` módosítókat azokhoz az appokhoz, amelyek a színeiket `#` nélkül vagy decimális RGB formában kérik. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített app.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános gitkiszolgálóra, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menü (_Super + Space_) _Megjelenés > Téma > Telepítés_ pontjában, azzal az URL-lel.

Nevezd a repót `omarchy-[themename]-theme` néven, és a téma a telepítés után helyesen, csak `[themename]` néven jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számjeggyel vagy aláhúzással kell kezdődnie.
- A többi része betűket, számjegyeket, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűk kisbetűssé alakulnak helyetted.
- Minden más, például szóköz, idézőjel vagy nem angol karakter, el lesz utasítva telepítéskor.

Így az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Felvetetheted a témádat [a további témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Ha telepíted valaki témáját, az azt változtassa meg, hogyan néz ki az asztalod, soha ne azt, hogy mit futtat. Ezért az Omarchy eltérően kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában bármit tartalmazhat, amit csak szeretnél. A te géped és a te fájlod, és az Omarchy az egészet alkalmazza.
- **Egy valaki más repójából telepített téma** az `omarchy theme install` segítségével mindent megtart, ami szín, és elveszíti azt a néhány fájlt, amely kódot futtatna a gépeden.

Mi kerül ki egy telepített témából, és miért:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Ha a témának nincs `theme.toml` fájlja, minden más továbbra is pontosan úgy működik, ahogyan a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek és az előnézetek mind megmaradnak. Csak az kerül újragenerálásra a gépeden a `colors.toml` alapján, ami kimaradt. Ha tehát témát terjesztesz, ne ezekre a fájlokra építsd. Tedd ugyanezt a megjelenést inkább egy `theme.toml` fájlba, és mindenkinél működni fog, aki telepíti.

Az Omarchy aszerint különbözteti meg a két fajtát, hogy van-e a témának saját gitrepója önmagában, amit az `omarchy theme install` hagy hátra klónozáskor.

## Egy fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire átlátszóak a terminálok, az ablakok elrendezését, a hézagokat, a sarkokat, az árnyékokat és az animációkat, a sávot, a menüt és a paneleket, az egérkurzorokat, valamint a Névjegyben lévő logót. Ezután csak a képek ülnek mellette, a régebbi fájlok pedig figyelmen kívül maradnak. Egy téma világos és sötét változatát is tartalmazhatja:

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
