# Szövegkinyerés és diktálás

Két módja van annak, hogy gépelés nélkül juss szöveghez: kinyered bármiből, ami a képernyőn van, vagy kimondod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` billentyűkombinációt, hogy kiválassz egy területet a képernyőn szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor, ezután gyorsan szöveggé alakítja a kijelölést, és vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` billentyűkombinációt a beillesztéshez. Az Omarchy menüben az _Trigger > Capture_ alatt is megtalálod, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos, ha címeket kell kimásolni képek láblécéből, vagy telefonszámokat a weboldalak címsoraiba ágyazva.

![Értesítés, amely megerősíti, hogy a kijelölésből kinyert szöveg vágólapra került](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt, és beszélj, a diktált szöveg pedig megjelenik a fókuszban lévő beviteli mezőben. Vagy nyomd meg az `Alt + Space` billentyűkombinációt a diktálás elindításához, majd újra a leállításához.

Négy diktálási háttérrendszert (a programokat, amelyek az átírást végzik) támogat a rendszer, és ugyanazok a gyorsbillentyűk működnek mindegyikkel. Az Omarchy menüben a _Setup > Defaults > Dictation_ alatt választhatsz közülük. Egy háttérrendszer kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Háttérrendszer | Működése | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Alapértelmezett friss telepítéseken minden más nyelven, felhőalapú feldolgozást használ offline modellletöltések nélkül | Saját beállításablaka, ahol választhatsz a felhőalapú vagy a helyi feldolgozás között. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Alapértelmezett friss telepítéseken arab, kínai, holland, angol, francia, német, görög, olasz, japán, koreai, lengyel, portugál, spanyol és vietnami nyelven, és magától felismeri, melyikükön beszélsz. Teljesen a saját gépeden fut, fiók és háttérszolgáltatás nélkül. 430MB letöltés, plusz körülbelül 440MB Intel Panther Lake esetén, ahol az NPU-n fut. Az „öhm”-öket és a hibás nekifutásokat is kiszedi | Nincs mit beállítani. Gépel minden szünetnél, miközben beszélsz. Amíg hallgat, a zenék és videók szünetelnek, egy mikrofonikon jelenik meg a felső sávban, és egy fény követi a hangodat az ablak alja mentén |
| [Voxtype](https://voxtype.io/) | A saját gépeden fut. Egy 150MB-ot elfoglaló angol alapmodellt tölt be | A modellt a `voxtype setup model` paranccsal, az egyéb beállításokat pedig a `~/.config/voxtype/config.toml` fájlban módosíthatod |
| [Hex](https://anoma.ly/hex/) | A saját gépeden fut. A beállítás során letölti a beszédmodelljét, és a `hex.service` felhasználói szolgáltatásként fut | Az ablakát a felső sávban lévő tálcaikonról vagy a `hex` futtatásával nyithatod meg a modell és az egyéb beállítások módosításához |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány dolog, amit érdemes tudni a billentyűkről:

- A `Right Alt` másik módosítóbillentyűvel együtt használva is elindítja a diktálást, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz a `Left Alt` billentyűt használd.
- Az olyan billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr, beleértve azt is, ha egy ilyen kiosztás az, amelyre átváltasz, a diktáláshoz tartsd egy pillanatig önmagában lenyomva. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a karakterét.
- A Superwhisper kiválasztása letiltja a saját lenyomva tartós gyorsbillentyűjét, és a saját váltóbillentyűjét `Ctrl + Alt + Space` kombinációra állítja, elkülönítve azt az Omarchy felvételi billentyűitől. A Superwhisper megkövetel legalább egy saját felvételi gyorsbillentyűt, a megszakítási gyorsbillentyűje pedig elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` könyvtárban.
- Ha még azelőtt beállítottad a diktálást, hogy az `Alt + Space` lett volna az alapértelmezett, előfordulhat, hogy még mindig az `F9` a push-to-talk billentyűd, vagy a `Super + Ctrl + X` a diktálás átkapcsolására. Az ügynökpanel is a `Super + Ctrl + X` kombinációt használja. Ahhoz, hogy felszabadítsd ezeket a billentyűket az alkalmazások és a panel számára, távolítsd el a régi diktálási hozzárendeléseket a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsokat. A kiválasztott háttérrendszer kezeli a felvételt és az átírást.

### További háttérrendszer hozzáadása

További háttérrendszerek az Omarchy módosítása nélkül is integrálhatók:

- Biztosíts egy `omarchy-dictation-<backend>` nevű végrehajtható fájlt a `PATH` elérési úton, amely elfogadja a `start`, a `stop` és a `toggle` argumentumokat, azonnal visszatér, hiba esetén pedig nem nulla státusszal tér vissza. A `stop` parancsnak akkor is sikerülnie kell, ha a szolgáltató tétlen vagy nem érhető el.
- Biztosíts egy `omarchy-install-dictation-<backend>` programot a beállításhoz; az `omarchy default dictation <backend>` indítja el. Ez konfigurálja a szolgáltatót, sikeres beállítás után pedig meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző háttérrendszert, és elmenti a kiválasztást.
- A háttérrendszerek neveiben kisbetűket, számjegyeket és kötőjeleket használj.
- Adj hozzá egy Defaults menüpontot egy Omarchy menübővítményen keresztül, amely meghívja azt a választót.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban kaphat helyet.
