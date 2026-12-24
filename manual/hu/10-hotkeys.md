# Billentyűparancsok

Ez az összes, az Omarchy által beállított billentyűparancs referenciája. Nem kell fejből megtanulnod: a `Super + K` megjeleníti az összes fő billentyűparancsot a képernyőn (a `Super + Alt + K` a Tmux-féléket, a `Super + Ctrl + K` pedig a Herdr-féléket). Ha még csak most kezded, először olvasd el az [ablakok és munkaterületek](08-navigation.md) részt.

A Super PC-billentyűzeten a Windows billentyű, Mac-billentyűzeten pedig a Command.

## Hogyan épülnek fel a billentyűparancsok

Minden billentyűparancs egy síkon helyezkedik el, amelyet a módosítói határoznak meg, és minden síknak egy feladata van. Ettől nem mosódnak össze a billentyűparancsok, és általában ki is tudod találni, mi hol lakik.

| Sík | Mi lakik ott | Példák |
| --- | --- | --- |
| `Super + key` | A rendszer: ablakok, munkaterületek, elrendezések és alapmenük | `Super + Space` Omarchy menü, `Super + W` ablak bezárása, `Super + F` teljes képernyő |
| `Super + Shift + key` | Alkalmazások | `Super + Shift + B` böngésző, `Super + Shift + E` e-mail, `Super + Shift + N` szerkesztő |
| `Super + Ctrl + key` | Panelek és rendszermenük | `Super + Ctrl + A` hang, `Super + Ctrl + N` hálózat, `Super + Ctrl + C` rögzítés menü |
| `Super + Ctrl + Alt + key` | Gyors műveletek és tájékoztatók | `Super + Ctrl + Alt + T` idő megjelenítése, `Super + Ctrl + Alt + B` akkumulátor, `Super + Ctrl + Alt + C` képernyőkép |

Ha egy billentyűparancshoz hozzáadod az `Alt` billentyűt, ugyanannak a dolognak egy változatát kapod, soha nem valami teljesen mást:

- A `Super + Shift + B` megnyitja a böngészőt; a `Super + Shift + Alt + B` privát ablakot nyit
- A `Super + Shift + E` megnyitja az e-mailt; a `Super + Shift + Alt + E` újat kezd
- A `Super + F` teljes képernyőre vált; a `Super + Alt + F` teljes szélességre vált
- A `Super + Ctrl + C` megnyitja a rögzítés menüt; a `Super + Ctrl + Alt + C` kihagyja a menüt, és képernyőképet készít

Billentyűparancs hozzáadásakor:

1. Először a síkot válaszd ki abból, mit csinál, aztán válaszd ki a billentyűt.
2. Ne mozgass el egy meglévő billentyűparancsot, hogy helyet csinálj neki. Keress szabad billentyűt a megfelelő síkon.
3. Az `Alt` billentyűt csak a nélküle működő billentyűparancs változatához használd.

Néhány billentyűparancs megszegi ezeket a szabályokat, mert úgy kényelmes. A `Shift` egy nyíllal vagy a `Tab` billentyűvel mozgat vagy visszafordít, ahelyett hogy alkalmazást nyitna, a `Print`, a médiabillentyűk, az `Alt + Tab` és a `Ctrl + Alt + Del` pedig úgy működnek, mint mindenhol máshol. Ezek kivételek, nem másolandó minták.

Ha egy alapértelmezett beállítás nem felel meg neked (mondjuk `Super + Shift + S` billentyűparancsot akarsz képernyőképekhez, mint Windowson), kösd át az Omarchy menü _Beállítás > Billentyűzet > Billentyűparancsok_ pontja alatt.

## Navigálás

Ezek végigvezetését lásd az [ablakok és munkaterületek](08-navigation.md) részben.

### Menük és súgó

