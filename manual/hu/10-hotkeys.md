# Gyorsbillentyűk

Ez a referencia az Omarchy által beállított összes gyorsbillentyűhöz. Nem kell kívülről megtanulnod: a `Super + K` megjeleníti az összes fő gyorsbillentyűt a képernyőn (a `Super + Alt + K` a Tmux-osokat, a `Super + Ctrl + K` pedig a Herdr-osokat). Ha még csak most kezded, először olvasd el az [ablakok és munkaterületek](08-navigation.md) részt.

A Super PC-billentyűzeten a Windows billentyű, Mac-billentyűzeten pedig a Command.

## Hogyan épülnek fel a gyorsbillentyűk

Minden gyorsbillentyű egy síkon helyezkedik el, amelyet a módosító billentyűi határoznak meg, és minden síknak egy feladata van. Ettől nem mosódnak össze a gyorsbillentyűk, és általában ki is tudod találni, hol keresd az adott funkciót.

| Sík | Mi található ott | Példák |
| --- | --- | --- |
| `Super + key` | A rendszer: ablakok, munkaterületek, elrendezések és alapmenük | `Super + Space` Omarchy menü, `Super + W` ablak bezárása, `Super + F` teljes képernyő |
| `Super + Shift + key` | Alkalmazások | `Super + Shift + B` böngésző, `Super + Shift + E` e-mail, `Super + Shift + N` szerkesztő |
| `Super + Ctrl + key` | Panelek és rendszermenük | `Super + Ctrl + A` hang, `Super + Ctrl + N` hálózat, `Super + Ctrl + C` rögzítés menü |
| `Super + Ctrl + Alt + key` | Gyors műveletek és közlemények | `Super + Ctrl + Alt + T` idő megjelenítése, `Super + Ctrl + Alt + B` akkumulátor, `Super + Ctrl + Alt + C` képernyőkép |

Ha egy gyorsbillentyűhöz hozzáadod az `Alt` billentyűt, ugyanannak a dolognak egy változatát kapod, soha nem valami teljesen mást:

- A `Super + Shift + B` megnyitja a böngészőt; a `Super + Shift + Alt + B` privát ablakot nyit
- A `Super + Shift + E` megnyitja az e-mailt; a `Super + Shift + Alt + E` újat kezd
- A `Super + F` teljes képernyőre vált; a `Super + Alt + F` teljes szélességre vált
- A `Super + Ctrl + C` megnyitja a rögzítés menüt; a `Super + Ctrl + Alt + C` kihagyja a menüt, és képernyőképet készít

Gyorsbillentyű hozzáadásakor:

1. A síkot abból válaszd ki, mit csinál, utána válaszd ki a billentyűt.
2. Ne mozgass el egy meglévő gyorsbillentyűt, hogy helyet csinálj. Keress egy szabad billentyűt a megfelelő síkon.
3. Az `Alt` billentyűt csak a nélküle használt gyorsbillentyű változatához használd.

Néhány gyorsbillentyű megszegi ezeket a szabályokat, mert úgy kényelmes. A `Shift` egy nyíllal vagy a `Tab` billentyűvel mozgat vagy visszafelé léptet ahelyett, hogy alkalmazást nyitna, a `Print`, a médiabillentyűk, az `Alt + Tab` és a `Ctrl + Alt + Del` pedig úgy működnek, ahogyan mindenütt máshol is. Ezek kivételek, nem másolandó minták.

Ha egy alapértelmezés nem felel meg neked (mondjuk a `Super + Shift + S` billentyűkombinációt szeretnéd képernyőképekhez, mint Windows alatt), kösd át az Omarchy menü _Setup > Keyboard > Keybindings_ pontja alatt.

## Navigálás

Ezek végigvezetését lásd az [ablakok és munkaterületek](08-navigation.md) részben.

