# Kapcsolók, tétlenség és a képernyővédő

Sok mindent, amit nap mint nap átállítasz, valójában nem is beállítás. Olyan mód, amelyet egy órára bekapcsolsz, aztán megint ki: éjszakai fény, amikor későig dolgozol, ne zavarjanak, amikor prezentálsz, ébren maradás, amikor nézel valamit. Az Omarchy ezeket kapcsolóknak hívja, és mindegyik ugyanúgy működik: egy gyorsbillentyű, egy menübejegyzés és egy parancs, mind ugyanazt a kapcsolót működteti.

Ez a fejezet azt is tárgyalja, mi történik, amikor elmész a gép mellől: a képernyővédőt, a tétlenségi zárolást és a zárolási képernyőt.

### A kapcsolómenü

A `Super + Ctrl + O` közvetlenül megnyitja a _Trigger > Toggle_ menüt, vagy az Omarchy menüből (`Super + Space`) is eljuthatsz oda. Az asztal megjelenését szabályozó kapcsolók mellette, az _Appearance_ alatt találhatók.

Terminálból ugyanazok a kapcsolók az `omarchy toggle <thing>` paranccsal érhetők el. Futtasd önmagában az `omarchy toggle` parancsot, hogy lásd az egész csoportot.

| Kapcsoló | Gyorsbillentyű | Parancs |
| ------ | ------ | ------- |
| Éjszakai fény | — | `omarchy toggle nightlight` |
| Értesítések némítása | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ébren maradás (nincs tétlenségi zárolás) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Összeomlás rögzítése | — | `omarchy toggle crash-capture` |
| Képernyővédő | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) témaszinkron | — | `omarchy toggle theme sync` |
| Felső sáv | `Super + Shift + Space` | `omarchy toggle bar` |
| Teljes képernyős asztal (nincs sáv, nincsenek térközök) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animációk, elmosás és árnyékok | — | `omarchy toggle animations` |
| Érintőpad | `Touchpad Toggle` billentyű | `omarchy device touchpad` |
| Érintőképernyő | — | `omarchy device touchscreen` |
| Felfüggesztés | — | `omarchy toggle suspend` |
| Hibrid GPU | — | `omarchy device gpu hybrid` |

Az érintőpad, az érintőképernyő és a hibrid GPU kapcsolói a _Trigger > Hardware_ (`Super + Ctrl + H`) alatt találhatók, nem a Toggle alatt, mert csak akkor jelennek meg, ha tényleg van ilyen hardvered. A kikapcsolt érintőpad vagy érintőképernyő újraindítás után is kikapcsolva marad.

Az _Appearance_ tartalmazza a felső sávot (a _Menu Bar_ alatt) és az animációkat, plusz néhány olyan dolgot is, amelyek nem `omarchy toggle` parancsok, de ugyanúgy viselkednek: az akkumulátor százalékos töltöttségét a felső sávban, az alapértelmezett munkaterület-elrendezést, valamint a _Windows_ alatt az ablakok közötti térközöket (`Super + Shift + Backspace`) és az 1 ablakos, négyzetes képarányt (`Super + Ctrl + Backspace`).

Amikor az asztalnak nincs GPU-ja, amellyel rajzolhatna, és helyette a CPU-val kell rajzolnia, ahogy a még nem támogatott GPU-val rendelkező Maceken, a legtöbb virtuális gépen, vagy amikor egy grafikus illesztőprogram nem töltődik be, az Omarchy kikapcsolja az animációkat, az elmosást és az árnyékokat arra a munkamenetre, és ezt egyszer jelzi is egy értesítéssel. Az _Appearance > Animations On_ visszahozza őket, és az Omarchy ezt a későbbi munkamenetekre is megjegyzi.

Ha szkriptből akarsz ellenőrizni egy kapcsolót, használd az `omarchy toggle enabled` parancsot, amely a kilépési kódjával válaszol:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

A legtöbb kapcsoló egy jelzőfájl a `~/.local/state/omarchy/toggles/` alatt. A jelzők a kikapcsolt állapotról kapták a nevüket (`screensaver-off`, `suspend-off`, `bar-off`), tehát a jelenlétük azt jelenti, hogy a funkció le van tiltva.

### Jelzők a felső sávban

