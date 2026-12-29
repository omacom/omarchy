# Gyorsbillentyűk

Ez a referencia az Omarchy által beállított összes gyorsbillentyűhöz. Nem kell fejből megtanulnod: a `Super + K` a fő gyorsbillentyűket mutatja a képernyőn (`Super + Alt + K` a Tmux-osokat és `Super + Ctrl + K` a Herdr-osokat). Ha még csak most kezded, először olvasd el ezt: [ablakok és munkaterületek](08-navigation.md).

A Super PC-billentyűzeten a Windows billentyű, Mac-billentyűzeten pedig a Command.

## Hogyan épülnek fel a gyorsbillentyűk

Minden gyorsbillentyű egy síkon helyezkedik el, amelyet a módosító billentyűi határoznak meg, és minden síknak egy feladata van. Ettől nem mosódnak össze a gyorsbillentyűk, és általában ki is tudod találni, mi hol lakik.

| Sík | Mi tartozik ide | Példák |
| --- | --- | --- |
| `Super + key` | A rendszer: ablakok, munkaterületek, elrendezések és alapmenük | `Super + Space` Omarchy menü, `Super + W` ablak bezárása, `Super + F` teljes képernyő |
| `Super + Shift + key` | Alkalmazások | `Super + Shift + B` böngésző, `Super + Shift + E` e-mail, `Super + Shift + N` szerkesztő |
| `Super + Ctrl + key` | Panelek és rendszermenük | `Super + Ctrl + A` hang, `Super + Ctrl + N` hálózat, `Super + Ctrl + C` rögzítés menü |
| `Super + Ctrl + Alt + key` | Gyorsműveletek és jelzések | `Super + Ctrl + Alt + T` idő megjelenítése, `Super + Ctrl + Alt + B` akkumulátor, `Super + Ctrl + Alt + C` képernyőkép |

Ha egy gyorsbillentyűhöz hozzáadod az `Alt` billentyűt, ugyanannak a dolognak egy változatát kapod, sosem valami teljesen mást:

- A `Super + Shift + B` megnyitja a böngészőt; a `Super + Shift + Alt + B` privát ablakot nyit
- A `Super + Shift + E` megnyitja az e-mailt; a `Super + Shift + Alt + E` újat kezd
- A `Super + F` teljes képernyőre vált; a `Super + Alt + F` teljes szélességre vált
- A `Super + Ctrl + C` megnyitja a rögzítés menüt; a `Super + Ctrl + Alt + C` kihagyja a menüt és képernyőképet készít

Gyorsbillentyű hozzáadásakor:

1. Először a síkot válaszd ki aszerint, mit csinál, utána a billentyűt.
2. Ne mozdíts el egy meglévő gyorsbillentyűt, hogy helyet csinálj. Keress szabad billentyűt a megfelelő síkon.
3. Az `Alt` billentyűt csak a nélküle működő gyorsbillentyű változatához használd.

Néhány gyorsbillentyű megszegi ezeket a szabályokat, mert úgy kényelmes. A `Shift` nyíllal vagy `Tab` billentyűvel mozgat vagy visszafelé lép, ahelyett hogy alkalmazást nyitna, a `Print`, a médiabillentyűk, az `Alt + Tab` és a `Ctrl + Alt + Del` pedig úgy működnek, mint mindenhol máshol. Ezek kivételek, nem másolandó minták.

Ha egy alapértelmezés nem felel meg neked (mondjuk `Super + Shift + S` billentyűt szeretnél képernyőképekhez, mint Windowson), kösd át az Omarchy menü _Setup > Keyboard > Keybindings_ pontja alatt.

## Navigálás

Ezek áttekintését lásd itt: [ablakok és munkaterületek](08-navigation.md).

