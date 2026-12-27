# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` könyvtárban. A lelke egyetlen színfájl, a `colors.toml`, amelyből az Omarchy összeillő konfigurációkat készít minden általa témázott apphoz. Amíg a témád abban a mappában van, megjelenik a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Egy ügynökkel.** Válaszd a _Vibe Studios > Theme_ pontot az ügynökök paneljén, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra a menü és a panelek megtekintéséhez, majd újra, hogy csak a háttérképet lásd, változtass meg bármilyen színt vagy háttérképet magad, és ha tetszik, nyomd meg az _Apply theme_ gombot. Jelöld be az _A full theme_ lehetőséget, ha olyan témát szeretnél, amelyben minden benne van, amit egy téma tartalmazhat: világos és sötét mód, az ablakok sarkai, a hézagok és szegélyek, az animációk, az átlátszó terminálok, a menük, a kurzorok és a logók. Az _In this theme_ megmutatja, mi van egy témában, és hozzáadja, ami hiányzik belőle, így egy egyszerű téma később tovább bővülhet.
- **Kézzel.** Másolj le egy meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` mappában), aztán finomhangold kedvedre.
- **Az Aetherrel.** A mellékelt Aether alkalmazással egy kedves GUI segítségével hozhatsz létre új témát, ahol játszhatsz a színekkel és háttereket kereshetsz. Indítsd el az alkalmazásrácsból a `Super + Alt + Space` billentyűkkel.

### Mit témáz a colors.toml

A fő fájl, amelyet finomhangolnod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből a következőkhöz készülnek konfigurációk:

- Az egész Omarchy felület (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- A Qt appok, az appikonok, a beviteli mód és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Számos AI eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értékét a `colors.toml` fájlod tetején. Akkor automatikusan a világos móddal lesz párosítva minden appnál. (Az is működik, ha egy üres, `light.mode` nevű fájlt dobsz a témád gyökerébe.)

### Rendszerindítási és bejelentkezési képernyők

A rendszerindításkor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő az Omarchy logót a témád `accent` színével rajzolja ki a `background` háttérre, a jelszómezőt a `foreground` színnel, hibás jelszó esetén pedig a `red` színnel. Ezekhez semmi extrát nem kell mellékelni, és a téma `unlock.png` vagy `preview-unlock.png` fájlja nem kerül felhasználásra. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Indulási hang

Egy téma hanggal is köszönthet bejelentkezéskor. Adj hozzá egy körülbelül két másodperces `startup.mp3`, `startup.ogg` vagy `startup.wav` fájlt a témád gyökeréhez; ami két és fél másodpercnél hosszabb, le lesz vágva. Az indulási hangok ki vannak kapcsolva, amíg be nem kapcsolod őket az _Appearance > Sounds > Startup_ alatt, ahol az aktuális téma hangja is lejátszható, hogy meghallgathasd. Ha újra meg szeretnéd hallgatni, futtasd az `omarchy theme startup sound play` parancsot.

### Ikonok, kurzorok, képernyővédő és betűtípusok

Egy téma túlmehet a színeken, és mindegyikből hozhatja a sajátját. Ezek addig látszanak, amíg a témád aktív, és amit az emberek maguk választottak, a következő témával visszajön:

- Az `icons/` appikonokat tartalmaz, [egy ikoncsomag](39-themes.md) elrendezése szerint.
- A `cursors/` egérkurzorokat tartalmaz, egy kurzorcsomag elrendezése szerint.
- A `screensaver/` egy végtelenítve játszott `screensaver.mp4` fájlt, vagy egy `screensaver.frag` shadert tartalmaz, amelyet a grafikus kártya rajzol ki.
- A `fonts/` a sávhoz, a menükhöz és az értesítésekhez használt betűtípusokat tartalmaz. A `family`, a betűtípus neve, és a `file`, a mappában lévő fájlja választ ki egyet: `colors.toml` fájllal rendelkező téma esetén a `shell.toml` fájl `[font]` szakasza alatt, vagy `theme.toml` fájllal rendelkező téma esetén a `[shell.font]` szakasz alatt, amely az egész témát tartalmazza, és a `colors.toml` helyét veszi át. A terminál megtartja az emberek által választott betűtípust.

### Olyan appok témázása, amelyeket az Omarchy nem fed le

Ha olyan appot használsz, amely nem szerepel a fenti listában, magad is megtaníthatod az Omarchyt a témázására egy sablonnal. Dobj egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa generált konfigurációról nevezz el, plusz egy `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` - `{{ color15 }}` és a paletta többi eleme helyőrzőként való használatával. Minden témaváltáskor a fájl újra generálódik az adott téma színeivel.

Ebben a mappában található egy teljesen kommentezett `alacritty.toml.tpl.sample`, amelyből másolhatsz. Felsorolja minden használható változót, plusz a `_strip` és `_rgb` módosítókat azokhoz az appokhoz, amelyek a színeiket `#` nélkül, vagy decimális RGB formában szeretnék megkapni. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezt arra is használhatod, hogy felülírd, hogyan kap témát egy beépített app.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános git szerverre, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menü (_Super + Space_) _Appearance > Theme > Install_ pontjával, azzal az URL-lel.

