# Gyorsbillentyűk

Az összes fő billentyűkötést a `Super + K` billentyűkombinációval nézheted meg (a Tmux kötéseit a `Super + Alt + K`, a Herdr kötéseit a `Super + Ctrl + K` billentyűkombinációval).

## Hogyan épülnek fel a gyorsbillentyűk

Minden gyorsbillentyű egy síkon helyezkedik el, amelyet a módosítói határoznak meg, és minden síknak egy feladata van. Ettől nem mosódnak össze a gyorsbillentyűk, és általában ki is tudod találni, mi hol lakik.

| Sík | Mi lakik ott | Példák |
| --- | --- | --- |
| `Super + key` | A rendszer: ablakok, munkaterületek, elrendezések és alapmenük | `Super + Space` Omarchy menü, `Super + W` ablak bezárása, `Super + F` teljes képernyő |
| `Super + Shift + key` | Alkalmazások | `Super + Shift + B` böngésző, `Super + Shift + E` e-mail, `Super + Shift + N` szerkesztő |
| `Super + Ctrl + key` | Panelek és rendszermenük | `Super + Ctrl + A` hang, `Super + Ctrl + N` hálózat, `Super + Ctrl + C` rögzítés menü |
| `Super + Ctrl + Alt + key` | Gyorsműveletek és tájékoztatások | `Super + Ctrl + Alt + T` idő megjelenítése, `Super + Ctrl + Alt + B` akkumulátor, `Super + Ctrl + Alt + C` képernyőkép |

Ha `Alt`-ot adsz egy gyorsbillentyűhöz, ugyanannak a dolognak egy változatát kapod, soha nem valami teljesen mást:

- `Super + Shift + B` megnyitja a böngészőt; a `Super + Shift + Alt + B` privát ablakot nyit
- `Super + Shift + E` megnyitja az e-mailt; a `Super + Shift + Alt + E` újat kezd
- `Super + F` teljes képernyőre vált; a `Super + Alt + F` teljes szélességre vált
- `Super + Ctrl + C` megnyitja a rögzítés menüt; a `Super + Ctrl + Alt + C` kihagyja a menüt, és képernyőképet készít

Új gyorsbillentyű hozzáadásakor:

1. Előbb válaszd ki a síkot abból, mit csinál, aztán válaszd ki a billentyűt.
2. Ne mozdíts el egy meglévő gyorsbillentyűt, hogy helyet csinálj. Keress szabad billentyűt a megfelelő síkon.
3. Az `Alt`-ot csak az nélküli gyorsbillentyű változatához használd.

Néhány gyorsbillentyű megszegi ezeket a szabályokat, mert úgy kényelmes. A `Shift` egy nyíllal vagy a `Tab`-bal együtt mozgat vagy visszafelé lép, ahelyett hogy alkalmazást nyitna, a `Print`, a médiabillentyűk, az `Alt + Tab` és a `Ctrl + Alt + Del` pedig úgy működnek, mint mindenhol máshol. Ezek kivételek, nem másolandó minták.

Ha egy alapértelmezés nem felel meg neked (mondjuk a `Super + Shift + S`-t szeretnéd képernyőképekhez, mint Windowson), kösd át a `~/.config/hypr/bindings.lua` fájlban.

