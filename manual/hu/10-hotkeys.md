# Gyorsbillentyűk

Ez a referencia az Omarchy által beállított összes gyorsbillentyűhöz. Nem kell fejből megtanulnod: a `Super + K` megjeleníti az összes fő gyorsbillentyűt a képernyőn (a `Super + Alt + K` a Tmux-gyorsbillentyűket, a `Super + Ctrl + K` pedig a Herdr-gyorsbillentyűket). Ha még csak most kezded, először olvasd el az [ablakok és munkaterületek](08-navigation.md) részt.

A Super PC-billentyűzeten a Windows billentyű, Mac-billentyűzeten pedig a Command.

## Hogyan épülnek fel a gyorsbillentyűk

Minden gyorsbillentyű egy síkon helyezkedik el, amelyet a módosítói határoznak meg, és minden síknak egy feladata van. Ettől nem mosódnak össze a gyorsbillentyűk, és általában ki is tudod találni, mi hol található.

| Sík | Mi található ott | Példák |
| --- | --- | --- |
| `Super + key` | A rendszer: ablakok, munkaterületek, elrendezések és alapmenük | `Super + Space` Omarchy menü, `Super + W` ablak bezárása, `Super + F` teljes képernyő |
| `Super + Shift + key` | Alkalmazások | `Super + Shift + B` böngésző, `Super + Shift + E` e-mail, `Super + Shift + N` szerkesztő |
| `Super + Ctrl + key` | Panelek és rendszermenük | `Super + Ctrl + A` hang, `Super + Ctrl + N` hálózat, `Super + Ctrl + C` rögzítés menü |
| `Super + Ctrl + Alt + key` | Gyorsműveletek és értesítések | `Super + Ctrl + Alt + T` idő megjelenítése, `Super + Ctrl + Alt + B` akkumulátor, `Super + Ctrl + Alt + C` képernyőkép |

Ha egy gyorsbillentyűhöz hozzáadod az `Alt` billentyűt, ugyanannak a dolognak egy változatát kapod, sosem valami teljesen mást:

- A `Super + Shift + B` megnyitja a böngészőt; a `Super + Shift + Alt + B` privát ablakot nyit
- A `Super + Shift + E` megnyitja az e-mailt; a `Super + Shift + Alt + E` újat kezd
- A `Super + F` teljes képernyőre vált; a `Super + Alt + F` teljes szélességre vált
- A `Super + Ctrl + C` megnyitja a rögzítés menüt; a `Super + Ctrl + Alt + C` kihagyja a menüt, és képernyőképet készít

Gyorsbillentyű hozzáadásakor:

1. Válaszd ki a síkot abból, mit csinál, aztán válaszd ki a billentyűt.
2. Ne mozdíts el egy meglévő gyorsbillentyűt, hogy helyet csinálj. Keress szabad billentyűt a megfelelő síkon.
3. Az `Alt` billentyűt csak az nélküli gyorsbillentyű változatához használd.

Néhány gyorsbillentyű megszegi ezeket a szabályokat, mert úgy kényelmes. A `Shift` egy nyíllal vagy a `Tab` billentyűvel mozgat vagy visszafelé lép ahelyett, hogy alkalmazást nyitna, a `Print`, a médiabillentyűk, az `Alt + Tab` és a `Ctrl + Alt + Del` pedig úgy működnek, mint mindenhol máshol. Ezek kivételek, nem másolandó minták.

Ha egy alapértelmezés nem felel meg neked (mondjuk `Super + Shift + S` billentyűt szeretnél képernyőképekhez, mint Windowson), kösd újra az Omarchy menü _Setup > Keyboard > Keybindings_ pontja alatt.

## Navigálás

Ezek bemutatásához lásd az [ablakok és munkaterületek](08-navigation.md) részt.