| Billentyűparancs | Funkció |
| --- | --- |
| `Super + Space` | Omarchy menü (alkalmazások és minden más) |
| `Super + Alt + Space` | Alkalmazásrács |
| `Super + D` | Beszélgetés indítása vagy leállítása az Omavoice szolgáltatással (a befejezéshez mondd: "stop") |
| `Super + Escape` | Rendszermenü (felfüggesztés, újraindítás stb.) |
| `Super + Ctrl + L` | Számítógép zárolása |
| `Super + K` | Összes billentyűparancs megjelenítése |
| `Super + Alt + K` | Tmux-billentyűparancsok megjelenítése |
| `Super + Ctrl + K` | Herdr-billentyűparancsok megjelenítése |
| `Super + I` | Beviteli nyelv váltása (egynél több elrendezéssel vagy beviteli módszerrel) |
| `Super + Shift + I` | Visszaváltás az előző beviteli nyelvre |

### Ablakok és fókusz

| Billentyűparancs | Funkció |
| --- | --- |
| `Super + W` vagy `Super + Q` | Ablak bezárása |
| `Ctrl + Alt + Del` | Összes ablak bezárása |
| `Super + M` | Ablak kicsinyítése a dokkra |
| `Super + T` | Ablak váltása csempézés/lebegés között |
| `Super + J` | Ablak helyzetének váltása (vízszintes/függőleges) |
| `Super + O` | Ablak ragadós és lebegő állapotba ugrasztásának be- és kikapcsolása |
| `Super + F` | Váltás teljes képernyőre |
| `Super + Alt + F` | Váltás teljes szélességre |
| `Super + Ctrl + F` | Váltás teljes képernyőre az ablakon belül |
| `Super + Arrow` | Fókusz áthelyezése a nyíl irányában lévő ablakra, a képernyő szélén átlépve az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Ablak cseréje a nyíl irányában lévő másik ablakkal, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Left Mouse` | Ablak húzása |
| `Super + Right Mouse` | Ablak átméretezése |
| `Alt + Tab` | Lépegetés előre az aktív munkaterület ablakai között |
| `Alt + Shift + Tab` | Lépegetés visszafelé az aktív munkaterület ablakai között |

### Elrendezések

| Billentyűparancs | Funkció |
| --- | --- |
| `Super + L` | Lépegetés a dwindle, a lebegő és a görgethető elrendezések között |
| `Super + Alt + L` | Lépegetés az elrendezések között fordított irányban |

### Munkaterületek

| Billentyűparancs | Funkció |
| --- | --- |
| `Super + 1…9/0` | Ugrás egy adott munkaterületre (a 0 a 10-es) a fókuszban lévő monitoron |
| `Super + Tab` | Ugrás a következő munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + Tab` | Ugrás az előző munkaterületre a fókuszban lévő monitoron |
| `Super + Ctrl + Tab` | Ugrás a korábbi munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + 1…9/0` | Ablak áthelyezése egy munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + Alt + 1…9/0` | Ablak áthelyezése egy munkaterületre a fókuszban lévő monitoron, anélkül hogy követnéd |
| `Super + Scroll Wheel` | Görgetés a munkaterületek között a fókuszban lévő monitoron |
| `Super + S` | Teljes scratchpad be- és kikapcsolása |
| `Super + Alt + S` | Ablak áthelyezése a teljes scratchpadre |
| `Super + U` | Az ügynök-munkaterület megjelenítése vagy elrejtése, ahol az ügynökök az utadból félrehúzódva dolgoznak |
| `Super + the key above Tab` (grave on US layouts) | Quake-konzol be- és kikapcsolása |
| `Super + Shift + the key above Tab` (grave on US layouts) | Ablak áthelyezése a Quake-konzolra |

Érintőpadon a három- és négyujjas simítások munkaterületeket váltanak, ablakokat mozgatnak, és megnyitják a menüt és a Quake-konzolt; a mozdulatokat lásd a [billentyűzet, egér és érintőpad](35-keyboard-mouse-trackpad.md) részben.

### Monitorok és nagyítás

