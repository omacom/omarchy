# Szövegkinyerés és diktálás

Kétféleképpen szerezhetsz szöveget gépelés nélkül: kinyerheted bármiből, ami a képernyőn van, vagy kimondhatod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűket egy képernyőterület kijelöléséhez szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor, ezután gyorsan szöveggé alakítja azt a kijelölést, és a vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` billentyűket a beillesztéshez. Ez az Omarchy menüben a _Trigger > Capture_ alatt is megtalálható, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos címek kinyeréséhez képek láblécéből vagy weboldalak címsoraiba ágyazott telefonszámokhoz.

![Értesítés, amely megerősíti, hogy a kijelölésből származó szöveg a vágólapra került](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt és beszélj, és a diktált szöveg megjelenik a fókuszban lévő beviteli területen. Vagy nyomd meg az `Alt + Space` billentyűkombinációt a diktálás elindításához, majd újra a leállításához.

Négy diktálási backend (az átírást végző program) támogatott, és ugyanazok a gyorsbillentyűk mindenikkel működnek. Az Omarchy menüben a _Setup > Dictation > Engine_ útvonalon választhatsz közülük egyet. Egy backend kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Backend | Hogyan működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Az alapértelmezett friss telepítéseken minden más nyelven, felhős feldolgozást használ offline modellletöltések nélkül | Saját beállításablaka van, ahol kiválaszthatod a felhős vagy a helyi feldolgozást. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Az alapértelmezett friss telepítéseken arab, kínai, holland, angol, francia, német, görög, olasz, japán, koreai, lengyel, portugál, spanyol és vietnámi nyelven, és magától felismeri, melyiken beszélsz közülük. Teljesen a saját gépeden fut, fiók és háttérszolgáltatás nélkül. 430MB-os letöltés, plusz körülbelül 440MB Intel Panther Lake esetén, ahol az NPU-n fut. Az "um"-okat és a megakadt kezdéseket is kiveszi | Nincs mit beállítani. Egyszerre gépeli be az egészet, amikor abbahagyod, vagy beszéd közben a _Setup > Dictation > Live_ használatával. Az ablakban szereplő nevek, amelybe diktálsz, helyesen jönnek ki, mert beszéd közben olvassa az ablakot, anélkül hogy bármit tárolna vagy elküldene. Sorolj fel más neveket és kifejezéseket, amelyeket rosszul ért, a _Setup > Dictation > Words_ alatt, soronként egyet. Amíg hallgat, a zene és a videók szünetelnek, egy mikrofonikon jelenik meg a felső sávban, és egy fényjel követi a hangodat az ablak alján |
| [Voxtype](https://voxtype.io/) | A saját gépeden fut. Betölt egy alap angol modellt, amely 150MB helyet foglal | A modellt a `voxtype setup model` paranccsal változtathatod meg, az egyéb beállításokat pedig a `~/.config/voxtype/config.toml` fájlban |
| [Hex](https://anoma.ly/hex/) | A saját gépeden fut. A beállítás során letölti a beszédmodelljét, és a `hex.service` felhasználói szolgáltatásként fut | A modell és egyéb beállítások módosításához nyisd meg az ablakát a felső sávban lévő tálcaikonról, vagy futtasd a `hex` parancsot |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány dolog, amit érdemes tudni a billentyűkről:

- A `Right Alt` akkor is elindítja a diktálást, ha egy másik módosítóval együtt használod, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz a `Left Alt` billentyűt használd.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` AltGr, beleértve azt is, amikor egy ilyen kiosztás az egyik, amelyre átváltasz, a diktáláshoz tartsd lenyomva önmagában egy pillanatig. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a karakterét.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, és a saját váltóbillentyűjét `Ctrl + Alt + Space` kombinációra állítja, így az elkülönül az Omarchy felvételi billentyűitől. A Superwhisper megkövetel legalább egy saját felvételi gyorsbillentyűt, és a megszakítási gyorsbillentyűje elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` alatt.
- Ha azelőtt állítottad be a diktálást, hogy az `Alt + Space` lett volna az alapértelmezett, még mindig lehet `F9` billentyűd a nyomva tartásos diktáláshoz, vagy `Super + Ctrl + X` a diktálás átkapcsolásához. Az agents panel is a `Super + Ctrl + X` kombinációt használja. Ahhoz, hogy ezeket a billentyűket felszabadítsd az appok és a panel számára, távolíts el minden régi diktálási hozzárendelést a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsokat. A kiválasztott backend végzi a felvételt és az átírást.

### További backend hozzáadása

További backendek az Omarchy módosítása nélkül is integrálhatók:

- Biztosíts egy `omarchy-dictation-<backend>` nevű, a `PATH`-on elérhető végrehajtható fájlt, amely elfogadja a `start`, a `stop` és a `toggle` parancsokat, és azonnal visszatér, hiba esetén nem nulla státusszal. A `stop` parancsnak sikeresnek kell lennie akkor is, ha a szolgáltató tétlen vagy nem elérhető.
- Biztosíts egy `omarchy-install-dictation-<backend>` fájlt a beállításhoz; az `omarchy default dictation <backend>` indítja el. Ez konfigurálja a szolgáltatót, és sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző backendet és elmenti a kiválasztást.
- A backendnevek kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy menübejegyzést a `setup.dictation.engine` alá egy Omarchy menübővítményen keresztül, amely meghívja azt a választót.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban lehet.
