# Saját téma készítése

Egy téma egy mappa a `~/.config/omarchy/themes` könyvtárban. A szíve egyetlen színfájl, a `colors.toml`, amelyből az Omarchy hozzá illő konfigurációkat készít minden alkalmazáshoz, amelyet témáz. Amíg a témád ebben a mappában van, megjelenik a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Ügynökkel.** Válaszd a _Vibe Studios > Theme_ lehetőséget az ügynökök paneljén, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra a menü és a panelek megtekintéséhez, majd újra, hogy csak a háttérképet lásd, változtasd meg bármelyik színt vagy háttérképet magad, és ha tetszik, nyomd meg az _Apply theme_ gombot. Jelöld be az _A full theme_ lehetőséget, hogy olyan témát kapj, amely mindent tartalmaz, amit egy téma tartalmazhat: világos és sötét módot, ablakok sarkait, réseket és kereteket, animációkat, átlátszó terminálokat, menüket, kurzorokat és logókat. Az _In this theme_ megmutatja, mi van egy témában, és hozzáadja, ami hiányzik belőle, így egy egyszerű téma később tovább bővülhet.
- **Kézzel.** Másolj le egy meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` mappában), majd alakítsd kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazás segítségével egy kedves GUI használatával hozhatsz létre új témát, ahol játszhatsz a színekkel és kereshetsz háttereket. Indítsd el az alkalmazásrácsból a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amelyet alakítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből konfigurációk generálódnak a következőkhöz:

- Az egész Omarchy felület (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- Qt alkalmazások, az alkalmazásikonok, a beviteli mód és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Számos AI eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután automatikusan világos móddal párosul az összes alkalmazáshoz. (Az is működik, ha egy üres, `light.mode` nevű fájlt helyezel el a témád gyökerében.)

### Indítási és bejelentkezési képernyők

Az a képernyő, amely indításkor a meghajtó jelszavát kéri, valamint a bejelentkezési képernyő az Omarchy logót a témád `accent` színével rajzolja ki a `background` hátterén, a jelszómező a `foreground` színt használja, hibás jelszó esetén pedig a `red` színt. Ezekhez semmi extrát nem kell szállítanod, de egy téma megteheti: egy `splash/unlock.png` lép a logó helyébe, egy `splash/shutdown.png` pedig a leállítási képernyő ikonjának helyébe. Rajzold meg őket pixelgrafikaként, legfeljebb 320-szor 200 pixeles méretben és 16 színnel. A nagyobbak erre a méretre zsugorodnak. A `colors.toml` mellett lévő `unlock.png` vagy `preview-unlock.png` nincs használatban. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Indítóhang

Egy téma hanggal üdvözölhet, amikor bejelentkezel. Adj hozzá egy körülbelül két másodperces `startup.mp3`, `startup.ogg` vagy `startup.wav` fájlt a témád gyökeréhez; ami két és fél másodpercnél hosszabb, le lesz vágva. Az indítóhangok ki vannak kapcsolva, amíg be nem kapcsolod őket az _Appearance > Sounds > Startup_ alatt, amely le is játssza az aktuális téma hangját, hogy meghallgathasd. Ha újra hallani szeretnéd, futtasd az `omarchy theme startup sound play` parancsot.

### Ikonok, kurzorok, képernyővédő és betűtípusok

Egy téma túlmehet a színeken, és mindegyikből hozhatja a sajátját. Ezek addig látszanak, amíg a témád aktív, és amit az emberek maguk választottak, a következő témával visszatér:

- Az `icons/` alkalmazásikonokat tartalmaz, [ikoncsomag](39-themes.md) módjára elrendezve.
- A `cursors/` egérkurzorokat tartalmaz, kurzorcsomag módjára elrendezve.
- A `screensaver/` egy végtelenítve játszott `screensaver.mp4` fájlt vagy egy `screensaver.frag` shadert tartalmaz, amelyet a grafikus kártya rajzol meg.
- A `fonts/` a sávhoz, menükhöz és értesítésekhez használt betűtípusokat tartalmazza. A `family`, a betűtípus neve, és a `file`, a mappában lévő fájlja választ ki egyet: a `[font]` alatt a `shell.toml` fájlban egy `colors.toml` fájllal rendelkező téma esetén, vagy a `[shell.font]` alatt egy `theme.toml` fájllal rendelkező téma esetén, amely az egész témát tartalmazza, és a `colors.toml` helyét veszi át. A terminál megtartja az emberek által választott betűtípust, kivéve, ha egy `theme.toml` tartalmaz egy `font` értéket a `[terminal]` alatt.

### Olyan alkalmazások témázása, amelyekre az Omarchy nem terjed ki

Ha olyan alkalmazást használsz, amely nem szerepel a fenti listában, egy sablonnal magad is megtaníthatod az Omarchyt arra, hogyan témázza. Tegyél egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa generált konfigurációról neveztél el, plusz egy `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` és `{{ color15 }}` közötti értékekkel, valamint a paletta többi részével helyőrzőkként. Minden alkalommal, amikor témát váltasz, a fájl újra generálódik az adott téma színeivel.

Van egy részletesen kommentelt `alacritty.toml.tpl.sample` fájl abban a mappában, amelyről másolhatsz. Felsorolja az összes használható változót, plusz a `_strip` és `_rgb` módosítókat azokhoz az alkalmazásokhoz, amelyek a színeiket `#` nélkül vagy decimális RGB formátumban kérik. A sablonjaid elsőbbséget élveznek az Omarchy saját sablonjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### Témád terjesztése

