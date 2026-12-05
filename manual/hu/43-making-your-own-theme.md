# Saját téma készítése

Saját témákat adhatsz hozzá a `~/.config/omarchy/themes` mappához. Csak másolj le egyet a meglévők közül alapnak (nézz körül a `/usr/share/omarchy/themes` mappában), aztán alakítsd kedvedre. Amíg a témád abban a mappában van, megjelenik a témaválasztó menüben.

A fő fájl, amelyet piszkálnod kell, a `colors.toml`. Ez határozza meg azt a színkészletet, amelyből aztán konfiguráció generálódik a terminálhoz (Foot/Alacritty/Ghostty/Kitty), a btophoz, a Chrome-hoz és más Chromium böngészőkhöz, a Hyprlandhez, a Neovimhez, a Helixhez, a VSCode-hoz, az Obsidianhez, a Qt appokhoz, a billentyűzet-háttérvilágításhoz, a beviteli módszerhez, a képernyőmegosztás-választóhoz, az appikonokhoz, több AI-eszközhöz (Claude, Pi, Hermes, T3 Code, Herdr), valamint a teljes Omarchy shellhez (felső sáv, menü, értesítések, OSD és zárolási képernyő).

Az új téma létrehozásához használhatod a mellékelt Aether alkalmazást is, egy kedves GUI felülettel, ahol játszhatsz a színekkel és háttereket kereshetsz. Csak indítsd el az alkalmazásrácsból a `Super + Alt + Space` billentyűkombinációval.

### Mit tartalmazhat egy telepített téma

Egy téma, amelyet magad írsz a `~/.config/omarchy/themes` mappába, bármit tartalmazhat, amit csak szeretnél — ez a te géped és a te fájlod, és az Omarchy mindent alkalmaz belőle.

Egy téma, amelyet valaki más repójából telepítesz az `omarchy theme install` paranccsal, megtart mindent, ami szín, és elveszíti azt a maroknyi fájlt, amely kódot futtatna a gépeden: minden `.lua` fájlt, a terminálkonfigurációkat (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) és a `vscode.json` fájlt. Egy téma `hyprland.lua` fájlja olyan Lua, amelyet a kompozitorod futtat bejelentkezéskor, egy terminálkonfiguráció megnevezi a programot, amelyet a terminálod elindít, a `vscode.json` pedig egy telepítendő VSCode-bővítményt nevez meg. Valaki témájának telepítése azt változtassa meg, hogyan néz ki az asztalod, soha ne azt, mit futtat.

Minden más pontosan úgy működik tovább, ahogyan a téma szerzője megírta — a `btop.theme`, a `chromium.theme`, a `helix.toml`, a `shell.toml`, a hátterek és az előnézetek mind megmaradnak. Csak az, amit eldobott, generálódik újra a `colors.toml` alapján a gépeden.

Az Omarchy aszerint különbözteti meg a kettőt, hogy a témának van-e saját git repója magában, amit az `omarchy theme install` hagy hátra klónozáskor. Így egy téma, amelyet te írtál, a tiéd marad, amelyet pedig az internetről húztál le, az színek marad.

### Világos mód

Ha világos módú témát készítesz, állítsd be a `mode = "light"` értéket a `colors.toml` fájlod tetején. Akkor automatikusan világos móddal párosul minden appnál. (A régi módszer is működik még, amikor egy `light.mode` nevű üres fájlt dobsz a témád gyökerébe.)

### Rendszerindítási és bejelentkezési képernyők

A képernyő, amely rendszerindításkor a meghajtó jelszavát kéri, és a bejelentkezési képernyő az Omarchy logót a témád `accent` színével rajzolja ki annak `background` hátterén, a jelszómezőt annak `foreground` színével, hibás jelszó esetén pedig a `red` színnel. Semmi extrát nem kell szállítanod hozzájuk: az Omarchy már nem használja a téma `unlock.png` vagy `preview-unlock.png` fájlját. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

### Olyan appok témázása, amelyeket az Omarchy nem fed le

Ha olyan appot használsz, amely nincs azon a listán, sablonnal magad is megtaníthatod az Omarchyt a témázására. Dobj egy fájlt a `~/.config/omarchy/themed/` mappába, amelyet az általa generált konfigurációról nevezz el, plusz egy `.tpl` kiterjesztéssel, és írd meg a konfigurációt a `{{ background }}`, a `{{ foreground }}`, az `{{ accent }}`, a `{{ red }}`, a `{{ color0 }}` és a `{{ color15 }}` közötti helyőrzőkkel, valamint a paletta többi részével helyőrzőként. Minden alkalommal, amikor témát váltasz, a fájl újra generálódik az adott téma színeivel.

Abban a mappában van egy részletesen kommentált `alacritty.toml.tpl.sample`, amelyről másolhatsz — felsorol minden használható változót, plusz a `_strip` és `_rgb` módosítókat azokhoz az appokhoz, amelyek a színeiket `#` nélkül vagy decimális RGB formában kérik. A sablonjaid elsőbbséget élveznek az Omarchy sajátjaival szemben, így ezzel azt is felülírhatod, hogyan kap témát egy beépített app.

### A témád terjesztése

Ha terjeszteni szeretnéd a témádat, hogy mások is használhassák, nyilvános git szerverre kell tenned, például GitHubra. Akkor az emberek telepíthetik az Omarchy menü _Install > Style > Theme_ pontján keresztül, azzal az URL-lel. Ajánlott követned az `omarchy-[themename]-theme` elnevezési konvenciót, mert így a téma telepítés után helyesen, csak `[themename]` formában jelenik meg a témaválasztó menüben.

Ez a megmaradó `[themename]` lesz a téma könyvtárneve, ezért olyannak kell lennie, amelyet az Omarchy biztonságosan tud ide-oda adni: betűvel, számjeggyel vagy aláhúzással kell kezdődnie, a többi része pedig betűket, számjegyeket, `.`, `_`, `+` és `-` karaktereket tartalmazhat. A nagybetűket kisbetűssé alakítja helyetted, de minden mást — egy szóközt, egy idézőjelet, egy nem angol karaktert — elutasít telepítéskor, ahelyett hogy könyvtárnevet csinálna belőle. Így az `omarchy-tokyo-night-theme`, az `omarchy-flexoki_light-theme` és az `omarchy-c++-theme` mind gond nélkül települ.

Ne feledd, hogy amint repóból telepítik, minden `.lua`, terminálkonfiguráció vagy `vscode.json`, amelyet szállít, eldobódik, ezért ne ezek köré építsd a témát.

A témádat felvetetheted [az extra témák oldalára](https://omarchy.org/themes/), ha pull requestet küldesz [az omarchy-site repóba](https://github.com/omacom-io/omarchy-site).
