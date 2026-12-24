# Saját téma készítése

Egy téma egy mappa a `~/.config/omarchy/themes` útvonalon. A szíve egyetlen színfájl, a `colors.toml`, amelyet az Omarchy minden általa témázott alkalmazáshoz illeszkedő konfigurációkká alakít. Amíg a témád abban a mappában van, szerepel a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Ügynökkel.** Válaszd a _Készíts valami menőt > Téma_ lehetőséget az ügynökpanelen, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja ki a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra, hogy ablakok nélkül lásd a háttérképet, változtass meg bármilyen színt vagy háttérképet magad, és nyomd meg a _Téma alkalmazása_ gombot, amikor tetszik.
- **Kézzel.** Másolj le egy meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` mappában), majd alakítsd kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással egy kedves GUI segítségével hozhatsz létre új témát, ahol játszhatsz a színekkel és kereshetsz háttereket. Indítsd el az alkalmazásrácsból a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amelyet módosítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből konfigurációk generálódnak a következőkhöz:

- A teljes Omarchy felület (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- A Qt-alkalmazások, az alkalmazásikonok, a beviteli módszer és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Több AI-eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután minden alkalmazáshoz automatikusan a világos mód párosul. (Az is működik, ha egy üres, `light.mode` nevű fájlt dobsz a témád gyökerébe.)

### Indítási és bejelentkezési képernyők

Az indításkor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő a témád `accent` színével rajzolja ki az Omarchy logót a `background` színére, a jelszómező a `foreground` színt használja, a `red` pedig a rossz jelszóhoz tartozik. Nem kell hozzájuk semmi extrát mellékelned, és a téma `unlock.png` vagy `preview-unlock.png` fájlja nincs használatban. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Olyan alkalmazások témázása, amelyeket az Omarchy nem fed le

Ha olyan alkalmazást használsz, amely nem szerepel a fenti listában, sablonnal magad is megtaníthatod az Omarchyt a témázására. Dobj egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa generált konfigurációról nevezz el, egy `.tpl` kiterjesztéssel kiegészítve, és írd meg a konfigurációt a `{{ background }}`, a `{{ foreground }}`, az `{{ accent }}`, a `{{ red }}`, a `{{ color0 }}` és a `{{ color15 }}` közötti helyőrzők, valamint a paletta többi része segítségével. Minden témaváltáskor a fájl újragenerálódik az adott téma színeivel.

Van egy teljesen kommentált `alacritty.toml.tpl.sample` fájl abban a mappában, amelyből másolhatsz. Felsorolja minden használható változót, valamint a `_strip` és a `_rgb` módosítókat azokhoz az alkalmazásokhoz, amelyek a színeiket `#` nélkül vagy decimális RGB formátumban kérik. A sablonjaid elsőbbséget élveznek az Omarchy saját sablonjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános gitkiszolgálóra, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menü _Telepítés > Stílus > Téma_ pontjában (`Super + Space`) azzal az URL-lel.

Nevezd el a repót `omarchy-[themename]-theme` formátumban, és a téma a telepítés után helyesen, pusztán `[themename]` néven jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számmal vagy aláhúzással kell kezdődnie.
- A többi része betűket, számokat, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűket a rendszer kisbetűssé alakítja helyetted.
- Minden más, például szóköz, idézőjel vagy nem angol karakter, elutasításra kerül telepítéskor.

Tehát az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Felvetetheted a témádat [az extra témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Valaki más témájának telepítése azt változtathatja meg, hogyan néz ki az asztalod, sosem azt, hogy mit futtat. Ezért az Omarchy másként kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában azt tartalmazhat, amit csak szeretnél. Ez a te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.
- **Egy valaki más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszíti azt a maroknyi fájlt, amely kódot futtatna a gépeden.

Mi kerül eldobásra egy telepített témából, és miért:

| Fájl | Miért kerül eldobásra |
| --- | --- |
| Bármely `.lua` fájl | A téma `hyprland.lua` fájlja olyan Lua, amelyet a kompozitorod bejelentkezéskor futtat |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Egy terminálkonfiguráció megnevezi azt a programot, amelyet a terminálod indít |
| `vscode.json` | Megnevez egy telepítendő VSCode-bővítményt |

Minden más pontosan úgy működik továbbra is, ahogyan a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek és az előnézetek mind megmaradnak. Csak az kerül újragenerálásra a `colors.toml` alapján a gépeden, amit a rendszer eldobott. Ha tehát témát terjesztesz, ne ezekre a fájlokra építsd.

Az Omarchy aszerint különbözteti meg a két fajtát, hogy a témának van-e saját gitrepója magán belül, amit az `omarchy theme install` hagy hátra klónozáskor.
