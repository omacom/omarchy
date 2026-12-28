# Szövegkinyerés és diktálás

Kétféleképpen juthatsz szöveghez gépelés nélkül: kinyerheted bármiből, ami a képernyőn van, vagy kimondhatod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűkombinációt, hogy kijelölj egy területet a képernyőn szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor, ezután gyorsan szöveggé alakítja a kijelölést, és a vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` billentyűket a beillesztéshez. Az Omarchy menüben a _Trigger > Capture_ alatt is megtalálod, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos, ha címeket akarsz kinyerni képek láblécéből, vagy telefonszámokat weboldalak címsoraiba ágyazva.

![Értesítés, amely megerősíti, hogy a kijelölésből származó szöveg a vágólapra került](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt, és beszélj; a diktált szöveg akkor jelenik meg a fókuszban lévő beviteli mezőben, amikor elengeded. Vagy nyomd meg az `Alt + Space` billentyűkombinációt a diktálás elindításához, majd újra a leállításához.

Négy diktálási backend (a leírást végző programok) támogatott, és mindegyikkel ugyanazok a gyorsbillentyűk működnek. Az Omarchy menü _Setup > Defaults > Dictation_ pontján keresztül választhatsz egyet. Egy backend kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Backend | Így működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Friss telepítéseknél minden más nyelven ez az alapértelmezett, felhőalapú feldolgozást használ, offline modellek letöltése nélkül | Saját beállítási ablaka, ahol kiválaszthatod a felhőalapú vagy a helyi feldolgozást. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Friss telepítéseknél arab, kínai, holland, angol, francia, német, görög, olasz, japán, koreai, lengyel, portugál, spanyol és vietnámi nyelven ez az alapértelmezett, és magától felismeri, e nyelvek közül melyiken beszélsz. Teljesen a saját gépeden fut, fiók és háttérszolgáltatás nélkül. 430MB-os letöltés, plusz körülbelül 440MB Intel Panther Lake esetén, ahol az NPU-n fut. Az „öö”-ket és a félbehagyott mondatkezdéseket is kiveszi | Nincs mit beállítani. Amíg figyel, a zene és a videók szünetelnek, egy mikrofonikon jelenik meg a felső sávban, és egy fény követi a hangodat az ablak alján |
| [Voxtype](https://voxtype.io/) | A saját gépeden fut. Egy 150MB-ot foglaló alap angol modellt tölt be | A modellt a `voxtype setup model` paranccsal, az egyéb beállításokat pedig a `~/.config/voxtype/config.toml` fájlban módosíthatod |
| [Hex](https://anoma.ly/hex/) | A saját gépeden fut. A beállítás során letölti a beszédmodelljét, és a `hex.service` felhasználói szolgáltatásként fut | A modell és egyéb beállítások módosításához nyisd meg az ablakát a felső sávban lévő tálcaikonról, vagy a `hex` parancs futtatásával |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány dolog, amit a billentyűkről tudni kell:

- A `Right Alt` akkor is elindítja a diktálást, ha egy másik módosítóbillentyűvel együtt használod, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz a `Left Alt` billentyűt használd.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr — beleértve azt is, ha egy ilyen kiosztás az egyik, amelyre átváltasz —, tartsd egy pillanatig önmagában lenyomva a diktáláshoz. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a saját karakterét.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, és a saját kapcsolóbillentyűjét a `Ctrl + Alt + Space` kombinációra állítja, így az elkülönül az Omarchy felvételi billentyűitől. A Superwhispernek legalább egy saját felvételi gyorsbillentyűre szüksége van, és a megszakítási gyorsbillentyűje továbbra is elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` alatt.
- Ha még azelőtt állítottad be a diktálást, hogy az `Alt + Space` lett volna az alapértelmezett, lehet, hogy továbbra is az `F9` szolgál push-to-talk billentyűként, vagy a `Super + Ctrl + X` a diktálás ki- és bekapcsolására. Az ügynökpanel is a `Super + Ctrl + X` kombinációt használja. Hogy felszabadítsd ezeket a billentyűket az alkalmazások és a panel számára, távolíts el minden régi diktálási kiosztást a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsot. A kiválasztott backend intézi a felvételt és a leírást.

### További backend hozzáadása

További backendek az Omarchy módosítása nélkül is integrálhatók:

- Adj egy `omarchy-dictation-<backend>` nevű futtatható fájlt a `PATH`-on, amely elfogadja a `start`, a `stop` és a `toggle` argumentumot, haladéktalanul visszatér, hiba esetén pedig nem nulla állapotkóddal lép ki. A `stop` parancsnak akkor is sikeresnek kell lennie, ha a szolgáltató tétlen vagy nem érhető el.
- Adj egy `omarchy-install-dictation-<backend>` fájlt a beállításhoz; az `omarchy default dictation <backend>` indítja el. Ez konfigurálja a szolgáltatót, és sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző backendet, és elmenti a kiválasztást.
- A backendnevek kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy Defaults menübejegyzést egy Omarchy menübővítményen keresztül, amely meghívja azt a választót.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban kaphat helyet.
