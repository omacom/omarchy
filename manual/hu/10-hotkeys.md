# Gyorsbillentyűk

Ez a referencia az Omarchy által beállított összes gyorsbillentyűhöz. Nem kell kívülről megtanulnod: a `Super + K` a képernyőn megmutatja az összes fő gyorsbillentyűt (a `Super + Alt + K` a Tmux, a `Super + Ctrl + K` pedig a Herdr gyorsbillentyűit). Ha még csak most kezded, először olvasd el ezt: [ablakok és munkaterületek](08-navigation.md).

A Super PC-billentyűzeten a Windows billentyű, Mac-billentyűzeten pedig a Command.

## Hogyan épülnek fel a gyorsbillentyűk

Minden gyorsbillentyű egy síkon helyezkedik el, amelyet a módosítói határoznak meg, és minden síknak egy feladata van. Ettől nem mosódnak össze a gyorsbillentyűk, és ettől tudod általában kitalálni, hol keresd az adott dolgot.

| Sík | Mi tartozik ide | Példák |
| --- | --- | --- |
| `Super + key` | A rendszer: ablakok, munkaterületek, elrendezések és alapmenük | `Super + Space` Omarchy menü, `Super + W` ablak bezárása, `Super + F` teljes képernyő |
| `Super + Shift + key` | Alkalmazások | `Super + Shift + B` böngésző, `Super + Shift + E` e-mail, `Super + Shift + N` szerkesztő |
| `Super + Ctrl + key` | Panelek és rendszermenük | `Super + Ctrl + A` hang, `Super + Ctrl + N` hálózat, `Super + Ctrl + C` rögzítés menü |
| `Super + Ctrl + Alt + key` | Gyorsműveletek és jelzések | `Super + Ctrl + Alt + T` idő megjelenítése, `Super + Ctrl + Alt + B` akkumulátor, `Super + Ctrl + Alt + C` képernyőfotó |

Ha egy gyorsbillentyűhöz hozzáadod az `Alt` billentyűt, ugyanannak a dolognak egy változatát kapod, soha nem valami teljesen mást:

- `Super + Shift + B` megnyitja a böngészőt; a `Super + Shift + Alt + B` privát ablakot nyit
- `Super + Shift + E` megnyitja az e-mailt; a `Super + Shift + Alt + E` újat kezd
- `Super + F` teljes képernyőre vált; a `Super + Alt + F` teljes szélességre vált
- `Super + Ctrl + C` megnyitja a rögzítés menüt; a `Super + Ctrl + Alt + C` kihagyja a menüt és képernyőfotót készít

Amikor új gyorsbillentyűt adsz hozzá:

1. Válaszd ki a síkot abból, mit csinál, majd válaszd ki a billentyűt.
2. Ne mozgass el egy meglévő gyorsbillentyűt, hogy helyet csinálj neki. Keress szabad billentyűt a megfelelő síkon.
3. Az `Alt` billentyűt csak a nélküle használt gyorsbillentyű változatához használd.

Néhány gyorsbillentyű megszegi ezeket a szabályokat, mert úgy kényelmes. A `Shift` nyíllal vagy `Tab` billentyűvel mozgat vagy visszafelé lép ahelyett, hogy alkalmazást nyitna, és a `Print`, a médiabillentyűk, az `Alt + Tab` és a `Ctrl + Alt + Del` ugyanúgy működnek, mint mindenhol máshol. Ezek kivételek, nem követendő minták.

Ha egy alapértelmezés nem felel meg neked (mondjuk a `Super + Shift + S` billentyűt szeretnéd képernyőfotókhoz, mint Windows alatt), kösd újra az Omarchy menüben a _Setup > Keyboard > Keybindings_ alatt.

## Navigálás

Ezek végigvezetéséhez lásd: [ablakok és munkaterületek](08-navigation.md).