| Billentyűparancs | Funkció |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Ablak áthelyezése az abban az irányban lévő monitorra |
| `Super + Shift + Alt + Arrows` | Munkaterület áthelyezése az abban az irányban lévő monitorra |
| `Ctrl + Alt + Tab`| Fókusz léptetése előre a monitorok között |
| `Ctrl + Alt + Shift + Tab`| Fókusz léptetése visszafelé a monitorok között |
| `Super + /` | Lépegetés előre a monitor méretezési lehetőségei között |
| `Super + Alt + /` | Lépegetés visszafelé a monitor méretezési lehetőségei között |
| `Super + Ctrl + Z` | Képernyő nagyítása (ismételd a további nagyításhoz) |
| `Super + Ctrl + Alt + Z` | Teljes kicsinyítés a képernyőről |

### Ablakok átméretezése

| Billentyűparancs | Funkció |
| --- | --- |
| `Super + Minus` | Ablak bővítése balra |
| `Super + Equal` | Ablak zsugorítása balra |
| `Super + Shift + Minus` | Ablak zsugorítása felfelé |
| `Super + Shift + Equal` | Ablak bővítése lefelé |
| `Super + Alt + Minus/Equal` | Ugyanaz az átméretezés kisebb lépésekben |
| `Super + Ctrl + Minus/Equal` | Ugyanaz az átméretezés nagyobb lépésekben |
| `Super + Alt + Home` | Ablak szélességének mentése |
| `Super + Home` | Mentett ablakszélesség visszaállítása |

Az átméretezés a 0-tól jobbra lévő két billentyűt használja, akármit is nyomtattak rájuk a billentyűzeteden: `-` és `=` az amerikai billentyűzeteken, `+` és `´` a dán és svéd billentyűzeteken, `+` és `\` a norvég billentyűzeteken, `ß` és `´` a német billentyűzeteken, `'` és `¡` a spanyol billentyűzeteken, és `-` és `^` a japán (JIS) billentyűzeteken. A `Super + K` úgy sorolja fel őket, ahogyan a billentyűzetedre nyomtatták őket. JIS esetén a `Super + ^` a `Super + Equal`, míg a `Super + Shift + -` (amely `=` jelet ír) a `Super + Shift + Minus`. A monitor méretezése és a jelszókezelő a `/` jelet használja; azokon az elrendezéseken, amelyek a `/` jelet csak Shift-tel írják, mint a legtöbb európai, helyette a jobb Shift-től balra lévő billentyűt használják (`-` a dán és német billentyűzeteken).

### Ablakcsoportok

