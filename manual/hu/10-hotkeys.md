# Gyorsbillentyűk

Ez a referencia az Omarchy által beállított összes gyorsbillentyűhöz. Nem kell kívülről megtanulnod: a `Super + K` a fő gyorsbillentyűket mutatja a képernyőn (a `Super + Alt + K` a Tmux-osokat, a `Super + Ctrl + K` pedig a Herdr-osokat). Ha még csak most kezded, először olvasd el ezt: [ablakok és munkaterületek](08-navigation.md).

A Super PC-billentyűzeten a Windows billentyű, Mac-billentyűzeten pedig a Command.

## Hogyan épülnek fel a gyorsbillentyűk

Minden gyorsbillentyű egy síkon helyezkedik el, amelyet a módosító billentyűi határoznak meg, és minden síknak egy feladata van. Ettől nem mosódnak össze a gyorsbillentyűk, és általában ki is tudod találni, mi hol lakik.

| Sík | Mi lakik ott | Példák |
| --- | --- | --- |
| `Super + key` | A rendszer: ablakok, munkaterületek, elrendezések és alapmenük | `Super + Space` Omarchy menü, `Super + W` ablak bezárása, `Super + F` teljes képernyő |
| `Super + Shift + key` | Alkalmazások | `Super + Shift + B` böngésző, `Super + Shift + E` e-mail, `Super + Shift + N` szerkesztő |
| `Super + Ctrl + key` | Panelek és rendszermenük | `Super + Ctrl + A` hang, `Super + Ctrl + N` hálózat, `Super + Ctrl + C` rögzítés menü |
| `Super + Ctrl + Alt + key` | Gyorsműveletek és jelzések | `Super + Ctrl + Alt + T` idő megjelenítése, `Super + Ctrl + Alt + B` akkumulátor, `Super + Ctrl + Alt + C` képernyőkép |

Ha egy gyorsbillentyűhöz hozzáadod az `Alt` billentyűt, ugyanannak a dolognak egy változatát kapod, soha nem valami teljesen mást:

- `Super + Shift + B` megnyitja a böngészőt; a `Super + Shift + Alt + B` privát ablakot nyit
- `Super + Shift + E` megnyitja az e-mailt; a `Super + Shift + Alt + E` újat kezd
- `Super + F` teljes képernyőre vált; a `Super + Alt + F` teljes szélességre vált
- `Super + Ctrl + C` megnyitja a rögzítés menüt; a `Super + Ctrl + Alt + C` kihagyja a menüt, és képernyőképet készít

Amikor új gyorsbillentyűt adsz hozzá:

1. Válaszd ki a síkot abból, mit csinál, aztán válaszd ki a billentyűt.
2. Ne mozdíts el egy meglévő gyorsbillentyűt, hogy helyet csinálj. Keress szabad billentyűt a megfelelő síkon.
3. Az `Alt` billentyűt csak a nélküle használt gyorsbillentyű változatához használd.

Néhány gyorsbillentyű megszegi ezeket a szabályokat, mert úgy kényelmes. A `Shift` egy nyíllal vagy a `Tab` billentyűvel mozgat vagy visszafelé lép ahelyett, hogy alkalmazást nyitna meg, a `Print`, a médiabillentyűk, az `Alt + Tab` és a `Ctrl + Alt + Del` pedig úgy működnek, mint mindenhol máshol. Ezek kivételek, nem másolandó minták.

Ha egy alapértelmezés nem felel meg neked (mondjuk `Super + Shift + S` billentyűt akarsz képernyőképekhez, mint Windowson), kösd át az Omarchy menüben a _Setup > Keyboard > Keybindings_ alatt.

## Navigálás

Ezek végigvezetéséhez lásd: [ablakok és munkaterületek](08-navigation.md).