### Menük és segítség

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Space` | Omarchy menü (alkalmazások és minden más) |
| `Super + Alt + Space` | Alkalmazásrács |
| `Super + D` | Beszélgetés indítása vagy leállítása az Omavoice-szal (a befejezéshez mondd azt: „stop”) |
| `Super + Escape` | Rendszermenü (felfüggesztés, újraindítás stb.) |
| `Super + Ctrl + L` | Számítógép zárolása |
| `Super + K` | Összes gyorsbillentyű megjelenítése |
| `Super + Alt + K` | Tmux gyorsbillentyűk megjelenítése |
| `Super + Ctrl + K` | Herdr gyorsbillentyűk megjelenítése |
| `Super + I` | Beviteli nyelv váltása (egynél több kiosztás vagy beviteli módszer esetén) |
| `Super + Shift + I` | Beviteli nyelv visszafelé váltása |

### Ablakok és fókusz

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + W` or `Super + Q` | Ablak bezárása |
| `Ctrl + Alt + Del` | Összes ablak bezárása |
| `Super + M` | Ablak lekicsinyítése a dokkra |
| `Super + T` | Ablak váltása csempézett/lebegő között |
| `Super + J` | Ablak helyzetének váltása (vízszintes/függőleges) |
| `Super + O` | Ablak sticky'n'floating módba ugrasztásának be-/kikapcsolása |
| `Super + F` | Teljes képernyő |
| `Super + Alt + F` | Teljes szélesség |
| `Super + Ctrl + F` | Teljes képernyő az ablakon belül |
| `Super + Arrow` | Fókusz mozgatása a nyíl irányában lévő ablakra, a képernyő szélén átlépve az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Ablak cseréje a nyíl irányában lévő másikkal, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Left Mouse` | Ablak húzása |
| `Super + Right Mouse` | Ablak átméretezése |
| `Alt + Tab` | Lépegetés előre az aktív munkaterület ablakai között |
| `Alt + Shift + Tab` | Lépegetés visszafelé az aktív munkaterület ablakai között |

### Elrendezések

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + L` | Lépegetés a dwindle, floating és scrolling elrendezések között |
| `Super + Alt + L` | Lépegetés az elrendezések között visszafelé |

### Munkaterületek

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + 1…9/0` | Ugrás adott munkaterületre (a 0 a 10-es) a fókuszban lévő monitoron |
| `Super + Tab` | Ugrás a következő munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + Tab` | Ugrás az előző munkaterületre a fókuszban lévő monitoron |
| `Super + Ctrl + Tab` | Ugrás a korábbi munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + 1…9/0` | Ablak áthelyezése munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + Alt + 1…9/0` | Ablak áthelyezése munkaterületre a fókuszban lévő monitoron követés nélkül |
| `Super + Scroll Wheel` | Görgetés a munkaterületek között a fókuszban lévő monitoron |
| `Super + S` | Teljes scratchpad be-/kikapcsolása |
| `Super + Alt + S` | Ablak áthelyezése a teljes scratchpadra |
| `Super + U` | Az agent munkaterület megjelenítése vagy elrejtése, ahol az agentek az utadból félrehúzódva dolgoznak |
| `Super + the key above Tab` (grave on US layouts) | Quake konzol be-/kikapcsolása |
| `Super + Shift + the key above Tab` (grave on US layouts) | Ablak áthelyezése a Quake konzolba |

Érintőpadon a három- és négyujjas simítások munkaterületeket váltanak, ablakokat mozgatnak, és megnyitják a menüt és a Quake konzolt; a mozdulatokat lásd itt: [billentyűzet, egér és érintőpad](35-keyboard-mouse-trackpad.md).

### Monitorok és nagyítás

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Ablak áthelyezése az abban az irányban lévő monitorra |
| `Super + Shift + Alt + Arrows` | Munkaterület áthelyezése az abban az irányban lévő monitorra |
| `Ctrl + Alt + Tab`| Fókusz léptetése előre a monitorok között |
| `Ctrl + Alt + Shift + Tab`| Fókusz léptetése visszafelé a monitorok között |
| `Super + /` | Lépegetés előre a monitor méretezési beállításai között |
| `Super + Alt + /` | Lépegetés visszafelé a monitor méretezési beállításai között |
| `Super + Ctrl + Z` | Nagyítás a képernyőn (ismételd a további nagyításhoz) |
| `Super + Ctrl + Alt + Z` | Teljes kicsinyítés a képernyőről |

