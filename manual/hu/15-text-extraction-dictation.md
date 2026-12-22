# Szövegkinyerés és diktálás

Két módja van annak, hogy gépelés nélkül juss szöveghez: kinyerheted bármiből, ami a képernyőn van, vagy elmondhatod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűkombinációt egy képernyőterület kijelöléséhez szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor ezután gyorsan szöveggé alakítja a kijelölést, és a vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` billentyűkombinációt a beillesztéshez. Az Omarchy menüben a _Trigger > Capture_ alatt is megtalálható, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos címek kinyerésére képek láblécéből vagy weboldalak címsoraiba ágyazott telefonszámok kinyerésére.

![Értesítés, amely megerősíti, hogy a kijelölésből származó szöveg a vágólapra került](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt és beszélj, a lediktált szöveg pedig megjelenik a fókuszban lévő beviteli területen, amikor elengeded. Vagy nyomd meg az `Alt + Space` billentyűkombinációt a diktálás elindításához, és ismét a leállításához.

Három diktálási backend (az átírást végző programok) támogatott, és ugyanazok a gyorsbillentyűk működnek mindegyikkel. Válassz egyet az Omarchy menü _Setup > Defaults > Dictation_ pontja alatt. Egy backend kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Backend | Hogyan működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Az alapértelmezett friss telepítéseken, felhős feldolgozást használ offline modellletöltések nélkül | Saját beállítási ablaka, ahol kiválasztod a felhős vagy helyi feldolgozást. Az `omarchy update` tartja naprakészen |
| [Voxtype](https://voxtype.io/) | A saját gépeden fut. Egy alap angol modellt tölt be, amely 150MB helyet foglal | A modellt a `voxtype setup model` paranccsal, az egyéb beállításokat pedig a `~/.config/voxtype/config.toml` fájlban módosíthatod |
| [Hex](https://anoma.ly/hex/) | A saját gépeden fut. A beállítás során letölti a beszédmodelljét, és a `hex.service` felhasználói szolgáltatásként fut | Nyisd meg az ablakát a felső sávban lévő tálcaikonról vagy a `hex` futtatásával a modell és egyéb beállítások módosításához |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány tudnivaló a billentyűkről:

- A `Right Alt` akkor is elindítja a diktálást, ha egy másik módosítóval együtt használod, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz a `Left Alt` billentyűt használd.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr, beleértve azt is, ha egy ilyen kiosztás az egyik, amelyre átváltasz, a diktáláshoz tartsd lenyomva önmagában egy pillanatig. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a karakterét.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, és a saját váltóbillentyűjét a `Ctrl + Alt + Space` kombinációra állítja, így az elkülönül az Omarchy felvételi billentyűitől. A Superwhisper megköveteli, hogy legyen legalább egy saját felvételi gyorsbillentyűje, a megszakítási gyorsbillentyűje pedig továbbra is elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` alatt.
- Ha azelőtt állítottad be a diktálást, hogy az `Alt + Space` lett volna az alapértelmezett, még mindig lehet, hogy az `F9` szolgál push-to-talk billentyűként, vagy a `Super + Ctrl + X` a diktálás váltására. Az ügynökpanel szintén a `Super + Ctrl + X` kombinációt használja. Hogy felszabadítsd ezeket a billentyűket az alkalmazások és a panel számára, távolíts el minden régi diktálási hozzárendelést a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsot. A felvételt és az átírást a kiválasztott backend végzi.

### További backend hozzáadása

További backendek az Omarchy módosítása nélkül is integrálhatók:

- Biztosíts egy `omarchy-dictation-<backend>` nevű végrehajtható fájlt a `PATH` útvonalon, amely elfogadja a `start`, a `stop` és a `toggle` értéket, és késlekedés nélkül visszatér, hiba esetén nem nulla státusszal. A `stop` parancsnak akkor is sikeresnek kell lennie, ha a szolgáltató tétlen vagy nem elérhető.
- Biztosíts egy `omarchy-install-dictation-<backend>` fájlt a beállításhoz; ezt az `omarchy default dictation <backend>` indítja el. Ez konfigurálja a szolgáltatót, és sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző backendet és elmenti a kiválasztást.
- A backendnevek kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy Defaults menübejegyzést egy Omarchy menübővítményen keresztül az adott választó meghívásához.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban kaphat helyet.