### Menük és súgó

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Space` | Omarchy menü (alkalmazások és minden más) |
| `Super + Alt + Space` | Alkalmazások rácsnézete |
| `Super + Escape` | Rendszermenü (felfüggesztés, újraindítás stb.) |
| `Super + Ctrl + L` | Számítógép zárolása |
| `Super + K` | Összes gyorsbillentyű megjelenítése |
| `Super + Alt + K` | Tmux gyorsbillentyűk megjelenítése |
| `Super + Ctrl + K` | Herdr gyorsbillentyűk megjelenítése |
| `Super + I` | Beviteli nyelv váltása (több kiosztás vagy beviteli mód esetén) |
| `Super + Shift + I` | Beviteli nyelv visszaváltása |

### Ablakok és fókusz

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + W` or `Super + Q` | Ablak bezárása |
| `Ctrl + Alt + Del` | Összes ablak bezárása |
| `Super + M` | Ablak kicsinyítése a dokkra |
| `Super + T` | Ablak váltása csempézett/lebegő között |
| `Super + J` | Ablak pozíciójának váltása (vízszintes/függőleges) |
| `Super + O` | Ablak ragadós és lebegő állapotba ugrasztásának kapcsolása |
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
| `Super + Shift + 1…9/0` | Ablak mozgatása munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + Alt + 1…9/0` | Ablak mozgatása munkaterületre a fókuszban lévő monitoron, követés nélkül |
| `Super + Scroll Wheel` | Görgetés a munkaterületek között a fókuszban lévő monitoron |
| `Super + S` | Teljes scratchpad kapcsolása |
| `Super + Alt + S` | Ablak mozgatása a teljes scratchpadre |
| `Super + the key above Tab` (grave on US layouts) | Quake konzol kapcsolása |
| `Super + Shift + the key above Tab` (grave on US layouts) | Ablak mozgatása a Quake konzolba |

Érintőpadon a három- és négyujjas simítások munkaterületet váltanak, ablakokat mozgatnak, és megnyitják a menüt és a Quake konzolt; a mozdulatokat lásd itt: [billentyűzet, egér és érintőpad](35-keyboard-mouse-trackpad.md).

### Monitorok és nagyítás

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Ablak mozgatása az adott irányban lévő monitorra |
| `Super + Shift + Alt + Arrows` | Munkaterület mozgatása az adott irányban lévő monitorra |
| `Ctrl + Alt + Tab`| Fókusz lépegetése előre a monitorok között |
| `Ctrl + Alt + Shift + Tab`| Fókusz lépegetése visszafelé a monitorok között |
| `Super + /` | Lépegetés előre a monitor méretezési lehetőségei között |
| `Super + Alt + /` | Lépegetés visszafelé a monitor méretezési lehetőségei között |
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
| `Super + Home` | Mentett ablakszélesség visszaállítása |

Az átméretezés a 0-tól jobbra lévő két billentyűt használja, akármit is nyomtattak rájuk a billentyűzeteden: amerikai billentyűzeteken `-` és `=`, dánon és svéden `+` és `´`, norvégon `+` és `\`, németen `ß` és `´`, spanyolon `'` és `¡`, japánon (JIS) pedig `-` és `^`. A `Super + K` úgy sorolja fel őket, ahogy a billentyűzetedre nyomtatták őket. JIS-en a `Super + ^` a `Super + Equal`, míg a `Super + Shift + -` (amely `=` jelet ír) a `Super + Shift + Minus`. A monitor méretezése és a jelszókezelő a `/` jelet használja; azokon a kiosztásokon, amelyek a `/` jelet csak Shifttel írják, mint a legtöbb európai, ehelyett a jobb Shift bal oldalán lévő billentyűt használják (`-` dánon és németen).

### Ablakcsoportok

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + G` | Ablakcsoportosítás kapcsolása |
| `Super + Alt + G` | Ablak kimozgatása a csoportból |
| `Super + Alt + Tab` | Lépegetés a csoport ablakai között |
| `Super + Alt + Shift + Tab` | Lépegetés visszafelé a csoport ablakai között |
| `Super + Alt + Scroll Wheel` | Lépegetés a csoport ablakai között |
| `Super + Alt + 1/2/3/4/5` | Ugrás adott ablakra a csoportban |
| `Super + Alt + Arrow` | Ablak mozgatása csoportba a nyíl irányában, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Ctrl + Left/Right` | Mozgás az ablakok között egy csempézett csoporton belül |

## Rendszervezérlők

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Hangpanel    |
| `Super + Ctrl + B`           | Bluetooth-panel    |
| `Super + Ctrl + N`           | Wifi/hálózati panel    |
| `Super + Ctrl + D`           | Kijelzőpanel    |
| `Super + Ctrl + P`           | Tápellátás panel    |
| `Super + Ctrl + X`           | Ágensek panel    |
| `Super + Ctrl + Alt + D`           | Naptárpanel    |
| `Super + Ctrl + Alt + E`           | Világóra-panel    |
| `Super + Ctrl + 1-9`           | Sávpanel kapcsolása pozíció szerint    |
| `Super + Ctrl + S` | Megosztás menü (LocalSend segítségével) |
| `Super + Ctrl + C` | Rögzítés menü (képernyőkép, felvétel, színválasztó) |
| `Super + Ctrl + O` | Kapcsolók menüje |
| `Super + Ctrl + H` | Hardver menü |
| `Super + Ctrl + E` | Emoji-választó |
| `Super + Ctrl + .` | Média átkódolása |
| `Super + Shift + Ctrl + A` | Alapértelmezett ágensed indítása |
| `Power` key | Rendszermenü |
| `Super + Shift + Copilot` key | Omarchy menü |