### Ablakok átméretezése

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Minus` | Ablak bővítése balra |
| `Super + Equal` | Ablak szűkítése balra |
| `Super + Shift + Minus` | Ablak szűkítése felfelé |
| `Super + Shift + Equal` | Ablak bővítése lefelé |
| `Super + Alt + Minus/Equal` | Ugyanaz az átméretezés kisebb lépésekben |
| `Super + Ctrl + Minus/Equal` | Ugyanaz az átméretezés nagyobb lépésekben |
| `Super + Alt + Home` | Ablak szélességének mentése |
| `Super + Home` | Mentett ablakszélesség visszaállítása |

Az átméretezés a 0-tól jobbra lévő két billentyűt használja, bármit is nyomtattak rájuk a billentyűzeteden: `-` és `=` amerikai billentyűzeteken, `+` és `´` dán és svéd billentyűzeteken, `+` és `\` norvégon, `ß` és `´` németen, `'` és `¡` spanyolon, valamint `-` és `^` japánon (JIS). A `Super + K` úgy sorolja fel őket, ahogy a billentyűzetedre nyomtatták őket. JIS-en a `Super + ^` a `Super + Equal`, míg a `Super + Shift + -` (amely `=` jelet ír) a `Super + Shift + Minus`. A monitor méretezése és a jelszókezelő a `/` jelet használja; azokon a kiosztásokon, amelyek a `/` jelet csak Shifttel írják, mint a legtöbb európai, helyette a jobb Shifttől balra lévő billentyűt használják (`-` dánon és németen).

### Ablakcsoportok

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + G` | Ablakok csoportosításának be-/kikapcsolása |
| `Super + Alt + G` | Ablak kivétele a csoportosításból |
| `Super + Alt + Tab` | Lépegetés a csoport ablakai között |
| `Super + Alt + Shift + Tab` | Lépegetés visszafelé a csoport ablakai között |
| `Super + Alt + Scroll Wheel` | Lépegetés a csoport ablakai között |
| `Super + Alt + 1/2/3/4/5` | Ugrás adott ablakra a csoportban |
| `Super + Alt + Arrow` | Ablak bevitele a csoportba a nyíl irányában, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Ctrl + Left/Right` | Mozgás az ablakok között egy csempézett csoporton belül |

## Rendszervezérlés

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Ctrl + A` | Hangpanel |
| `Super + Ctrl + B` | Bluetooth panel |
| `Super + Ctrl + N` | Wifi/hálózati panel |
| `Super + Ctrl + D` | Kijelzőpanel |
| `Super + Ctrl + P` | Energiapanel |
| `Super + Ctrl + X` | Agentek panel |
| `Super + Ctrl + Alt + D` | Naptárpanel |
| `Super + Ctrl + Alt + E` | Világórapanel |
| `Super + Ctrl + 1-9` | Sávpanel be-/kikapcsolása pozíció szerint |
| `Super + Ctrl + S` | Megosztás menü (LocalSend segítségével) |
| `Super + Ctrl + C` | Rögzítés menü (képernyőkép, felvétel, színválasztó) |
| `Super + Ctrl + O` | Toggle menü |
| `Super + Ctrl + H` | Hardvermenü |
| `Super + Ctrl + E` | Emoji-választó |
| `Super + Ctrl + .` | Média átkódolása |
| `Super + Shift + Ctrl + A` | Alapértelmezett agented indítása |
| `Power` key | Rendszermenü |
| `Super + Shift + Copilot` key | Omarchy menü |

## Beállítások

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Shift + Brightness Up` | Maximális képernyőfényerő |
| `Shift + Brightness Down` | Minimális képernyőfényerő |
| `Alt + Brightness Up/Down` | Pontos, 1%-os fényerő-változtatások |
| `Alt + Volume Up/Down` | Pontos, 1%-os hangerő-változtatások |
| `Keyboard Brightness Up/Down` | Billentyűzet háttérvilágítása erősebb/gyengébb |
| `Keyboard Backlight` | Lépegetés a billentyűzet háttérvilágításának szintjei között |
| `Ctrl + Brightness Up/Down` | Billentyűzet háttérvilágítása erősebb/gyengébb, saját billentyűk nélküli billentyűzeteken |
| `Mic Mute` | Mikrofon némítása |
| `Shift + Mute` | Hangkimenet váltása |
| `Touchpad Toggle` | Érintőpad be- vagy kikapcsolása |
| `Display` key | Lépegetés a munkaterület elrendezései között |
| `Alt + Play` | Következő szám |
| `Alt + Shift + Play` | Előző szám |