| Billentyűparancs | Funkció |
| --- | --- |
| `Super + G` | Ablakcsoportosítás be- és kikapcsolása |
| `Super + Alt + G` | Ablak kivétele a csoportosításból |
| `Super + Alt + Tab` | Lépegetés a csoportosításban lévő ablakok között |
| `Super + Alt + Shift + Tab` | Lépegetés visszafelé a csoportosításban lévő ablakok között |
| `Super + Alt + Scroll Wheel` | Lépegetés a csoportosításban lévő ablakok között |
| `Super + Alt + 1/2/3/4/5` | Ugrás egy adott ablakra a csoportosításban |
| `Super + Alt + Arrow` | Ablak áthelyezése a csoportosításba a nyíl irányában, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Ctrl + Left/Right` | Mozgás az ablakok között egy csempézési csoporton belül |

## Rendszervezérlők

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Hangpanel    |
| `Super + Ctrl + B`           | Bluetooth panel    |
| `Super + Ctrl + N`           | Wifi/hálózati panel    |
| `Super + Ctrl + D`           | Kijelzőpanel    |
| `Super + Ctrl + P`           | Energiapanel    |
| `Super + Ctrl + X`           | Ügynökök panel    |
| `Super + Ctrl + Alt + D`           | Naptárpanel    |
| `Super + Ctrl + Alt + E`           | Világórapanel    |
| `Super + Ctrl + 1-9`           | Sávpanel be- és kikapcsolása pozíció szerint    |
| `Super + Ctrl + S` | Megosztás menü (a LocalSend segítségével) |
| `Super + Ctrl + C` | Rögzítés menü (képernyőkép, felvétel, színválasztó) |
| `Super + Ctrl + O` | Kapcsolómenü |
| `Super + Ctrl + H` | Hardvermenü |
| `Super + Ctrl + E` | Emojiválasztó |
| `Super + Ctrl + .` | Média átkódolása |
| `Super + Shift + Ctrl + A` | Az alapértelmezett ügynököd indítása |
| `Power` key | Rendszermenü |
| `Super + Shift + Copilot` key | Omarchy menü |

## Finomhangolás

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximális képernyő-fényerő |
| `Shift + Brightness Down` | Minimális képernyő-fényerő |
| `Alt + Brightness Up/Down` | Pontos, 1%-os fényerő-változtatások |
| `Alt + Volume Up/Down` | Pontos, 1%-os hangerő-változtatások |
| `Keyboard Brightness Up/Down` | Billentyűzet-háttérvilágítás erősebben/gyengébben |
| `Keyboard Backlight` | Lépegetés a billentyűzet-háttérvilágítás szintjei között |
| `Ctrl + Brightness Up/Down` | Billentyűzet-háttérvilágítás erősebben/gyengébben, olyan billentyűzeteken, amelyeken nincsenek saját billentyűk erre |
| `Mic Mute` | A mikrofon némítása |
| `Shift + Mute` | Hangkimenet váltása |
| `Touchpad Toggle` | Az érintőpad be- vagy kikapcsolása |
| `Display` key | Lépegetés a munkaterület-elrendezések között |
| `Alt + Play` | Következő szám |
| `Alt + Shift + Play` | Előző szám |

## Alkalmazások indítása

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminál    |
| `Super + Alt + Return` | Tmux-terminál |
| `Super + Ctrl + Return` | Herdr (ügynökkezelő) |
| `Super + Shift + Return` or `Super + Shift + B`  | Böngésző    |
| `Super + Shift + Alt + B`           | Böngésző (privát/inkognitó)    |
| `Super + Shift + F`           | Fájlkezelő    |
| `Super + Shift + Alt + F`           | Fájlkezelő a terminál cwd-jében    |
| `Super + Shift + M`           | Zene (Spotify)    |
| `Super + Shift + Alt + M`           | Zene (cliamp)    |
| `Super + Shift + /`           | Jelszókezelő (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Számológép (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, a telepítés után)    |
| `Super + Shift + T`           | Tevékenység (btop)    |
| `Super + Shift + N`           | Szerkesztő (Plain, vagy a választott alapértelmezetted)  |
| `Super + Shift + C`           | Naptár ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Új e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | MI (ChatGPT)  |
| `Super + Shift + Alt + A`           | MI (Grok)  |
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

Billentyűparancsokat az _Beállítás > Billentyűzet > Billentyűparancsok_ alatt módosíthatsz vagy adhatsz hozzá.

A kínai kiadásban azoknak a szolgáltatásoknak a billentyűparancsai, amelyek Kína szárazföldi részén nem működnek, a helyi megfelelőikre mutatnak: a `Super + Shift + A` a DeepSeek szolgáltatást nyitja meg, a `Super + Shift + Alt + A` a Qwen szolgáltatást, a `Super + Shift + Y` a Bilibili szolgáltatást, a `Super + Shift + S` az Amap szolgáltatást, a `Super + Shift + X` pedig a Weibo szolgáltatást. A Spotify, a Signal, a HEY, a WhatsApp, a Google Messages és a Google Photos billentyűparancsai ott nincsenek hozzárendelve.

## Univerzális vágólap

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + A`           | Összes kijelölése azokban az alkalmazásokban, amelyek támogatják a `Ctrl + A` billentyűparancsot    |
| `Super + C`           | Másolás    |
| `Super + X`           | Kivágás (terminálban nem)    |
| `Super + V`           | Beillesztés    |
| `Super + Ctrl + V`           | Vágólapkezelő    |

Ezek mindenhol működnek, a terminálban is. Lásd a [vágólap](11-unified-clipboard-history.md) részt.

## Rögzítés

