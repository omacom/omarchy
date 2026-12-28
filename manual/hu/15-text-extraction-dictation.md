# Szövegkinyerés és diktálás

Két módja annak, hogy gépelés nélkül juss szöveghez: kinyerheted bármiből, ami a képernyőn van, vagy elmondhatod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűkombinációt egy képernyőterület kijelöléséhez szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor, ezután gyorsan szöveggé alakítja a kijelölést, és a vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` billentyűkombinációt a beillesztéshez. Ez az Omarchy menü _Trigger > Capture_ pontja alatt is megtalálható, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos címek képaláírásokból vagy weboldalak címsoraiba ágyazott telefonszámok kinyeréséhez.

![Értesítés, amely megerősíti, hogy a kijelölésből származó szöveget a vágólapra másolta](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt és beszélj, a diktált szöveg pedig megjelenik a fókuszban lévő beviteli területen, amikor elengeded. Vagy nyomd meg az `Alt + Space` billentyűkombinációt a diktálás elindításához, majd ismét a leállításához.

Négy diktálási háttérrendszer (a leírást végző programok) támogatott, és ugyanazok a gyorsbillentyűk mindegyikkel működnek. Válassz egyet az Omarchy menü _Setup > Defaults > Dictation_ pontja alatt. Egy háttérrendszer kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Backend | Hogyan működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Az alapértelmezett friss telepítéseken, felhős feldolgozást használ offline modellletöltések nélkül | Saját beállításablaka, ahol felhős vagy helyi feldolgozást választhatsz. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Teljesen a gépeden fut, fiók vagy háttérszolgáltatás nélkül. Egy 430MB-os letöltés, plusz körülbelül 440MB Intel Panther Lake esetén, ahol az NPU-n fut. Emellett kiszedi az „um”-okat és a félbehagyott mondatkezdéseket | Nincs mit beállítani. Miközben figyel, a zene és a videók szünetelnek, egy mikrofonikon jelenik meg a felső sávban, és egy ragyogás követi a hangodat az ablak alja mentén |
| [Voxtype](https://voxtype.io/) | A gépeden fut. Betölt egy alap angol modellt, amely 150MB helyet foglal | A modellt a `voxtype setup model` paranccsal, az egyéb beállításokat pedig a `~/.config/voxtype/config.toml` fájlban módosíthatod |
| [Hex](https://anoma.ly/hex/) | A gépeden fut. A beállítás során letölti a beszédmodelljét, és a `hex.service` felhasználói szolgáltatásként fut | A modell és egyéb beállítások módosításához nyisd meg az ablakát a felső sávban lévő tálcaikonról, vagy a `hex` parancs futtatásával |

Futtasd az `omarchy default dictation` parancsot annak megtekintéséhez, hogy melyik van kiválasztva.

Néhány dolog, amit érdemes tudni a billentyűkről:

- A `Right Alt` akkor is elindítja a diktálást, ha egy másik módosítóbillentyűvel együtt használod, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz a `Left Alt` billentyűt használd.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr, beleértve azt is, amikor egy ilyen kiosztás az egyik, amelyre átváltasz, tartsd egy pillanatig önmagában lenyomva a diktáláshoz. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a hozzá tartozó karaktert.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, és a saját kapcsolóját `Ctrl + Alt + Space` értékre állítja, elkülönítve azt Omarchy rögzítési billentyűitől. A Superwhisper legalább egy saját rögzítési gyorsbillentyűt igényel, a megszakítási gyorsbillentyűje pedig továbbra is elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` könyvtárban.
- Ha a diktálást még azelőtt állítottad be, hogy az `Alt + Space` lett volna az alapértelmezett, előfordulhat, hogy még mindig az `F9` szolgál nyomva tartós beszédre, vagy a `Super + Ctrl + X` a diktálás kapcsolására. Az ügynökök panel is a `Super + Ctrl + X` billentyűkombinációt használja. E billentyűk alkalmazások és a panel számára történő felszabadításához távolíts el minden régi diktálási hozzárendelést a _Setup > Keyboard > Keybindings_ pont alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsokat. A kiválasztott háttérrendszer végzi a rögzítést és a leírást.

### További háttérrendszer hozzáadása

További háttérrendszerek Omarchy módosítása nélkül is integrálhatók:

- Adj meg egy `omarchy-dictation-<backend>` nevű végrehajtható fájlt a `PATH` útvonalon, amely elfogadja a `start`, a `stop` és a `toggle` parancsokat, azonnal visszatér, hiba esetén pedig nem nulla állapotkóddal lép ki. A `stop` parancsnak akkor is sikeresnek kell lennie, amikor a szolgáltató tétlen vagy nem elérhető.
- Adj meg egy `omarchy-install-dictation-<backend>` fájlt a beállításhoz; az `omarchy default dictation <backend>` parancs indítja el. Ez konfigurálja a szolgáltatót, és sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző háttérrendszert, és elmenti a kiválasztást.
- A háttérrendszerek nevei kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy Defaults menübejegyzést egy Omarchy menübővítményen keresztül az adott választó meghívásához.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban kaphat helyet.