## Alkalmazások indítása

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Return` | Terminál |
| `Super + Alt + Return` | Tmux terminál |
| `Super + Ctrl + Return` | Herdr (agentkezelő) |
| `Super + Shift + Return` or `Super + Shift + B` | Böngésző |
| `Super + Shift + Alt + B` | Böngésző (privát/inkognitó) |
| `Super + Shift + F` | Fájlkezelő |
| `Super + Shift + Alt + F` | Fájlkezelő a terminál cwd könyvtárában |
| `Super + Shift + M` | Zene (Spotify) |
| `Super + Shift + Alt + M` | Zene (cliamp) |
| `Super + Shift + /` | Jelszókezelő (1password) |
| `Super + Shift + Q` or `Calculator` key | Számológép (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, miután telepítetted) |
| `Super + Shift + T` | Aktivitás (btop) |
| `Super + Shift + N` | Szerkesztő (Plain, vagy a választott alapértelmezésed) |
| `Super + Shift + C` | Naptár ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-mail ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Új e-mail ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Üzenetküldő (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Üzenetküldő (WhatsApp) |
| `Super + Shift + Ctrl + G` | Üzenetküldő (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Írás (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (új bejegyzés) |
| `Super + Shift + Y` | YouTube |

Gyorsbillentyűket az _Setup > Keyboard > Keybindings_ alatt módosíthatsz vagy adhatsz hozzá.

A kínai kiadáson azok a gyorsbillentyűk, amelyek a Kína szárazföldi részén nem működő szolgáltatásokhoz tartoznak, a helyi megfelelőikre mutatnak: a `Super + Shift + A` a DeepSeek alkalmazást nyitja meg, a `Super + Shift + Alt + A` a Qwen alkalmazást, a `Super + Shift + Y` a Bilibili alkalmazást, a `Super + Shift + S` az Amap alkalmazást, a `Super + Shift + X` pedig a Weibo alkalmazást. A Spotify, Signal, HEY, WhatsApp, Google Messages és Google Photos gyorsbillentyűi ott nincsenek bekötve.

## Univerzális vágólap

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + A` | Összes kijelölése azokban az alkalmazásokban, amelyek támogatják a `Ctrl + A` billentyűkombinációt |
| `Super + C` | Másolás |
| `Super + X` | Kivágás (terminálban nem) |
| `Super + V` | Beillesztés |
| `Super + Ctrl + V` | Vágólapkezelő |

Ezek mindenhol működnek, a terminálban is. Lásd: [vágólap](11-unified-clipboard-history.md).

## Rögzítés

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Print Screen` | Képernyőkép |
| `Super + Ctrl + Alt + C` | Képernyőkép (ugyanaz a felvétel, Print Screen billentyű nélküli billentyűzetekhez) |
| `Super + Ctrl + C` | Rögzítés menü |
| `Alt + Print Screen` | Képernyőfelvétel |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menü kihagyásával (a leállításhoz nyomd meg újra) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése a vágólapra |
| `Super + Alt + [` | Webkamera-átfedés kisebbé tétele felvétel közben |
| `Super + Alt + ]` | Webkamera-átfedés nagyobbá tétele felvétel közben |
| `Alt + Shift + L` | Aktuális URL másolása webalkalmazásból vagy böngészőből |
| `Alt + Shift + D` | Az aktuális oldalon lévő videó letöltése ide: `~/Videos` |
| `Alt + Space` | Diktálás indítása/leállítása (ehhez szükséges: _Setup > Defaults > Dictation_) |
| `Right Alt` | Tartsd lenyomva a diktáláshoz (ehhez szükséges: _Setup > Defaults > Dictation_) |

Képernyőfelvételeknél a gyorsbillentyű először megkérdezi, milyen hangot szeretnél, majd elindítja a felvételt. A leállításhoz nyomd meg újra. A részleteket lásd itt: [képernyőképek és felvétel](14-screenshots-recording.md).

Az összes rögzítési beállítás elérhető az Omarchy menü (`Super + Space`) _Trigger > Capture_ pontja alatt is.

## Értesítések

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + ,` | Művelet a legutóbbi értesítésen: nyisd meg, vagy nyomd meg az egyetlen gombját, válassz a lehetőségei közül, vagy zárd be, ha nincs neki egy sem |
| `Super + Shift + ,` | Összes értesítés bezárása |
| `Super + Ctrl + ,` | Értesítések vezérlése a billentyűzettel |
| `Super + Alt + ,` | Legutóbbi értesítés bezárása |
| `Super + Shift + Alt + ,` | Értesítési előzmények megnyitása |
| `Super + Ctrl + Alt + ,` | Értesítések némításának be-/kikapcsolása |

## Stílus

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Ctrl + T` | Új téma választása (akkor is: `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Téma hátterének választása (akkor is: `Super + Ctrl + Space`) |
| `Super + Backspace` | Ablak átlátszóságának be-/kikapcsolása |
| `Super + Ctrl + Backspace` | Egyablakos négyzetes képarány be-/kikapcsolása |

