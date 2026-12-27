# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` mappában. A szíve egyetlen színfájl, a `colors.toml`, amelyből az Omarchy minden általa témázott alkalmazáshoz hozzá illő konfigurációt készít. Amíg a témád abban a mappában van, szerepel a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Egy ügynökkel.** Válaszd a _Vibe Studios > Theme_ lehetőséget az ügynökök paneljén, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra a menü és a panelek megtekintéséhez, majd újra, hogy csak a háttérképet lásd, változtass meg bármilyen színt vagy háttérképet magad, és ha tetszik, nyomd meg az _Apply theme_ gombot. Pipáld ki az _A full theme_ lehetőséget, hogy olyat kapj, amelyben minden benne van, amit egy téma tartalmazhat: világos és sötét mód, ablak sarkai, hézagok és szegélyek, animációk, áttetsző terminálok, menük, kurzorok és logók. Az _In this theme_ megmutatja, mi van egy témában, és hozzáadja, ami hiányzik belőle, így egy egyszerű téma később is bővülhet.
- **Kézzel.** Másolj le egy meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` mappában), majd alakítsd kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással új témát hozhatsz létre egy kedves GUI segítségével, ahol játszhatsz a színekkel és háttereket kereshetsz. Indítsd el az alkalmazások rácsából a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amelyet módosítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből konfigurációk készülnek a következőkhöz:

- A teljes Omarchy felület (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- A Qt alkalmazások, az alkalmazásikonok, a beviteli módszer és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Számos AI eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután minden alkalmazáshoz automatikusan világos mód párosul. (Az is működik, ha egy üres, `light.mode` nevű fájlt helyezel a témád gyökerébe.)

### Indítási és bejelentkezési képernyők

Az a képernyő, amely indításkor a meghajtó jelszavát kéri, és a bejelentkezési képernyő az Omarchy logót a témád `accent` színével rajzolja ki a `background` hátterén, a jelszómezőt a `foreground` színnel, hibás jelszó esetén pedig a `red` színnel. Ehhez semmi extrát nem kell mellékelni, de egy téma megteheti: egy `splash/unlock.png` léphet a logó helyébe, egy `splash/shutdown.png` pedig a leállítási képernyő ikonjának helyébe. Rajzold meg őket pixel artként, legfeljebb 320-szor 200 pixeles méretben és 16 színnel. A nagyobbak erre a méretre zsugorodnak. A `colors.toml` mellett elhelyezett `unlock.png` vagy `preview-unlock.png` nem kerül felhasználásra. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Indítási hang

Egy téma hanggal is üdvözölhet bejelentkezéskor. Adj hozzá egy körülbelül két másodperces `startup.mp3`, `startup.ogg` vagy `startup.wav` fájlt a témád gyökeréhez; ami két és fél másodpercnél hosszabb, le lesz vágva. Az indítási hangok ki vannak kapcsolva, amíg be nem kapcsolod őket a _Appearance > Sounds > Startup_ alatt, ahol az aktuális téma hangja is lejátszható, hogy meghallgathasd. Ha újra meg akarod hallgatni, futtasd az `omarchy theme startup sound play` parancsot.

### Ikonok, kurzorok, képernyővédő és betűtípusok

Egy téma túlmehet a színeken, és mindegyikből hozhatja a sajátját. Ezek addig látszanak, amíg a témád aktív, és amit az emberek maguk választottak, a következő témával visszajön:

- Az `icons/` alkalmazásikonokat tartalmaz, [egy ikonkészlet](39-themes.md) elrendezése szerint.
- A `cursors/` egérkurzorokat tartalmaz, egy kurzorkészlet elrendezése szerint.
- A `screensaver/` egy folyamatosan ismétlődő `screensaver.mp4` fájlt, vagy egy `screensaver.frag` shadert tartalmaz, amelyet a grafikus kártya rajzol ki.
- A `fonts/` a sávhoz, a menükhöz és az értesítésekhez használt betűtípusokat tartalmazza. A `family`, a betűtípus neve, és a `file`, a mappában lévő fájlja választ ki egyet: a `[font]` alatt a `shell.toml` fájlban egy `colors.toml` fájllal rendelkező témánál, vagy a `[shell.font]` alatt egy `theme.toml` fájllal rendelkező témánál, amely a teljes témát tartalmazza, és átveszi a `colors.toml` helyét. A terminál megtartja az emberek által választott betűtípust.

### Olyan alkalmazások témázása, amelyeket az Omarchy nem fed le

Ha olyan alkalmazást használsz, amely nem szerepel a fenti listában, magad is megtaníthatod az Omarchynak, hogyan témázza, egy sablonnal. Helyezz el egy fájlt a `~/.config/omarchy/themed/` mappában, amelyet az általa generált konfigurációról neveztél el, plusz egy `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` – `{{ color15 }}` helyőrzőkkel és a paletta többi részével helyőrzőként. Minden témaváltáskor a fájl újra generálódik az adott téma színeivel.

Van egy teljesen kommentált `alacritty.toml.tpl.sample` abban a mappában, amelyből másolhatsz. Felsorol minden használható változót, valamint a `_strip` és `_rgb` módosítókat azokhoz az alkalmazásokhoz, amelyek a színeiket `#` nélkül vagy decimális RGB formátumban kérik. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános gitkiszolgálóra, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menü _Appearance > Theme > Install_ menüpontjával (`Super + Space`) azzal az URL-lel.

Nevezd el a tárolót `omarchy-[themename]-theme` néven, és a téma a telepítés után helyesen, egyszerűen `[themename]` néven jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számmal vagy aláhúzásjellel kell kezdődnie.
- A többi része betűket, számokat, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűk automatikusan kisbetűssé alakulnak.
- Minden más, például szóköz, idézőjel vagy nem angol karakter, telepítéskor elutasításra kerül.

Így az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

A témádat felvetetheted [az extra témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site tárolóhoz](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Egy másik ember témájának telepítése azt változtassa meg, hogyan néz ki az asztalod, soha ne azt, hogy mit futtat. Ezért az Omarchy másként kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában azt tartalmazhat, amit csak szeretnél. Ez a te géped és a te fájlod, és az Omarchy az egészet alkalmazza.
- **Egy más tárolójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszíti azt a néhány fájlt, amely kódot futtatna a gépeden.

Mi kerül eldobásra egy telepített témából, és miért:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Hacsak a témának nincs `theme.toml` fájlja, minden más pontosan úgy működik, ahogy a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek, az előnézetek, valamint az ikonok, kurzorok, képernyővédő és betűtípusok mind megmaradnak. Csak az kerül újragenerálásra a `colors.toml` alapján a gépeden, amit eldobtak. Ha tehát témát terjesztesz, ne ezekre a fájlokra építsd. Tedd ugyanezt a megjelenést inkább egy `theme.toml` fájlba, és mindenkinél működni fog, aki telepíti.

Az Omarchy aszerint különbözteti meg a két fajtát, hogy a témának van-e saját git tárolója önmagán belül, amit az `omarchy theme install` hagy hátra klónozáskor.

## Egyetlen fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire áttetszők a terminálok, az ablakok elrendezését, a hézagokat, a sarkokat, az árnyékokat és az animációkat, a sávot, a menüt és a paneleket, az egérkurzorokat, valamint az Aboutban lévő logót. Ezután csak a képek ülnek mellette, a régebbi fájlok pedig figyelmen kívül maradnak. A téma világos és sötét változatát is tartalmazhatja:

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

Válts közöttük az `omarchy theme mode light` és az `omarchy theme mode dark` parancsokkal. [Minden beállítás itt szerepel](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