## Navigálás

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Super + Space` | Omarchy menü (alkalmazások és minden más) |
| `Super + Alt + Space` | Alkalmazásrács |
| `Super + Escape` | Rendszermenü (felfüggesztés, újraindítás stb.) |
| `Super + Ctrl + L` | Számítógép zárolása |
| `Super + W` or `Super + Q` | Ablak bezárása |
| `Ctrl + Alt + Del` | Összes ablak bezárása |
| `Super + K` | Összes gyorsbillentyű megjelenítése |
| `Super + Alt + K` | Tmux gyorsbillentyűk megjelenítése |
| `Super + Ctrl + K` | Herdr gyorsbillentyűk megjelenítése |
| `Super + M` | Ablak minimalizálása a dockra |
| `Super + T` | Ablak váltása csempézett/lebegő mód között |
| `Super + J` | Ablak pozíciójának váltása (vízszintes/függőleges) |
| `Super + O` | Ablak sticky'n'floating módba ugrasztásának váltása |
| `Super + L` | Végiglépegetés a dwindle, lebegő és görgetős elrendezéseken |
| `Super + Alt + L` | Az elrendezések végiglépegetése fordított sorrendben |
| `Super + P` | Pszeudo ablakstílus váltása (természetes v nyújtott) |
| `Super + F` | Teljes képernyő |
| `Super + Alt + F` | Teljes szélesség |
| `Super + Ctrl + F` | Teljes képernyő az ablakon belül |
| `Super + 1…9/0` | Ugrás adott munkaterületre (a 0 a 10-es) a fókuszban lévő monitoron |
| `Super + Tab` | Ugrás a következő munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + Tab` | Ugrás az előző munkaterületre a fókuszban lévő monitoron |
| `Super + Ctrl + Tab` | Ugrás a korábbi munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + 1…9/0` | Ablak áthelyezése munkaterületre a fókuszban lévő monitoron |
| `Super + Shift + Alt + 1…9/0` | Ablak áthelyezése munkaterületre a fókuszban lévő monitoron követés nélkül |
| `Super + S` | Teljes scratchpad váltása |
| `Super + Alt + S` | Ablak áthelyezése a teljes scratchpadre |
| `Super + the key above Tab` (az amerikai kiosztásokon a grave billentyű) | Quake konzol váltása |
| `Super + Shift + the key above Tab` (az amerikai kiosztásokon a grave billentyű) | Ablak áthelyezése a Quake konzolra |
| `Super + Shift + Ctrl + Arrows` | Ablak áthelyezése az abban az irányban lévő monitorra |
| `Super + Shift + Alt + Arrows` | Munkaterület áthelyezése az abban az irányban lévő monitorra |
| `Super + Arrow` | Fókusz áthelyezése a nyíl irányában lévő ablakra, a képernyő szélén átlépve az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Ablak cseréje a nyíl irányában lévő másikkal, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Minus` | Ablak bővítése balra |
| `Super + Equal` | Ablak szűkítése balról |
| `Super + Shift + Minus` | Ablak szűkítése felfelé |
| `Super + Shift + Equal` | Ablak bővítése lefelé |
| `Super + Alt + Minus/Equal` | Ugyanaz az átméretezés kisebb lépésekben |
| `Super + Ctrl + Minus/Equal` | Ugyanaz az átméretezés nagyobb lépésekben |
| `Super + Alt + Home` | Ablak szélességének mentése |
| `Super + Home` | Mentett ablakszélesség visszaállítása |
| `Super + Left Mouse` | Ablak húzása |
| `Super + Right Mouse` | Ablak átméretezése |
| `Super + Scroll Wheel` | Görgetés a munkaterületeken a fókuszban lévő monitoron |
| `Super + G` | Ablakcsoportosítás váltása |
| `Super + Alt + G` | Ablak kivétele a csoportosításból |
| `Super + Alt + Tab` | Lépegetés a csoportban lévő ablakok között |
| `Super + Alt + Shift + Tab` | Lépegetés visszafelé a csoportban lévő ablakok között |
| `Super + Alt + Scroll Wheel` | Lépegetés a csoportban lévő ablakok között |
| `Super + Alt + 1/2/3/4/5` | Ugrás adott ablakra a csoportban |
| `Super + Alt + Arrow` | Ablak bevitele a csoportba a nyíl irányában, beleértve az azon az oldalon lévő monitoron lévőt is |
| `Super + Ctrl + Left/Right` | Mozgás az ablakok között egy csempéző csoporton belül |
| `Super + Ctrl + Z` | Nagyítás a képernyőn (ismételd a további nagyításhoz) |
| `Super + Ctrl + Alt + Z` | Teljes kicsinyítés a képernyőről |
| `Super + /` | Lépés előre a monitor méretezési beállításai között |
| `Super + Alt + /` | Lépés hátra a monitor méretezési beállításai között |
| `Alt + Tab` | Lépegetés előre az aktív munkaterület ablakai között |
| `Alt + Shift + Tab` | Lépegetés visszafelé az aktív munkaterület ablakai között |
| `Ctrl + Alt + Tab` | Fókusz léptetése előre a monitorok között |
| `Ctrl + Alt + Shift + Tab` | Fókusz léptetése visszafelé a monitorok között |
| `Super + I` | Beviteli nyelv váltása (egynél több kiosztás vagy beviteli mód esetén) |
| `Super + Shift + I` | Beviteli nyelv visszaváltása |