### Menük és súgó

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Space` | Omarchy menü (alkalmazások és minden más) |
| `Super + Alt + Space` | Alkalmazásrács |
| `Super + D` | Beszélgetés indítása vagy leállítása Omival (a befejezéshez mondd: „stop”) |
| `Super + Escape` | Rendszermenü (felfüggesztés, újraindítás stb.) |
| `Super + Ctrl + L` | Számítógép zárolása |
| `Super + K` | Összes gyorsbillentyű megjelenítése |
| `Super + Alt + K` | Tmux-gyorsbillentyűk megjelenítése |
| `Super + Ctrl + K` | Herdr-gyorsbillentyűk megjelenítése |
| `Super + I` | Beviteli nyelv váltása (egynél több kiosztás vagy beviteli mód esetén) |
| `Super + Shift + I` | Beviteli nyelv visszafelé váltása |

### Ablakok és fókusz

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + W` vagy `Super + Q` | Ablak bezárása |
| `Ctrl + Alt + Del` | Összes ablak bezárása |
| `Super + M` | Ablak lekicsinyítése a dokkra |
| `Super + T` | Váltás az ablak csempézett/lebegő állapota között |
| `Super + J` | Ablakpozíció váltása (vízszintes/függőleges) |
| `Super + O` | Ablak sticky'n'floating módba ugrasztásának be-/kikapcsolása |
| `Super + F` | Teljes képernyőre váltás |
| `Super + Alt + F` | Teljes szélességre váltás |
| `Super + Ctrl + F` | Teljes képernyőre váltás az ablakon belül |
| `Super + Arrow` | Fókusz áthelyezése a nyíl irányában lévő ablakra, a képernyő szélén átlépve az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Ablak felcserélése a nyíl irányában lévő másik ablakkal, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Left Mouse` | Ablak húzása |
| `Super + Right Mouse` | Ablak átméretezése |
| `Alt + Tab` | Léptetés előre az aktív munkaterület ablakai között |
| `Alt + Shift + Tab` | Léptetés hátra az aktív munkaterület ablakai között |

### Elrendezések

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + L` | Végigléptetés a dwindle, floating és scrolling elrendezéseken |
| `Super + Alt + L` | Végigléptetés az elrendezéseken fordított sorrendben |

### Munkaterületek

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + 1…9/0` | Ugrás a megadott munkaterületre (a 0 a 10-es) a fókuszban lévő monitoron |
| `Super + Tab` | Ugrás a következő munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + Tab` | Ugrás az előző munkaterületre a fókuszban lévő monitoron |
| `Super + Ctrl + Tab` | Ugrás a korábbi munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + 1…9/0` | Ablak áthelyezése munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + Alt + 1…9/0` | Ablak áthelyezése munkaterületre a fókuszban lévő monitoron anélkül, hogy követnéd |
| `Super + Scroll Wheel` | Görgetés a munkaterületek között a fókuszban lévő monitoron |
| `Super + S` | Teljes scratchpad be-/kikapcsolása |
| `Super + Alt + S` | Ablak áthelyezése a teljes scratchpadra |
| `Super + U` | Az ügynök-munkaterület megjelenítése vagy elrejtése, ahol az ügynökök az utadból félrehúzódva dolgoznak |
| `Super + the key above Tab` (az amerikai kiosztásokon a grave billentyű) | Quake-konzol be-/kikapcsolása |
| `Super + Shift + the key above Tab` (az amerikai kiosztásokon a grave billentyű) | Ablak áthelyezése a Quake-konzolra |

Érintőpadon a három- és négyujjas pöccintések munkaterületet váltanak, ablakokat mozgatnak, és megnyitják a menüt és a Quake-konzolt; a gesztusokat lásd a [billentyűzet, egér és érintőpad](35-keyboard-mouse-trackpad.md) részben.

### Monitorok és nagyítás

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Ablak áthelyezése az abban az irányban lévő monitorra |
| `Super + Shift + Alt + Arrows` | Munkaterület áthelyezése az abban az irányban lévő monitorra |
| `Ctrl + Alt + Tab`| Fókusz léptetése előre a monitorok között |
| `Ctrl + Alt + Shift + Tab`| Fókusz léptetése hátra a monitorok között |
| `Super + /` | Léptetés előre a monitor méretezési lehetőségei között |
| `Super + Alt + /` | Léptetés hátra a monitor méretezési lehetőségei között |
| `Super + Ctrl + Z` | Nagyítás a képernyőn (ismételd a további nagyításhoz) |
| `Super + Ctrl + Alt + Z` | Teljes kicsinyítés a képernyőről |