### Menük és súgó

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Space` | Omarchy menü (alkalmazások és minden más) |
| `Super + Alt + Space` | Alkalmazások rácsnézete |
| `Super + D` | Ügynökpárbeszéd indítása vagy leállítása (a befejezéshez mondd azt, hogy „stop”) |
| `Super + Escape` | Rendszermenü (felfüggesztés, újraindítás stb.) |
| `Super + Ctrl + L` | Számítógép zárolása |
| `Super + K` | Az összes gyorsbillentyű megjelenítése |
| `Super + Alt + K` | A tmux gyorsbillentyűinek megjelenítése |
| `Super + Ctrl + K` | A herdr gyorsbillentyűinek megjelenítése |
| `Super + I` | Beviteli nyelv váltása (több kiosztás vagy beviteli mód esetén) |
| `Super + Shift + I` | Visszaváltás az előző beviteli nyelvre |

### Ablakok és fókusz

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + W` or `Super + Q` | Ablak bezárása |
| `Ctrl + Alt + Del` | Az összes ablak bezárása |
| `Super + M` | Ablak lekicsinyítése a dokkra |
| `Super + T` | Ablak váltása csempézett és lebegő mód között |
| `Super + J` | Ablak helyzetének váltása (vízszintes/függőleges) |
| `Super + O` | Ablak átkapcsolása sticky'n'floating módba |
| `Super + F` | Teljes képernyő |
| `Super + Alt + F` | Teljes szélesség |
| `Super + Ctrl + F` | Teljes képernyő az ablakon belül |
| `Super + Arrow` | Fókusz mozgatása a nyíl irányában lévő ablakra, a képernyő szélén átlépve az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Ablak cseréje a nyíl irányában lévő másik ablakkal, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Left Mouse` | Ablak húzása |
| `Super + Right Mouse` | Ablak átméretezése |
| `Alt + Tab` | Léptetés előre az aktív munkaterület ablakai között |
| `Alt + Shift + Tab` | Léptetés visszafelé az aktív munkaterület ablakai között |

### Elrendezések

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + L` | Léptetés a dwindle, floating és scrolling elrendezések között |
| `Super + Alt + L` | Léptetés az elrendezések között visszafelé |

### Munkaterületek

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + 1…9/0` | Ugrás a megadott munkaterületre (a 0 a 10-es) a fókuszban lévő monitoron |
| `Super + Tab` | Ugrás a következő munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + Tab` | Ugrás az előző munkaterületre a fókuszban lévő monitoron |
| `Super + Ctrl + Tab` | Ugrás a korábbi munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + 1…9/0` | Ablak áthelyezése munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + Alt + 1…9/0` | Ablak áthelyezése munkaterületre a fókuszban lévő monitoron, követés nélkül |
| `Super + Scroll Wheel` | Görgetés a munkaterületek között a fókuszban lévő monitoron |
| `Super + S` | A teljes scratchpad ki- és bekapcsolása |
| `Super + Alt + S` | Ablak áthelyezése a teljes scratchpadra |
| `Super + the key above Tab` (amerikai kiosztásokon a grave billentyű) | A Quake konzol ki- és bekapcsolása |
| `Super + Shift + the key above Tab` (amerikai kiosztásokon a grave billentyű) | Ablak áthelyezése a Quake konzolba |

Érintőpadon a három- és négyujjas lapozás munkaterületeket vált, ablakokat mozgat, valamint megnyitja a menüt és a Quake konzolt; a gesztusokat lásd itt: [billentyűzet, egér és érintőpad](35-keyboard-mouse-trackpad.md).

### Monitorok és nagyítás

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Ablak áthelyezése az abban az irányban lévő monitorra |
| `Super + Shift + Alt + Arrows` | Munkaterület áthelyezése az abban az irányban lévő monitorra |
| `Ctrl + Alt + Tab`| Fókusz léptetése előre a monitorok között |
| `Ctrl + Alt + Shift + Tab`| Fókusz léptetése visszafelé a monitorok között |
| `Super + /` | Léptetés előre a monitor méretezési lehetőségei között |
| `Super + Alt + /` | Léptetés visszafelé a monitor méretezési lehetőségei között |
| `Super + Ctrl + Z` | Nagyítás a képernyőn (ismételd a nagyobb nagyításhoz) |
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
| `Super + Home` | A mentett ablakszélesség visszaállítása |

Az átméretezés a 0 billentyűtől jobbra lévő két billentyűt használja, akármit is nyomtattak rájuk a billentyűzeteden: `-` és `=` az amerikai billentyűzeteken, `+` és `´` a dán és svéd billentyűzeteken, `+` és `\` a norvég billentyűzeteken, `ß` és `´` a német billentyűzeteken, `'` és `¡` a spanyol billentyűzeteken, valamint `-` és `^` a japán (JIS) billentyűzeteken. A `Super + K` úgy sorolja fel őket, ahogyan a billentyűzetedre nyomtatták őket. JIS kiosztáson a `Super + ^` a `Super + Equal`, míg a `Super + Shift + -` (amely `=` jelet ír) a `Super + Shift + Minus`. A monitor méretezése és a jelszókezelő a `/` billentyűt használja; azokon a kiosztásokon, amelyek a `/` jelet csak a Shift billentyűvel írják, ahogyan a legtöbb európai kiosztás is, helyette a jobb oldali Shift billentyűtől balra lévő billentyűt használják (dán és német kiosztáson a `-` billentyűt).

