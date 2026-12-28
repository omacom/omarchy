# Szövegkinyerés és diktálás

Két módja van annak, hogy gépelés nélkül juss szöveghez: kinyered bármiből, ami a képernyőn van, vagy kimondod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűkombinációt, hogy kijelölj egy területet a képernyőn szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor ezután gyorsan szöveggé alakítja a kijelölést, és a vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` billentyűkombinációt a beillesztéshez. Az Omarchy menüben a _Trigger > Capture_ alatt is megtalálod, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos címek képláblécekből vagy telefonszámok weboldalak címsoraiba ágyazottan történő kinyeréséhez.

![Értesítés, amely megerősíti, hogy a kijelölésből származó szöveg a vágólapra került](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt és beszélj, és a diktált szöveg megjelenik a fókuszban lévő beviteli mezőben, amikor elengeded. Vagy nyomd meg az `Alt + Space` billentyűkombinációt a diktálás elindításához, majd ismét a leállításához.

Négy diktálási backend (az átírást végző program) támogatott, és ugyanazok a gyorsbillentyűk mindegyikkel működnek. Válassz egyet az Omarchy menü _Setup > Defaults > Dictation_ pontja alatt. Egy backend kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Backend | Hogyan működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Az alapértelmezett új telepítéseken, felhőalapú feldolgozást használ offline modellletöltések nélkül | Saját beállítási ablaka, ahol felhőalapú vagy helyi feldolgozást választhatsz. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Teljes egészében a gépeden fut, fiók vagy háttérszolgáltatás nélkül. 430MB-os letöltés, plusz körülbelül 440MB Intel Panther Lake-en, ahol az NPU-n fut. Az „um”-okat és a félbehagyott mondatkezdéseket is kiszedi | Nincs mit beállítani. Amíg hallgat, egy mikrofonikon jelenik meg a felső sávban, és egy fény követi a hangodat az ablak alján |
| [Voxtype](https://voxtype.io/) | A gépeden fut. Betölt egy alap angol modellt, amely 150MB-ot foglal | Módosítsd a modellt a `voxtype setup model` paranccsal, az egyéb beállításokat pedig a `~/.config/voxtype/config.toml` fájlban |
| [Hex](https://anoma.ly/hex/) | A gépeden fut. A beállítás során letölti a beszédmodelljét, és a `hex.service` felhasználói szolgáltatásként fut | Nyisd meg az ablakát a felső sávban lévő tálcaikonról vagy a `hex` futtatásával a modell és az egyéb beállítások módosításához |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány tudnivaló a billentyűkről:

- A `Right Alt` akkor is elindítja a diktálást, ha egy másik módosítóval együtt használod, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz a `Left Alt` billentyűt használd.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr, beleértve azt is, amikor egy ilyen kiosztás az egyik, amelyre átváltasz, tartsd önmagában lenyomva egy pillanatig a diktáláshoz. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a karakterét.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, és a saját váltóbillentyűjét `Ctrl + Alt + Space` kombinációra állítja, így az elkülönül az Omarchy rögzítési billentyűitől. A Superwhispernek legalább egy saját rögzítési gyorsbillentyűre szüksége van, és a megszakítási gyorsbillentyűje továbbra is elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` alatt.
- Ha még azelőtt állítottad be a diktálást, hogy az `Alt + Space` lett volna az alapértelmezett, előfordulhat, hogy még mindig az `F9` szolgál push-to-talk billentyűként, vagy a `Super + Ctrl + X` a diktálás váltására. Az ügynökpanel is a `Super + Ctrl + X` billentyűkombinációt használja. Hogy felszabadítsd ezeket a billentyűket az alkalmazások és a panel számára, távolíts el minden régi diktálási hozzárendelést a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsot. A kiválasztott backend kezeli a rögzítést és az átírást.

### További backend hozzáadása

További backendek az Omarchy módosítása nélkül is integrálhatók:

- Adj meg egy `omarchy-dictation-<backend>` nevű végrehajtható fájlt a `PATH` útvonalon, amely elfogadja a `start`, a `stop` és a `toggle` parancsot, azonnal visszatér, hiba esetén pedig nem nulla állapottal tér vissza. A `stop` parancsnak akkor is sikeresnek kell lennie, ha a szolgáltató tétlen vagy nem elérhető.
- Adj meg egy `omarchy-install-dictation-<backend>` fájlt a beállításhoz; az `omarchy default dictation <backend>` indítja el. Ez konfigurálja a szolgáltatót, és sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző backendet és elmenti a kiválasztást.
- A backendnevek kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy Defaults menübejegyzést egy Omarchy menübővítményen keresztül az adott választó meghívásához.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban kaphat helyet.