### Ablakok átméretezése

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Minus` | Ablak szélesítése balra |
| `Super + Equal` | Ablak szűkítése balra |
| `Super + Shift + Minus` | Ablak szűkítése felfelé |
| `Super + Shift + Equal` | Ablak szélesítése lefelé |
| `Super + Alt + Minus/Equal` | Ugyanaz az átméretezés kisebb lépésekben |
| `Super + Ctrl + Minus/Equal` | Ugyanaz az átméretezés nagyobb lépésekben |
| `Super + Alt + Home` | Ablak szélességének mentése |
| `Super + Home` | Mentett ablaks szélesség visszaállítása |

Az átméretezés a 0-tól jobbra lévő két billentyűt használja, akármit is nyomtattak rájuk a billentyűzeteden: amerikai billentyűzeteken `-` és `=`, dán és svéd billentyűzeteken `+` és `´`, norvég billentyűzeteken `+` és `\`, német billentyűzeteken `ß` és `´`, spanyol billentyűzeteken `'` és `¡`, japán (JIS) billentyűzeteken pedig `-` és `^`. A `Super + K` úgy sorolja fel őket, ahogyan a billentyűzeteden szerepelnek. JIS-kiosztáson a `Super + ^` a `Super + Equal`, míg a `Super + Shift + -` (amely `=` jelet ír) a `Super + Shift + Minus`. A monitor méretezése és a jelszókezelő a `/` billentyűt használja; azokon a kiosztásokon, amelyeken a `/` csak Shift-tel írható – mint a legtöbb európain –, helyette a jobb Shift-től balra lévő billentyűt használják (dán és német kiosztáson a `-` billentyűt).

### Ablakcsoportok

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + G` | Ablakok csoportosításának be-/kikapcsolása |
| `Super + Alt + G` | Ablak kivétele a csoportosításból |
| `Super + Alt + Tab` | Léptetés a csoportosítás ablakai között |
| `Super + Alt + Shift + Tab` | Léptetés hátra a csoportosítás ablakai között |
| `Super + Alt + Scroll Wheel` | Léptetés a csoportosítás ablakai között |
| `Super + Alt + 1/2/3/4/5` | Ugrás a csoportosítás megadott ablakára |
| `Super + Alt + Arrow` | Ablak bevitele a csoportosításba a nyíl irányában, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Ctrl + Left/Right` | Mozgás az ablakok között egy csempézett csoporton belül |

## Rendszervezérlők

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Hangpanel    |
| `Super + Ctrl + B`           | Bluetooth-panel    |
| `Super + Ctrl + N`           | Wifi/hálózati panel    |
| `Super + Ctrl + D`           | Kijelzőpanel    |
| `Super + Ctrl + P`           | Energiapanel    |
| `Super + Ctrl + X`           | Ügynökök panel    |
| `Super + Ctrl + Alt + D`           | Naptárpanel    |
| `Super + Ctrl + Alt + E`           | Világóra-panel    |
| `Super + Ctrl + 1-9`           | Sávpanel be-/kikapcsolása pozíció szerint    |
| `Super + Ctrl + S` | Megosztás menü (LocalSend segítségével) |
| `Super + Ctrl + C` | Rögzítés menü (képernyőkép, felvétel, színválasztó) |
| `Super + Ctrl + O` | Váltások menüje |
| `Super + Ctrl + H` | Hardvermenü |
| `Super + Ctrl + E` | Emoji-választó |
| `Super + Ctrl + .` | Média átkódolása |
| `Super + Shift + Ctrl + A` | Az alapértelmezett ügynököd elindítása |
| `Power` billentyű | Rendszermenü |
| `Super + Shift + Copilot` billentyű | Omarchy menü |

## Beállítások

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximális képernyőfényerő |
| `Shift + Brightness Down` | Minimális képernyőfényerő |
| `Alt + Brightness Up/Down` | Pontos, 1%-os fényerő-változtatások |
| `Alt + Volume Up/Down` | Pontos, 1%-os hangerő-változtatások |
| `Keyboard Brightness Up/Down` | Billentyűzet-háttérvilágítás erősebben/halványabban |
| `Keyboard Backlight` | Végigléptetés a billentyűzet-háttérvilágítás szintjein |
| `Ctrl + Brightness Up/Down` | Billentyűzet-háttérvilágítás erősebben/halványabban, olyan billentyűzeteken, amelyeken nincsenek erre saját billentyűk |
| `Mic Mute` | Mikrofon némítása |
| `Shift + Mute` | Hangkimenet váltása |
| `Touchpad Toggle` | Érintőpad be- vagy kikapcsolása |
| `Display` billentyű | Munkaterület-elrendezés ciklikus váltása |
| `Alt + Play` | Következő szám |
| `Alt + Shift + Play` | Előző szám |