| Billentyűparancs              | Funkció                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Képernyőkép                      |
| `Super + Ctrl + Alt + C`            | Képernyőkép (ugyanaz a felvétel, olyan billentyűzetekhez, amelyeken nincs Print Screen billentyű) |
| `Super + Ctrl + C` | Rögzítés menü |
| `Alt + Print Screen`            | Képernyőfelvétel                     |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menü kihagyásával (a leállításhoz nyomd meg újra) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése a vágólapra |
| `Super + Alt + [` | Webkamera-fedvény kicsinyítése felvétel közben |
| `Super + Alt + ]` | Webkamera-fedvény nagyítása felvétel közben |
| `Alt + Shift + L` | Aktuális URL másolása webalkalmazásból vagy böngészőből |
| `Alt + Shift + D` | Az aktuális oldalon lévő videó letöltése a `~/Videos` mappába |
| `Alt + Space` | Diktálás indítása/leállítása (szükséges hozzá: _Beállítás > Alapértelmezettek > Diktálás_) |
| `Right Alt` | Tartsd lenyomva a diktáláshoz (szükséges hozzá: _Beállítás > Alapértelmezettek > Diktálás_) |

Képernyőfelvételeknél a billentyűparancs először megkérdezi, milyen hangot akarsz, aztán elindítja a felvételt. A leállításhoz nyomd meg újra. A részleteket lásd a [képernyőképek és felvétel](14-screenshots-recording.md) részben.

Az összes rögzítési lehetőség elérhető az Omarchy menü (`Super + Space`) _Indító > Rögzítés_ pontja alatt is.

## Értesítések

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + ,` | Művelet a legutóbbi értesítésen: nyisd meg, vagy nyomd meg az egyetlen gombját, válassz a lehetőségei közül, vagy zárd be, ha egy sincs neki  |
| `Super + Shift + ,` | Összes értesítés bezárása |
| `Super + Ctrl + ,` | Értesítések kezelése a billentyűzettel  |
| `Super + Alt + ,` | Legutóbbi értesítés bezárása  |
| `Super + Shift + Alt + ,` | Értesítési előzmények megnyitása  |
| `Super + Ctrl + Alt + ,` | Értesítések némításának be- és kikapcsolása  |

## Stílus

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Új téma választása (szintén: `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Témaháttér választása (szintén: `Super + Ctrl + Space`) |
| `Super + Backspace` | Átlátszóság be- és kikapcsolása egy ablakon |
| `Super + Ctrl + Backspace` | Egyablakos négyzetes képarány be- és kikapcsolása |

Saját háttérképeket az Omarchy menü _Telepítés > Stílus > Háttér_ pontjával adhatsz hozzá.

Az összes stílusbeállítás elérhető az Omarchy menü (`Super + Space`) _Megjelenés_ pontja alatt is.

## Kapcsolók

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Tétlenség esetén történő zárolás be- és kikapcsolása |
| `Super + Ctrl + Delete` | Laptopkijelző be-/kikapcsolása |
| `Super + Ctrl + Alt + Delete` | Laptopkijelző tükrözésének be- és kikapcsolása |
| `Super + Shift + Space` | A felső sáv be- és kikapcsolása  |
| `Shift + Play` | Váltás a következő médiaforrásra |
| `Super + Shift + Backspace` | Ablakhézagok be- és kikapcsolása |
| `Super + Ctrl + Alt + F` | Teljes képernyős asztal be- és kikapcsolása (felső sáv + ablakhézagok) |

## Emlékeztetők

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Emlékeztető beállítása  |
| `Super + Ctrl + Alt + R` | Összes emlékeztető megtekintése  |
| `Super + Ctrl + Shift + R` | Összes emlékeztető törlése  |

## Közlemények

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Idő megjelenítése értesítésként  |
| `Super + Ctrl + Alt + B` | Akkumulátor megjelenítése értesítésként  |
| `Super + Ctrl + Alt + W` | Időjárás értesítésként való megjelenítésének be- és kikapcsolása  |

## Tmux