Érintőpadon a három- és négyujjas simítások munkaterületeket váltanak, ablakokat mozgatnak, és megnyitják a menüt és a Quake konzolt; a mozdulatokat lásd itt: [billentyűzet, egér és érintőpad](34-keyboard-mouse-trackpad.md).

Az átméretezés a 0-tól jobbra lévő két billentyűt használja, akármit is nyomtattak rájuk a billentyűzeteden: `-` és `=` az amerikai billentyűzeteken, `+` és `´` a dánon és a svéden, `+` és `\` a norvégon, `ß` és `´` a németen, `'` és `¡` a spanyolon, valamint `-` és `^` a japánon (JIS). A `Super + K` úgy sorolja fel őket, ahogyan a billentyűzetedre nyomtatták őket. JIS esetén a `Super + ^` a `Super + Equal`, míg a `Super + Shift + -` (amely `=`-t ír) a `Super + Shift + Minus`. A monitor méretezése és a jelszókezelő a `/`-t használja; azokon a kiosztásokon, amelyek a `/`-t csak Shifttel írják, mint a legtöbb európai, ehelyett a jobb Shift bal oldalán lévő billentyűt használják (`-` a dánon és a németen).

## Rendszervezérlők

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Hangpanel |
| `Super + Ctrl + B` | Bluetooth panel |
| `Super + Ctrl + N` | Wi-Fi/hálózati panel |
| `Super + Ctrl + D` | Kijelzőpanel |
| `Super + Ctrl + P` | Energiapanel |
| `Super + Ctrl + X` | Ágensek panelja |
| `Super + Ctrl + Alt + D` | Naptárpanel |
| `Super + Ctrl + Alt + E` | Világóra panel |
| `Super + Ctrl + 1-9` | Sávpanel váltása pozíció szerint |
| `Super + Ctrl + S` | Megosztás menü (LocalSend segítségével) |
| `Super + Ctrl + C` | Rögzítésvezérlők (képernyőkép/-felvétel/választó) |
| `Super + Ctrl + O` | Menü váltása |
| `Super + Ctrl + H` | Hardver menü |
| `Super + Ctrl + E` | Emoji-választó |
| `Super + Ctrl + .` | Média átkódolása |
| `Super + Shift + Ctrl + A` | Alapértelmezett ágensed indítása |
| `Power` billentyű | Rendszermenü |
| `Super + Shift + Copilot` billentyű | Omarchy menü |

## Állítások

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximális képernyőfényerő |
| `Shift + Brightness Down` | Minimális képernyőfényerő |
| `Alt + Brightness Up/Down` | Pontos, 1%-os fényerő-változtatások |
| `Alt + Volume Up/Down` | Pontos, 1%-os hangerő-változtatások |
| `Keyboard Brightness Up/Down` | Billentyűzet-háttérvilágítás erősebb/gyengébb |
| `Keyboard Backlight` | A billentyűzet-háttérvilágítás szintjeinek léptetése |
| `Ctrl + Brightness Up/Down` | Billentyűzet-háttérvilágítás erősebb/gyengébb, saját billentyűk nélküli billentyűzeteken |
| `Mic Mute` | A mikrofon némítása |
| `Shift + Mute` | Hangkimenet váltása |
| `Touchpad Toggle` | Az érintőpad be- vagy kikapcsolása |
| `Display` billentyű | A munkaterület-elrendezés léptetése |
| `Alt + Play` | Következő szám |
| `Alt + Shift + Play` | Előző szám |