Saját háttérképeidet az Omarchy menü _Appearance > Background > Install_ pontjával adhatod hozzá.

Az összes stílusbeállítás elérhető az Omarchy menü (`Super + Space`) _Appearance_ pontja alatt is.

## Kapcsolók

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Ctrl + I` | Zárolás be-/kikapcsolása tétlenség esetén |
| `Super + Ctrl + Delete` | Laptopkijelző be-/kikapcsolása |
| `Super + Ctrl + Alt + Delete` | Laptopkijelző tükrözésének be-/kikapcsolása |
| `Super + Shift + Space` | Felső sáv be-/kikapcsolása |
| `Shift + Play` | Váltás a következő médiaforrásra |
| `Super + Shift + Backspace` | Ablakközök be-/kikapcsolása |
| `Super + Ctrl + Alt + F` | Teljes képernyős asztal be-/kikapcsolása (felső sáv + ablakközök) |

## Emlékeztetők

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Ctrl + R` | Emlékeztető beállítása |
| `Super + Ctrl + Alt + R` | Összes emlékeztető megtekintése |
| `Super + Ctrl + Shift + R` | Összes emlékeztető törlése |

## Jelzések

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Ctrl + Alt + T` | Idő megjelenítése értesítésként |
| `Super + Ctrl + Alt + B` | Akkumulátor megjelenítése értesítésként |
| `Super + Ctrl + Alt + W` | Időjárás értesítésként való megjelenítésének be-/kikapcsolása |

## Tmux

A legtöbb Tmux gyorsbillentyű az előtagbillentyűvel kezdődik: nyomd meg, engedd el, majd nyomd meg a következő billentyűt. Az előtag a `Ctrl + Space` (a `Ctrl + B` is működik). Ezeket a gyorsbillentyűket a `~/.config/tmux/tmux.conf` fájlban módosíthatod. Hogy mi a Tmux, lásd itt: [terminál](25-terminal.md#tmux).

### Panelek

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Prefix + v` | Tábla felosztása mellé (függőleges) |
| `Prefix + h` | Tábla felosztása alá (vízszintes) |
| `Prefix + x` | Tábla lezárása |
| `Prefix + z` | Tábla nagyításának be-/kikapcsolása (teljes képernyő) |
| `Alt + Return` | Tábla felosztása alá (előtag nélkül) |
| `Alt + Shift + Return` | Tábla felosztása mellé (előtag nélkül) |
| `Alt + Escape` | Tábla lezárása (előtag nélkül) |
| `Ctrl + Alt + Arrows` | Mozgás a táblák között |
| `Ctrl + Alt + Shift + Arrows` | Táblák átméretezése |

### Ablakok

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Prefix + c` | Új ablak |
| `Prefix + k` | Ablak lezárása |
| `Prefix + r` | Ablak átnevezése |
| `Alt + 1-9` | Ugrás adott ablakra |
| `Alt + Arrow Left/Right` | Mozgás az ablakok között |
| `Alt + Shift + Arrow Left/Right` | Ablak mozgatása balra/jobbra |

### Munkamenetek

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Prefix + C` | Új munkamenet |
| `Prefix + K` | Munkamenet lezárása |
| `Prefix + R` | Munkamenet átnevezése |
| `Prefix + N` | Következő munkamenet |
| `Prefix + P` | Előző munkamenet |
| `Alt + Arrow Up/Down` | Mozgás a munkamenetek között |
| `Prefix + s` | Munkamenetek listázása |
| `Prefix + d` | Leválás a munkamenetről |