Témád megosztásához tedd fel egy nyilvános git szerverre, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menü _Appearance > Theme > Install_ lehetőségével (`Super + Space`) azzal az URL-lel.

Nevezd el a repót `omarchy-[themename]-theme` néven, és a téma telepítés után helyesen csak `[themename]` néven jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számjeggyel vagy aláhúzással kell kezdődnie.
- A többi része betűket, számjegyeket, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűk kisbetűssé alakulnak számodra.
- Minden más, például egy szóköz, egy idézőjel vagy egy nem angol karakter, telepítéskor elutasításra kerül.

Így az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Témádat felvetetheted [az extra témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Valaki más témájának telepítése azt változtathatja meg, hogyan néz ki az asztalod, sosem azt, hogy mit futtat. Ezért az Omarchy másként kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában bármit tartalmazhat, amit csak szeretnél. Ez a te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.
- **Egy valaki más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszti azt a maroknyi fájlt, amely kódot futtatna a gépeden.

Mi kerül eldobásra egy telepített témából, és miért:

| Fájl | Miért kerül eldobásra |
| --- | --- |
| Bármely `.lua` fájl | Egy téma `hyprland.lua` fájlja olyan Lua kód, amelyet a kompozitorod bejelentkezéskor futtat |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Egy terminálkonfiguráció megnevezi azt a programot, amelyet a terminálod elindít |
| `vscode.json` | Egy telepítendő VSCode bővítményt nevez meg |

Ha a témának nincs `theme.toml` fájlja, minden más pontosan úgy működik továbbra is, ahogy a téma szerzője megírta: a `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, a hátterek, az előnézetek, valamint bármilyen ikon, kurzor, képernyővédő és betűtípus mind megmarad. Csak az generálódik újra a gépeden a `colors.toml` alapján, ami el lett dobva. Tehát ha témát terjesztesz, ne építsd ezekre a fájlokra. Tedd ugyanezt a megjelenést inkább egy `theme.toml` fájlba, és mindenkinek működni fog, aki telepíti.

Az Omarchy aszerint különbözteti meg a két fajtát, hogy a témának van-e saját git repója önmagában, amit az `omarchy theme install` hagy hátra, amikor klónoz.

## Egy fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire átlátszóak a terminálok, az ablakok elrendezését, a réseket, sarkokat, árnyékokat, animációkat, címsorokat és képkereteket, a sávot, menüt és paneleket, az egérkurzorokat, valamint a Névjegyben szereplő logót. Ezután csak a képek ülnek mellette, a régebbi fájlok pedig figyelmen kívül maradnak. A téma világos és sötét változatát is tartalmazhatja:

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

Válts közöttük az `omarchy theme mode light` és az `omarchy theme mode dark` paranccsal. [Minden beállítás itt szerepel](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
