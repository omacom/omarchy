# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` könyvtárban. A szíve egyetlen színeket tartalmazó fájl, a `colors.toml`, amelyből az Omarchy minden általa témázott alkalmazáshoz hozzá illő konfigurációkat készít. Amíg a témád ebben a mappában van, szerepel a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Egy ügynökkel.** Válaszd a _Vibe Studios > Téma_ lehetőséget az ügynökpanelen, nyisd meg a Theme Studiót az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra a menü és a panelek megtekintéséhez, majd kattints újra, hogy csak a háttérképet lásd, módosíts bármilyen színt vagy háttérképet saját magad, és ha tetszik, nyomd meg a _Téma alkalmazása_ gombot. Jelöld be a _Teljes téma_ lehetőséget, hogy olyat kapj, amely mindent tartalmaz, amit egy téma tartalmazhat: világos és sötét módot, ablaksarkokat, réseket és szegélyeket, animációkat, áttetsző terminálokat, menüket, kurzorokat és logókat. Az _Ebben a témában_ megmutatja, mi van egy témában, és hozzáadja, ami hiányzik belőle, így egy egyszerű téma később is bővülhet.
- **Kézzel.** Másolj le egy meglévő témát alapként (nézz körül az `/usr/share/omarchy/themes` könyvtárban), majd alakítsd kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással egy kedves GUI segítségével hozhatsz létre új témát, ahol játszhatsz a színekkel és háttereket kereshetsz. Indítsd el az alkalmazásrácsból a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amelyet módosítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből konfigurációk készülnek a következőkhöz:

