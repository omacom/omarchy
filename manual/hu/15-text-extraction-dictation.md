# Szövegkinyerés és diktálás

Kétféleképpen juthatsz szöveghez gépelés nélkül: kinyerheted bármiből, ami a képernyőn van, vagy kimondhatod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` kombinációt, hogy kijelölj egy területet a képernyőn szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor, ezután gyorsan szöveggé alakítja a kijelölést, és a vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` kombinációt a beillesztéshez. Az Omarchy menüben az _Indítás > Rögzítés_ alatt is megtalálható, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos címek kinyeréséhez képek láblécéből, vagy weboldalak címsoraiba ágyazott telefonszámokhoz.

![Értesítés, amely megerősíti, hogy a kijelölésből származó szöveg a vágólapra került](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt, és beszélj, és a diktált szöveg megjelenik a fókuszban lévő beviteli területen. Vagy nyomd meg az `Alt + Space` kombinációt a diktálás elindításához, és még egyszer a leállításához.

Négy diktálási backend (az átírást végző program) támogatott, és ugyanazok a gyorsbillentyűk mindegyikkel működnek. Válassz egyet az Omarchy menü _Beállítás > Alapértelmezések > Diktálás_ pontjában. Egy backend kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Backend | Hogyan működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Alapértelmezett friss telepítéseken minden más nyelvben, felhős feldolgozást használ offline modellletöltések nélkül | Saját beállítási ablaka, ahol felhős vagy helyi feldolgozást választhatsz. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Alapértelmezett friss telepítéseken arab, kínai, holland, angol, francia, német, görög, olasz, japán, koreai, lengyel, portugál, spanyol és vietnámi nyelven, és magától felismeri, melyiken beszélsz közülük. Teljesen a saját gépeden fut, fiók vagy háttérszolgáltatás nélkül. Egy 430MB-os letöltés, plusz körülbelül 440MB Intel Panther Lake-en, ahol az NPU-n fut. Kiszedi az „őő”-ket és a téves kezdéseket is | Nincs mit beállítani. Gépel, miközben beszélsz, vagy egyszerre, amikor leállítod az `omarchy dictation live off` paranccsal. Amíg hallgat, a zene és a videók szünetelnek, egy mikrofonikon jelenik meg a felső sávban, és egy fény követi a hangodat az ablak alján |
| [Voxtype](https://voxtype.io/) | A saját gépeden fut. Egy alap angol modellt tölt be, amely 150MB-ot foglal | Módosítsd a modellt a `voxtype setup model` paranccsal, az egyéb beállításokat pedig a `~/.config/voxtype/config.toml` fájlban |
| [Hex](https://anoma.ly/hex/) | A saját gépeden fut. A beállítás során letölti a beszédmodelljét, és `hex.service` felhasználói szolgáltatásként fut | Nyisd meg az ablakát a felső sávban lévő tálcaikonról, vagy a `hex` futtatásával a modell és egyéb beállítások módosításához |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány dolog, amit a billentyűkről tudni érdemes:

- A `Right Alt` akkor is elindítja a diktálást, ha egy másik módosítóval együtt használod, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz a `Left Alt` billentyűt használd.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr, beleértve azt is, amikor egy ilyen kiosztás olyan, amelyre átváltasz, tartsd egy pillanatig önmagában lenyomva a diktáláshoz. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a saját karakterét.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, és a saját kapcsolóját a `Ctrl + Alt + Space` kombinációra állítja, így az elkülönül az Omarchy rögzítőbillentyűitől. A Superwhispernek szüksége van legalább egy saját rögzítési gyorsbillentyűre, és a megszakítási gyorsbillentyűje elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` alatt.
- Ha a diktálást még azelőtt állítottad be, hogy az `Alt + Space` lett az alapértelmezett, akkor még mindig lehet `F9` billentyűd nyomva tartós beszédhez, vagy `Super + Ctrl + X` kombinációd a diktálás kapcsolásához. Az ügynökpanel is a `Super + Ctrl + X` kombinációt használja. Ahhoz, hogy ezeket a billentyűket felszabadítsd az alkalmazások és a panel számára, távolíts el minden régi diktálási hozzárendelést a _Beállítás > Billentyűzet > Billentyűparancsok_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsot. A kiválasztott backend kezeli a rögzítést és az átírást.

### További backend hozzáadása

További backendek az Omarchy módosítása nélkül is integrálhatók:

- Biztosíts egy `omarchy-dictation-<backend>` nevű, a `PATH` útvonalon elérhető futtatható fájlt, amely elfogadja a `start`, a `stop` és a `toggle` parancsot, és azonnal visszatér, hiba esetén nem nulla státusszal. A `stop` parancsnak sikeresnek kell lennie, amikor a szolgáltató tétlen vagy nem érhető el.
- Biztosíts egy `omarchy-install-dictation-<backend>` fájlt a beállításhoz; az `omarchy default dictation <backend>` indítja el. Ez konfigurálja a szolgáltatót, és sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző backendet, és elmenti a kiválasztást.
- A backendnevek kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy Alapértelmezések menübejegyzést egy Omarchy menübővítményen keresztül az adott választó meghívásához.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban lehet.
