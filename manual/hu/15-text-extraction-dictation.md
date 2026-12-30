# Szövegkinyerés és diktálás

Két módon juthatsz szöveghez gépelés nélkül: kinyerheted bármiből, ami a képernyőn van, vagy elmondhatod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűkombinációt, hogy kiválassz egy területet a képernyőn szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor ezután gyorsan szöveggé alakítja a kiválasztott részt, és a vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` billentyűkombinációt a beillesztéshez. Az Omarchy menüben a _Trigger > Capture_ alatt is megtalálod, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos, ha címeket akarsz kinyerni képek lábléceiből, vagy weboldalak címsoraiba ágyazott telefonszámokat.

![Értesítés, amely megerősíti, hogy a kiválasztott rész szövegét a vágólapra másolta](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt és beszélj, a lediktált szöveg pedig megjelenik a fókuszban lévő beviteli mezőben. Vagy nyomd meg az `Alt + Space` billentyűkombinációt a diktálás elindításához, majd újra a leállításához.

Négy diktálási backend (az átírást végző programok) támogatott, és mindegyikkel ugyanazok a gyorsbillentyűk működnek. Az Omarchy menü _Setup > Dictation > Engine_ pontján keresztül választhatsz közülük egyet. Egy backend kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Backend | Így működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Alapértelmezett friss telepítéseknél minden más nyelven, felhős feldolgozást használ offline modellletöltések nélkül | Saját beállításablaka, ahol felhős vagy helyi feldolgozást választasz. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Alapértelmezett friss telepítéseknél arab, kínai, holland, angol, francia, német, görög, olasz, japán, koreai, lengyel, portugál, spanyol és vietnámi nyelven, és magától felismeri, melyiken beszélsz közülük. Teljesen a gépeden fut, fiók és háttérszolgáltatás nélkül. 430MB-os letöltés, plusz körülbelül 440MB Intel Panther Lake-en, ahol az NPU-n fut. Kiszedi az „öm”-öket és a félbehagyott mondatkezdéseket is | Nincs mit beállítani. Egyszerre írja be az egészet, amikor abbahagyod, vagy beszéd közben a _Setup > Dictation > Live_ beállítással. Sorold fel azokat a neveket és kifejezéseket, amelyeket rosszul ismer fel, a _Setup > Dictation > Words_ alatt, soronként egyet. Amíg hallgat, a zene és a videók szünetelnek, egy mikrofonikon jelenik meg a felső sávban, és egy fény követi a hangodat az ablak alján |
| [Voxtype](https://voxtype.io/) | A gépeden fut. Egy alap angol modellt tölt be, amely 150MB helyet foglal | Cseréld a modellt a `voxtype setup model` paranccsal, a többi beállítást pedig a `~/.config/voxtype/config.toml` fájlban módosíthatod |
| [Hex](https://anoma.ly/hex/) | A gépeden fut. A beállítás során letölti a beszédmodelljét, és `hex.service` felhasználói szolgáltatásként fut | Nyisd meg az ablakát a felső sávban lévő tálcaikonról, vagy a `hex` futtatásával, hogy módosítsd a modellt és más beállításokat |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány dolog, amit a billentyűkről tudni érdemes:

- A `Right Alt` egy másik módosítóval együtt használva is elindítja a diktálást, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz használd a `Left Alt` billentyűt.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr, beleértve azt is, amikor egy ilyen kiosztás az, amelyre átváltasz, tartsd lenyomva önmagában egy pillanatig a diktáláshoz. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a saját karakterét.
- A Superwhisper kiválasztása letiltja a saját lenyomva tartós gyorsbillentyűjét, és a saját váltóbillentyűjét `Ctrl + Alt + Space` kombinációra állítja, így az elkülönül az Omarchy felvételi billentyűitől. A Superwhispernek legalább egy saját felvételi gyorsbillentyűre szüksége van, és a megszakító gyorsbillentyűje továbbra is elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` alatt.
- Ha még azelőtt állítottad be a diktálást, hogy az `Alt + Space` lett az alapértelmezett, lehet, hogy még mindig az `F9` szolgál push-to-talk funkcióra, vagy a `Super + Ctrl + X` a diktálás váltására. Az ügynökpanel is a `Super + Ctrl + X` kombinációt használja. Hogy felszabadítsd ezeket a billentyűket az alkalmazások és a panel számára, távolíts el minden régi diktálási hozzárendelést a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsot. A kiválasztott backend intézi a felvételt és az átírást.

### Újabb backend hozzáadása

További backendek az Omarchy módosítása nélkül is integrálhatók:

- Biztosíts egy `omarchy-dictation-<backend>` nevű végrehajtható fájlt a `PATH` útvonalon, amely elfogadja a `start`, a `stop` és a `toggle` parancsot, azonnal visszatér, hiba esetén pedig nem nulla állapotkóddal lép ki. A `stop` parancsnak akkor is sikerülnie kell, amikor a szolgáltató tétlen vagy nem érhető el.
- Biztosíts egy `omarchy-install-dictation-<backend>` fájlt a beállításhoz; az `omarchy default dictation <backend>` indítja el. Ez konfigurálja a szolgáltatót, és sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző backendet és elmenti a kiválasztást.
- A backendnevek kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy menübejegyzést a `setup.dictation.engine` alá egy Omarchy menübővítményen keresztül, amely meghívja azt a választót.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban kaphat helyet.
