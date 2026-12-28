# Szövegkinyerés és diktálás

Kétféleképpen is hozzájuthatsz szöveghez gépelés nélkül: kinyerheted bármiből, ami a képernyőn van, vagy egyszerűen kimondhatod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűkombinációt, és jelölj ki egy területet a képernyőn a szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor, ezután villámgyorsan szöveggé alakítja a kijelölést, és a vágólapra helyezi. Ezután már csak meg kell nyomnod a `Super + V` billentyűkombinációt a beillesztéshez. Ez a funkció az Omarchy menüben a _Trigger > Capture_ alatt is megtalálható, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos, ha címeket szeretnél kinyerni képek láblécéből, vagy telefonszámokat szeretnél kimásolni weboldalak címsoraiba ágyazva.

![Egy értesítés, amely megerősíti, hogy a kijelölésből származó szöveget a vágólapra másolta a rendszer](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt, és beszélj: amikor elengeded, a diktált szöveg megjelenik a fókuszban lévő beviteli mezőben. Vagy nyomd meg az `Alt + Space` billentyűkombinációt a diktálás elindításához, majd újra ugyanazt a leállításhoz.

Négy diktálási backend (az átírást végző program) támogatott, és mindegyikkel ugyanazok a gyorsbillentyűk működnek. Az Omarchy menüben a _Setup > Defaults > Dictation_ alatt választhatsz közülük. Egy backend kiválasztása szükség esetén telepíti azt, és beállítja alapértelmezettként a diktáláshoz.

| Backend | Hogyan működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Friss telepítéseken ez az alapértelmezett; felhőalapú feldolgozást használ, offline modellek letöltése nélkül | Saját beállításablaka van, ahol választhatsz a felhőalapú vagy a helyi feldolgozás között. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Teljesen a saját gépeden fut, fiók és háttérszolgáltatás nélkül. 420MB-os letöltés. Kiszűri az „um”-öket és a félbehagyott mondatkezdéseket is, csak angol nyelven | Nincs mit beállítani. Amíg hallgat, egy mikrofonikon jelenik meg a felső sávban, és egy fényjelzés követi a hangodat az ablak alján |
| [Voxtype](https://voxtype.io/) | A saját gépeden fut. Egy alap angol modellt tölt be, amely 150MB helyet foglal | A modellt a `voxtype setup model` paranccsal, a többi beállítást pedig a `~/.config/voxtype/config.toml` fájlban módosíthatod |
| [Hex](https://anoma.ly/hex/) | A saját gépeden fut. A beállítás során letölti a beszédmodelljét, és a `hex.service` felhasználói szolgáltatásként fut | A modell és más beállítások módosításához nyisd meg az ablakát a felső sávban lévő tálcaikonról, vagy futtasd a `hex` parancsot |

Futtasd az `omarchy default dictation` parancsot, ha szeretnéd megtudni, melyik van kiválasztva.

Néhány dolog, amit érdemes tudni a billentyűkről:

- A `Right Alt` akkor is elindítja a diktálást, ha egy másik módosítóbillentyűvel együtt használod, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz a `Left Alt` billentyűt használd.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr, beleértve azt is, amikor egy ilyen kiosztás az egyik, amelyre át szoktál váltani, tartsd önmagában lenyomva egy pillanatig a diktáláshoz. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a saját karakterét.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, a saját kapcsolóbillentyűjét pedig `Ctrl + Alt + Space` értékre állítja, így az elkülönül az Omarchy rögzítési billentyűitől. A Superwhispernek szüksége van legalább egy saját rögzítési gyorsbillentyűre, és a megszakítási gyorsbillentyűje továbbra is elérhető marad. Semmilyen Superwhisper-konfigurációra nincs szükség a `~/.config/hypr/` könyvtárban.
- Ha még azelőtt állítottad be a diktálást, hogy az `Alt + Space` lett volna az alapértelmezett, előfordulhat, hogy nálad még az `F9` szolgál nyomva tartós beszédbevitelre, vagy a `Super + Ctrl + X` a diktálás kapcsolására. Az agents panel is a `Super + Ctrl + X` billentyűkombinációt használja. Ha fel szeretnéd szabadítani ezeket a billentyűket az alkalmazások és a panel számára, távolíts el minden régi diktálási hozzárendelést a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsokat. A rögzítést és az átírást a kiválasztott backend végzi.

### Újabb backend hozzáadása

További backendek az Omarchy módosítása nélkül is integrálhatók:

- Biztosíts egy `omarchy-dictation-<backend>` nevű végrehajtható fájlt a `PATH` elérési úton, amely elfogadja a `start`, a `stop` és a `toggle` argumentumokat, azonnal visszatér, hiba esetén pedig nullától eltérő állapotkóddal lép ki. A `stop` parancsnak akkor is sikeresnek kell lennie, ha a szolgáltató tétlen vagy nem elérhető.
- Biztosíts egy `omarchy-install-dictation-<backend>` programot a beállításhoz; az `omarchy default dictation <backend>` parancs indítja el. Ez konfigurálja a szolgáltatót, és sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző backendet, és elmenti a kiválasztást.
- A backendnevek kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy Defaults menübejegyzést egy Omarchy menübővítményen keresztül, amely meghívja az adott választót.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban kaphat helyet.
