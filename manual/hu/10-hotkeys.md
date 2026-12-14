# Gyorsbillentyűk

Ez a referencia az Omarchy által beállított összes gyorsbillentyűhöz. Nem kell fejből megtanulnod: a `Super + K` megjeleníti az összes fő gyorsbillentyűt a képernyőn (a `Super + Alt + K` a Tmuxhoz tartozókat, a `Super + Ctrl + K` pedig a Herdrhöz tartozókat). Ha még csak most kezded, először olvasd el ezt: [ablakok és munkaterületek](08-navigation.md).

A Super PC-billentyűzeten a Windows billentyű, Mac-billentyűzeten pedig a Command.

## Hogyan épülnek fel a gyorsbillentyűk

Minden gyorsbillentyű egy síkon helyezkedik el, amelyet a módosítóbillentyűi határoznak meg, és minden síknak egy feladata van. Ez akadályozza meg, hogy a gyorsbillentyűk összemosódjanak, és ez azt is jelenti, hogy általában ki tudod találni, mi hol található.

| Sík | Mi tartozik ide | Példák |
| --- | --- | --- |
| `Super + key` | A rendszer: ablakok, munkaterületek, elrendezések és alapmenük | `Super + Space` Omarchy menü, `Super + W` ablak bezárása, `Super + F` teljes képernyő |
| `Super + Shift + key` | Alkalmazások | `Super + Shift + B` böngésző, `Super + Shift + E` e-mail, `Super + Shift + N` szerkesztő |
| `Super + Ctrl + key` | Panelek és rendszermenük | `Super + Ctrl + A` hang, `Super + Ctrl + N` hálózat, `Super + Ctrl + C` rögzítés menü |
| `Super + Ctrl + Alt + key` | Gyors műveletek és jelzések | `Super + Ctrl + Alt + T` idő megjelenítése, `Super + Ctrl + Alt + B` akkumulátor, `Super + Ctrl + Alt + C` képernyőkép |

Ha egy gyorsbillentyűhöz hozzáadod az `Alt` billentyűt, ugyanannak a dolognak egy változatát kapod, soha nem valami teljesen mást:

- A `Super + Shift + B` megnyitja a böngészőt; a `Super + Shift + Alt + B` privát ablakot nyit meg
- A `Super + Shift + E` megnyitja az e-mailt; a `Super + Shift + Alt + E` új e-mailt kezd
- A `Super + F` teljes képernyőre vált; a `Super + Alt + F` teljes szélességre vált
- A `Super + Ctrl + C` megnyitja a rögzítés menüt; a `Super + Ctrl + Alt + C` kihagyja a menüt, és képernyőképet készít

Gyorsbillentyű hozzáadásakor:

1. A működése alapján válaszd ki a síkot, majd válaszd ki a billentyűt.
2. Ne mozdíts el egy meglévő gyorsbillentyűt, hogy helyet csinálj. Keress egy szabad billentyűt a megfelelő síkon.
3. Az `Alt` billentyűt csak a nélküle működő gyorsbillentyű változatához használd.

Néhány gyorsbillentyű megszegi ezeket a szabályokat, mert úgy kényelmes. A `Shift` egy nyíllal vagy a `Tab` billentyűvel együtt mozgat vagy visszafelé lép, ahelyett hogy alkalmazást nyitna meg, a `Print`, a médiabillentyűk, az `Alt + Tab` és a `Ctrl + Alt + Del` pedig úgy működnek, ahogy mindenhol máshol is. Ezek kivételek, nem másolandó minták.

Ha egy alapértelmezett beállítás nem felel meg neked (mondjuk a `Super + Shift + S` billentyűkombinációt szeretnéd képernyőképekhez, mint Windows alatt), kösd át az Omarchy menü _Setup > Keyboard > Keybindings_ pontja alatt.

## Navigálás

Ezek bemutatását lásd itt: [ablakok és munkaterületek](08-navigation.md).

