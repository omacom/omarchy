# Szövegkinyerés és diktálás

Két módja van annak, hogy gépelés nélkül juss szöveghez: kinyered bármiből, ami a képernyőn van, vagy kimondod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűket, hogy kiválassz egy területet a képernyőn szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor, ezután gyorsan szöveggé alakítja a kijelölést, és a vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` billentyűket a beillesztéshez. Az Omarchy menüben a _Trigger > Capture_ alatt is megtalálod, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos címek kinyeréséhez képek láblécéből, vagy weboldalak címsoraiba ágyazott telefonszámok kinyeréséhez.

![Értesítés, amely megerősíti, hogy a kijelölésből származó szöveget a vágólapra másolta](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt és beszélj, és a diktált szöveg megjelenik a fókuszban lévő beviteli területen. Vagy nyomd meg az `Alt + Space` billentyűket a diktálás elindításához, és ismét a leállításához.

Két diktálási backend (az átírást végző programok) támogatott, és mindkettővel ugyanazok a gyorsbillentyűk működnek. Az Omarchy menüben a _Setup > Dictation > Engine_ alatt választhatsz közülük egyet. Egy backend kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Backend | Hogyan működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Az alapértelmezett friss telepítéseken minden más nyelvben, ahol az `Alt + Space` első megnyomása telepíti (65MB-os letöltés). Felhőalapú feldolgozást használ offline modellek letöltése nélkül | Saját beállítási ablaka, ahol felhőalapú vagy helyi feldolgozást választhatsz. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Az alapértelmezett friss telepítéseken arab, kínai, holland, angol, francia, német, görög, olasz, japán, koreai, lengyel, portugál, spanyol és vietnámi nyelven, és magától meghallja, melyiken beszélsz közülük. Teljesen a gépeden fut, fiók vagy háttérszolgáltatás nélkül. 430MB-os letöltés, plusz körülbelül 440MB Intel Panther Lake esetén, ahol az NPU-n fut. Az "um"-okat és a téves nekifutásokat is kiveszi | Nincs mit beállítani. Egyszerre gépeli be az egészet, amikor megállsz, vagy beszéd közben a _Setup > Dictation > Live_ beállítással. Az ablakban szereplő nevek, amelybe diktálsz, helyesen jönnek ki, mert beszéd közben olvassa az ablakot, anélkül, hogy bármit tárolna vagy küldene. Sorolj fel más neveket és kifejezéseket, amelyeket elront, a _Setup > Dictation > Words_ alatt, soronként egyet. Amíg figyel, a zene és a videók szünetelnek, egy mikrofon ikon jelenik meg a felső sávban, és egy fény követi a hangodat az ablak alján |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány dolog, amit tudni kell a billentyűkről:

- A `Right Alt` akkor is elindítja a diktálást, ha egy másik módosítóval együtt használod, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz a `Left Alt` billentyűt használd.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr, beleértve azt is, amikor egy ilyen kiosztás az, amelyre átváltasz, tartsd egy pillanatig önmagában lenyomva a diktáláshoz. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a karakterét.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, és a saját kapcsolóját `Ctrl + Alt + Space` billentyűkre állítja, így elkülöníti azt az Omarchy felvételi billentyűitől. A Superwhispernek szüksége van legalább egy saját felvételi gyorsbillentyűre, és a megszakítási gyorsbillentyűje elérhető marad. Nincs szükség Superwhisper konfigurációra a `~/.config/hypr/` alatt.
- Ha azelőtt állítottad be a diktálást, hogy az `Alt + Space` lett volna az alapértelmezett, még mindig lehet `F9` billentyűd a push-to-talkhoz, vagy `Super + Ctrl + X` a diktálás kapcsolásához. Az ügynökök panelje is a `Super + Ctrl + X` billentyűket használja. Hogy felszabadítsd ezeket a billentyűket az alkalmazások és a panel számára, távolíts el minden régi diktálási hozzárendelést a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsokat. A kiválasztott backend kezeli a felvételt és az átírást.

### További backend hozzáadása

További backendek az Omarchy módosítása nélkül integrálhatók:

- Biztosíts egy `omarchy-dictation-<backend>` nevű végrehajtható fájlt a `PATH`-on, amely elfogadja a `start`, a `stop` és a `toggle` argumentumokat, azonnal visszatér, hiba esetén pedig nem nulla állapottal. A `stop` parancsnak akkor is sikeresnek kell lennie, amikor a szolgáltató tétlen vagy nem elérhető.
- Biztosíts `omarchy-install-dictation-<backend>` fájlt a beállításhoz; az `omarchy default dictation <backend>` indítja el. Ez konfigurálja a szolgáltatót, és sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző backendet és elmenti a kiválasztást.
- A backendnevek kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy menübejegyzést a `setup.dictation.engine` alá egy Omarchy menübővítményen keresztül, amely meghívja azt a választót.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban lehet.