### Menük és súgó

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Space` | Omarchy menü (alkalmazások és minden más) |
| `Super + Alt + Space` | Alkalmazásrács |
| `Super + D` | Beszélgetés indítása vagy leállítása Omival (a befejezéshez mondd: "stop") |
| `Super + Escape` | Rendszermenü (felfüggesztés, újraindítás stb.) |
| `Super + Ctrl + L` | Számítógép zárolása |
| `Super + K` | Összes gyorsbillentyű megjelenítése |
| `Super + Alt + K` | tmux-gyorsbillentyűk megjelenítése |
| `Super + Ctrl + K` | herdr-gyorsbillentyűk megjelenítése |
| `Super + I` | Beviteli nyelv váltása (egynél több elrendezéssel vagy beviteli móddal) |
| `Super + Shift + I` | Beviteli nyelv visszaállítása |

### Ablakok és fókusz

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + W` vagy `Super + Q` | Ablak bezárása |
| `Ctrl + Alt + Del` | Összes ablak bezárása |
| `Super + M` | Ablak lekicsinyítése a dokkra |
| `Super + T` | Ablak váltása csempézés/lebegés között |
| `Super + J` | Ablak pozíciójának váltása (vízszintes/függőleges) |
| `Super + O` | Ablak sticky'n'floating módba helyezésének váltása |
| `Super + F` | Teljes képernyőre váltás |
| `Super + Alt + F` | Teljes szélességre váltás |
| `Super + Ctrl + F` | Teljes képernyőre váltás az ablakon belül |
| `Super + Arrow` | Fókusz mozgatása a nyíl irányában lévő ablakra, a képernyő szélén átlépve az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Ablak cseréje a nyíl irányában lévő másikkal, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Left Mouse` | Ablak húzása |
| `Super + Right Mouse` | Ablak átméretezése |
| `Alt + Tab` | Előrefelé lépkedés az aktív munkaterület ablakai között |
| `Alt + Shift + Tab` | Visszafelé lépkedés az aktív munkaterület ablakai között |

### Elrendezések

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + L` | Lépkedés a dwindle, floating és scrolling elrendezések között |
| `Super + Alt + L` | Lépkedés az elrendezések között visszafelé |

### Munkaterületek

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + 1…9/0` | Ugrás adott munkaterületre (a 0 a 10) a fókuszált monitoron |
| `Super + Tab` | Ugrás a következő munkaterületre a fókuszált monitoron |
| `Super + Shift + Tab` | Ugrás az előző munkaterületre a fókuszált monitoron |
| `Super + Ctrl + Tab` | Ugrás a korábbi munkaterületre a fókuszált monitoron |
| `Super + Shift + 1…9/0` | Ablak áthelyezése munkaterületre a fókuszált monitoron |
| `Super + Shift + Alt + 1…9/0` | Ablak áthelyezése munkaterületre a fókuszált monitoron követés nélkül |
| `Super + Scroll Wheel` | Görgetés a munkaterületek között a fókuszált monitoron |
| `Super + S` | Teljes scratchpad váltása |
| `Super + Alt + S` | Ablak áthelyezése a teljes scratchpadre |
| `Super + U` | Az ügynök-munkaterület megjelenítése vagy elrejtése, ahol az ügynökök az utadból félrehúzódva dolgoznak |
| `Super + the key above Tab` (grave az US elrendezéseken) | Quake konzol váltása |
| `Super + Shift + the key above Tab` (grave az US elrendezéseken) | Ablak áthelyezése a Quake konzolra |

Érintőpadon a három- és négyujjas simítások munkaterületeket váltanak, ablakokat mozgatnak, és megnyitják a menüt és a Quake konzolt; a gesztusokhoz lásd a [billentyűzet, egér és érintőpad](35-keyboard-mouse-trackpad.md) részt.

### Monitorok és nagyítás

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Ablak áthelyezése az abban az irányban lévő monitorra |
| `Super + Shift + Alt + Arrows` | Munkaterület áthelyezése az abban az irányban lévő monitorra |
| `Ctrl + Alt + Tab`| Fókusz léptetése előrefelé a monitorok között |
| `Ctrl + Alt + Shift + Tab`| Fókusz léptetése visszafelé a monitorok között |
| `Super + /` | Előrefelé lépés a monitor méretezési lehetőségei között |
| `Super + Alt + /` | Visszafelé lépés a monitor méretezési lehetőségei között |
| `Super + Ctrl + Z` | Képernyő nagyítása (ismételd a nagyobb nagyításhoz) |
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

Az átméretezés a 0-tól jobbra lévő két billentyűt használja, akármit is nyomtattak rájuk a billentyűzeteden: `-` és `=` az US billentyűzeteken, `+` és `´` a dánon és svéden, `+` és `\` a norvégon, `ß` és `´` a németen, `'` és `¡` a spanyolon, valamint `-` és `^` a japánon (JIS). A `Super + K` úgy sorolja fel őket, ahogy a billentyűzetedre nyomtatták. JIS-en a `Super + ^` a `Super + Equal`, míg a `Super + Shift + -` (amely `=` jelet ír) a `Super + Shift + Minus`. A monitor méretezése és a jelszókezelő `/` jelet használ; azokon az elrendezéseken, amelyek csak Shift-tel írnak `/` jelet, ahogy a legtöbb európai is, ehelyett a jobb Shift-től balra lévő billentyűt használják (`-` a dánon és németen).

