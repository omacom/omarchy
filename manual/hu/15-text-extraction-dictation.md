# Szövegkinyerés és diktálás

Kétféleképpen juthatsz szöveghez gépelés nélkül: kinyerheted bármiből, ami a képernyőn van, vagy elmondhatod.

### Szövegkinyerés

Nyomd meg a `Super + Ctrl + Print Screen` kombinációt, hogy kiválassz egy területet a képernyőn szövegkinyeréshez. A Tesseract, egy nyílt forráskódú OCR (szövegfelismerő) motor, ezután gyorsan szöveggé alakítja a kiválasztott részt, és a vágólapra helyezi. Ezután csak meg kell nyomnod a `Super + V` kombinációt a beillesztéshez. Az Omarchy menüben a _Trigger > Capture_ alatt is megtalálod, a többi [rögzítőeszközzel](14-screenshots-recording.md) együtt.

Ez nagyon hasznos, ha címeket akarsz kinyerni képek láblécéből, vagy telefonszámokat weboldalak címsoraiba ágyazva.

![Értesítés, amely megerősíti, hogy a kiválasztott rész szövegét a vágólapra másolta a rendszer](images/text-extraction.webp)

### Diktálás

Tartsd lenyomva a `Right Alt` billentyűt, és beszélj, a lediktált szöveg pedig megjelenik a fókuszban lévő beviteli mezőben. Vagy nyomd meg az `Alt + Space` kombinációt a diktálás elindításához, majd újra a leállításához.

Négy diktálási háttérrendszer (a leírást végző programok) támogatott, és mindegyikkel ugyanazok a gyorsbillentyűk működnek. Az Omarchy menüben a _Setup > Defaults > Dictation_ útvonalon választhatsz egyet. Egy háttérrendszer kiválasztása szükség esetén telepíti azt, és alapértelmezetté teszi a diktáláshoz.

| Háttérrendszer | Így működik | Beállítások |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Minden más nyelven ez az alapértelmezett friss telepítéseknél, felhős feldolgozást használ, offline modellletöltések nélkül | Saját beállításablaka van, ahol választhatsz a felhős vagy a helyi feldolgozás között. Az `omarchy update` tartja naprakészen |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arab, kínai, holland, angol, francia, német, görög, olasz, japán, koreai, lengyel, portugál, spanyol és vietnámi nyelven ez az alapértelmezett friss telepítéseknél, és magától felismeri, hogy melyikükön beszélsz. Teljesen a gépeden fut, fiók és háttérszolgáltatás nélkül. 430MB-os letöltés, plusz körülbelül 440MB Intel Panther Lake esetén, ahol az NPU-n fut. Az „öm”-öket és a félbehagyott mondatkezdéseket is kiszedi | Nincs mit beállítani. Egyszerre gépeli be az egészet, amikor megállsz, vagy már beszéd közben az `omarchy dictation live on` használatával. Amíg figyel, a zene és a videók szünetelnek, egy mikrofonikon jelenik meg a felső sávban, és egy fényjel követi a hangodat az ablak alján |
| [Voxtype](https://voxtype.io/) | A gépeden fut. Egy 150MB helyet foglaló angol alapmodellt tölt be | A modellt a `voxtype setup model` paranccsal cserélheted, a többi beállítást pedig a `~/.config/voxtype/config.toml` fájlban módosíthatod |
| [Hex](https://anoma.ly/hex/) | A gépeden fut. A beállítás során letölti a beszédmodelljét, és a `hex.service` felhasználói szolgáltatásként fut | Az ablakát a felső sávban lévő tálcaikonról vagy a `hex` futtatásával nyithatod meg, ahol módosíthatod a modellt és a többi beállítást |

Futtasd az `omarchy default dictation` parancsot, hogy lásd, melyik van kiválasztva.

Néhány dolog, amit érdemes tudni a billentyűkről:

- A `Right Alt` akkor is elindítja a diktálást, ha egy másik módosítóbillentyűvel együtt használod, ezért az Alt billentyűt igénylő gyorsbillentyűkhöz a `Left Alt` billentyűt használd.
- Azokon a billentyűzetkiosztásokon, ahol a `Right Alt` az AltGr — beleértve azt is, amikor egy ilyen kiosztás az, amelyre átváltasz —, tartsd lenyomva önmagában egy pillanatig a diktáláshoz. Az AltGr egy másik billentyűvel együtt lenyomva továbbra is beírja a saját karakterét.
- A Superwhisper kiválasztása letiltja a saját nyomva tartós gyorsbillentyűjét, és a saját kapcsolóját a `Ctrl + Alt + Space` kombinációra állítja, így az elkülönül az Omarchy felvételi billentyűitől. A Superwhisper legalább egy saját felvételi gyorsbillentyűt igényel, a megszakítási gyorsbillentyűje pedig továbbra is elérhető marad. Nincs szükség Superwhisper-konfigurációra a `~/.config/hypr/` könyvtárban.
- Ha még azelőtt állítottad be a diktálást, hogy az `Alt + Space` lett volna az alapértelmezett, még mindig lehet, hogy az `F9` szolgál nyomva tartós beszédre, vagy a `Super + Ctrl + X` a diktálás be- és kikapcsolására. Az ügynökpanel is a `Super + Ctrl + X` kombinációt használja. Hogy ezeket a billentyűket felszabadítsd az alkalmazások és a panel számára, távolíts el minden régi diktálási hozzárendelést a _Setup > Keyboard > Keybindings_ alatt.

Saját gyorsbillentyűidhez és szkriptjeidhez használd az `omarchy dictation start`, az `omarchy dictation stop` és az `omarchy dictation toggle` parancsot. A kiválasztott háttérrendszer kezeli a felvételt és a leírást.

### További háttérrendszer hozzáadása

További háttérrendszerek az Omarchy módosítása nélkül is integrálhatók:

- Adj egy `omarchy-dictation-<backend>` nevű végrehajtható fájlt a `PATH`-on, amely elfogadja a `start`, a `stop` és a `toggle` parancsot, azonnal visszatér, hiba esetén pedig nem nulla állapotkóddal lép ki. A `stop` parancsnak akkor is sikerülnie kell, amikor a szolgáltató tétlen vagy nem érhető el.
- Adj egy `omarchy-install-dictation-<backend>` fájlt a beállításhoz; ezt az `omarchy default dictation <backend>` indítja el. Ez konfigurálja a szolgáltatót, majd sikeres beállítás után meghívja az `omarchy-dictation-use <backend>` parancsot, amely leállítja az előző háttérrendszert, és elmenti a kiválasztást.
- A háttérrendszerek nevei kisbetűket, számjegyeket és kötőjeleket használnak.
- Adj hozzá egy Defaults menübejegyzést egy Omarchy menübővítményen keresztül, amely meghívja azt a választót.
- Az opcionális asztali integráció a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` fájlban kaphat helyet.