- Az egész Omarchy felület (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- A Qt alkalmazások, az alkalmazásikonok, a beviteli módszer és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Számos AI eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután automatikusan világos móddal párosul minden alkalmazáshoz. (Az is működik, ha egy üres, `light.mode` nevű fájlt teszel a témád gyökerébe.)

### Indítási és bejelentkezési képernyők

Az indításkor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő az Omarchy logót a témád `accent` színével rajzolja ki annak `background` hátterére, a jelszómezőt a `foreground` színnel, hibás jelszó esetén pedig a `red` színnel. Ezekhez semmi extrát nem kell mellékelni, de egy téma megteheti: egy `splash/unlock.png` léphet a logó helyébe, egy `splash/shutdown.png` pedig a leállítási képernyő ikonjának helyébe. Rajzold meg őket pixelgrafikaként, legfeljebb 320 x 200 pixeles méretben és 16 színnel. A nagyobbakat erre a méretre zsugorítja. A `colors.toml` mellett elhelyezett `unlock.png` vagy `preview-unlock.png` nincs használatban. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Indítási hang

Egy téma hanggal is köszönthet bejelentkezéskor. Adj hozzá egy körülbelül két másodperces `startup.mp3`, `startup.ogg` vagy `startup.wav` fájlt a témád gyökeréhez; ami két és fél másodpercnél hosszabb, azt levágja. Az indítási hangok ki vannak kapcsolva, amíg be nem kapcsolod őket a _Megjelenés > Hangok > Indítás_ alatt, ahol az aktuális téma hangja is lejátszódik, így meghallgathatod. Az ismételt meghallgatáshoz futtasd az `omarchy theme startup sound play` parancsot.

### Ikonok, kurzorok, képernyővédő és betűtípusok

Egy téma túlmehet a színeken, és mindegyikből hozhatja a sajátját. Ezek addig látszanak, amíg a témád aktív, és amit az emberek maguk választottak ki, az a következő témával visszakerül:

- Az `icons/` az alkalmazásikonokat tartalmazza, [egy ikonkészlethez](39-themes.md) hasonló elrendezésben.
- A `cursors/` az egérkurzorokat tartalmazza, egy kurzorkészlethez hasonló elrendezésben.
- A `screensaver/` egy végtelenítve játszott `screensaver.mp4` fájlt, vagy egy `screensaver.frag` shadert tartalmaz, amelyet a grafikus kártya rajzol ki.
- A `fonts/` a sávhoz, a menükhöz és az értesítésekhez használt betűtípusokat tartalmazza. A `family`, a betűtípus neve, és a `file`, a mappában lévő fájlja választ ki egyet: a `[font]` alatt a `shell.toml` fájlban egy `colors.toml` fájllal rendelkező téma esetén, vagy a `[shell.font]` alatt egy `theme.toml` fájllal rendelkező téma esetén, amely az egész témát tartalmazza, és a `colors.toml` helyébe lép. A terminál megtartja az emberek által kiválasztott betűtípust, kivéve, ha egy `theme.toml` tartalmaz egy `font` értéket a `[terminal]` alatt.

### Olyan alkalmazások témázása, amelyekre az Omarchy nem terjed ki

Ha olyan alkalmazást használsz, amely nem szerepel a fenti listában, saját magad is megtaníthatod az Omarchyt a témázására egy sablonnal. Tegyél egy fájlt a `~/.config/omarchy/themed/` könyvtárba, amelyet az általa generált konfigurációról neveztél el, kiegészítve egy `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` – `{{ color15 }}` és a paletta többi része helyőrzőként való használatával. Minden témaváltáskor a fájl újra generálódik az adott téma színeivel.

Ebben a mappában található egy teljesen kommentezett `alacritty.toml.tpl.sample`, amelyről másolhatsz. Felsorolja minden használható változót, valamint a `_strip` és `_rgb` módosítókat azokhoz az alkalmazásokhoz, amelyek a színeiket a `#` nélkül vagy decimális RGB formában kérik. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános git szerverre, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menüben (`Super + Space`) a _Megjelenés > Téma > Telepítés_ lehetőséggel, azzal az URL-lel.

Nevezd el a repót `omarchy-[themename]-theme` néven, és a téma telepítés után helyesen, csak `[themename]` néven jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számmal vagy aláhúzással kell kezdődnie.
- A többi része betűket, számokat, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűket kisbetűssé alakítja helyetted.
- Minden más, például szóköz, idézőjel vagy nem angol karakter visszautasításra kerül telepítéskor.

Így az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

A témádat felvetetheted [az extra témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Valaki témájának telepítése azt változtassa meg, hogyan néz ki az asztalod, soha ne azt, mit futtat. Ezért az Omarchy másképp kezeli a kétféle témát:

- **Egy saját magad által írt téma** a `~/.config/omarchy/themes` könyvtárban bármit tartalmazhat, amit szeretnél. Ez a te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.
- **Egy valaki más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszíti azt a maroknyi fájlt, amely kódot futtatna a gépeden.

Mi marad ki egy telepített témából, és miért:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Hacsak a témának nincs `theme.toml` fájlja, minden más pontosan úgy működik továbbra is, ahogyan a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek, az előnézetek, valamint minden ikon, kurzor, képernyővédő és betűtípus megmarad. Csak az, ami kimaradt, generálódik újra a `colors.toml` alapján a te gépeden. Ha tehát témát terjesztesz, ne ezekre a fájlokra építsd. Tedd ugyanazt a megjelenést inkább egy `theme.toml` fájlba, és mindenkinél működni fog, aki telepíti.

Az Omarchy aszerint különbözteti meg a két fajtát, hogy a témának van-e saját git repója magában, amit az `omarchy theme install` hagy hátra klónozáskor.

## Egyetlen fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire áttetszők a terminálok, az ablakok elrendezését, a réseket, sarkokat, árnyékokat, animációkat, címsorokat és képkereteket, a sávot, a menüt és a paneleket, az egérkurzorokat, valamint a logót a Névjegyben. Elrendezheti a sávot, a dockot és az asztalon lévő ikonokat is, a sajátjaid pedig visszakerülnek, amikor másik témára váltasz. Ezután már csak a képek ülnek mellette, a régebbi fájlok pedig figyelmen kívül maradnak. A téma világos és sötét változatát is tartalmazhatja:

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