## Alkalmazások indítása

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminál    |
| `Super + Alt + Return` | Tmux-terminál |
| `Super + Ctrl + Return` | Herdr (ügynökkezelő) |
| `Super + Shift + Return` vagy `Super + Shift + B`  | Böngésző    |
| `Super + Shift + Alt + B`           | Böngésző (privát/inkognitó)    |
| `Super + Shift + F`           | Fájlkezelő    |
| `Super + Shift + Alt + F`           | Fájlkezelő a terminál cwd-jében    |
| `Super + Shift + M`           | Zene (Spotify)    |
| `Super + Shift + Alt + M`           | Zene (cliamp)    |
| `Super + Shift + /`           | Jelszókezelő (1password)    |
| `Super + Shift + Q` vagy `Calculator` billentyű  | Számológép (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, telepítés után)    |
| `Super + Shift + T`           | Aktivitás (btop)    |
| `Super + Shift + N`           | Szerkesztő (Plain, vagy a választott alapértelmezetted)  |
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
| `Super + Shift + Alt + X`           | X (új poszt) |
| `Super + Shift + Y`           | YouTube |

Gyorsbillentyűket az _Setup > Keyboard > Keybindings_ alatt módosíthatsz vagy adhatsz hozzá.

A kínai kiadásban azok a gyorsbillentyűk, amelyek a szárazföldi Kínában nem működő szolgáltatásokhoz tartoznak, a helyi megfelelőikre mutatnak: a `Super + Shift + A` a DeepSeek szolgáltatást nyitja meg, a `Super + Shift + Alt + A` a Qwen szolgáltatást, a `Super + Shift + Y` a Bilibili szolgáltatást, a `Super + Shift + S` az Amap szolgáltatást, a `Super + Shift + X` pedig a Weibo szolgáltatást. A Spotify, a Signal, a HEY, a WhatsApp, a Google Messages és a Google Photos gyorsbillentyűi ott nincsenek hozzárendelve.

## Univerzális vágólap

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + A`           | Összes kijelölése azokban az alkalmazásokban, amelyek támogatják a `Ctrl + A` billentyűkombinációt    |
| `Super + C`           | Másolás    |
| `Super + X`           | Kivágás (terminálban nem)    |
| `Super + V`           | Beillesztés    |
| `Super + Ctrl + V`           | Vágólapkezelő    |

Ezek mindenütt működnek, a terminálban is. Lásd a [vágólap](11-unified-clipboard-history.md) részt.

## Rögzítés

| Gyorsbillentyű              | Funkció                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Képernyőkép                      |
| `Super + Ctrl + Alt + C`            | Képernyőkép (ugyanaz a felvétel, Print Screen billentyű nélküli billentyűzetekhez) |
| `Super + Ctrl + C` | Rögzítés menü |
| `Alt + Print Screen`            | Képernyőfelvétel                     |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menü kihagyásával (a leállításhoz nyomd meg újra) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése a vágólapra |
| `Super + Alt + [` | Webkamera-réteg kicsinyítése felvétel közben |
| `Super + Alt + ]` | Webkamera-réteg nagyítása felvétel közben |
| `Alt + Shift + L` | Aktuális URL másolása webalkalmazásból vagy böngészőből |
| `Alt + Shift + D` | Az aktuális oldalon lévő videó letöltése a `~/Videos` mappába |
| `Alt + Space` | Diktálás indítása/leállítása (_Setup > Defaults > Dictation_ szükséges hozzá) |
| `Right Alt` | Tartsd lenyomva a diktáláshoz (_Setup > Defaults > Dictation_ szükséges hozzá) |

Képernyőfelvételeknél a gyorsbillentyű először megkérdezi, milyen hangot szeretnél, majd elindítja a felvételt. A leállításhoz nyomd meg újra. A részleteket lásd a [képernyőképek és felvétel](14-screenshots-recording.md) részben.

Az összes rögzítési lehetőség elérhető az Omarchy menü (`Super + Space`) _Trigger > Capture_ pontja alatt is.

## Értesítések

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + ,` | Művelet a legutóbbi értesítésen: megnyitása vagy egyetlen gombjának megnyomása, választás a lehetőségei közül, vagy elvetése, ha egyik sincs  |
| `Super + Shift + ,` | Összes értesítés elvetése |
| `Super + Ctrl + ,` | Értesítések vezérlése a billentyűzettel  |
| `Super + Alt + ,` | Legutóbbi értesítés elvetése  |
| `Super + Shift + Alt + ,` | Értesítési előzmények megnyitása  |
| `Super + Ctrl + Alt + ,` | Értesítések némításának be-/kikapcsolása  |