### Menük és súgó

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Space` | Omarchy menü (alkalmazások és minden más) |
| `Super + Alt + Space` | Alkalmazások rácsnézete |
| `Super + D` | Ügynökkel folytatott párbeszéd indítása vagy leállítása (a befejezéshez mondd azt, hogy „stop”) |
| `Super + Escape` | Rendszermenü (felfüggesztés, újraindítás stb.) |
| `Super + Ctrl + L` | Számítógép zárolása |
| `Super + K` | Az összes gyorsbillentyű megjelenítése |
| `Super + Alt + K` | Tmux gyorsbillentyűk megjelenítése |
| `Super + Ctrl + K` | Herdr gyorsbillentyűk megjelenítése |
| `Super + I` | Beviteli nyelv váltása (több kiosztás vagy beviteli mód esetén) |
| `Super + Shift + I` | Visszaváltás az előző beviteli nyelvre |

### Ablakok és fókusz

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + W` or `Super + Q` | Ablak bezárása |
| `Ctrl + Alt + Del` | Az összes ablak bezárása |
| `Super + M` | Ablak lekicsinyítése a dokkra |
| `Super + T` | Ablak váltása csempézett és lebegő mód között |
| `Super + J` | Ablak helyzetének váltása (vízszintes és függőleges) |
| `Super + O` | Felugró ablak átváltása sticky'n'floating módba |
| `Super + F` | Váltás teljes képernyőre |
| `Super + Alt + F` | Váltás teljes szélességre |
| `Super + Ctrl + F` | Teljes képernyő az ablakon belül |
| `Super + Arrow` | Fókusz mozgatása a nyíl irányában lévő ablakra, a képernyő szélén átlépve az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Ablak cseréje a nyíl irányában lévő másik ablakkal, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Left Mouse` | Ablak húzása |
| `Super + Right Mouse` | Ablak átméretezése |
| `Alt + Tab` | Lépegetés előre az aktív munkaterület ablakai között |
| `Alt + Shift + Tab` | Lépegetés hátra az aktív munkaterület ablakai között |

### Elrendezések

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + L` | Lépegetés a dwindle, a floating és a scrolling elrendezések között |
| `Super + Alt + L` | Lépegetés az elrendezések között fordított irányban |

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
| `Super + S` | Teljes scratchpad be- és kikapcsolása |
| `Super + Alt + S` | Ablak áthelyezése a teljes scratchpadre |
| `Super + U` | Az ügynök-munkaterület megjelenítése vagy elrejtése, ahol az ügynökök az utadon kívül dolgoznak |
| `Super + the key above Tab` (az amerikai kiosztásokon a grave billentyű) | Quake konzol be- és kikapcsolása |
| `Super + Shift + the key above Tab` (az amerikai kiosztásokon a grave billentyű) | Ablak áthelyezése a Quake konzolra |

Érintőpadon a három- és négyujjas pöccintések munkaterületeket váltanak, ablakokat mozgatnak, valamint megnyitják a menüt és a Quake konzolt; a kézmozdulatokat lásd itt: [billentyűzet, egér és érintőpad](35-keyboard-mouse-trackpad.md).

### Monitorok és nagyítás

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Ablak áthelyezése az adott irányban lévő monitorra |
| `Super + Shift + Alt + Arrows` | Munkaterület áthelyezése az adott irányban lévő monitorra |
| `Ctrl + Alt + Tab`| Fókusz léptetése előre a monitorok között |
| `Ctrl + Alt + Shift + Tab`| Fókusz léptetése hátra a monitorok között |
| `Super + /` | Lépegetés előre a monitor méretezési lehetőségei között |
| `Super + Alt + /` | Lépegetés hátra a monitor méretezési lehetőségei között |
| `Super + Ctrl + Z` | Nagyítás a képernyőn (ismételd meg a nagyobb nagyításhoz) |
| `Super + Ctrl + Alt + Z` | Teljes kicsinyítés a képernyőről |