Amikor egy mód be van kapcsolva, egy kis jelképet kapsz a felső sáv közepén, az óra mellett. Kattints rá, hogy kikapcsold a módot. Lásd a [jelzők](09-the-top-bar.md#indicators) részt arról, melyik mit jelent, és hogyan tarthatod őket mindig láthatóan.

### Éjszakai fény

Az éjszakai fény 4000K-re melegíti a képernyőt, újbóli átkapcsolása pedig visszaállítja 6500K-re. Kapcsold át a kapcsolómenüből (`Super + Ctrl + O`) vagy az `omarchy toggle nightlight` paranccsal. Egy hyprsunset nevű program hajtja, amelyet a kapcsoló elindít helyetted, ha még nem fut.

Alapértelmezetten a képernyő érintetlen marad, amíg nem kérsz meleget. Ha inkább azt szeretnéd, hogy az óra szerint kapcsoljon, nyisd meg a _Setup > Config > Hyprsunset_ menüt, és cseréld le a profilt egy időprofilra:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ezután indítsd el a hyprsunsetet bejelentkezéskor azzal, hogy hozzáadod az `o.launch_on_start("hyprsunset")` sort a `~/.config/hypr/autostart.lua` fájlhoz. A kapcsoló által használt 4000K/6500K páros rögzített, tehát a _Setup > Config > Hyprsunset_ az a hely is, ahová akkor mész, ha más hőmérsékletet akarsz.

### Ne zavarjanak

A `Super + Ctrl + Alt + ,` elnémítja az értesítéseket, és amíg be van kapcsolva, az áthúzott harang jelző ott ül a felső sávban. Semmi sem vész el: az elnémított értesítéseket visszatartja a rendszer, a `Super + Shift + Alt + ,` pedig az utolsó néhányat visszateszi a képernyőre. Lásd az [értesítések némítása](12-notices.md#silencing-notifications) részt arról, mi jut át mégis.

### Tétlenség

Amikor abbahagyod a gép használatát, a képernyővédő két és fél perc után elindul, a képernyő pedig öt perc után zárolódik. Az időzítések egy legfelső szintű `idle` blokkban vannak a `~/.config/omarchy/shell.json` fájlban:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Mindkét szám másodperc, attól a pillanattól számolva, amikor tétlenné váltál, nem egymástól. Tehát az alapértelmezésekkel a zárolási képernyő öt percnél átveszi az irányítást, akár futott a képernyővédő, akár nem. Mentsd el a fájlt, és a shell azonnal átveszi az új időzítéseket.

Ha a zárolási határidő előtt elveted a képernyővédőt, az aktivitásnak számít, és a függőben lévő zárolás törlődik. Nem zárod ki magad csak azért, mert rápillantasz a gépedre.

Ha teljesen le akarod állítani a tétlenségi zárolást, a `Super + Ctrl + I` (vagy az `omarchy toggle idle`) bekapcsolja az ébren maradást, és megjelenik a kávéscsésze jelző a felső sávban. Ezt kell megnyomnod egy hosszú prezentáció vagy egy olyan build előtt, amelyet végig akarsz nézni. Nyomd meg újra, ha vissza akarsz térni a normál működéshez. Az `omarchy toggle idle status` JSON-ként kiírja az aktuális állapotot, ha szkriptből van rá szükséged.

Itt a zárolásról és a képernyővédőről van szó, nem az áramellátásról. A felfüggesztésnek és a hibernálásnak saját beállítása van a [rendszeralvás](37-system-sleep.md) részben.

### A képernyővédő

Az Omarchy képernyővédője ASCII-művészet, amely véletlenszerű szövegeffekteken fut át, monitoronként egy példányban. Bármelyik billentyű, kattintás, görgetés vagy egérmozdulat bezárja.

Igény szerint elindíthatod a _System > Screensaver_ menüből (`Super + Esc` megnyitja a System menüt), amely akkor is erővel felteszi, ha kikapcsoltad a tétlenségi képernyővédőt. Alapértelmezetten nincs saját gyorsbillentyűje.

Az `omarchy toggle screensaver` kapcsolja ki a tétlenségit, ha inkább egyenesen a munkából mennél a zárolt állapotba.

A rajzolt logó a tiéd, megváltoztathatod az _Appearance > Branding > Screensaver_ alatt. Tölts fel egy png-t vagy svg-t, és az Omarchy ASCII-vé alakítja. Lásd az [arculat](42-branding.md) részt.

Azt Terminal Effectsnek hívják, és az az alapértelmezett, de nem az az egyetlen. Válaszd a _Medusa_ lehetőséget az _Appearance > Screensaver_ alatt az áttetsző medúzákért, amelyek a fény felé úsznak a témád színeiben. Ha kiválasztasz egyet, azonnal meg is mutatja.

A lista alatti _Install_ hozzáad egyet egy git-tárházból (`omarchy screensaver install <url>`), az _Update_ és a _Remove_ pedig akkor jelenik meg, ha már vannak sajátjaid. Vagy kérd meg az ügynöködet, hogy készítsen egyet a nulláról: kérj repülő kenyérpirítókat, csillagmezőt, vagy bármit, amire szívesen emlékszel, és az omarchy-make-screensaver skill onnan átveszi. A más által készített képernyővédő kód, amely a gépeden fut, mint egy [bővítmény](46-shell-plugins.md), tehát csak olyan emberektől telepíts, akikben megbízol. Olyan gépen, amelynek nincs GPU-ja a rajzoláshoz, mint a legtöbb virtuális gép, az Omarchy a Terminal Effectset mutatja, bármit is választottál.

### A zárolási képernyő

A `Super + Ctrl + L` zárolja a gépet. Ez futtatja az Omarchy shell zárolási képernyőjét, elsötétíti a kijelzőt, visszaállítja a billentyűzetkiosztást az elsőre, hogy ne rossz ábécében gépeld a jelszavadat, és ha fut nálad, útközben zárolja a 1Passwordot is.

A zárolási képernyő jelszót fogad el, és ujjlenyomatot is elfogad, ha már beállítottál egyet. Ezt és a hitelesítés többi módját a [hardveres hitelesítés](38-hardware-authentication.md) tárgyalja.

Az `omarchy lock screen layout` kiválasztja, hogyan nézzen ki: `field` csak a jelszómezőhöz, `clock` egy nagy órához fölötte, `corner` egy kis órához a sarokban, vagy `splash` ugyanahhoz a képernyőhöz, amely feloldja a meghajtódat. Az `omarchy lock screen blur off` élesen hagyja a háttérképet, az `omarchy-shell lock preview` pedig zárolás nélkül megmutatja az eredményt. Egyes témák saját zárolási képernyőt hoznak, a tiéd pedig visszajön, amikor a következő témára váltasz.