## Alkalmazások indítása

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Super + Return` | Terminál |
| `Super + Alt + Return` | Tmux terminál |
| `Super + Ctrl + Return` | Herdr (ágenskezelő) |
| `Super + Shift + Return` or `Super + Shift + B` | Böngésző |
| `Super + Shift + Alt + B` | Böngésző (privát/inkognitó) |
| `Super + Shift + F` | Fájlkezelő |
| `Super + Shift + Alt + F` | Fájlkezelő a terminál cwd könyvtárában |
| `Super + Shift + M` | Zene (Spotify) |
| `Super + Shift + Alt + M` | Zene (cliamp) |
| `Super + Shift + /` | Jelszókezelő (1password) |
| `Super + Shift + Q` or `Calculator` billentyű | Számológép (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, telepítés után) |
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

A kötéseket a `~/.config/hypr/bindings.lua` fájlban módosíthatod/egészítheted ki.

## Univerzális vágólap

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Super + A` | Összes kijelölése azokban az alkalmazásokban, amelyek támogatják a `Ctrl + A`-t |
| `Super + C` | Másolás |
| `Super + X` | Kivágás (terminálban nem) |
| `Super + V` | Beillesztés |
| `Super + Ctrl + V` | Vágólapkezelő |

Linuxon általában a `Ctrl + Shift + C/V` kell ahhoz, hogy a terminálban másolj'n'illessz, és a `Ctrl + C/V` ahhoz, hogy mindenhol máshol megtedd. Ezek az egységes Omarchy vágólap-gyorsbillentyűk mindenhol működnek.

## Rögzítés

| Gyorsbillentyű | Funkció |
| ------------------- | ------------------------------ |
| `Print Screen` | Képernyőkép |
| `Super + Ctrl + Alt + C` | Képernyőkép (ugyanaz a felvétel, Print Screen billentyű nélküli billentyűzetekhez) |
| `Super + Ctrl + C` | Rögzítés menü |
| `Alt + Print Screen` | Képernyőfelvétel |
| `Super + Shift + Ctrl + Alt + C` | Képernyőfelvétel hang nélkül, a menüt kihagyva (nyomd meg újra a leállításhoz) |
| `Super + Print Screen` | Színválasztó |
| `Super + Ctrl + Print Screen` | Szöveg kinyerése a vágólapra |
| `Super + Alt + [` | Webkamera-réteg kisebbé tétele felvétel közben |
| `Super + Alt + ]` | Webkamera-réteg nagyobbá tétele felvétel közben |
| `Alt + Shift + L` | Aktuális URL másolása webalkalmazásból vagy böngészőből |
| `Alt + Shift + D` | Az aktuális oldalon lévő videó letöltése ide: `~/Videos` |
| `Alt + Space` | Diktálás indítása/leállítása (ehhez szükséges: _Setup > Defaults > Dictation_) |
| `Right Alt` | Tartsd lenyomva a diktáláshoz (ehhez szükséges: _Setup > Defaults > Dictation_) |

Képernyőfelvételeknél a gyorsbillentyű először megkérdezi, milyen hangot szeretnél, aztán elindítja a felvételt. Nyomd meg újra a leállításhoz. A részleteket lásd itt: [képernyőképek és felvétel](12-screenshots-recording.md).

Minden rögzítési beállítás elérhető az Omarchy menü (`Super + Space`) _Trigger > Capture_ pontja alatt is.

## Értesítések

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Super + ,` | Művelet a legutóbbi értesítésen: nyisd meg, vagy nyomd meg az egyetlen gombját, válassz a lehetőségei közül, vagy zárd be, ha nincs neki |
| `Super + Shift + ,` | Összes értesítés elvetése |
| `Super + Ctrl + ,` | Értesítések vezérlése a billentyűzettel |
| `Super + Alt + ,` | Legutóbbi értesítés elvetése |
| `Super + Shift + Alt + ,` | Értesítési előzmények megnyitása |
| `Super + Ctrl + Alt + ,` | Értesítések némításának váltása |

## Stílus

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Új téma választása (szintén `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Témaháttér választása (szintén `Super + Ctrl + Space`) |
| `Super + Backspace` | Átlátszóság váltása egy ablakon |
| `Super + Ctrl + Backspace` | Egyablakos négyzetes képarány váltása |