### Ablakcsoportok

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + G` | Ablakcsoportosítás váltása |
| `Super + Alt + G` | Ablak kivétele a csoportosításból |
| `Super + Alt + Tab` | Lépkedés a csoportosítás ablakai között |
| `Super + Alt + Shift + Tab` | Lépkedés visszafelé a csoportosítás ablakai között |
| `Super + Alt + Scroll Wheel` | Lépkedés a csoportosítás ablakai között |
| `Super + Alt + 1/2/3/4/5` | Ugrás adott ablakra a csoportosításban |
| `Super + Alt + Arrow` | Ablak áthelyezése a csoportosításba a nyíl irányában, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Ctrl + Left/Right` | Mozgás az ablakok között egy csempézési csoporton belül |

## Rendszervezérlők

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Hang panel    |
| `Super + Ctrl + B`           | Bluetooth panel    |
| `Super + Ctrl + N`           | Wi-Fi/hálózat panel    |
| `Super + Ctrl + D`           | Kijelző panel    |
| `Super + Ctrl + P`           | Energia panel    |
| `Super + Ctrl + X`           | Ügynökök panel    |
| `Super + Ctrl + Alt + D`           | Naptár panel    |
| `Super + Ctrl + Alt + E`           | Világóra panel    |
| `Super + Ctrl + 1-9`           | Sávpanel váltása pozíció szerint    |
| `Super + Ctrl + S` | Megosztás menü (LocalSend segítségével) |
| `Super + Ctrl + C` | Rögzítés menü (képernyőkép, felvétel, színválasztó) |
| `Super + Ctrl + O` | Váltás menü |
| `Super + Ctrl + H` | Hardver menü |
| `Super + Ctrl + E` | Emoji-választó |
| `Super + Ctrl + .` | Média átkódolása |
| `Super + Shift + Ctrl + A` | Alapértelmezett ügynököd indítása |
| `Power` key | Rendszermenü |
| `Copilot` key | Beszélgetés indítása vagy leállítása Omival |

## Beállítások

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximális képernyő-fényerő |
| `Shift + Brightness Down` | Minimális képernyő-fényerő |
| `Alt + Brightness Up/Down` | Pontos, 1%-os fényerő-változtatások |
| `Alt + Volume Up/Down` | Pontos, 1%-os hangerő-változtatások |
| `Keyboard Brightness Up/Down` | Billentyűzet-háttérvilágítás fényesebbre/halványabbra |
| `Keyboard Backlight` | Lépkedés a billentyűzet-háttérvilágítás szintjei között |
| `Ctrl + Brightness Up/Down` | Billentyűzet-háttérvilágítás fényesebbre/halványabbra, saját billentyűk nélküli billentyűzeteken |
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
| `Super + Shift + Return` vagy `Super + Shift + B`  | Böngésző    |
| `Super + Shift + Alt + B`           | Böngésző (privát/inkognitó)    |
| `Super + Shift + F`           | Fájlkezelő    |
| `Super + Shift + Alt + F`           | Fájlkezelő a terminál cwd könyvtárában    |
| `Super + Shift + M`           | Zene (Spotify)    |
| `Super + Shift + Alt + M`           | Zene (cliamp)    |
| `Super + Shift + /`           | Jelszókezelő (1password)    |
| `Super + Shift + Q` vagy `Calculator` key  | Számológép (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, telepítés után)    |
| `Super + Shift + T`           | Tevékenység (btop)    |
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
| `Super + Shift + Alt + X`           | X (új bejegyzés) |
| `Super + Shift + Y`           | YouTube |