Nevezd a repót `omarchy-[themename]-theme` névre, és a téma telepítés után helyesen, egyszerűen `[themename]` formában jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számjeggyel vagy aláhúzással kell kezdődnie.
- A többi része betűket, számjegyeket, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűket kisbetűssé alakítjuk helyetted.
- Minden más, például szóköz, idézőjel vagy nem angol karakter, elutasításra kerül telepítéskor.

Így az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Felvetetheted a témádat [a további témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Valaki más témájának telepítése azt változtassa meg, hogyan néz ki az asztalod, sosem azt, hogy mit futtat. Ezért az Omarchy másképp kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában bármit tartalmazhat, amit csak szeretnél. Ez a te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.
- **Egy valaki más repójából telepített téma** az `omarchy theme install` segítségével mindent megtart, ami szín, és elveszíti azt a maroknyi fájlt, amely kódot futtatna a gépeden.

Mi kerül eldobásra egy telepített témából, és miért:

| Fájl | Miért kerül eldobásra |
| --- | --- |
| Bármilyen `.lua` fájl | A téma `hyprland.lua` fájlja olyan Lua, amelyet a kompozitorod bejelentkezéskor futtat |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Egy terminálkonfiguráció megnevezi azt a programot, amelyet a terminálod indít |
| `vscode.json` | Egy telepítendő VSCode kiterjesztést nevez meg |

Hacsak a témának nincs `theme.toml` fájlja, minden más pontosan úgy működik továbbra is, ahogy a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek, az előnézetek, valamint minden ikon, kurzor, képernyővédő és betűtípus megmarad. Csak az kerül újragenerálásra a gépeden a `colors.toml` alapján, amit eldobtunk. Tehát ha témát terjesztesz, ne ezekre a fájlokra építsd. Tedd ugyanazt a megjelenést inkább egy `theme.toml` fájlba, és mindenkinek működni fog, aki telepíti.

Az Omarchy aszerint különbözteti meg a két fajtát, hogy a témának van-e saját git repója magán belül, amit az `omarchy theme install` hagy hátra klónozáskor.

## Egyetlen fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire átlátszóak a terminálok, az ablakok elrendezését, a hézagokat, a sarkokat, az árnyékokat és az animációkat, a sávot, a menüt és a paneleket, az egérkurzorokat, valamint az About logóját. Akkor csak a képek ülnek mellette, és a régebbi fájlok figyelmen kívül maradnak. A téma világos és sötét változatát is tartalmazhatja:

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

Válts közöttük az `omarchy theme mode light` és az `omarchy theme mode dark` parancsokkal. [Minden beállítás itt fel van sorolva](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