Az extra háttérképek itt találhatók: `~/.config/omarchy/backgrounds/<theme name>`. Szintén elérhető az Omarchy menü _Install > Style > Background_ pontján keresztül.

Minden stílusbeállítás elérhető az Omarchy menü (`Super + Space`) _Appearance_ pontja alatt is.

## Kapcsolók

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Tétlenség esetén történő zárolás váltása |
| `Super + Ctrl + Delete` | Laptopkijelző be-/kikapcsolása |
| `Super + Ctrl + Alt + Delete` | Laptopkijelző tükrözésének váltása |
| `Super + Shift + Space` | A felső sáv váltása |
| `Shift + Mute` | Váltás a következő hangkimenetre |
| `Shift + Play` | Váltás a következő médiaforrásra |
| `Super + Shift + Backspace` | Ablakközök váltása |
| `Super + Ctrl + Alt + F` | Teljes képernyős asztal váltása (felső sáv + ablakközök) |

## Emlékeztetők

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Emlékeztető beállítása |
| `Super + Ctrl + Alt + R` | Összes emlékeztető megtekintése |
| `Super + Ctrl + Shift + R` | Összes emlékeztető törlése |

## Tájékoztatások

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Idő megjelenítése értesítésként |
| `Super + Ctrl + Alt + B` | Akkumulátor megjelenítése értesítésként |
| `Super + Ctrl + Alt + W` | Időjárás értesítésként való megjelenítésének váltása |

## Tmux

Az előtagbillentyű a `Ctrl + Space` (a `Ctrl + B` is működik). Ezeket a kötéseket a `~/.config/tmux/tmux.conf` fájlban módosíthatod.

### Panelek

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Prefix + v` | Panel felosztása mellé (függőleges) |
| `Prefix + h` | Panel felosztása alá (vízszintes) |
| `Prefix + x` | Panel megszüntetése |
| `Prefix + z` | Panelnagyítás váltása (teljes képernyő) |
| `Alt + Enter` | Panel felosztása alá (előtag nélkül) |
| `Alt + Shift + Enter` | Panel felosztása mellé (előtag nélkül) |
| `Alt + Escape` | Panel megszüntetése (előtag nélkül) |
| `Ctrl + Alt + Arrows` | Mozgás a panelek között |
| `Ctrl + Alt + Shift + Arrows` | Panelek átméretezése |

### Ablakok

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Prefix + c` | Új ablak |
| `Prefix + k` | Ablak megszüntetése |
| `Prefix + r` | Ablak átnevezése |
| `Alt + 1-9` | Ugrás adott ablakra |
| `Alt + Arrow Left/Right` | Mozgás az ablakok között |
| `Alt + Shift + Arrow Left/Right` | Ablak mozgatása balra/jobbra |

### Munkamenetek

