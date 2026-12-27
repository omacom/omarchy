# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` könyvtárban. A lelke egyetlen színfájl, a `colors.toml`, amelyből az Omarchy összeillő konfigurációkat készít minden alkalmazáshoz, amelyet témáz. Amíg a témád abban a mappában van, megjelenik a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Ügynökkel.** Válaszd a _Vibe Studios > Theme_ lehetőséget az ügynökök paneljén, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja meg a témát, miközben az ügynököd dolgozik rajta. Kattints az asztalra a menü és a panelek megtekintéséhez, majd újra, hogy csak a háttérképet lásd, változtass meg bármilyen színt vagy háttérképet magad, és nyomd meg az _Apply theme_ gombot, ha tetszik. Jelöld be az _A full theme_ lehetőséget, hogy olyan témát kapj, amelyben minden benne van, amit egy téma tartalmazhat: világos és sötét, ablakok sarkai, hézagok és szegélyek, animációk, áttetsző terminálok, menük, kurzorok és logók. Az _In this theme_ megmutatja, mi van egy témában, és hozzáadja, ami hiányzik belőle, így egy egyszerű téma később tovább bővülhet.
- **Kézzel.** Másolj le egy meglévő témát alapként (nézz körül a `/usr/share/omarchy/themes` könyvtárban), majd alakítsd kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással új témát készíthetsz egy kellemes GUI segítségével, ahol játszhatsz a színekkel és háttérképeket kereshetsz. Az alkalmazásrácsból indíthatod a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amelyet alakítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből konfigurációk készülnek a következőkhöz:

- A teljes Omarchy felület (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- A Neovim, a Helix, a VSCode és az Obsidian
- A Qt alkalmazások, az alkalmazásikonok, a beviteli módszer és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Több AI-eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután automatikusan világos móddal lesz párosítva minden alkalmazásnál. (Az is működik, ha egy `light.mode` nevű üres fájlt helyezel el a témád gyökerében.)

### Indítási és bejelentkezési képernyők

Az a képernyő, amely indításkor a meghajtó jelszavát kéri, és a bejelentkezési képernyő az Omarchy logót a témád `accent` színével rajzolja ki a `background` színére, a jelszómezőt a `foreground` színével, a `red` színt pedig a hibás jelszóhoz használja. Semmi extrát nem kell hozzájuk mellékelni, és a téma `unlock.png` vagy `preview-unlock.png` fájlját nem használja a rendszer. Az Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Indulási hang

Egy téma hanggal köszönthet bejelentkezéskor. Adj hozzá egy körülbelül két másodperces `startup.mp3`, `startup.ogg` vagy `startup.wav` fájlt a témád gyökeréhez; minden, ami két és fél másodpercnél hosszabb, le lesz vágva. Az indulási hangok ki vannak kapcsolva, amíg be nem kapcsolod őket az _Appearance > Sounds > Startup_ alatt, amely le is játssza az aktuális téma hangját, hogy meghallgathasd. Ha újra meg akarod hallgatni, futtasd az `omarchy theme startup sound play` parancsot.

### Olyan alkalmazások témázása, amelyeket az Omarchy nem fed le

Ha olyan alkalmazást használsz, amely nincs a fenti listában, sablonnal magad is megtaníthatod az Omarchyt a témázására. Helyezz el egy fájlt a `~/.config/omarchy/themed/` könyvtárban, amelyet az általa generált konfigurációról nevezz el, plusz egy `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, a `{{ foreground }}`, a `{{ accent }}`, a `{{ red }}`, a `{{ color0 }}` és a `{{ color15 }}` közötti helyőrzőkkel, valamint a paletta többi részével helyőrzőkként. Minden témaváltáskor a fájl újragenerálódik az adott téma színeivel.

Abban a mappában van egy részletesen kommentezett `alacritty.toml.tpl.sample`, amelyről másolhatsz. Felsorol minden használható változót, plusz a `_strip` és `_rgb` módosítókat azokhoz az alkalmazásokhoz, amelyek a színeiket `#` nélkül vagy decimális RGB formátumban kérik. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános git szerverre, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menüben az _Appearance > Theme > Install_ lehetőséggel (`Super + Space`), azzal az URL-lel.

Nevezd el a repót `omarchy-[themename]-theme` néven, és a téma a telepítés után helyesen, pusztán `[themename]` néven jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számjeggyel vagy aláhúzással kell kezdődnie.
- A többi része betűket, számjegyeket, `.`, `_`, `+` és `-` karaktereket tartalmazhat.
- A nagybetűk automatikusan kisbetűssé alakulnak.
- Minden mást, például szóközt, idézőjelet vagy nem angol karaktert, a rendszer elutasít telepítéskor.

Így az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Felkerülhet a témád [az extra témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Valaki más témájának telepítése azt változtassa meg, ahogy az asztalod kinéz, soha ne azt, amit futtat. Ezért az Omarchy másként kezeli a kétféle témát:

- **A magad által írt téma** a `~/.config/omarchy/themes` könyvtárban bármit tartalmazhat, amit csak szeretnél. A te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.
- **A valaki más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszti azt a néhány fájlt, amely kódot futtatna a gépeden.

Mi kerül eldobásra egy telepített témából, és miért:

| Fájl | Miért lesz eldobva |
| --- | --- |
| Bármely `.lua` fájl | A téma `hyprland.lua` fájlja olyan Lua, amelyet a kompozitorod bejelentkezéskor futtat |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminálkonfiguráció nevezi meg azt a programot, amelyet a terminálod elindít |
| `vscode.json` | Egy telepítendő VSCode bővítményt nevez meg |

Hacsak a témának nincs `theme.toml` fájlja, minden más pontosan úgy működik továbbra is, ahogy a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a háttérképek és az előnézetek mind megmaradnak. Csak az kerül újragenerálásra a `colors.toml` alapján a gépeden, amit eldobott a rendszer. Ha tehát témát terjesztesz, ne ezekre a fájlokra építsd. Helyette tedd ugyanazt a megjelenést egy `theme.toml` fájlba, és mindenkinél működni fog, aki telepíti.

Az Omarchy aszerint különbözteti meg a két fajtát, hogy van-e a témának saját git repója magában, amit az `omarchy theme install` hagy hátra klónozáskor.

## Egy fájl az egész témához

Egy `theme.toml` mindent tartalmazhat: a színeket, hogy mennyire áttetszők a terminálok, az ablakok elrendezését, a hézagokat, a sarkokat, az árnyékokat és az animációkat, a sávot, a menüt és a paneleket, az egérkurzorokat, és az About részben található logót. Ezután csak a képek ülnek mellette, a régebbi fájlokat pedig figyelmen kívül hagyja a rendszer. A téma világos és sötét változatát is tartalmazhatja:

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

Válthatsz közöttük az `omarchy theme mode light` és az `omarchy theme mode dark` paranccsal. [Itt található minden beállítás felsorolva](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
