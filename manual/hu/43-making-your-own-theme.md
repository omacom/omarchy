# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` könyvtárban. A szíve egyetlen színfájl, a `colors.toml`, amelyből az Omarchy minden általa témázott alkalmazáshoz elkészíti a hozzá illő konfigurációkat. Amíg a témád ebben a mappában van, szerepel a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Ügynökkel.** Válaszd az _Vibe Studios > Theme_ lehetőséget az ügynökök panelen, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra a menü és a panelek megtekintéséhez, majd ismét, hogy csak a háttérképet lásd, változtass meg bármilyen színt vagy háttérképet magad, és ha tetszik, nyomd meg az _Apply theme_ gombot. Jelöld be az _A full theme_ lehetőséget, hogy olyat kapj, amely mindent tartalmaz, amit egy téma tartalmazhat: világos és sötét módot, ablaksarkokat, réseket és szegélyeket, animációkat, átlátszó terminálokat, menüket, kurzorokat és logókat. Az _In this theme_ megmutatja, mit tartalmaz egy téma, és hozzáadja, ami hiányzik belőle, így egy egyszerű téma később is bővülhet.
- **Kézzel.** Másolj le egy meglévő témát alapként (nézd meg a `/usr/share/omarchy/themes` mappát), majd alakítsd kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással egy kedves grafikus felületen játszhatsz a színekkel és kereshetsz háttereket új téma készítéséhez. Indítsd el az alkalmazásrácsból a `Super + Alt + Space` billentyűkombinációval.

### Amit a colors.toml témáz

A fő fájl, amelyet módosítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből a következők konfigurációi készülnek:

