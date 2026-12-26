# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` könyvtárban. Szíve egyetlen színfájl, a `colors.toml`, amelyből az Omarchy hozzáillő konfigurációkat készít minden általa témázott alkalmazáshoz. Amíg a témád abban a mappában van, szerepel a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Ügynökkel.** Válaszd a _Vibe Studios > Theme_ lehetőséget az ügynökpanelen, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja ki a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra, hogy ablakok nélkül lásd a háttérképet, változtass meg bármilyen színt vagy háttérképet magad, és nyomd meg az _Apply theme_ gombot, amikor tetszik.
- **Kézzel.** Másold le az egyik meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` mappában), majd finomítsd kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással új témát hozhatsz létre egy kellemes GUI segítségével, ahol játszhatsz a színekkel és háttereket kereshetsz. Az alkalmazásrácsból indíthatod a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amelyet finomítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből konfigurációk készülnek a következőkhöz:

- A teljes Omarchy shell (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- A Qt-alkalmazások, az alkalmazásikonok, a beviteli mód és a képernyőmegosztás-választó
- A billentyűzet-háttérvilágítás
- Több AI-eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután automatikusan világos móddal párosul minden alkalmazásnál. (Az is működik, ha egy üres, `light.mode` nevű fájlt dobsz a témád gyökerébe.)

### Indítási és bejelentkezési képernyők

Az indításkor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő a témád `accent` színével rajzolja ki az Omarchy logót annak `background` hátterén, a jelszómezővel `foreground` színben, és `red` színnel rossz jelszó esetén. Ezekhez semmi extrát nem kell mellékelned, és egy téma `unlock.png` vagy `preview-unlock.png` fájlja nincs használatban. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Olyan alkalmazások témázása, amelyeket az Omarchy nem fed le

Ha olyan alkalmazást használsz, amely nincs a fenti listában, saját sablonnal megtaníthatod az Omarchyt a témázására. Dobj egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa generált konfigurációról neveztél el, plusz egy `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, a `{{ foreground }}`, a `{{ accent }}`, a `{{ red }}`, a `{{ color0 }}` és a `{{ color15 }}` közötti értékek, valamint a paletta többi része helyőrzőivel. Minden témaváltáskor a fájl újragenerálódik az adott téma színeivel.

Abban a mappában van egy teljesen kommentelt `alacritty.toml.tpl.sample`, arról másolhatsz. Felsorolja az összes használható változót, plusz a `_strip` és a `_rgb` módosítókat azoknak az alkalmazásoknak, amelyek a színeiket `#` nélkül vagy decimális RGB formában kérik. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### Témád terjesztése

Témád megosztásához tedd fel egy nyilvános git-szerverre, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menüben (`Super + Space`) az _Appearance > Theme > Install_ menüponttal, azzal az URL-lel.

Nevezd a repót `omarchy-[themename]-theme` névre, és a téma telepítés után helyesen, pusztán `[themename]` formában jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számjeggyel vagy aláhúzással kell kezdődnie.
- A többi része betűket, számjegyeket, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűket kisbetűssé alakítja helyetted.
- Minden más, például egy szóköz, egy idézőjel vagy egy nem angol karakter, telepítéskor visszautasításra kerül.

Így az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Felvetetheted a témádat [az extra témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Más témájának telepítése azt változtassa meg, hogyan néz ki az asztalod, soha ne azt, hogy mit futtat. Ezért az Omarchy másképp kezeli a kétféle témát:

- **A saját magad által írt téma** a `~/.config/omarchy/themes` mappában azt tartalmazhat, amit csak akarsz. A te géped és a te fájlod, az Omarchy pedig mindent alkalmaz belőle.
- **A más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszíti azt a néhány fájlt, amely kódot futtatna a gépeden.

Mi esik ki egy telepített témából, és miért:

| Fájl | Miért esik ki |
| --- | --- |
| Bármely `.lua` fájl | Egy téma `hyprland.lua` fájlja olyan Lua, amelyet a kompozitorod futtat bejelentkezéskor |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Egy terminálkonfiguráció nevezi meg azt a programot, amelyet a terminálod indít |
| `vscode.json` | Egy telepítendő VSCode-bővítményt nevez meg |

Minden más pontosan úgy működik továbbra is, ahogyan a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek és az előnézetek mind megmaradnak. Csak az kerül újragenerálásra a `colors.toml` alapján a gépeden, amit eldobott. Ha tehát témát terjesztesz, ne építs azokra a fájlokra.

Az Omarchy aszerint különbözteti meg a két fajtát, hogy van-e a témának saját git-repója magában, amit az `omarchy theme install` hagy hátra klónozáskor.