| Gyorsbillentyű | Funkció |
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

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Prefix + [` | Belépés másolási módba |
| `v` | Kijelölés megkezdése (másolási módban) |
| `y` | Kijelölés másolása (másolási módban) |

### Általános

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguráció újratöltése |
| `Prefix + ?` | Tmux billentyűkötések megjelenítése |
| `Prefix + :` | Parancsbeviteli sor |

### Tmux elrendezési függvények

Ezeket a függvényeket egy Tmux munkameneten belül kell futtatni.

| Parancs | Funkció |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása szerkesztővel, AI-val és terminállal |
| `tdlm <ai> [<second_ai>]` | Fejlesztői elrendezés létrehozása alkönyvtáranként |
| `tsl <count> <command>` | Többpaneles swarm elrendezés létrehozása |

## Ghostty terminál

A Ghostty terminál az Omarchy menü _Install > Terminal_ pontján keresztül telepíthető.

| Gyorsbillentyű | Funkció |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Új felosztás alá |
| `Ctrl + Shift + O` | Új felosztás mellé |
| `Ctrl + Alt + Arrows` | Mozgás a felosztások között |
| `Super + Ctrl + Shift + Arrows` | Felosztás átméretezése 10 sorral |
| `Super + Ctrl + Shift + Alt + Arrows` | Felosztás átméretezése 100 sorral |
| `Ctrl + Shift + T` | Új lap |
| `Ctrl + Shift + Arrows` | Mozgás a lapok között |
| `Alt + Numbers` | Ugrás adott lapra |
| `Shift + Pg Up/Down` | Az előzmények görgetése |
| `Ctrl + Left mouse` | Hivatkozás megnyitása a böngészőben |

## Fájlkezelő

| Gyorsbillentyű | Funkció |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Ugrás elérési útra |
| `Space` | Fájl előnézete (a nyilak navigálnak) |
| `Alt + Up` | Fel a szülőmappába |

## Neovim (LazyVimmel)

### Navigálás

| Gyorsbillentyű | Funkció |
| ------------------------ | ------------------------------- |
| `Space` | Parancsbeállítások megjelenítése |
| `Space Space` | Fájl megnyitása fuzzy kereséssel |
| `Space E` | Oldalsáv váltása |
| `Space G G` | Git vezérlők megjelenítése |
| `Space S G` | Fájltartalom keresése |
| `Ctrl + W W` | Ugrás az oldalsáv és a szerkesztő között |
| `Ctrl + Left/right arrow` | Az oldalsáv méretének módosítása |
| `Shift + H` | Ugrás a bal oldali fájllapra |
| `Shift + L` | Ugrás a jobb oldali fájllapra |
| `Space B D` | Fájllap bezárása |

### Az oldalsávban

| Gyorsbillentyű | Funkció |
| ------------------------ | ------------------------------- |
| `A` | Új fájl hozzáadása a szülőkönyvtárban |
| `Shift + A` | Új alkönyvtár hozzáadása a szülőkönyvtárban |
| `D` | Kiemelt fájl/könyvtár törlése |
| `M` | Kiemelt fájl/könyvtár áthelyezése |
| `R` | Kiemelt fájl/könyvtár átnevezése |
| `?` | Súgó megjelenítése az összes parancshoz |

[Nézd meg a LazyVim által beállított összes Neovim gyorsbillentyűt](https://www.lazyvim.org/keymaps).

## Gyors emojik

A `Super + Ctrl + E` segítségével megjeleníthetsz egy teljes emoji-választót, amely a kiválasztottat a vágólapra teszi, vagy használhatod ezeket a gyorselérési lehetőségeket.

| Gyorsbillentyű | EM | Clue |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | smile |
| `Shift + CapsLock M C` | 😂 | cry |
| `Shift + CapsLock M L` | 😍 | love |
| `Shift + CapsLock M V` | ✌️ | victory |
| `Shift + CapsLock M H` | ❤️ | heart |
| `Shift + CapsLock M Y` | 👍 | yes |
| `Shift + CapsLock M N` | 👎 | no |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | wish |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | kiss |
| `Shift + CapsLock M E` | 🙄 | eyeroll |
| `Shift + CapsLock M I` | 😉 | wink |
| `Shift + CapsLock M P` | 🙏 | pray |
| `Shift + CapsLock M D` | 🤤 | drool |
| `Shift + CapsLock M M` | 💰 | money |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | toast |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | greeting |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blowing |

## Gyors kiegészítések

| Gyorsbillentyű | Kiegészítés |
| ------------ | ---------- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | A neved (ahogy a beállításkor megadtad) |
| `Shift + CapsLock Space E` | Az e-mail címed (ahogy a beállításkor megadtad) |

Továbbiakat is hozzáadhatsz a `~/.XCompose` szerkesztésével, majd futtasd a terminálban az `omarchy restart xcompose` parancsot, hogy a módosítások érvénybe lépjenek.