- Az Omarchy teljes felülete (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- A Qt alkalmazások, az alkalmazásikonok, a beviteli mód és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Számos AI eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután automatikusan minden alkalmazáshoz a világos móddal lesz párosítva. (Az is működik, ha egy `light.mode` nevű üres fájlt teszel a témád gyökerébe.)

### Indítási és bejelentkezési képernyők

Az indításkor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő az Omarchy logót a témád `accent` színével rajzolja ki annak `background` hátterén, a jelszómezőt pedig a `foreground` színével, hibás jelszó esetén pedig a `red` színnel. Semmi extrát nem kell hozzájuk mellékelni, de egy téma képes rá: egy `splash/unlock.png` lép a logó helyébe, egy `splash/shutdown.png` pedig a leállítási képernyő ikonjának helyébe. A legfeljebb 320-szor 200 pixeles kis képeket pixelgrafikaként kezeli a rendszer, és egész lépésekben nagyítja ki; a nagyobb képek simán, teljes felbontásban jelennek meg (feloldáshoz legfeljebb 1920-szor 1200, leállításhoz 960-szor 540). Ha mozgatni szeretnéd valamelyiket, tedd mellé a következő képkockáit `unlock-2.png`, `unlock-3.png` és így tovább (vagy `shutdown-2.png`) néven, legfeljebb 16 azonos méretű képig: a feloldási kép addig játszódik, amíg a meghajtó feloldódik, a leállítási kép pedig addig, amíg a gép ki nem kapcsol. A `colors.toml` mellett lévő `unlock.png` vagy `preview-unlock.png` nem kerül felhasználásra. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Indítási hang

Egy téma hanggal is üdvözölhet bejelentkezéskor. Adj hozzá egy körülbelül két másodperces `startup.mp3`, `startup.ogg` vagy `startup.wav` fájlt a témád gyökeréhez; ami két és fél másodpercnél hosszabb, az le lesz vágva. Az indítási hangok ki vannak kapcsolva, amíg be nem kapcsolod őket az _Appearance > Sounds > Startup_ alatt, ahol az aktuális téma hangja is lejátszódik, hogy meghallgathasd. Ha újra meg akarod hallgatni, futtasd az `omarchy theme startup sound play` parancsot.

### Ikonok, kurzorok, képernyővédő és betűtípusok

Egy téma túlmehet a színeken, és mindegyikből hozhatja a sajátját. Ezek addig látszanak, amíg a témád aktív, és amit az emberek maguk választottak, az a következő témával visszatér:

- Az `icons/` alkalmazásikonokat tartalmaz, [egy ikonkészlethez](39-themes.md) hasonló elrendezésben.
- A `cursors/` egérkurzorokat tartalmaz, egy kurzorkészlethez hasonló elrendezésben.
- A `screensaver/` egy végtelenítve játszott `screensaver.mp4` fájlt, vagy egy `screensaver.frag` shadert tartalmaz, amelyet a grafikus kártya rajzol ki.
- A `fonts/` a sáv, a menük és az értesítések betűtípusait tartalmazza. A `family`, a betűtípus neve, és a `file`, a mappában lévő fájlja választ ki egyet: a `[font]` alatt a `shell.toml` fájlban egy `colors.toml` fájllal rendelkező témánál, vagy a `[shell.font]` alatt egy `theme.toml` fájllal rendelkezőnél, amely a teljes témát tartalmazza, és a `colors.toml` helyét veszi át. A terminál megtartja az emberek által választott betűtípust, kivéve, ha egy `theme.toml` tartalmaz egy `font` értéket a `[terminal]` alatt.

### Olyan alkalmazások témázása, amelyeket az Omarchy nem fed le

Ha olyan alkalmazást használsz, amely nem szerepel a fenti listában, magad is megtaníthatod az Omarchynak, hogyan témázza, egy sablonnal. Tegyél egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa generált konfigurációról nevezz el, plusz egy `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` és `{{ color15 }}` közötti értékekkel, valamint a paletta többi részével helyőrzőkként. Minden témaváltáskor a fájl újra elkészül az adott téma színeivel.

Abban a mappában van egy teljesen kommentált `alacritty.toml.tpl.sample`, amelyről másolhatsz. Felsorol minden használható változót, plusz a `_strip` és `_rgb` módosítókat azoknak az alkalmazásoknak, amelyek a színeiket `#` nélkül vagy decimális RGB formában kérik. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános gitkiszolgálóra, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menü _Appearance > Theme > Install_ pontjában (`Super + Space`) azzal az URL-lel.

Nevezd el a repót `omarchy-[themename]-theme` névre, és a téma a telepítés után helyesen, csak `[themename]` formában jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számjeggyel vagy aláhúzással kell kezdődnie.
- A többi része betűket, számjegyeket, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűket a rendszer kisbetűssé alakítja helyetted.
- Minden más, például szóköz, idézőjel vagy nem angol karakter, telepítéskor visszautasításra kerül.

Tehát az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Felvetetheted a témádat [a további témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Valaki más témájának telepítése azt változtathatja meg, hogyan néz ki az asztalod, soha nem azt, mit futtat. Ezért az Omarchy másképp kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában bármit tartalmazhat, amit csak szeretnél. A te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.
- **Egy valaki más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszíti azt a néhány fájlt, amely kódot futtatna a gépeden.

Mi kerül eldobásra egy telepített témából, és miért:

| Fájl | Miért kerül eldobásra |
| --- | --- |
| Bármely `.lua` fájl | A téma `hyprland.lua` fájlja olyan Lua, amelyet a kompozitorod futtat bejelentkezéskor |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Egy terminálkonfiguráció megnevezi a programot, amelyet a terminálod elindít |
| `vscode.json` | Egy telepítendő VSCode-bővítményt nevez meg |

Hacsak a témának nincs `theme.toml` fájlja, minden más pontosan úgy működik tovább, ahogyan a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek, az előnézetek, valamint minden ikon, kurzor, képernyővédő és betűtípus megmarad. Csak az eldobott részek készülnek újra a `colors.toml` alapján a gépeden. Ha tehát témát terjesztesz, ne ezekre a fájlokra építsd. Tedd ugyanazt a megjelenést inkább egy `theme.toml` fájlba, és mindenkinél működni fog, aki telepíti.

Az Omarchy abból különbözteti meg a két fajtát, hogy a témának van-e saját gitrepója önmagában, amit az `omarchy theme install` hagy hátra klónozáskor.

## Egy fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire átlátszóak a terminálok, az ablakok elrendezését, a réseket, a sarkokat, az árnyékokat, az animációkat, a címsorokat és képkereteket, a sávot, a menüt és a paneleket, az egérkurzorokat, valamint a Névjegyben lévő logót. Azt is elrendezheti, hogyan helyezkedik el a sáv, a dokk és az ikonok az asztalon, és a tieid visszatérnek, amikor másik témára váltasz. Ezután csak a képek ülnek mellette, a régebbi fájlok pedig figyelmen kívül maradnak. A téma világos és sötét változatát is tartalmazhatja:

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