## Stílus

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Új téma választása (másik lehetőség: `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Témaháttér választása (másik lehetőség: `Super + Ctrl + Space`) |
| `Super + Backspace` | Átlátszóság be-/kikapcsolása egy ablakon |
| `Super + Ctrl + Backspace` | Egyetlen ablak négyzetes képarányának be-/kikapcsolása |

Saját háttérképeket az Omarchy menü _Appearance > Background > Install_ pontja alatt adhatsz hozzá.

Az összes stílusbeállítás elérhető az Omarchy menü (`Super + Space`) _Appearance_ pontja alatt is.

## Kapcsolók

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Zárolás be-/kikapcsolása tétlenség esetén |
| `Super + Ctrl + Delete` | Laptopkijelző be-/kikapcsolása |
| `Super + Ctrl + Alt + Delete` | Laptopkijelző tükrözésének be-/kikapcsolása |
| `Super + Shift + Space` | Felső sáv be-/kikapcsolása  |
| `Shift + Play` | Váltás a következő médiaforrásra |
| `Super + Shift + Backspace` | Ablakhézagok be-/kikapcsolása |
| `Super + Ctrl + Alt + F` | Teljes képernyős asztal be-/kikapcsolása (felső sáv + ablakhézagok) |

## Emlékeztetők

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Emlékeztető beállítása  |
| `Super + Ctrl + Alt + R` | Összes emlékeztető megtekintése  |
| `Super + Ctrl + Shift + R` | Összes emlékeztető törlése  |

## Közlemények

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Idő megjelenítése értesítésként  |
| `Super + Ctrl + Alt + B` | Akkumulátor megjelenítése értesítésként  |
| `Super + Ctrl + Alt + W` | Időjárás értesítésként való megjelenítésének be-/kikapcsolása  |

## Tmux

A legtöbb Tmux-gyorsbillentyű az előtagbillentyűvel kezdődik: nyomd meg, engedd el, majd nyomd meg a következő billentyűt. Az előtag a `Ctrl + Space` (a `Ctrl + B` is működik). Ezeket a gyorsbillentyűket a `~/.config/tmux/tmux.conf` fájlban módosíthatod. Hogy mi a Tmux, azt lásd a [terminál](25-terminal.md#tmux) részben.

### Panelek

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + v` | Panel kettéosztása mellette (függőlegesen) |
| `Prefix + h` | Panel kettéosztása alatta (vízszintesen) |
| `Prefix + x` | Panel bezárása |
| `Prefix + z` | Panelnagyítás be-/kikapcsolása (teljes képernyő) |
| `Alt + Return` | Panel kettéosztása alatta (előtag nélkül) |
| `Alt + Shift + Return` | Panel kettéosztása mellette (előtag nélkül) |
| `Alt + Escape` | Panel bezárása (előtag nélkül) |
| `Ctrl + Alt + Arrows` | Mozgás a panelek között |
| `Ctrl + Alt + Shift + Arrows` | Panelek átméretezése |

### Ablakok

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + c` | Új ablak |
| `Prefix + k` | Ablak bezárása |
| `Prefix + r` | Ablak átnevezése |
| `Alt + 1-9` | Ugrás a megadott ablakra |
| `Alt + Arrow Left/Right` | Mozgás az ablakok között |
| `Alt + Shift + Arrow Left/Right` | Ablak mozgatása balra/jobbra |

### Munkamenetek

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + C` | Új munkamenet |
| `Prefix + K` | Munkamenet leállítása |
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
| `y` | Kijelölés másolása (másolási módban) |

### Általános

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguráció újratöltése |
| `Prefix + ?` | Tmux-gyorsbillentyűk megjelenítése |
| `Prefix + :` | Parancssor |

### Tmux elrendezési függvények

Ezeket a függvényeket Tmux-munkameneten belül kell futtatni. Hogy az egyes függvények hogyan néznek ki, azt lásd a [Tmux elrendezési függvények](25-terminal.md#tmux-layout-functions) részben.

| Parancs | Funkció |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása szerkesztővel, AI-val és terminállal |
| `tdlm <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása alkönyvtáranként |
| `tds` | Fejlesztői négyzet létrehozása szerkesztővel, diff-figyelővel, terminállal és opencode-dal |
| `tsl <count> <command>` | Többpaneles raj-elrendezés létrehozása |

## Ghostty terminál

A Ghostty egyike azoknak a [terminálok](25-terminal.md) közül, amelyeket az Omarchy menü _Install > Terminal_ pontja alatt telepíthetsz.

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Új felosztás alul |
| `Ctrl + Shift + O` | Új felosztás mellette |
| `Ctrl + Alt + Arrows` | Mozgás a felosztások között |
| `Super + Ctrl + Shift + Arrows` | Felosztás átméretezése 10 sorral |
| `Super + Ctrl + Shift + Alt + Arrows` | Felosztás átméretezése 100 sorral |
| `Ctrl + Shift + T` | Új lap  |
| `Ctrl + Shift + Arrows` | Mozgás a lapok között |
| `Alt + Numbers` | Ugrás a megadott lapra |
| `Shift + Pg Up/Down` | Előzmények görgetése |
| `Ctrl + Left mouse` | Hivatkozás megnyitása a böngészőben |

## Fájlkezelő

| Gyorsbillentyű              | Funkció                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ugrás egy elérési útra                     |
| `Space`               | Fájl előnézete (a nyilakkal navigálhatsz) |
| `Alt + Up`       | Fel a szülőmappába        |

## Neovim (lazyvimmel)

### Navigáció

| Gyorsbillentyű                   | Funkció                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Parancslehetőségek megjelenítése            |
| `Space Space`              | Fájl megnyitása fuzzy kereséssel      |
| `Space E`                  | Oldalsáv be-/kikapcsolása                  |
| `Space G G`                | Git-vezérlők megjelenítése               |
| `Space S G`                | Keresés a fájl tartalmában             |
| `Ctrl + W W`               | Ugrás az oldalsáv és a szerkesztő között |
| `Ctrl + Left/right arrow`  | Oldalsáv méretének módosítása          |
| `Shift + H`                      | Ugrás a bal oldali fájllapra             |
| `Shift + L`                      | Ugrás a jobb oldali fájllapra            |
| `Space B D`                | Fájllap bezárása                  |

### Az oldalsávban

| Gyorsbillentyű                   | Funkció                        |
| ------------------------ | ------------------------------- |
| `A`                        | Új fájl hozzáadása a szülőkönyvtárban      |
| `Shift + A`                | Új alkönyvtár hozzáadása a szülőkönyvtárban    |
| `D`                        | Kiemelt fájl/könyvtár törlése     |
| `M`                        | Kiemelt fájl/könyvtár áthelyezése       |
| `R`                        | Kiemelt fájl/könyvtár átnevezése     |
| `?`                        | Súgó megjelenítése az összes parancshoz      |

[Lásd a LazyVim által beállított összes Neovim-gyorsbillentyűt](https://www.lazyvim.org/keymaps).

## Gyors emojik

A `Super + Ctrl + E` billentyűkombinációval egy teljes emoji-választót jeleníthetsz meg, amely a választásodat egyenesen az éppen használt alkalmazásba írja, vagy használhatod ezeket a gyors hozzáférési lehetőségeket is. Nyomd meg a `Shift + CapsLock` billentyűkombinációt, engedd el, majd írd be az azt követő két billentyűt.

| Gyorsbillentyű       | EM | Tipp       |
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
| `Shift + CapsLock M P` | 🙏 | imádkozás |
| `Shift + CapsLock M D` | 🤤 | nyáladzás      |
| `Shift + CapsLock M M` | 💰 | pénz      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | koccintás      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | üdvözlés |
| `Shift + CapsLock M A` |💪 | kar |
| `Shift + CapsLock M B` |🤯 | robbanó |

## Gyors kiegészítések

| Gyorsbillentyű       | Kiegészítés       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (gondolatjel)   |
| `Shift + CapsLock Space N` | A neved (ahogyan a beállításkor megadtad)  |
| `Shift + CapsLock Space E` | Az e-mail címed (ahogyan a beállításkor megadtad)  |

Továbbiakat is hozzáadhatsz a `~/.XCompose` szerkesztésével, majd futtasd a terminálban az `omarchy restart xcompose` parancsot, hogy a módosítások érvénybe lépjenek.