A legtöbb Tmux-billentyűparancs az előtagbillentyűvel kezdődik: nyomd meg, engedd el, aztán nyomd meg a következő billentyűt. Az előtag a `Ctrl + Space` (a `Ctrl + B` is működik). Ezeket a billentyűparancsokat a `~/.config/tmux/tmux.conf` fájlban módosíthatod. Hogy mi a Tmux, lásd a [terminál](25-terminal.md#tmux) részt.

### Ablaktáblák

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + v` | Ablaktábla felosztása mellé (függőleges) |
| `Prefix + h` | Ablaktábla felosztása alá (vízszintes) |
| `Prefix + x` | Ablaktábla megszüntetése |
| `Prefix + z` | Ablaktábla nagyításának be- és kikapcsolása (teljes képernyő) |
| `Alt + Return` | Ablaktábla felosztása alá (előtag nélkül) |
| `Alt + Shift + Return` | Ablaktábla felosztása mellé (előtag nélkül) |
| `Alt + Escape` | Ablaktábla megszüntetése (előtag nélkül) |
| `Ctrl + Alt + Arrows` | Mozgás az ablaktáblák között |
| `Ctrl + Alt + Shift + Arrows` | Ablaktáblák átméretezése |

### Ablakok

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + c` | Új ablak |
| `Prefix + k` | Ablak megszüntetése |
| `Prefix + r` | Ablak átnevezése |
| `Alt + 1-9` | Ugrás egy adott ablakra |
| `Alt + Arrow Left/Right` | Mozgás az ablakok között |
| `Alt + Shift + Arrow Left/Right` | Ablak mozgatása balra/jobbra |

### Munkamenetek

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + C` | Új munkamenet |
| `Prefix + K` | Munkamenet megszüntetése |
| `Prefix + R` | Munkamenet átnevezése |
| `Prefix + N` | Következő munkamenet |
| `Prefix + P` | Előző munkamenet |
| `Alt + Arrow Up/Down` | Mozgás a munkamenetek között |
| `Prefix + s` | Munkamenetek listázása |
| `Prefix + d` | Leválás a munkamenetről |

### Másolás mód (vi-stílusú)

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + [` | Belépés másolás módba |
| `v` | Kijelölés indítása (másolás módban) |
| `y` | Kijelölés másolása (másolás módban) |

### Általános

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguráció újratöltése |
| `Prefix + ?` | Tmux-billentyűparancsok megjelenítése |
| `Prefix + :` | Parancssor |

### Tmux elrendezési függvények

Ezeket a függvényeket egy Tmux-munkameneten belül kell futtatni. Hogy melyik hogyan néz ki, lásd a [Tmux elrendezési függvények](25-terminal.md#tmux-layout-functions) részt.

| Parancs | Funkció |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása szerkesztővel, MI-vel és terminállal |
| `tdlm <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása alkönyvtáranként |
| `tds` | Fejlesztői négyzet létrehozása szerkesztővel, diff-figyelővel, terminállal és opencode-dal |
| `tsl <count> <command>` | Többablaktáblás raj elrendezés létrehozása |

## Ghostty Terminal

A Ghostty egyike azoknak a [termináloknak](25-terminal.md), amelyeket az Omarchy menü _Telepítés > Terminál_ pontjával telepíthetsz.

| Billentyűparancs                  | Funkció              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Új felosztás alá |
| `Ctrl + Shift + O` | Új felosztás mellé |
| `Ctrl + Alt + Arrows` | Mozgás a felosztások között |
| `Super + Ctrl + Shift + Arrows` | Felosztás átméretezése 10 sorral |
| `Super + Ctrl + Shift + Alt + Arrows` | Felosztás átméretezése 100 sorral |
| `Ctrl + Shift + T` | Új lap  |
| `Ctrl + Shift + Arrows` | Mozgás a lapok között |
| `Alt + Numbers` | Ugrás egy adott lapra |
| `Shift + Pg Up/Down` | Az előzmények görgetése |
| `Ctrl + Left mouse` | Hivatkozás megnyitása a böngészőben |

## Fájlkezelő

| Billentyűparancs              | Funkció                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Ugrás egy útvonalra                     |
| `Space`               | Fájl előnézete (a nyilakkal lehet navigálni) |
| `Alt + Up`       | Fel a szülőmappába        |

## Neovim (a LazyVim-mel)

### Navigáció

| Billentyűparancs                   | Funkció                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Parancslehetőségek megjelenítése            |
| `Space Space`              | Fájl megnyitása fuzzy kereséssel      |
| `Space E`                  | Oldalsáv be- és kikapcsolása                  |
| `Space G G`                | Git-vezérlők megjelenítése               |
| `Space S G`                | Keresés a fájl tartalmában             |
| `Ctrl + W W`               | Ugrás az oldalsáv és a szerkesztő között |
| `Ctrl + Left/right arrow`  | Az oldalsáv méretének módosítása          |
| `Shift + H`                      | Ugrás a bal oldali fájllapra             |
| `Shift + L`                      | Ugrás a jobb oldali fájllapra            |
| `Space B D`                | Fájllap bezárása                  |

### Amíg az oldalsávban vagy

| Billentyűparancs                   | Funkció                        |
| ------------------------ | ------------------------------- |
| `A`                        | Új fájl hozzáadása a szülőkönyvtárban      |
| `Shift + A`                | Új alkönyvtár hozzáadása a szülőkönyvtárban    |
| `D`                        | Kiemelt fájl/könyvtár törlése     |
| `M`                        | Kiemelt fájl/könyvtár áthelyezése       |
| `R`                        | Kiemelt fájl/könyvtár átnevezése     |
| `?`                        | Súgó megjelenítése az összes parancshoz      |

[Az összes, a LazyVim által beállított Neovim-billentyűparancs megtekintése](https://www.lazyvim.org/keymaps).

## Gyors emojik

A `Super + Ctrl + E` billentyűparanccsal megjeleníthetsz egy teljes emojiválasztót, amely a választásodat egyenesen abba az alkalmazásba írja, amelyben éppen vagy, vagy használhatod ezeket a gyors elérési lehetőségeket. Nyomd meg a `Shift + CapsLock` billentyűkombinációt, engedd el, aztán írd be az azt követő két billentyűt.

| Billentyűparancs       | EM | Tipp       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | mosoly      |
| `Shift + CapsLock M C` | 😂 | sírás        |
| `Shift + CapsLock M L` | 😍 | szerelem       |
| `Shift + CapsLock M V` | ✌️ | győzelem    |
| `Shift + CapsLock M H` | ❤️ | szív      |
| `Shift + CapsLock M Y` | 👍 | igen        |
| `Shift + CapsLock M N` | 👎 | nem         |
| `Shift + CapsLock M F` | 🖕 | bassz       |
| `Shift + CapsLock M W` | 🤞 | kívánság       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | csók       |
| `Shift + CapsLock M E` | 🙄 | szemforgatás    |
| `Shift + CapsLock M I` | 😉 | kacsintás       |
| `Shift + CapsLock M P` | 🙏 | ima |
| `Shift + CapsLock M D` | 🤤 | nyáladzás      |
| `Shift + CapsLock M M` | 💰 | pénz      |
| `Shift + CapsLock M X` | 🎉 | ünneplés |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | pohárköszöntő      |
| `Shift + CapsLock M O` |👌 | oké |
| `Shift + CapsLock M G` |👋 | üdvözlés |
| `Shift + CapsLock M A` |💪 | kar |
| `Shift + CapsLock M B` |🤯 | szétrobban |

## Gyors kiegészítések

| Billentyűparancs       | Kiegészítés       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (gondolatjel)   |
| `Shift + CapsLock Space N` | A neved (ahogy a beállításkor megadtad)  |
| `Shift + CapsLock Space E` | Az e-mail-címed (ahogy a beállításkor megadtad)  |

Továbbiakat is hozzáadhatsz a `~/.XCompose` szerkesztésével, aztán futtasd az `omarchy restart xcompose` parancsot a terminálban, hogy a módosítások érvénybe lépjenek.
