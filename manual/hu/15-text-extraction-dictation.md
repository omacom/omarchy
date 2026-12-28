# Szövegkinyerés és diktálás

Kétféleképpen juthatsz szöveghez gépelés nélkül: kinyerheted bármiből, ami a képernyőn van, vagy kimondhatod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűkombinációt, hogy kijelölj egy területet a képernyőn szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor ezután gyorsan szöveggé alakítja a kijelölést, és a vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` billentyűkombinációt a beillesztéshez. Az Omarchy menü _Trigger > Capture_ pontja alatt is megtalálod, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos, ha címeket akarsz kimásolni képek láblécéből, vagy telefonszámokat weboldalak címsoraiba ágyazottan.

![Értesítés, amely megerősíti, hogy a kijelölésből származó szöveg a vágólapra került](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt, és beszélj, és a diktált szöveg megjelenik a fókuszban lévő beviteli mezőben, amikor elengeded. Vagy nyomd meg az `Alt + Space` billentyűkombinációt a diktálás elindításához, és ismét a leállításához.

Négy diktálási backend (az átírást végző programok) támogatott, és ugyanazok a gyorsbillentyűk működnek mindegyikkel. Válassz egyet az Omarchy menü _Setup > Defaults > Dictation_ pontjában. Egy backend kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Backend | Hogyan működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Az alapértelmezett friss telepítéseken, felhős feldolgozást használ offline modellletöltések nélkül | Saját beállításablaka, ahol felhős vagy helyi feldolgozást választhatsz. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Teljesen a saját gépeden fut, fiók vagy háttérszolgáltatás nélkül. 420MB-os letöltés. Az „um”-okat és a félbehagyott kezdéseket is kiszedi, csak angol nyelven | Nincs mit beállítani. Mikrofonikon jelenik meg a felső sávban, amíg figyel |
| [Voxtype](https://voxtype.io/) | A gépeden fut. Betölt egy alap angol modellt, amely 150MB helyet foglal | A modellt a `voxtype setup model` paranccsal, más beállításokat pedig a `~/.config/voxtype/config.toml` fájlban módosíthatsz |
| [Hex](https://anoma.ly/hex/) | A gépeden fut. A beállítás során letölti a beszédmodelljét, és a `hex.service` felhasználói szolgáltatásként fut | A modell és más beállítások módosításához nyisd meg az ablakát a felső sávban lévő tálcaikonról, vagy futtasd a `hex` parancsot |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány dolog, amit érdemes tudni a billentyűkről:

- A `Right Alt` akkor is elindítja a diktálást, ha egy másik módosítóbillentyűvel együtt használod, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz használd a `Left Alt` billentyűt.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr, beleértve azt is, amikor egy ilyen kiosztás az egyik, amelyre átváltasz, tartsd egy pillanatig önmagában lenyomva a diktáláshoz. Egy másik billentyűvel együtt lenyomott AltGr továbbra is beírja a karakterét.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, és a saját váltóbillentyűjét a `Ctrl + Alt + Space` kombinációra állítja, így az elkülönül az Omarchy felvételi billentyűitől. A Superwhisper megkövetel legalább egy saját felvételi gyorsbillentyűt, és a megszakítási gyorsbillentyűje továbbra is elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` könyvtárban.
- Ha azelőtt állítottad be a diktálást, hogy az `Alt + Space` lett volna az alapértelmezett, még mindig lehet, hogy az `F9` szolgál push-to-talk funkcióra, vagy a `Super + Ctrl + X` a diktálás ki- és bekapcsolására. Az ügynökök panelje is a `Super + Ctrl + X` kombinációt használja. Hogy felszabadítsd ezeket a billentyűket az alkalmazások és a panel számára, távolíts el minden régi diktálási hozzárendelést a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsot. A kiválasztott backend végzi a felvételt és az átírást.

### Újabb backend hozzáadása

További backendek az Omarchy módosítása nélkül is integrálhatók:

- Adj meg egy `omarchy-dictation-<backend>` nevű végrehajtható fájlt a `PATH` útvonalon, amely elfogadja a `start`, a `stop` és a `toggle` argumentumot, azonnal visszatér, hiba esetén pedig nem nulla állapotkóddal lép ki. A `stop` parancsnak akkor is sikeresnek kell lennie, ha a szolgáltató tétlen vagy nem érhető el.
- Adj meg egy `omarchy-install-dictation-<backend>` fájlt a beállításhoz; az `omarchy default dictation <backend>` indítja el. Ez konfigurálja a szolgáltatót, és sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző backendet, és elmenti a kiválasztást.
- A backendnevek kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy Defaults menübejegyzést egy Omarchy menübővítményen keresztül, amely meghívja azt a választót.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban kaphat helyet.
