# Saját téma készítése

A téma egy mappa a `~/.config/omarchy/themes` alatt. A szíve egyetlen színeket tartalmazó fájl, a `colors.toml`, amelyből az Omarchy minden általa témázott alkalmazáshoz illeszkedő konfigurációt készít. Amíg a témád abban a mappában van, megjelenik a témaválasztó menüben.

Háromféleképpen készíthetsz egyet:

- **Egy ágenssel.** Válaszd a _Make something cool > Theme_ lehetőséget az ágensek paneljén, nyisd meg a Theme Studio alkalmazást az alkalmazásindítóból, vagy futtasd az `omarchy studio theme` parancsot, és írj le egy megjelenést, egy hangulatot vagy egy helyet. A Theme Studio asztalként rajzolja ki a témát, miközben az ágensed dolgozik rajta. Kattints az asztalra, hogy ablakok nélkül lásd a háttérképet, változtass meg bármilyen színt vagy háttérképet magad, és ha tetszik, nyomd meg az _Apply theme_ gombot.
- **Kézzel.** Másolj le egy meglévő témát alapként (a `/usr/share/omarchy/themes` mappában találod őket), majd finomhangold kedved szerint.
- **Az Aetherrel.** A mellékelt Aether alkalmazással egy kedves GUI segítségével hozhatsz létre új témát, ahol játszhatsz a színekkel és kereshetsz háttereket. Az alkalmazásrácsból indíthatod a `Super + Alt + Space` billentyűkombinációval.

### Mit témáz a colors.toml

A fő fájl, amit módosítanod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből a következőkhöz készül konfiguráció:

- A teljes Omarchy shell (felső sáv, menü, értesítések, OSD és zárolási képernyő) és a Hyprland
- A terminál (Foot/Alacritty/Ghostty/Kitty) és a btop
- A Chrome és más Chromium böngészők
- Neovim, Helix, VSCode és Obsidian
- Qt alkalmazások, az alkalmazásikonok, a beviteli módszer és a képernyőmegosztás-választó
- A billentyűzet háttérvilágítása
- Számos AI eszköz (Claude, Pi, Hermes, T3 Code, Herdr)

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Ezután minden alkalmazáshoz automatikusan a világos mód társul. (Az is működik, ha egy üres, `light.mode` nevű fájlt helyezel el a témád gyökerében.)

### Indító- és bejelentkezési képernyők

Az a képernyő, amely indításkor a meghajtó jelszavát kéri, és a bejelentkezési képernyő az Omarchy logót a témád `accent` színével rajzolja ki annak `background` hátterére, a jelszómezőt pedig a `foreground` színével, hibás jelszó esetén pedig a `red` színnel. Ezekhez semmi extrát nem kell mellékelni, és a téma `unlock.png` vagy `preview-unlock.png` fájlját nem használja a rendszer. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Olyan alkalmazások témázása, amelyeket az Omarchy nem fed le

Ha olyan alkalmazást használsz, amely nincs a fenti listában, sablonnal magad is megtaníthatod az Omarchyt a témázására. Helyezz el egy fájlt a `~/.config/omarchy/themed/` mappában, amelyet az általa generált konfigurációról nevezz el, `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` – `{{ color15 }}` és a paletta többi elemét jelölő helyőrzőkkel. Minden témaváltáskor a fájl újra generálódik az adott téma színeivel.

Abban a mappában található egy részletesen kommentált `alacritty.toml.tpl.sample`, amelyet alapul vehetsz. Felsorol minden használható változót, valamint a `_strip` és `_rgb` módosítókat azokhoz az alkalmazásokhoz, amelyek a színeiket `#` nélkül vagy decimális RGB formában kérik. A sablonjaid elsőbbséget élveznek az Omarchy saját sablonjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített alkalmazás.

### A témád terjesztése

A témád megosztásához tedd fel egy nyilvános git szerverre, például a GitHubra. Ezután az emberek telepíthetik az Omarchy menü _Appearance > Theme > Install_ pontjában (`Super + Space`) azzal az URL-lel.

Nevezd el a repót `omarchy-[themename]-theme` névre, és a téma a telepítés után helyesen, egyszerűen `[themename]` formában jelenik meg a témaválasztó menüben. Ez a `[themename]` lesz a téma könyvtárneve, ezért szabályok vonatkoznak rá:

- Betűvel, számjeggyel vagy aláhúzással kell kezdődnie.
- A többi része betűket, számjegyeket, valamint `.`, `_`, `+` és `-` jeleket tartalmazhat.
- A nagybetűket a rendszer kisbetűssé alakítja helyetted.
- Minden mást, például szóközt, idézőjelet vagy nem angol karaktert, a rendszer elutasít a telepítéskor.

Így az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` is gond nélkül települ.

A témádat felvetetheted [az extra témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).

### Mit tartalmazhat egy telepített téma

Ha telepíted valaki témáját, az azt változtathatja meg, hogyan néz ki az asztalod, de azt soha, hogy mit futtat. Ezért az Omarchy másként kezeli a kétféle témát:

- **Egy általad írt téma** a `~/.config/omarchy/themes` mappában bármit tartalmazhat, amit csak szeretnél. Ez a te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.
- **Egy más repójából telepített téma** az `omarchy theme install` paranccsal mindent megtart, ami szín, és elveszíti azt a néhány fájlt, amely kódot futtatna a gépeden.

Mi kerül ki egy telepített témából, és miért:

| Fájl | Miért kerül ki |
| --- | --- |
| Bármely `.lua` fájl | A téma `hyprland.lua` fájlja olyan Lua kód, amelyet a kompozitorod futtat bejelentkezéskor |
| A terminálkonfigurációk (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminálkonfiguráció nevezi meg azt a programot, amelyet a terminálod elindít |
| `vscode.json` | Egy telepítendő VSCode bővítményt nevez meg |

Minden más továbbra is pontosan úgy működik, ahogyan a téma szerzője megírta: a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek és az előnézetek mind megmaradnak. Csak az kerül újra generálásra a `colors.toml` alapján a gépeden, amit a rendszer eldobott. Ha tehát témát terjesztesz, ne építsd azokra a fájlokra.

Az Omarchy aszerint különbözteti meg a kétféle témát, hogy van-e a témának saját git repója magában, amit az `omarchy theme install` hagy hátra klónozáskor.