### Másolás mód (vi-stílusú)

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Prefix + [` | Belépés másolás módba |
| `v` | Kijelölés kezdése (másolás módban) |
| `y` | Kijelölés másolása (másolás módban) |

### Általános

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Prefix + q` | Konfiguráció újratöltése |
| `Prefix + ?` | Tmux gyorsbillentyűk megjelenítése |
| `Prefix + :` | Parancssor |

### Tmux elrendezési függvények

Ezeket a függvényeket egy Tmux munkameneten belül kell futtatni. Hogy mindegyik hogyan néz ki, lásd itt: [Tmux elrendezési függvények](25-terminal.md#tmux-layout-functions).

| Parancs | Funkció |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása szerkesztővel, AI-val és terminállal |
| `tdlm <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása alkönyvtáranként |
| `tds` | Fejlesztői négyzet létrehozása szerkesztővel, diff-figyelővel, terminállal és opencode-dal |
| `tsl <count> <command>` | Többtáblás swarm elrendezés létrehozása |

## Ghostty terminál

A Ghostty egyike azoknak a [termináloknak](25-terminal.md), amelyeket az Omarchy menü _Install > Terminal_ pontjával telepíthetsz.

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Ctrl + Shift + E` | Új felosztás alá |
| `Ctrl + Shift + O` | Új felosztás mellé |
| `Ctrl + Alt + Arrows` | Mozgás a felosztások között |
| `Super + Ctrl + Shift + Arrows` | Felosztás átméretezése 10 sorral |
| `Super + Ctrl + Shift + Alt + Arrows` | Felosztás átméretezése 100 sorral |
| `Ctrl + Shift + T` | Új lap |
| `Ctrl + Shift + Arrows` | Mozgás a lapok között |
| `Alt + Numbers` | Ugrás adott lapra |
| `Shift + Pg Up/Down` | Előzmények görgetése |
| `Ctrl + Left mouse` | Link megnyitása böngészőben |

## Fájlkezelő

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Ctrl + L` | Ugrás elérési útra |
| `Space` | Fájl előnézete (a nyilakkal navigálhatsz) |
| `Alt + Up` | Fel a szülőmappába |

## Neovim (lazyvimmel)

### Navigáció

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Space` | Parancsbeállítások megjelenítése |
| `Space Space` | Fájl megnyitása fuzzy kereséssel |
| `Space E` | Oldalsáv be-/kikapcsolása |
| `Space G G` | git vezérlők megjelenítése |
| `Space S G` | Keresés a fájl tartalmában |
| `Ctrl + W W` | Ugrás az oldalsáv és a szerkesztő között |
| `Ctrl + Left/right arrow` | Oldalsáv méretének módosítása |
| `Shift + H` | Ugrás a bal oldali fájllapra |
| `Shift + L` | Ugrás a jobb oldali fájllapra |
| `Space B D` | Fájllap bezárása |

### Az oldalsávban

| Gyorsbillentyű | Funkció |
| --- | --- |
| `A` | Új fájl hozzáadása a szülőkönyvtárban |
| `Shift + A` | Új alkönyvtár hozzáadása a szülőkönyvtárban |
| `D` | Kiemelt fájl/könyvtár törlése |
| `M` | Kiemelt fájl/könyvtár áthelyezése |
| `R` | Kiemelt fájl/könyvtár átnevezése |
| `?` | Súgó megjelenítése az összes parancshoz |

[Lásd a LazyVim által beállított összes Neovim gyorsbillentyűt](https://www.lazyvim.org/keymaps).

## Gyors emojik

A `Super + Ctrl + E` billentyűkombinációval megjeleníthetsz egy teljes emoji-választót, amely a választásodat egyenesen az éppen használt alkalmazásba írja, vagy használhatod ezeket a gyors elérési lehetőségeket. Nyomd meg a `Shift + CapsLock` billentyűkombinációt, engedd el, majd írd be az utána következő két billentyűt.

| Gyorsbillentyű | EM | Jel |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | mosoly |
| `Shift + CapsLock M C` | 😂 | sírás |
| `Shift + CapsLock M L` | 😍 | szeretet |
| `Shift + CapsLock M V` | ✌️ | győzelem |
| `Shift + CapsLock M H` | ❤️ | szív |
| `Shift + CapsLock M Y` | 👍 | igen |
| `Shift + CapsLock M N` | 👎 | nem |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | kívánság |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | csók |
| `Shift + CapsLock M E` | 🙄 | szemforgatás |
| `Shift + CapsLock M I` | 😉 | kacsintás |
| `Shift + CapsLock M P` | 🙏 | ima |
| `Shift + CapsLock M D` | 🤤 | nyáladzás |
| `Shift + CapsLock M M` | 💰 | pénz |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | koccintás |
| `Shift + CapsLock M O` |👌 | oké |
| `Shift + CapsLock M G` |👋 | üdvözlés |
| `Shift + CapsLock M A` |💪 | kar |
| `Shift + CapsLock M B` |🤯 | robbanó |

## Gyors kiegészítések

| Gyorsbillentyű | Kiegészítés |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | A neved (ahogy a beállításkor megadtad) |
| `Shift + CapsLock Space E` | Az e-mail címed (ahogy a beállításkor megadtad) |

További sajátokat is hozzáadhatsz a `~/.XCompose` szerkesztésével, majd a terminálban az `omarchy restart xcompose` parancs futtatásával, hogy a módosítások érvénybe lépjenek.