## Beállítások

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximális képernyőfényerő |
| `Shift + Brightness Down` | Minimális képernyőfényerő |
| `Alt + Brightness Up/Down` | Pontos, 1%-os fényerő-változtatások |
| `Alt + Volume Up/Down` | Pontos, 1%-os hangerő-változtatások |
| `Keyboard Brightness Up/Down` | Billentyűzet háttérvilágítása erősebben/halványabban |
| `Keyboard Backlight` | Billentyűzet háttérvilágítási szintjeinek lépegetése |
| `Ctrl + Brightness Up/Down` | Billentyűzet háttérvilágítása erősebben/halványabban olyan billentyűzeteken, amelyeken nincs saját billentyű ehhez |
| `Mic Mute` | Mikrofon némítása |
| `Shift + Mute` | Hangkimenet váltása |
| `Touchpad Toggle` | Érintőpad be- vagy kikapcsolása |
| `Display` key | Munkaterület-elrendezés lépegetése |
| `Alt + Play` | Következő szám |
| `Alt + Shift + Play` | Előző szám |

## Alkalmazások indítása

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminál    |
| `Super + Alt + Return` | Tmux terminál |
| `Super + Ctrl + Return` | Herdr (ágenskezelő) |
| `Super + Shift + Return` or `Super + Shift + B`  | Böngésző    |
| `Super + Shift + Alt + B`           | Böngésző (privát/inkognitó)    |
| `Super + Shift + F`           | Fájlkezelő    |
| `Super + Shift + Alt + F`           | Fájlkezelő a terminál cwd könyvtárában    |
| `Super + Shift + M`           | Zene (Spotify)    |
| `Super + Shift + Alt + M`           | Zene (cliamp)    |
| `Super + Shift + /`           | Jelszókezelő (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Számológép (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, ha telepítve van)    |
| `Super + Shift + T`           | Aktivitás (btop)    |
| `Super + Shift + N`           | Szerkesztő (Plain, vagy a választott alapértelmezésed)  |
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

A gyorsbillentyűket a _Setup > Keyboard > Keybindings_ alatt módosíthatod vagy adhatsz hozzá újakat.

A kínai kiadásban azoknak a szolgáltatásoknak a gyorsbillentyűi, amelyek nem működnek Kína szárazföldi területén, a helyi megfelelőikre mutatnak: a `Super + Shift + A` a DeepSeeket nyitja meg, a `Super + Shift + Alt + A` a Qwent, a `Super + Shift + Y` a Bilibilit, a `Super + Shift + S` az Amapot, a `Super + Shift + X` pedig a Weibót. A Spotify, Signal, HEY, WhatsApp, Google Messages és Google Photos gyorsbillentyűi ott nincsenek bekötve.

## Egyetemes vágólap

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + A`           | Összes kijelölése azokban az alkalmazásokban, amelyek támogatják a `Ctrl + A` billentyűt    |
| `Super + C`           | Másolás    |
| `Super + X`           | Kivágás (terminálban nem)    |
| `Super + V`           | Beillesztés    |
| `Super + Ctrl + V`           | Vágólapkezelő    |

Ezek mindenhol működnek, a terminálban is. Lásd: [vágólap](11-unified-clipboard-history.md).

## Rögzítés

| Gyorsbillentyű              | Funkció                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Képernyőkép                      |
| `Super + Ctrl + Alt + C`            | Képernyőkép (ugyanaz a felvétel, Print Screen billentyű nélküli billentyűzetekhez) |
| `Super + Ctrl + C` | Rögzítés menü |
| `Alt + Print Screen`            | Képernyőfelvétel                     |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menüt kihagyva (nyomd meg újra a leállításhoz) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése a vágólapra |
| `Super + Alt + [` | Webkamera-réteg kisebbé tétele felvétel közben |
| `Super + Alt + ]` | Webkamera-réteg nagyobbá tétele felvétel közben |
| `Alt + Shift + L` | Aktuális URL másolása webalkalmazásból vagy böngészőből |
| `Alt + Shift + D` | Az aktuális oldalon lévő videó letöltése ide: `~/Videos` |
| `Alt + Space` | Diktálás indítása/leállítása (ehhez kell: _Setup > Defaults > Dictation_) |
| `Right Alt` | Tartsd nyomva a diktáláshoz (ehhez kell: _Setup > Defaults > Dictation_) |

Képernyőfelvételeknél a gyorsbillentyű először megkérdezi, milyen hangot akarsz, aztán elindítja a felvételt. Nyomd meg újra a leállításhoz. A részleteket lásd itt: [képernyőképek és felvétel](14-screenshots-recording.md).

Az összes rögzítési lehetőség elérhető az Omarchy menüben (`Super + Space`) a _Trigger > Capture_ alatt is.

## Értesítések

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + ,` | Művelet a legutóbbi értesítésen: nyisd meg, vagy nyomd meg az egyetlen gombját, válassz a lehetőségei közül, vagy vesd el, ha egy sincs neki  |
| `Super + Shift + ,` | Összes értesítés elvetése |
| `Super + Ctrl + ,` | Értesítések vezérlése billentyűzettel  |
| `Super + Alt + ,` | Legutóbbi értesítés elvetése  |
| `Super + Shift + Alt + ,` | Értesítési előzmények megnyitása  |
| `Super + Ctrl + Alt + ,` | Értesítések némításának kapcsolása  |

## Stílus

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Új téma választása (másképp: `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Téma hátterének választása (másképp: `Super + Ctrl + Space`) |
| `Super + Backspace` | Ablak átlátszóságának kapcsolása |
| `Super + Ctrl + Backspace` | Egyablakos négyzetes képarány kapcsolása |

Saját háttérképeket az Omarchy menüben az _Install > Style > Background_ alatt adhatsz hozzá.

Az összes stíluslehetőség elérhető az Omarchy menüben (`Super + Space`) az _Appearance_ alatt is.

## Kapcsolók

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Üresjárati zárolás kapcsolása |
| `Super + Ctrl + Delete` | Laptopkijelző be-/kikapcsolása |
| `Super + Ctrl + Alt + Delete` | Laptopkijelző tükrözésének kapcsolása |
| `Super + Shift + Space` | Felső sáv kapcsolása  |
| `Shift + Play` | Váltás a következő médiaforrásra |
| `Super + Shift + Backspace` | Ablakrések kapcsolása |
| `Super + Ctrl + Alt + F` | Teljes képernyős asztal kapcsolása (felső sáv + ablakrések) |

## Emlékeztetők

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Emlékeztető beállítása  |
| `Super + Ctrl + Alt + R` | Összes emlékeztető megtekintése  |
| `Super + Ctrl + Shift + R` | Összes emlékeztető törlése  |

## Jelzések

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Idő megjelenítése értesítésként  |
| `Super + Ctrl + Alt + B` | Akkumulátor megjelenítése értesítésként  |
| `Super + Ctrl + Alt + W` | Időjárás értesítésként kapcsolása  |

## Tmux

A legtöbb Tmux gyorsbillentyű az előtagbillentyűvel kezdődik: nyomd meg, engedd el, aztán nyomd meg a következő billentyűt. Az előtag a `Ctrl + Space` (a `Ctrl + B` is működik). Ezeket a gyorsbillentyűket a `~/.config/tmux/tmux.conf` fájlban módosíthatod. Hogy mi a Tmux, lásd itt: [terminál](25-terminal.md#tmux).

### Panelek

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + v` | Panel kettéosztása mellé (függőleges) |
| `Prefix + h` | Panel kettéosztása alá (vízszintes) |
| `Prefix + x` | Panel bezárása |
| `Prefix + z` | Panel nagyításának kapcsolása (teljes képernyő) |
| `Alt + Return` | Panel kettéosztása alá (előtag nélkül) |
| `Alt + Shift + Return` | Panel kettéosztása mellé (előtag nélkül) |
| `Alt + Escape` | Panel bezárása (előtag nélkül) |
| `Ctrl + Alt + Arrows` | Mozgás a panelek között |
| `Ctrl + Alt + Shift + Arrows` | Panelek átméretezése |

### Ablakok

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + c` | Új ablak |
| `Prefix + k` | Ablak bezárása |
| `Prefix + r` | Ablak átnevezése |
| `Alt + 1-9` | Ugrás adott ablakra |
| `Alt + Arrow Left/Right` | Mozgás az ablakok között |
| `Alt + Shift + Arrow Left/Right` | Ablak mozgatása balra/jobbra |

### Munkamenetek

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + C` | Új munkamenet |
| `Prefix + K` | Munkamenet bezárása |
| `Prefix + R` | Munkamenet átnevezése |
| `Prefix + N` | Következő munkamenet |
| `Prefix + P` | Előző munkamenet |
| `Alt + Arrow Up/Down` | Mozgás a munkamenetek között |
| `Prefix + s` | Munkamenetek listázása |
| `Prefix + d` | Leválás a munkamenetről |

### Másoló mód (vi-stílusú)

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + [` | Belépés másoló módba |
| `v` | Kijelölés megkezdése (másoló módban) |
| `y` | Kijelölés másolása (másoló módban) |

### Általános

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguráció újratöltése |
| `Prefix + ?` | Tmux gyorsbillentyűk megjelenítése |
| `Prefix + :` | Parancsbevitel |

### Tmux elrendezési függvények

Ezeket a függvényeket egy Tmux munkameneten belül kell futtatni. Hogy mindegyik hogyan néz ki, lásd itt: [Tmux elrendezési függvények](25-terminal.md#tmux-layout-functions).

| Parancs | Funkció |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása szerkesztővel, AI-val és terminállal |
| `tdlm <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása alkönyvtáranként |
| `tds` | Fejlesztői négyzet létrehozása szerkesztővel, diff-figyelővel, terminállal és opencode-dal |
| `tsl <count> <command>` | Többpaneles swarm elrendezés létrehozása |

## Ghostty terminál

A Ghostty az egyik [terminál](25-terminal.md), amelyet az Omarchy menüben az _Install > Terminal_ alatt telepíthetsz.

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Új felosztás alá |
| `Ctrl + Shift + O` | Új felosztás mellé |
| `Ctrl + Alt + Arrows` | Mozgás a felosztások között |
| `Super + Ctrl + Shift + Arrows` | Felosztás átméretezése 10 sorral |
| `Super + Ctrl + Shift + Alt + Arrows` | Felosztás átméretezése 100 sorral |
| `Ctrl + Shift + T` | Új lap  |
| `Ctrl + Shift + Arrows` | Mozgás a lapok között |
| `Alt + Numbers` | Ugrás adott lapra |
| `Shift + Pg Up/Down` | Előzmények görgetése |
| `Ctrl + Left mouse` | Hivatkozás megnyitása böngészőben |

## Fájlkezelő

| Gyorsbillentyű              | Funkció                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ugrás útvonalra                     |
| `Space`               | Fájl előnézete (a nyilak navigálnak) |
| `Alt + Up`       | Fel a szülőmappába        |

## Neovim (w/ lazyvim)

### Navigálás

| Gyorsbillentyű                   | Funkció                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Parancslehetőségek megjelenítése            |
| `Space Space`              | Fájl megnyitása fuzzy kereséssel      |
| `Space E`                  | Oldalsáv kapcsolása                  |
| `Space G G`                | Git vezérlők megjelenítése               |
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
| `D`                        | Kijelölt fájl/könyvtár törlése     |
| `M`                        | Kijelölt fájl/könyvtár mozgatása       |
| `R`                        | Kijelölt fájl/könyvtár átnevezése     |
| `?`                        | Súgó megjelenítése az összes parancshoz      |

[Tekintsd meg a LazyVim által beállított összes Neovim gyorsbillentyűt](https://www.lazyvim.org/keymaps).

## Gyors emojik

A `Super + Ctrl + E` billentyűvel megjeleníthetsz egy teljes emoji-választót, amely a választásodat egyenesen abba az alkalmazásba írja, amelyben vagy, vagy használhatod ezeket a gyors elérési lehetőségeket. Nyomd meg a `Shift + CapsLock` billentyűt, engedd el, aztán írd be az utána következő két billentyűt.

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
| `Shift + CapsLock M P` | 🙏 | ima |
| `Shift + CapsLock M D` | 🤤 | nyáladzás      |
| `Shift + CapsLock M M` | 💰 | pénz      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | koccintás      |
| `Shift + CapsLock M O` |👌 | oké |
| `Shift + CapsLock M G` |👋 | üdvözlés |
| `Shift + CapsLock M A` |💪 | kar |
| `Shift + CapsLock M B` |🤯 | robbanás |

## Gyors kiegészítések

| Gyorsbillentyű       | Kiegészítés       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | A neved (ahogy a beállításkor megadtad)  |
| `Shift + CapsLock Space E` | Az e-mail-címed (ahogy a beállításkor megadtad)  |

További sajátokat a `~/.XCompose` szerkesztésével adhatsz hozzá, majd futtasd a terminálban az `omarchy restart xcompose` parancsot, hogy a változások érvénybe lépjenek.