### Ablakok átméretezése

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Minus` | Ablak kiszélesítése balra |
| `Super + Equal` | Ablak szűkítése balra |
| `Super + Shift + Minus` | Ablak szűkítése felfelé |
| `Super + Shift + Equal` | Ablak kiszélesítése lefelé |
| `Super + Alt + Minus/Equal` | Ugyanaz az átméretezés kisebb lépésekben |
| `Super + Ctrl + Minus/Equal` | Ugyanaz az átméretezés nagyobb lépésekben |
| `Super + Alt + Home` | Ablak szélességének mentése |
| `Super + Home` | A mentett ablakszerűség visszaállítása |

Az átméretezés a 0 billentyűtől jobbra lévő két billentyűt használja, bármit is nyomtattak rájuk a billentyűzeteden: amerikai billentyűzeteken `-` és `=`, dán és svéd billentyűzeteken `+` és `´`, norvég billentyűzeteken `+` és `\\`, német billentyűzeteken `ß` és `´`, spanyol billentyűzeteken `'` és `¡`, japán (JIS) billentyűzeteken pedig `-` és `^`. A `Super + K` úgy sorolja fel őket, ahogyan a billentyűzetedre nyomtatták őket. JIS esetén a `Super + ^` a `Super + Equal`, míg a `Super + Shift + -` (amely `=` jelet ír) a `Super + Shift + Minus`. A monitor méretezése és a jelszókezelő a `/` jelet használja; azokon a kiosztásokon, amelyek a `/` jelet csak a Shift billentyűvel írják, ahogyan a legtöbb európai kiosztás is, ehelyett a jobb oldali Shift billentyűtől balra lévő billentyűt használják (dán és német kiosztáson a `-` jelet).

### Ablakcsoportok

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + G` | Ablakok csoportosításának be- és kikapcsolása |
| `Super + Alt + G` | Ablak kivétele a csoportosításból |
| `Super + Alt + Tab` | Lépegetés a csoportosításban lévő ablakok között |
| `Super + Alt + Shift + Tab` | Lépegetés hátra a csoportosításban lévő ablakok között |
| `Super + Alt + Scroll Wheel` | Lépegetés a csoportosításban lévő ablakok között |
| `Super + Alt + 1/2/3/4/5` | Ugrás a csoportosítás adott ablakára |
| `Super + Alt + Arrow` | Ablak áthelyezése csoportosításba a nyíl irányában, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Ctrl + Left/Right` | Mozgás a csempézett csoporton belüli ablakok között |

## Rendszervezérlés

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Hangpanel    |
| `Super + Ctrl + B`           | Bluetooth panel    |
| `Super + Ctrl + N`           | Wi-Fi és hálózati panel    |
| `Super + Ctrl + D`           | Kijelzőpanel    |
| `Super + Ctrl + P`           | Energiapanel    |
| `Super + Ctrl + X`           | Ügynökök panel    |
| `Super + Ctrl + Alt + D`           | Naptárpanel    |
| `Super + Ctrl + Alt + E`           | Világóra panel    |
| `Super + Ctrl + 1-9`           | Sávpanel be- és kikapcsolása pozíció szerint    |
| `Super + Ctrl + S` | Megosztás menü (LocalSend segítségével) |
| `Super + Ctrl + C` | Rögzítés menü (képernyőkép, felvétel, színválasztó) |
| `Super + Ctrl + O` | Kapcsolómenü |
| `Super + Ctrl + H` | Hardvermenü |
| `Super + Ctrl + E` | Emoji-választó |
| `Super + Ctrl + .` | Média átkódolása |
| `Super + Shift + Ctrl + A` | Az alapértelmezett ügynököd indítása |
| `Power` key | Rendszermenü |
| `Super + Shift + Copilot` key | Omarchy menü |