### Ablakcsoportok

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + G` | Ablakcsoportosítás ki- és bekapcsolása |
| `Super + Alt + G` | Ablak kivétele a csoportból |
| `Super + Alt + Tab` | Léptetés a csoport ablakai között |
| `Super + Alt + Shift + Tab` | Léptetés visszafelé a csoport ablakai között |
| `Super + Alt + Scroll Wheel` | Léptetés a csoport ablakai között |
| `Super + Alt + 1/2/3/4/5` | Ugrás a csoport megadott ablakára |
| `Super + Alt + Arrow` | Ablak áthelyezése csoportba a nyíl irányában, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Ctrl + Left/Right` | Mozgás az ablakok között egy csempézett csoporton belül |

## Rendszervezérlés

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Hangpanel    |
| `Super + Ctrl + B`           | Bluetooth panel    |
| `Super + Ctrl + N`           | Wifi/hálózati panel    |
| `Super + Ctrl + D`           | Kijelzőpanel    |
| `Super + Ctrl + P`           | Energiapanel    |
| `Super + Ctrl + X`           | Ügynökök panel    |
| `Super + Ctrl + Alt + D`           | Naptárpanel    |
| `Super + Ctrl + Alt + E`           | Világóra panel    |
| `Super + Ctrl + 1-9`           | Sávpanel ki- és bekapcsolása pozíció szerint    |
| `Super + Ctrl + S` | Megosztás menü (a LocalSend segítségével) |
| `Super + Ctrl + C` | Rögzítés menü (képernyőfotó, felvétel, színválasztó) |
| `Super + Ctrl + O` | Kapcsolómenü |
| `Super + Ctrl + H` | Hardvermenü |
| `Super + Ctrl + E` | Emoji-választó |
| `Super + Ctrl + .` | Média átkódolása |
| `Super + Shift + Ctrl + A` | Az alapértelmezett ügynököd indítása |
| `Power` key | Rendszermenü |
| `Super + Shift + Copilot` key | Omarchy menü |

## Finomhangolás

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | A képernyő maximális fényereje |
| `Shift + Brightness Down` | A képernyő minimális fényereje |
| `Alt + Brightness Up/Down` | Pontos, 1%-os fényerő-változtatások |
| `Alt + Volume Up/Down` | Pontos, 1%-os hangerő-változtatások |
| `Keyboard Brightness Up/Down` | Billentyűzet-háttérvilágítás erősebben/gyengébben |
| `Keyboard Backlight` | Léptetés a billentyűzet-háttérvilágítás szintjei között |
| `Ctrl + Brightness Up/Down` | Billentyűzet-háttérvilágítás erősebben/gyengébben azokon a billentyűzeteken, amelyeken nincsenek saját billentyűk ehhez |
| `Mic Mute` | A mikrofon némítása |
| `Shift + Mute` | Hangkimenet váltása |
| `Touchpad Toggle` | Az érintőpad be- vagy kikapcsolása |
| `Display` key | A munkaterület elrendezésének léptetése |
| `Alt + Play` | Következő szám |
| `Alt + Shift + Play` | Előző szám |