A gyorsbillentyűket a _Setup > Keyboard > Keybindings_ alatt módosíthatod vagy adhatsz hozzá újakat.

A kínai kiadáson azoknak a szolgáltatásoknak a gyorsbillentyűi, amelyek Kína szárazföldi részén nem működnek, a helyi megfelelőikre mutatnak: a `Super + Shift + A` a DeepSeek szolgáltatást nyitja meg, a `Super + Shift + Alt + A` a Qwen szolgáltatást, a `Super + Shift + Y` a Bilibili szolgáltatást, a `Super + Shift + S` az Amap szolgáltatást, a `Super + Shift + X` pedig a Weibo szolgáltatást. A Spotify, Signal, HEY, WhatsApp, Google Messages és Google Photos gyorsbillentyűi ott nincsenek hozzárendelve.

## Univerzális vágólap

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + A`           | Mind kijelölése azokban az alkalmazásokban, amelyek támogatják a `Ctrl + A` billentyűkombinációt    |
| `Super + C`           | Másolás    |
| `Super + X`           | Kivágás (terminálban nem)    |
| `Super + V`           | Beillesztés    |
| `Super + Ctrl + V`           | Vágólapkezelő    |

Ezek mindenhol működnek, a terminálban is. Lásd a [vágólap](11-unified-clipboard-history.md) részt.

## Rögzítés

| Gyorsbillentyű              | Funkció                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Képernyőkép                      |
| `Super + Ctrl + Alt + C`            | Képernyőkép (ugyanaz a felvétel, Print Screen billentyű nélküli billentyűzetekhez) |
| `Super + Ctrl + C` | Rögzítés menü |
| `Alt + Print Screen`            | Képernyőfelvétel                     |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menü kihagyásával (nyomd meg újra a leállításhoz) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése a vágólapra |
| `Super + Alt + [` | Webkamera-fedvény kisebbé tétele felvétel közben |
| `Super + Alt + ]` | Webkamera-fedvény nagyobbá tétele felvétel közben |
| `Alt + Shift + L` | Aktuális URL másolása webalkalmazásból vagy böngészőből |
| `Alt + Shift + D` | Az aktuális oldalon lévő videó letöltése a `~/Videos` könyvtárba |
| `Alt + Space` | Diktálás indítása/leállítása (_Setup > Dictation > Engine_ szükséges hozzá) |
| `Right Alt` | Tartsd lenyomva a diktáláshoz (_Setup > Dictation > Engine_ szükséges hozzá) |

Képernyőfelvételeknél a gyorsbillentyű először megkérdezi, milyen hangot szeretnél, aztán elindítja a felvételt. Nyomd meg újra a leállításhoz. A részletekhez lásd a [képernyőképek és felvétel](14-screenshots-recording.md) részt.

Az összes rögzítési lehetőség az Omarchy menü (`Super + Space`) _Trigger > Capture_ pontja alatt is elérhető.

## Értesítések

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + ,` | Művelet a legújabb értesítésen: megnyitja, vagy megnyomja az egyetlen gombját, választ a lehetőségei közül, vagy elveti, ha egy sincs neki  |
| `Super + Shift + ,` | Összes értesítés elvetése |
| `Super + Ctrl + ,` | Értesítések vezérlése a billentyűzettel  |
| `Super + Alt + ,` | Legújabb értesítés elvetése  |
| `Super + Shift + Alt + ,` | Értesítési előzmények megnyitása  |
| `Super + Ctrl + Alt + ,` | Értesítések némításának váltása  |

