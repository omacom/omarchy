# Szövegkinyerés és diktálás

Kétféleképpen juthatsz szöveghez gépelés nélkül: kinyerheted bármiből, ami a képernyőn van, vagy elmondhatod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűkombinációt, és jelölj ki egy területet a képernyőn szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor ezután gyorsan szöveggé alakítja a kijelölést, és a vágólapra helyezi. Ezután már csak a `Super + V` billentyűket kell megnyomnod a beillesztéshez. Az Omarchy menüben a _Trigger > Capture_ alatt is megtalálod, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos, ha címeket akarsz kinyerni képek láblécéből, vagy telefonszámokat weboldalak címsoraiba ágyazva.

![Értesítés, amely megerősíti, hogy a kijelölésből származó szöveg a vágólapra került](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt, és beszélj, a lediktált szöveg pedig megjelenik a fókuszban lévő beviteli területen. Vagy nyomd meg az `Alt + Space` billentyűket a diktálás elindításához, majd újra a leállításához.

Négy diktálási backend (a átírást végző program) támogatott, és ugyanazok a gyorsbillentyűk mindegyikkel működnek. Az Omarchy menü _Setup > Dictation > Engine_ pontjában választhatsz közülük. Egy backend kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Backend | Hogyan működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Az alapértelmezett friss telepítéseken minden más nyelven, ahol az `Alt + Space` első megnyomása telepíti (65MB letöltés). Felhőalapú feldolgozást használ offline modell letöltése nélkül | Saját beállítási ablaka, ahol felhőalapú vagy helyi feldolgozást választhatsz. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Az alapértelmezett friss telepítéseken arab, kínai, holland, angol, francia, német, görög, olasz, japán, koreai, lengyel, portugál, spanyol és vietnámi nyelven, és magától felismeri, melyiken beszélsz közülük. Teljesen a saját gépeden fut, fiók és háttérszolgáltatás nélkül. 430MB letöltés, plusz körülbelül 440MB Intel Panther Lake esetén, ahol az NPU-n fut. Az „um”-okat és a félbehagyott mondatkezdéseket is kiszedi | Nincs mit beállítani. Egyszerre gépeli be az egészet, amikor abbahagyod, vagy beszéd közben a _Setup > Dictation > Live_ beállítással. Az ablakban szereplő nevek, amelybe diktálsz, helyesen jelennek meg, mivel beszéd közben olvassa az ablakot, anélkül, hogy bármit tárolna vagy elküldene. Sorolj fel más neveket és kifejezéseket, amelyeket rosszul ért, a _Setup > Dictation > Words_ alatt, soronként egyet. Amíg figyel, a zene és a videók szünetelnek, egy mikrofon ikon jelenik meg a felső sávban, és egy fény követi a hangodat az ablak alján |
| [Voxtype](https://voxtype.io/) | A saját gépeden fut. Egy alap angol modellt tölt be, amely 150MB helyet foglal | A modellt a `voxtype setup model` paranccsal, más beállításokat pedig a `~/.config/voxtype/config.toml` fájlban módosíthatsz |
| [Hex](https://anoma.ly/hex/) | A saját gépeden fut. A beállítás során letölti a beszédmodelljét, és `hex.service` felhasználói szolgáltatásként fut | A modell és más beállítások módosításához nyisd meg az ablakát a felső sávban lévő tálcaikonról, vagy a `hex` parancs futtatásával |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány dolog, amit érdemes tudni a billentyűkről:

- A `Right Alt` akkor is elindítja a diktálást, ha egy másik módosító billentyűvel együtt használod, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz használd a `Left Alt` billentyűt.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr, beleértve azt is, amikor egy ilyen kiosztás az egyik, amelyre átváltasz, tartsd egy pillanatig önmagában lenyomva a diktáláshoz. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a karakterét.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, és a saját kapcsolóját `Ctrl + Alt + Space` értékre állítja, elkülönítve azt az Omarchy rögzítési billentyűitől. A Superwhisper megköveteli, hogy legyen legalább egy saját rögzítési gyorsbillentyűje, a megszakítási gyorsbillentyűje pedig elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` könyvtárban.
- Ha a diktálást még azelőtt állítottad be, hogy az `Alt + Space` lett volna az alapértelmezett, még mindig lehet `F9` billentyűd a push-to-talk funkcióhoz, vagy `Super + Ctrl + X` a diktálás kapcsolásához. Az agents panel is a `Super + Ctrl + X` billentyűket használja. Ahhoz, hogy ezeket a billentyűket felszabadítsd az alkalmazások és a panel számára, távolíts el minden régi diktálási hozzárendelést a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsokat. A kiválasztott backend kezeli a rögzítést és az átírást.

### További backend hozzáadása

További backendek integrálhatók az Omarchy módosítása nélkül:

- Biztosíts egy `omarchy-dictation-<backend>` nevű, a `PATH` útvonalon elérhető futtatható fájlt, amely elfogadja a `start`, `stop` és `toggle` argumentumokat, azonnal visszatér, hiba esetén pedig nem nulla állapottal tér vissza. A `stop` parancsnak sikeresnek kell lennie, amikor a szolgáltató tétlen vagy nem érhető el.
- Biztosíts `omarchy-install-dictation-<backend>` fájlt a beállításhoz; az `omarchy default dictation <backend>` parancs indítja el. Ez konfigurálja a szolgáltatót, és sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző backendet, és elmenti a kiválasztást.
- A backendnevek kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy menüpontot a `setup.dictation.engine` alatt egy Omarchy menübővítményen keresztül az adott választó meghívásához.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban lehet.