## Alkalmazások indítása

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminál    |
| `Super + Alt + Return` | Tmux terminál |
| `Super + Ctrl + Return` | Herdr (ügynökkezelő) |
| `Super + Shift + Return` or `Super + Shift + B`  | Böngésző    |
| `Super + Shift + Alt + B`           | Böngésző (privát/inkognitó)    |
| `Super + Shift + F`           | Fájlkezelő    |
| `Super + Shift + Alt + F`           | Fájlkezelő a terminál cwd mappájában    |
| `Super + Shift + M`           | Zene (Spotify)    |
| `Super + Shift + Alt + M`           | Zene (cliamp)    |
| `Super + Shift + /`           | Jelszókezelő (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Számológép (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, a telepítése után)    |
| `Super + Shift + T`           | Aktivitás (btop)    |
| `Super + Shift + N`           | Szerkesztő (Plain, vagy az általad választott alapértelmezett)  |
| `Super + Shift + C`           | Naptár ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Új e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Üzenetküldő (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Üzenetküldő (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Üzenetküldő (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Írás (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (új bejegyzés) |
| `Super + Shift + Y`           | YouTube |

A gyorsbillentyűket a _Setup > Keyboard > Keybindings_ alatt módosíthatod vagy adhatsz hozzá újakat.

A kínai kiadásban azoknak a szolgáltatásoknak a gyorsbillentyűi, amelyek Kína szárazföldi részén nem működnek, a helyi megfelelőikre mutatnak: a `Super + Shift + A` a DeepSeek szolgáltatást nyitja meg, a `Super + Shift + Alt + A` a Qwen szolgáltatást, a `Super + Shift + Y` a Bilibili szolgáltatást, a `Super + Shift + S` az Amap szolgáltatást, a `Super + Shift + X` pedig a Weibo szolgáltatást. A Spotify, a Signal, a HEY, a WhatsApp, a Google Messages és a Google Photos gyorsbillentyűi ott nincsenek hozzárendelve.

## Univerzális vágólap

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + A`           | Az összes kijelölése azokban az alkalmazásokban, amelyek támogatják a `Ctrl + A` billentyűt    |
| `Super + C`           | Másolás    |
| `Super + X`           | Kivágás (terminálban nem)    |
| `Super + V`           | Beillesztés    |
| `Super + Ctrl + V`           | Vágólapkezelő    |

Ezek mindenhol működnek, a terminálban is. Lásd: [vágólap](11-unified-clipboard-history.md).

## Rögzítés

| Gyorsbillentyű              | Funkció                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Képernyőfotó                      |
| `Super + Ctrl + Alt + C`            | Képernyőfotó (ugyanaz a felvétel, a Print Screen billentyű nélküli billentyűzetekhez) |
| `Super + Ctrl + C` | Rögzítés menü |
| `Alt + Print Screen`            | Képernyőfelvétel                     |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menü kihagyásával (a leállításhoz nyomd meg újra) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése a vágólapra |
| `Super + Alt + [` | A webkamera-réteg kicsinyítése felvétel közben |
| `Super + Alt + ]` | A webkamera-réteg nagyítása felvétel közben |
| `Alt + Shift + L` | Az aktuális URL másolása webalkalmazásból vagy böngészőből |
| `Alt + Shift + D` | Az aktuális oldalon lévő videó letöltése a `~/Videos` mappába |
| `Alt + Space` | Diktálás indítása/leállítása (ehhez a _Setup > Defaults > Dictation_ szükséges) |
| `Right Alt` | Tartsd lenyomva a diktáláshoz (ehhez a _Setup > Defaults > Dictation_ szükséges) |

Képernyőfelvételeknél a gyorsbillentyű először megkérdezi, milyen hangot szeretnél, majd elindítja a felvételt. A leállításhoz nyomd meg újra. A részleteket lásd itt: [képernyőfotók és felvétel](14-screenshots-recording.md).

Az összes rögzítési lehetőség elérhető az Omarchy menüben (`Super + Space`) a _Trigger > Capture_ alatt is.

## Értesítések

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + ,` | Művelet a legutóbbi értesítésen: nyisd meg, vagy nyomd meg az egyetlen gombját, válassz a lehetőségei közül, vagy zárd be, ha egy sincs neki  |
| `Super + Shift + ,` | Az összes értesítés bezárása |
| `Super + Ctrl + ,` | Értesítések vezérlése a billentyűzettel  |
| `Super + Alt + ,` | A legutóbbi értesítés bezárása  |
| `Super + Shift + Alt + ,` | Az értesítési előzmények megnyitása  |
| `Super + Ctrl + Alt + ,` | Az értesítések némításának ki- és bekapcsolása  |

## Stílus

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Új téma választása (akkor is: `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Témaháttér választása (akkor is: `Super + Ctrl + Space`) |
| `Super + Backspace` | Átlátszóság ki- és bekapcsolása egy ablakon |
| `Super + Ctrl + Backspace` | Egyetlen ablak négyzetes képarányának ki- és bekapcsolása |

Saját háttérképeket az Omarchy menüben az _Install > Style > Background_ lehetőséggel adhatsz hozzá.

Az összes stílusbeállítás elérhető az Omarchy menüben (`Super + Space`) az _Appearance_ alatt is.

## Kapcsolók

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | A zárolás ki- és bekapcsolása tétlenség esetén |
| `Super + Ctrl + Delete` | A laptop kijelzőjének be-/kikapcsolása |
| `Super + Ctrl + Alt + Delete` | A laptop kijelzőtükrözésének ki- és bekapcsolása |
| `Super + Shift + Space` | A felső sáv ki- és bekapcsolása  |
| `Shift + Play` | Váltás a következő médiaforrásra |
| `Super + Shift + Backspace` | Az ablakok közötti térköz ki- és bekapcsolása |
| `Super + Ctrl + Alt + F` | A teljes képernyős asztal ki- és bekapcsolása (felső sáv + ablakok közötti térköz) |

## Emlékeztetők

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Emlékeztető beállítása  |
| `Super + Ctrl + Alt + R` | Az összes emlékeztető megtekintése  |
| `Super + Ctrl + Shift + R` | Az összes emlékeztető törlése  |

## Jelzések

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Az idő megjelenítése értesítésként  |
| `Super + Ctrl + Alt + B` | Az akkumulátor megjelenítése értesítésként  |
| `Super + Ctrl + Alt + W` | Az időjárás értesítésként való megjelenítésének ki- és bekapcsolása  |

## Tmux

A legtöbb Tmux gyorsbillentyű az előtag billentyűvel kezdődik: nyomd meg, engedd el, majd nyomd meg a következő billentyűt. Az előtag a `Ctrl + Space` (a `Ctrl + B` is működik). Ezeket a gyorsbillentyűket a `~/.config/tmux/tmux.conf` fájlban módosíthatod. Hogy mi a Tmux, lásd itt: [terminál](25-terminal.md#tmux).

### Panelek

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + v` | Panel felosztása mellé (függőleges) |
| `Prefix + h` | Panel felosztása alá (vízszintes) |
| `Prefix + x` | Panel megszüntetése |
| `Prefix + z` | A panel nagyításának ki- és bekapcsolása (teljes képernyő) |
| `Alt + Return` | Panel felosztása alá (előtag nélkül) |
| `Alt + Shift + Return` | Panel felosztása mellé (előtag nélkül) |
| `Alt + Escape` | Panel megszüntetése (előtag nélkül) |
| `Ctrl + Alt + Arrows` | Mozgás a panelek között |
| `Ctrl + Alt + Shift + Arrows` | Panelek átméretezése |

### Ablakok

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + c` | Új ablak |
| `Prefix + k` | Ablak megszüntetése |
| `Prefix + r` | Ablak átnevezése |
| `Alt + 1-9` | Ugrás a megadott ablakra |
| `Alt + Arrow Left/Right` | Mozgás az ablakok között |
| `Alt + Shift + Arrow Left/Right` | Ablak mozgatása balra/jobbra |

### Munkamenetek

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + C` | Új munkamenet |
| `Prefix + K` | Munkamenet megszüntetése |
| `Prefix + R` | Munkamenet átnevezése |
| `Prefix + N` | Következő munkamenet |
| `Prefix + P` | Előző munkamenet |
| `Alt + Arrow Up/Down` | Mozgás a munkamenetek között |
| `Prefix + s` | Munkamenetek listázása |
| `Prefix + d` | Leválás a munkamenetről |

### Másolási mód (vi-stílusú)

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + [` | Belépés másolási módba |
| `v` | Kijelölés megkezdése (másolási módban) |
| `y` | A kijelölés másolása (másolási módban) |

### Általános

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + q` | A konfiguráció újratöltése |
| `Prefix + ?` | A Tmux gyorsbillentyűinek megjelenítése |
| `Prefix + :` | Parancssor |

### Tmux elrendezési függvények

Ezeket a függvényeket egy Tmux munkameneten belül kell futtatni. Hogy melyik hogyan néz ki, lásd itt: [Tmux elrendezési függvények](25-terminal.md#tmux-layout-functions).

| Parancs | Funkció |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása szerkesztővel, AI-val és terminállal |
| `tdlm <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása alkönyvtáranként |
| `tds` | Fejlesztői négyzet létrehozása szerkesztővel, diff-figyelővel, terminállal és opencode programmal |
| `tsl <count> <command>` | Többpaneles raj elrendezés létrehozása |

## Ghostty terminál

A Ghostty az egyik [terminál](25-terminal.md), amelyet az Omarchy menüben az _Install > Terminal_ lehetőséggel telepíthetsz.

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Új felosztás lent |
| `Ctrl + Shift + O` | Új felosztás oldalt |
| `Ctrl + Alt + Arrows` | Mozgás a felosztások között |
| `Super + Ctrl + Shift + Arrows` | Felosztás átméretezése 10 sorral |
| `Super + Ctrl + Shift + Alt + Arrows` | Felosztás átméretezése 100 sorral |
| `Ctrl + Shift + T` | Új lap  |
| `Ctrl + Shift + Arrows` | Mozgás a lapok között |
| `Alt + Numbers` | Ugrás a megadott lapra |
| `Shift + Pg Up/Down` | Az előzmények görgetése |
| `Ctrl + Left mouse` | Hivatkozás megnyitása a böngészőben |

## Fájlkezelő

| Gyorsbillentyű              | Funkció                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ugrás egy elérési útra                     |
| `Space`               | Fájl előnézete (a nyilakkal lehet navigálni) |
| `Alt + Up`       | Fel a szülőmappába        |

## Neovim (w/ lazyvim)

### Navigálás

| Gyorsbillentyű                   | Funkció                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Parancslehetőségek megjelenítése            |
| `Space Space`              | Fájl megnyitása fuzzy kereséssel      |
| `Space E`                  | Az oldalsáv ki- és bekapcsolása                  |
| `Space G G`                | A git vezérlőinek megjelenítése               |
| `Space S G`                | Keresés a fájl tartalmában             |
| `Ctrl + W W`               | Ugrás az oldalsáv és a szerkesztő között |
| `Ctrl + Left/right arrow`  | Az oldalsáv méretének módosítása          |
| `Shift + H`                      | Ugrás a bal oldali fájllapra             |
| `Shift + L`                      | Ugrás a jobb oldali fájllapra            |
| `Space B D`                | Fájllap bezárása                  |

### Az oldalsávban

| Gyorsbillentyű                   | Funkció                        |
| ------------------------ | ------------------------------- |
| `A`                        | Új fájl hozzáadása a szülőkönyvtárban      |
| `Shift + A`                | Új alkönyvtár hozzáadása a szülőkönyvtárban    |
| `D`                        | A kijelölt fájl/könyvtár törlése     |
| `M`                        | A kijelölt fájl/könyvtár áthelyezése       |
| `R`                        | A kijelölt fájl/könyvtár átnevezése     |
| `?`                        | Az összes parancs súgójának megjelenítése      |

[Lásd a LazyVim által beállított összes Neovim gyorsbillentyűt](https://www.lazyvim.org/keymaps).

## Gyors emojik

A `Super + Ctrl + E` billentyűvel megjeleníthetsz egy teljes emoji-választót, amely a választásodat egyenesen abba az alkalmazásba írja, amelyben éppen vagy, vagy használhatod ezeket a gyorselérési lehetőségeket. Nyomd meg a `Shift + CapsLock` billentyűt, engedd el, majd írd be az utána következő két billentyűt.

| Gyorsbillentyű       | EM | Jelentés       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | mosoly      |
| `Shift + CapsLock M C` | 😂 | sírás        |
| `Shift + CapsLock M L` | 😍 | szerelem       |
| `Shift + CapsLock M V` | ✌️ | győzelem    |
| `Shift + CapsLock M H` | ❤️ | szív      |
| `Shift + CapsLock M Y` | 👍 | igen        |
| `Shift + CapsLock M N` | 👎 | nem         |
| `Shift + CapsLock M F` | 🖕 | baszd meg       |
| `Shift + CapsLock M W` | 🤞 | kívánság       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | csók       |
| `Shift + CapsLock M E` | 🙄 | szemforgatás    |
| `Shift + CapsLock M I` | 😉 | kacsintás       |
| `Shift + CapsLock M P` | 🙏 | ima |
| `Shift + CapsLock M D` | 🤤 | nyálcsorgatás      |
| `Shift + CapsLock M M` | 💰 | pénz      |
| `Shift + CapsLock M X` | 🎉 | ünneplés |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | koccintás      |
| `Shift + CapsLock M O` |👌 | oké |
| `Shift + CapsLock M G` |👋 | üdvözlés |
| `Shift + CapsLock M A` |💪 | kar |
| `Shift + CapsLock M B` |🤯 | fejrobbanás |

## Gyors kiegészítések

| Gyorsbillentyű       | Kiegészítés       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (gondolatjel)   |
| `Shift + CapsLock Space N` | A neved (ahogyan a beállításkor megadtad)  |
| `Shift + CapsLock Space E` | Az e-mail-címed (ahogyan a beállításkor megadtad)  |

További sajátokat a `~/.XCompose` szerkesztésével adhatsz hozzá, majd a terminálban futtasd az `omarchy restart xcompose` parancsot, hogy a változások érvénybe lépjenek.