## Stílus

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Új téma választása (szintén `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Témaháttér választása (szintén `Super + Ctrl + Space`) |
| `Super + Backspace` | Átlátszóság váltása egy ablakon |
| `Super + Ctrl + Backspace` | Egyablakos négyzetes képarány váltása |

Saját háttérképeket az Omarchy menü _Appearance > Background > Install_ pontjával adhatsz hozzá.

Az összes stíluslehetőség az Omarchy menü (`Super + Space`) _Appearance_ pontja alatt is elérhető.

## Kapcsolók

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Zárolás üresjáratban váltása |
| `Super + Ctrl + Delete` | Laptopkijelző be-/kikapcsolása |
| `Super + Ctrl + Alt + Delete` | Laptopkijelző tükrözésének váltása |
| `Super + Shift + Space` | A felső sáv váltása  |
| `Shift + Play` | Váltás a következő médiaforrásra |
| `Super + Shift + Backspace` | Ablakhézagok váltása |
| `Super + Ctrl + Alt + F` | Teljes képernyős asztal váltása (felső sáv + ablakhézagok) |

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
| `Super + Ctrl + Alt + W` | Időjárás váltása értesítésként  |

## Tmux

A legtöbb Tmux-gyorsbillentyű az előtagbillentyűvel kezdődik: nyomd meg, engedd el, aztán nyomd meg a következő billentyűt. Az előtag a `Ctrl + Space` (`Ctrl + B` is működik). Ezeket a gyorsbillentyűket a `~/.config/tmux/tmux.conf` fájlban módosíthatod. Hogy mi a Tmux, azt a [terminál](25-terminal.md#tmux) részben találod.

### Panelek

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + v` | Panel felosztása mellé (függőleges) |
| `Prefix + h` | Panel felosztása alá (vízszintes) |
| `Prefix + x` | Panel bezárása |
| `Prefix + z` | Panelnagyítás váltása (teljes képernyő) |
| `Alt + Return` | Panel felosztása alá (előtag nélkül) |
| `Alt + Shift + Return` | Panel felosztása mellé (előtag nélkül) |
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
| `Alt + Shift + Arrow Left/Right` | Ablak áthelyezése balra/jobbra |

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
| `v` | Kijelölés kezdése (másolási módban) |
| `y` | Kijelölés másolása (másolási módban) |

### Általános

| Gyorsbillentyű                  | Funkció              |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguráció újratöltése |
| `Prefix + ?` | Tmux-gyorsbillentyűk megjelenítése |
| `Prefix + :` | Parancssor |

### Tmux elrendezési függvények

Ezeket a függvényeket Tmux-munkameneten belül kell futtatni. Hogy melyik hogyan néz ki, azt a [Tmux elrendezési függvények](25-terminal.md#tmux-layout-functions) részben találod.

| Parancs | Funkció |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása szerkesztővel, AI-val és terminállal |
| `tdlm <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása alkönyvtáranként |
| `tds` | Fejlesztői négyzet létrehozása szerkesztővel, diff-figyelővel, terminállal és opencode-dal |
| `tsl <count> <command>` | Többpaneles raj elrendezés létrehozása |

## Ghostty Terminal

A Ghostty az egyik [terminál](25-terminal.md), amelyet az Omarchy menü _Install > Terminal_ pontjával telepíthetsz.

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
| `Shift + Pg Up/Down` | Az előzmények görgetése |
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
| `Space E`                  | Oldalsáv váltása                  |
| `Space G G`                | git-vezérlők megjelenítése               |
| `Space S G`                | Fájltartalom keresése             |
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

A `Super + Ctrl + E` billentyűkombinációval megjeleníthetsz egy teljes emoji-választót, amely a választásodat egyenesen az éppen használt alkalmazásba írja, vagy használhatod ezeket a gyors elérési lehetőségeket. Nyomd meg a `Shift + CapsLock` billentyűkombinációt, engedd el, aztán írd be az azt követő két billentyűt.

| Gyorsbillentyű       | EM | Tipp       |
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
| `Shift + CapsLock M D` | 🤤 | nyáladzás      |
| `Shift + CapsLock M M` | 💰 | pénz      |
| `Shift + CapsLock M X` | 🎉 | ünneplés |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | koccintás      |
| `Shift + CapsLock M O` |👌 | oké |
| `Shift + CapsLock M G` |👋 | üdvözlés |
| `Shift + CapsLock M A` |💪 | kar |
| `Shift + CapsLock M B` |🤯 | felrobbanó fej |

## Gyors kiegészítések

| Gyorsbillentyű       | Kiegészítés       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | A neved (ahogy a beállításkor megadtad)  |
| `Shift + CapsLock Space E` | Az e-mail címed (ahogy a beállításkor megadtad)  |

További sajátokat a `~/.XCompose` szerkesztésével adhatsz hozzá, aztán futtasd az `omarchy restart xcompose` parancsot a terminálban, hogy a változások érvénybe lépjenek.
