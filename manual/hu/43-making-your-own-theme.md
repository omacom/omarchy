# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` helyen. A szíve egyetlen színeket tartalmazó fájl, a `colors.toml`, amelyből az Omarchy illeszkedő konfigurációkat készít minden alkalmazáshoz, amelyet témáz. Amíg a témád abban a mappában van, megjelenik a témaválasztó menüben.

Kétféleképpen készíthetsz egyet:

- **Kézzel.** Másolj le egy meglévő témát alapként (nézz körül az `/usr/share/omarchy/themes` helyen), aztán finomhangold kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással egy kedves GUI felületén játszhatsz a színekkel és kereshetsz háttereket új téma készítéséhez. Az alkalmazásrácsról indíthatod a `Super + Alt + Space` lenyomásával.

### Mit témáz a colors.toml

A fő fájl, amelyet finomhangolnod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből konfigurációk készülnek a következőkhöz:

- A teljes Omarchy felület (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- A Qt alkalmazások, az alkalmazásikonok, a beviteli módszer és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Több AI eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Akkor automatikusan világos móddal lesz párosítva minden alkalmazásnál. (Az is működik, ha egy `light.mode` nevű üres fájlt teszel a témád gyökerébe.)

### Indítási és bejelentkezési képernyők

Az indításkor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő a témád `accent` színével, a `background` színére rajzolja ki az Omarchy logót, a jelszómező pedig a `foreground` színében, hibás jelszó esetén pedig a `red` színében jelenik meg. Ehhez semmi extrát nem kell mellékelni, és a téma `unlock.png` vagy `preview-unlock.png` fájlját nem használja. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő bármilyen témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Olyan alkalmazások témázása, amelyeket az Omarchy nem fed le

Ha olyan alkalmazást használsz, amely nem szerepel a fenti listában, sablonnal magad is megtaníthatod az Omarchynak a témázására. Tegyél egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa előállított konfigurációról nevezz el, plusz egy `.tpl` kiterjesztést adj hozzá, és írd meg a konfigurációt a `{{ background }}`, a `{{ foreground }}`, az `{{ accent }}`, a `{{ red }}`, a `{{ color0 }}` és a `{{ color15 }}` közötti helyőrzők, valamint a paletta többi eleme segítségével. Minden témaváltáskor a fájl újra elkészül az adott téma színeivel.

Van abban a mappában egy teljesen kommentekkel ellátott `alacritty.toml.tpl.sample`, amelyről másolhatsz. Felsorolja minden használható változót, valamint az `_strip` és `_rgb` módosítókat azokhoz az alkalmazásokhoz, amelyek `#` nélkül vagy decimális RGB formátumban kérik a színeiket. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános git szerverre, például a GitHubra. Akkor az emberek telepíthetik az Omarchy menüben (`Super + Space`) az _Install > Style > Theme_ menüponton keresztül azzal az URL-lel.

Nevezd el a repót `omarchy-[themename]-theme` néven, és a téma telepítés után helyesen, csak `[themename]` formában jelenik meg a témaválasztó menüben. Az a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számjeggyel vagy aláhúzással kell kezdődnie.
- A többi rész betűket, számjegyeket, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűket kisbetűssé alakítjuk helyetted.
- Minden más, például szóköz, idézőjel vagy nem angol karakter, elutasításra kerül a telepítéskor.

Tehát az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Felvetetheted a témádat [a további témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóhoz](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Valaki más témájának telepítése azt változtathatja meg, hogyan néz ki az asztalod, azt soha, hogy mi fut rajta. Ezért az Omarchy másként kezeli a kétféle témát:

- **A magad által írt téma** a `~/.config/omarchy/themes` mappában bármit tartalmazhat, amit csak szeretnél. Ez a te géped és a te fájlod, és az Omarchy mindezt alkalmazza.
- **A más repójából telepített téma** az `omarchy theme install` paranccsal minden színt megtart, és elveszíti azt a néhány fájlt, amely kódot futtatna a gépeden.

Mi kerül eldobásra egy telepített témából, és miért:

| File | Why it's dropped |
| --- | --- |
| Bármely `.lua` fájl | Egy téma `hyprland.lua` fájlja olyan Lua, amelyet a kompozitorod bejelentkezéskor futtat |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Egy terminálkonfiguráció megnevezi azt a programot, amelyet a terminálod indít |
| `vscode.json` | Megnevez egy telepítendő VSCode kiterjesztést |

Minden más pontosan úgy működik továbbra is, ahogyan a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek és az előnézetek mind megmaradnak. Csak az, ami el lett dobva, készül újra a `colors.toml` alapján a te gépeden. Tehát ha témát terjesztesz, ne építsd azokra a fájlokra.

Az Omarchy aszerint különbözteti meg a két fajtát, hogy van-e a témának saját git repója önmagán belül, amit az `omarchy theme install` hagy maga után, amikor klónoz.
