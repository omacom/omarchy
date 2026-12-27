# Saját téma készítése

Egy téma egy mappa a `~/.config/omarchy/themes` helyen. A szíve egyetlen színfájl, a `colors.toml`, amelyből az Omarchy minden általa témázott alkalmazáshoz hozzá illő konfigurációkat készít. Amíg a témád abban a mappában van, megjelenik a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Ügynökkel.** Válaszd a _Vibe Studios > Theme_ lehetőséget az ügynökök paneljén, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra, hogy ablakok nélkül lásd a háttérképet, változtass meg bármilyen színt vagy háttérképet magad, és nyomd meg az _Apply theme_ gombot, amikor tetszik.
- **Kézzel.** Másolj le egy meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` mappában), aztán finomítsd kedvedre.
- **Az Aetherrel.** A mellékelt Aether alkalmazással egy kedves GUI segítségével hozhatsz létre új témát, ahol játszhatsz a színekkel és kereshetsz háttereket. Indítsd el az alkalmazások rácsából a `Super + Alt + Space` billentyűkkel.

### Mit témáz a colors.toml

A fő fájl, amelyet finomítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből konfigurációk készülnek a következőkhöz:

- A teljes Omarchy shell (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- Neovim, Helix, VSCode és Obsidian
- Qt alkalmazások, az alkalmazásikonok, a beviteli módszer és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Több AI eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután automatikusan világos móddal párosul az összes alkalmazáshoz. (Az is működik, ha egy üres, `light.mode` nevű fájlt dobsz a témád gyökerébe.)

### Indítási és bejelentkezési képernyők

A meghajtó jelszavát indításkor kérő képernyő és a bejelentkezési képernyő az Omarchy logót a témád `accent` színével rajzolja ki a `background` hátterén, a jelszómezőt a `foreground` színnel, a rossz jelszóhoz pedig a `red` színt használja. Semmi extrát nem kell mellékelni hozzájuk, és a téma `unlock.png` vagy `preview-unlock.png` fájlját nem használja a rendszer. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Olyan alkalmazások témázása, amelyeket az Omarchy nem fed le

Ha olyan alkalmazást használsz, amely nem szerepel a fenti listán, sablonnal magad is megtaníthatod az Omarchyt a témázására. Dobj egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa generált konfigurációról nevezz el, plusz egy `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, a `{{ foreground }}`, a `{{ accent }}`, a `{{ red }}`, a `{{ color0 }}` és `{{ color15 }}` közötti helyőrzőkkel, valamint a paletta többi részével helyőrzőkként. Minden témaváltáskor a fájl újra elkészül az adott téma színeivel.

Abban a mappában találsz egy teljesen kommentelt `alacritty.toml.tpl.sample` fájlt, amelyről másolhatsz. Felsorol minden használható változót, plusz a `_strip` és `_rgb` módosítókat azokhoz az alkalmazásokhoz, amelyek a színeiket a `#` nélkül vagy decimális RGB formában kérik. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### Témád terjesztése

Ha meg akarod osztani a témádat, tedd fel egy nyilvános git kiszolgálóra, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menü (`Super + Space`) _Appearance > Theme > Install_ pontjával, azzal az URL-lel.

Nevezd el a repót `omarchy-[themename]-theme` névre, és a téma helyesen, csak `[themename]` formában jelenik meg a témaválasztó menüben a telepítés után. Ez a `[themename]` lesz a téma könyvtárneve, így szabályok vonatkoznak rá:

- Betűvel, számjeggyel vagy aláhúzással kell kezdődnie.
- A többi rész betűket, számjegyeket, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűket kisbetűvé alakítja neked.
- Minden más, például egy szóköz, egy idézőjel vagy egy nem angol karakter, elutasításra kerül telepítéskor.

Így az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Felvetetheted a témádat [az extra témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Ha telepíted valaki témáját, annak azt kell megváltoztatnia, hogyan néz ki az asztalod, sosem azt, hogy mit futtat. Ezért az Omarchy másként kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában bármit tartalmazhat, amit csak akarsz. Ez a te géped és a te fájlod, és az Omarchy az egészet alkalmazza.
- **Egy más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszíti azt a néhány fájlt, amely kódot futtatna a gépeden.

Mi esik ki egy telepített témából, és miért:

| Fájl | Miért esik ki |
| --- | --- |
| Bármely `.lua` fájl | A téma `hyprland.lua` fájlja olyan Lua, amelyet a kompozitorod bejelentkezéskor futtat |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Egy terminálkonfiguráció megnevezi a programot, amelyet a terminálod elindít |
| `vscode.json` | Egy telepítendő VSCode bővítményt nevez meg |

Hacsak a témának nincs `theme.toml` fájlja, minden más pontosan úgy működik tovább, ahogyan a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek és az előnézetek mind megmaradnak. Csak az, ami kiesett, készül újra a `colors.toml` alapján a gépeden. Tehát ha témát terjesztesz, ne építs azokra a fájlokra. Tedd ugyanezt a megjelenést inkább egy `theme.toml` fájlba, és mindenkinél működni fog, aki telepíti.

Az Omarchy abból különbözteti meg a két fajtát, hogy van-e a témának saját git repója magában, amit az `omarchy theme install` hagy hátra klónozáskor.

## Egy fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire átlátszóak a terminálok, az ablakok elrendezését, a réseket, a sarkokat, az árnyékokat és az animációkat, a sávot, a menüt és a paneleket, az egérkurzorokat, valamint a Névjegyben szereplő logót. Ezután csak a képek ülnek mellette, és a régebbi fájlokat figyelmen kívül hagyja a rendszer. A téma világos és sötét változatát is tartalmazhatja:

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