## Beállítások

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | A képernyő maximális fényereje |
| `Shift + Brightness Down` | A képernyő minimális fényereje |
| `Alt + Brightness Up/Down` | Pontos, 1%-os fényerő-változtatások |
| `Alt + Volume Up/Down` | Pontos, 1%-os hangerő-változtatások |
| `Keyboard Brightness Up/Down` | Billentyűzet-háttérvilágítás erősebben és gyengébben |
| `Keyboard Backlight` | Lépegetés a billentyűzet-háttérvilágítás szintjei között |
| `Ctrl + Brightness Up/Down` | Billentyűzet-háttérvilágítás erősebben és gyengébben, olyan billentyűzeteken, amelyeken nincsenek saját billentyűk ehhez |
| `Mic Mute` | A mikrofon némítása |
| `Shift + Mute` | Hangkimenet váltása |
| `Touchpad Toggle` | Az érintőpad be- vagy kikapcsolása |
| `Display` key | Lépegetés a munkaterület-elrendezések között |
| `Alt + Play` | Következő szám |
| `Alt + Shift + Play` | Előző szám |

## Alkalmazások indítása

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminál    |
| `Super + Alt + Return` | Tmux terminál |
| `Super + Ctrl + Return` | Herdr (ügynökkezelő) |
| `Super + Shift + Return` or `Super + Shift + B`  | Böngésző    |
| `Super + Shift + Alt + B`           | Böngésző (privát és inkognitó)    |
| `Super + Shift + F`           | Fájlkezelő    |
| `Super + Shift + Alt + F`           | Fájlkezelő a terminál cwd könyvtárában    |
| `Super + Shift + M`           | Zene (Spotify)    |
| `Super + Shift + Alt + M`           | Zene (cliamp)    |
| `Super + Shift + /`           | Jelszókezelő (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Számológép (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, telepítés után)    |
| `Super + Shift + T`           | Aktivitás (btop)    |
| `Super + Shift + N`           | Szerkesztő (Plain, vagy a választott alapértelmezett)  |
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

A kínai kiadásban azoknak a szolgáltatásoknak a gyorsbillentyűi, amelyek Kína szárazföldi részén nem működnek, a helyi megfelelőikre mutatnak: a `Super + Shift + A` a DeepSeeket nyitja meg, a `Super + Shift + Alt + A` a Qwent, a `Super + Shift + Y` a Bilibili szolgáltatást, a `Super + Shift + S` az Amapot, a `Super + Shift + X` pedig a Weibo szolgáltatást. A Spotify, a Signal, a HEY, a WhatsApp, a Google Messages és a Google Photos gyorsbillentyűi ott nincsenek semmihez sem hozzárendelve.

## Univerzális vágólap

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + A`           | Az összes kijelölése azokban az alkalmazásokban, amelyek támogatják a `Ctrl + A` billentyűkombinációt    |
| `Super + C`           | Másolás    |
| `Super + X`           | Kivágás (terminálban nem)    |
| `Super + V`           | Beillesztés    |
| `Super + Ctrl + V`           | Vágólapkezelő    |

Ezek mindenhol működnek, a terminálban is. Lásd: [vágólap](11-unified-clipboard-history.md).

## Rögzítés

| Gyorsbillentyű              | Funkció                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Képernyőkép                      |
| `Super + Ctrl + Alt + C`            | Képernyőkép (ugyanaz a felvétel, olyan billentyűzetekhez, amelyeken nincs Print Screen billentyű) |
| `Super + Ctrl + C` | Rögzítés menü |
| `Alt + Print Screen`            | Képernyőfelvétel                     |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menü kihagyásával (a leállításhoz nyomd meg újra) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése a vágólapra |
| `Super + Alt + [` | A webkamera-réteg kicsinyítése felvétel közben |
| `Super + Alt + ]` | A webkamera-réteg nagyítása felvétel közben |
| `Alt + Shift + L` | Az aktuális URL másolása webalkalmazásból vagy böngészőből |
| `Alt + Shift + D` | Az aktuális oldalon lévő videó letöltése a `~/Videos` mappába |
| `Alt + Space` | Diktálás indítása és leállítása (szükséges hozzá: _Setup > Defaults > Dictation_) |
| `Right Alt` | Tartsd lenyomva a diktáláshoz (szükséges hozzá: _Setup > Defaults > Dictation_) |

Képernyőfelvételeknél a gyorsbillentyű először megkérdezi, milyen hangot szeretnél, majd elindítja a felvételt. A leállításhoz nyomd meg újra. A részleteket lásd itt: [képernyőképek és felvétel](14-screenshots-recording.md).

Az összes rögzítési lehetőség elérhető az Omarchy menü (`Super + Space`) _Trigger > Capture_ pontja alatt is.

## Értesítések

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + ,` | Művelet a legutóbbi értesítésen: megnyitása vagy az egyetlen gombjának megnyomása, választás a lehetőségei közül, vagy elvetése, ha nincs ilyen  |
| `Super + Shift + ,` | Az összes értesítés elvetése |
| `Super + Ctrl + ,` | Értesítések kezelése a billentyűzettel  |
| `Super + Alt + ,` | A legutóbbi értesítés elvetése  |
| `Super + Shift + Alt + ,` | Az értesítési előzmények megnyitása  |
| `Super + Ctrl + Alt + ,` | Az értesítések némításának be- és kikapcsolása  |

## Stílus

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Új téma választása (másképp: `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Témaháttér választása (másképp: `Super + Ctrl + Space`) |
| `Super + Backspace` | Ablak átlátszóságának be- és kikapcsolása |
| `Super + Ctrl + Backspace` | Egyetlen ablak négyzetes képarányának be- és kikapcsolása |

Saját háttérképeket az Omarchy menü _Install > Style > Background_ pontjában adhatsz hozzá.

Az összes stílusbeállítás elérhető az Omarchy menü (`Super + Space`) _Appearance_ pontja alatt is.

## Kapcsolók

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | A zárolás be- és kikapcsolása tétlenség esetén |
| `Super + Ctrl + Delete` | A laptop kijelzőjének be- és kikapcsolása |
| `Super + Ctrl + Alt + Delete` | A laptop kijelzője tükrözésének be- és kikapcsolása |
| `Super + Shift + Space` | A felső sáv be- és kikapcsolása  |
| `Shift + Play` | Váltás a következő médiaforrásra |
| `Super + Shift + Backspace` | Az ablakok közötti térköz be- és kikapcsolása |
| `Super + Ctrl + Alt + F` | A teljes képernyős asztal be- és kikapcsolása (felső sáv és ablakok közötti térköz) |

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
| `Super + Ctrl + Alt + W` | Az időjárás értesítésként való megjelenítésének be- és kikapcsolása  |

## Tmux

A legtöbb Tmux gyorsbillentyű az előtagbillentyűvel kezdődik: nyomd meg, engedd el, majd nyomd meg a következő billentyűt. Az előtag a `Ctrl + Space` (a `Ctrl + B` is működik). Ezeket a gyorsbillentyűket a `~/.config/tmux/tmux.conf` fájlban módosíthatod. A Tmux mibenlétéről lásd: [terminál](25-terminal.md#tmux).

### Panelek

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + v` | Ablaktábla felosztása mellé (függőlegesen) |
| `Prefix + h` | Ablaktábla felosztása alá (vízszintesen) |
| `Prefix + x` | Ablaktábla bezárása |
| `Prefix + z` | Ablaktábla nagyításának be- és kikapcsolása (teljes képernyő) |
| `Alt + Return` | Ablaktábla felosztása alá (előtag nélkül) |
| `Alt + Shift + Return` | Ablaktábla felosztása mellé (előtag nélkül) |
| `Alt + Escape` | Ablaktábla bezárása (előtag nélkül) |
| `Ctrl + Alt + Arrows` | Mozgás az ablaktáblák között |
| `Ctrl + Alt + Shift + Arrows` | Ablaktáblák átméretezése |

### Ablakok

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + c` | Új ablak |
| `Prefix + k` | Ablak bezárása |
| `Prefix + r` | Ablak átnevezése |
| `Alt + 1-9` | Ugrás a megadott ablakra |
| `Alt + Arrow Left/Right` | Mozgás az ablakok között |
| `Alt + Shift + Arrow Left/Right` | Ablak mozgatása balra és jobbra |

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
| `Prefix + ?` | Tmux gyorsbillentyűk megjelenítése |
| `Prefix + :` | Parancssor |

### Tmux elrendezési függvények

Ezeket a függvényeket egy Tmux munkameneten belül kell futtatni. Az egyes függvények kinézetéről lásd: [Tmux elrendezési függvények](25-terminal.md#tmux-layout-functions).

| Parancs | Funkció |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása szerkesztővel, AI-val és terminállal |
| `tdlm <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása alkönyvtáronként |
| `tds` | Fejlesztői négyzet létrehozása szerkesztővel, diff-figyelővel, terminállal és opencode-dal |
| `tsl <count> <command>` | Több ablaktáblás swarm elrendezés létrehozása |

## Ghostty Terminal

A Ghostty egyike azoknak a [termináloknak](25-terminal.md), amelyeket az Omarchy menü _Install > Terminal_ pontjában telepíthetsz.

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Új felosztás alul |
| `Ctrl + Shift + O` | Új felosztás mellett |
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
| `Alt + Up`       | Feljebb lépés a szülőmappába        |

## Neovim (w/ lazyvim)

### Navigálás

| Gyorsbillentyű                   | Funkció                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Parancslehetőségek megjelenítése            |
| `Space Space`              | Fájl megnyitása fuzzy kereséssel      |
| `Space E`                  | Az oldalsáv be- és kikapcsolása                  |
| `Space G G`                | Git-vezérlők megjelenítése               |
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
| `D`                        | A kijelölt fájl és könyvtár törlése     |
| `M`                        | A kijelölt fájl és könyvtár áthelyezése       |
| `R`                        | A kijelölt fájl és könyvtár átnevezése     |
| `?`                        | Súgó megjelenítése az összes parancshoz      |

[Lásd a LazyVim által beállított összes Neovim gyorsbillentyűt](https://www.lazyvim.org/keymaps).

## Gyors emojik

A `Super + Ctrl + E` billentyűkombinációval megjeleníthetsz egy teljes emoji-választót, amely a választásodat közvetlenül az éppen használt alkalmazásba írja be, vagy használhatod ezeket a gyors elérési lehetőségeket. Nyomd meg a `Shift + CapsLock` billentyűkombinációt, engedd el, majd írd be az utána következő két billentyűt.

| Gyorsbillentyű       | EM | Jelentés       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | mosoly      |
| `Shift + CapsLock M C` | 😂 | sírás        |
| `Shift + CapsLock M L` | 😍 | szerelem       |
| `Shift + CapsLock M V` | ✌️ | győzelem    |
| `Shift + CapsLock M H` | ❤️ | szív      |
| `Shift + CapsLock M Y` | 👍 | igen        |
| `Shift + CapsLock M N` | 👎 | nem         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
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
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | üdvözlés |
| `Shift + CapsLock M A` |💪 | kar |
| `Shift + CapsLock M B` |🤯 | fejrobbanás |

## Gyors kiegészítések

| Gyorsbillentyű       | Kiegészítés       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (gondolatjel)   |
| `Shift + CapsLock Space N` | A neved (ahogy a beállításkor megadtad)  |
| `Shift + CapsLock Space E` | Az e-mail-címed (ahogy a beállításkor megadtad)  |

Továbbiakat is hozzáadhatsz a `~/.XCompose` szerkesztésével, majd futtasd a terminálban az `omarchy restart xcompose` parancsot, hogy a módosítások érvénybe lépjenek.
