# Szövegkinyerés és diktálás

Kétféleképpen juthatsz szöveghez gépelés nélkül: kinyerheted bármiből, ami a képernyőn van, vagy kimondhatod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűkombinációt egy képernyőterület kijelöléséhez szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor ezután gyorsan szöveggé alakítja a kijelölést, és a vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` billentyűkombinációt a beillesztéshez. Az Omarchy menüben a _Trigger > Capture_ alatt is megtalálod, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos címek képek láblécéből vagy weboldalak címsoraiba ágyazott telefonszámok kinyerésére.

![Értesítés, amely megerősíti, hogy a kijelölésből származó szöveg a vágólapra került](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt, és beszélj, a diktált szöveg pedig megjelenik a fókuszban lévő beviteli mezőben. Vagy nyomd meg az `Alt + Space` billentyűkombinációt a diktálás indításához, majd újra a leállításához.

Három diktálási háttérrendszer (a leírást végző programok) támogatott, és ugyanazok a gyorsbillentyűk működnek mindegyikkel. Válassz egyet az Omarchy menü _Setup > Dictation > Engine_ pontján keresztül. Egy háttérrendszer kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Háttérrendszer | Hogyan működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Minden más nyelvnél ez az alapértelmezett friss telepítéseknél, ahol az `Alt + Space` első megnyomása telepíti (egy 65MB-os letöltés). Felhős feldolgozást használ, offline modell-letöltések nélkül | Saját beállítóablaka van, ahol választhatsz a felhős vagy a helyi feldolgozás között. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Friss telepítéseknél ez az alapértelmezett arab, kínai, holland, angol, francia, német, görög, olasz, japán, koreai, lengyel, portugál, spanyol és vietnámi nyelv esetén, és magától felismeri, melyikükön beszélsz. Teljes egészében a saját gépeden fut, fiók és háttérszolgáltatás nélkül. Egy 430MB-os letöltés, plusz körülbelül 440MB Intel Panther Lake esetén, ahol az NPU-n fut. Az „öö”-ket és a félbehagyott mondatkezdéseket is kiszedi | Nincs mit beállítani. Egyszerre gépeli be az egészet, amikor abbahagyod, vagy beszéd közben, a _Setup > Dictation > Live_ bekapcsolásával. Az ablakban szereplő nevek, amelybe diktálsz, helyesen jönnek ki, mert beszéd közben olvassa az ablakot, anélkül hogy bármit tárolna vagy elküldene. Sorolj fel más neveket és kifejezéseket, amelyeket elront, a _Setup > Dictation > Words_ alatt, soronként egyet. Amíg figyel, a zene és a videók szünetelnek, egy mikrofonikon jelenik meg a felső sávban, és egy fényjel követi a hangodat az ablak alján |
| [Hex](https://anoma.ly/hex/) | A saját gépeden fut. A beállítás során letölti a beszédmodelljét, és a `hex.service` felhasználói szolgáltatásként fut | A modell és más beállítások módosításához nyisd meg az ablakát a felső sávban lévő tálcaikonról, vagy a `hex` futtatásával |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány tudnivaló a billentyűkről:

- A `Right Alt` más módosítóval együtt használva is elindítja a diktálást, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz használd a `Left Alt` billentyűt.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` AltGr, beleértve azt is, amikor egy ilyen kiosztás az egyik, amelyre átváltasz, tartsd önmagában lenyomva egy pillanatig a diktáláshoz. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a karakterét.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, és a saját kapcsolóját `Ctrl + Alt + Space` billentyűkombinációra állítja, elkülönítve azt az Omarchy felvételi billentyűitől. A Superwhisper legalább egy saját felvételi gyorsbillentyűt igényel, a megszakítási gyorsbillentyűje pedig elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` könyvtárban.
- Ha a diktálást még azelőtt állítottad be, hogy az `Alt + Space` lett volna az alapértelmezett, még mindig lehet `F9` billentyűd push-to-talkhoz, vagy `Super + Ctrl + X` a diktálás kapcsolásához. Az ügynökök panelje is a `Super + Ctrl + X` billentyűkombinációt használja. Hogy felszabadítsd ezeket a billentyűket az alkalmazások és a panel számára, távolíts el minden régi diktálási hozzárendelést a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsokat. A kiválasztott háttérrendszer végzi a felvételt és a leírást.

### Újabb háttérrendszer hozzáadása

További háttérrendszerek az Omarchy módosítása nélkül integrálhatók:

- Adj egy `omarchy-dictation-<backend>` nevű, `PATH`-on elérhető végrehajtható fájlt, amely elfogadja a `start`, `stop` és `toggle` argumentumokat, azonnal visszatér, hiba esetén pedig nem nulla állapotkóddal. A `stop` parancsnak sikeresnek kell lennie, amikor a szolgáltató tétlen vagy nem érhető el.
- Adj egy `omarchy-install-dictation-<backend>` fájlt a beállításhoz; az `omarchy default dictation <backend>` indítja el. Ez konfigurálja a szolgáltatót, sikeres beállítás után pedig meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző háttérrendszert és elmenti a kiválasztást.
- A háttérrendszerek nevei kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy menüpontot a `setup.dictation.engine` alatt egy Omarchy menübővítményen keresztül, amely meghívja azt a választót.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban élhet.
