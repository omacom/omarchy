# Kapcsolók, tétlenség és a képernyővédő

Sok minden, amit nap mint nap átállítasz, valójában nem beállítás. Egy mód, amelyet egy órára bekapcsolsz, aztán újra ki: éjszakai fény, amikor későig dolgozol, ne zavarj, amikor prezentálsz, ébren maradás, amikor nézel valamit. Az Omarchy ezeket kapcsolóknak hívja, és mindegyik ugyanúgy működik: egy gyorsbillentyű, egy menüpont és egy parancs, mind ugyanazt a kapcsolót üti meg.

Ez a fejezet azt is lefedi, mi történik, amikor otthagyod a gépet: a képernyővédőt, a tétlenségi zárolást és a zárolási képernyőt.

### A kapcsolómenü

A `Super + Ctrl + O` közvetlenül megnyitja a _Trigger > Toggle_ menüt, vagy odasétálhatsz az Omarchy menüből (`Super + Space`). Az asztal megjelenésére vonatkozó kapcsolók mellette ülnek, az _Appearance_ alatt.

Terminálból ugyanezek a kapcsolók az `omarchy toggle <thing>` formában érhetők el. Futtasd önmagában az `omarchy toggle` parancsot, hogy lásd az egész csoportot.

| Kapcsoló | Gyorsbillentyű | Parancs |
| ------ | ------ | ------- |
| Éjszakai fény | — | `omarchy toggle nightlight` |
| Értesítések némítása | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ébren maradás (nincs tétlenségi zárolás) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Összeomlás rögzítése | — | `omarchy toggle crash-capture` |
| Képernyővédő | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) téma-szinkronizálás | — | `omarchy toggle theme sync` |
| Felső sáv | `Super + Shift + Space` | `omarchy toggle bar` |
| Teljes képernyős asztal (nincs sáv, nincsenek hézagok) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animációk, elmosás és árnyékok | — | `omarchy toggle animations` |
| Érintőpad | `Touchpad Toggle` billentyű | `omarchy device touchpad` |
| Érintőképernyő | — | `omarchy device touchscreen` |
| Felfüggesztés | — | `omarchy toggle suspend` |
| Hibrid GPU | — | `omarchy device gpu hybrid` |

Az érintőpad, az érintőképernyő és a hibrid GPU kapcsolói a _Trigger > Hardware_ (`Super + Ctrl + H`) alatt élnek, nem a Toggle alatt, mivel csak akkor jelennek meg, ha ténylegesen van ilyen hardvered. Egy kikapcsolt érintőpad vagy érintőképernyő újraindítás után is kikapcsolva marad.

Az _Appearance_ tartja a felső sávot (a _Menu Bar_ alatt) és az animációkat, plusz néhány olyan dolgot, amelyek nem `omarchy toggle` parancsok, de ugyanúgy viselkednek: az akkumulátor százalékos töltöttsége a felső sávban, az alapértelmezett munkaterület-elrendezés, valamint a _Windows_ alatt az ablakok hézagai (`Super + Shift + Backspace`) és az 1 ablakos négyzetes képarány (`Super + Ctrl + Backspace`).

Amikor az asztalnak nincs GPU-ja, amellyel rajzolhatna, és helyette a CPU-val kell rajzolnia, ahogy azokon a Maceken, amelyek GPU-ja még nem támogatott, a legtöbb virtuális gépen, vagy amikor egy grafikus illesztőprogram nem töltődik be, az Omarchy arra a munkamenetre kikapcsolja az animációkat, az elmosást és az árnyékokat, és ezt egyszer jelzi is egy értesítéssel. Az _Appearance > Animations On_ visszahozza őket, és az Omarchy ezt a későbbi munkamenetekre is megjegyzi.

Ha egy kapcsolót szkriptből akarsz ellenőrizni, használd az `omarchy toggle enabled` parancsot, amely a kilépési kódjával válaszol:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

A legtöbb kapcsoló egy jelzőfájl a `~/.local/state/omarchy/toggles/` alatt. A jelzők a kikapcsolt állapotról vannak elnevezve (`screensaver-off`, `suspend-off`, `bar-off`), így a jelenlétük azt jelenti, hogy a funkció le van tiltva.

### Jelzők a felső sávban

Amikor egy mód be van kapcsolva, egy kis jelképet kapsz a felső sáv közepén, az óra mellett. Kattints rá, hogy a módot újra kikapcsold. Lásd a [jelzők](09-the-top-bar.md#indicators) részt arról, mit jelent mindegyik, és hogyan tarthatod őket mindig láthatóan.

### Éjszakai fény

Az éjszakai fény 4000K-ra melegíti a képernyőt, újra átkapcsolva pedig visszateszi 6500K-ra. Átkapcsolhatod a kapcsolómenüből (`Super + Ctrl + O`) vagy az `omarchy toggle nightlight` paranccsal. Egy hyprsunset nevű program hajtja, amelyet a kapcsoló elindít neked, ha még nem fut.

Alapértelmezés szerint a képernyő érintetlen marad, amíg nem kérsz meleget. Ha inkább azt szeretnéd, hogy az óra szerint váltson, nyisd meg a _Setup > Config > Hyprsunset_ részt, és cseréld le a profilt egy időprofilra:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ezután indítsd el a hyprsunsetet bejelentkezéskor úgy, hogy hozzáadod az `o.launch_on_start("hyprsunset")` sort a `~/.config/hypr/autostart.lua` fájlhoz. A kapcsoló által használt 4000K/6500K pár rögzített, így a _Setup > Config > Hyprsunset_ az a hely is, ahová akkor mész, ha más hőmérsékletet szeretnél.

### Ne zavarj

A `Super + Ctrl + Alt + ,` elnémítja az értesítéseket, és az áthúzott harang jelző a felső sávban ül, amíg be van kapcsolva. Semmi sem vész el: a lenémított értesítéseket visszatartja, a `Super + Shift + Alt + ,` pedig az utolsó néhányat visszateszi a képernyőre. Lásd az [értesítések némítása](12-notices.md#silencing-notifications) részt arról, mi jut át mégis.

### Tétlenség

Amikor abbahagyod a gép használatát, a képernyővédő két és fél perc után elindul, a képernyő pedig öt perc után zárolódik. Az időzítések egy felső szintű `idle` blokkban vannak a `~/.config/omarchy/shell.json` fájlban:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Mindkét szám másodperc, attól a pillanattól számolva, amikor tétlenné váltál, nem egymástól. Így az alapértelmezésekkel a zárolási képernyő öt percnél veszi át az irányítást, függetlenül attól, futott-e a képernyővédő. Mentsd el a fájlt, és a shell azonnal átveszi az új időzítéseket.

Ha a zárolási határidő előtt elveted a képernyővédőt, az aktivitásnak számít, és a függőben lévő zárolás törlődik. Nem záródsz ki azért, mert ránéztél a gépedre.

Ha a tétlenségi zárolást teljesen le akarod állítani, a `Super + Ctrl + I` (vagy az `omarchy toggle idle`) bekapcsolja az ébren maradást, és a kávéscsésze jelző megjelenik a felső sávban. Ezt kell megnyomnod egy hosszú prezentáció vagy egy olyan build előtt, amelyet figyelni akarsz. Nyomd meg újra, hogy visszatérj a normálishoz. Az `omarchy toggle idle status` JSON-ként kiírja az aktuális állapotot, ha szkriptből van rá szükséged.

Ez a zárolásról és a képernyővédőről szól, nem az energiaellátásról. A felfüggesztésnek és a hibernálásnak saját beállítása van a [rendszer alvó állapota](37-system-sleep.md) részben.

### A képernyővédő

Az Omarchy képernyővédője ASCII-művészet, amely véletlenszerű szöveges effekteken fut át, monitoronként egy-egy példányban. Bármelyik billentyű, kattintás, görgetés vagy egérmozgatás bezárja.

Igény szerint elindíthatod a _System > Screensaver_ menüből (`Super + Esc` megnyitja a System menüt), amely akkor is felkényszeríti, ha kikapcsoltad a tétlenségi képernyővédőt. Alapértelmezés szerint nincs saját gyorsbillentyűje.

Az `omarchy toggle screensaver` kapcsolja ki a tétlenségi képernyővédőt, ha inkább egyenesen a munkából mennél a zárolt állapotba.

A logó, amelyet rajzol, a tiéd, megváltoztathatod az _Appearance > Branding > Screensaver_ alatt. Tölts fel egy png-t vagy svg-t, és az Omarchy ASCII-vé alakítja. Lásd az [arculat](42-branding.md) részt.

Azt Terminal Effectsnek hívják, és ez az alapértelmezett, de nem ez az egyetlen. Válaszd a _Medusa_ lehetőséget az _Appearance > Screensaver_ alatt áttetsző medúzákért, amelyek a fény felé úsznak, a témád színeiben. Ha kiválasztasz egyet, azonnal meg is mutatja.

A lista alatti _Install_ hozzáad egyet egy git tárolóból (`omarchy screensaver install <url>`), az _Update_ és a _Remove_ pedig akkor jelenik meg, ha már vannak sajátjaid. Vagy kérd meg az ügynöködet, hogy készítsen egyet a semmiből: kérj repülő kenyérpirítókat, csillagmezőt, vagy bármit, amire szívesen emlékszel, és az omarchy-make-screensaver skill onnan átveszi. Egy más által készített képernyővédő kód, amely a gépeden fut, mint egy [bővítmény](46-shell-plugins.md), ezért olyan emberektől telepíts, akikben megbízol. Olyan gépen, amelynek nincs GPU-ja a rajzoláshoz, mint a legtöbb virtuális gép, az Omarchy a Terminal Effectset mutatja, bármit is választottál.

### A zárolási képernyő

A `Super + Ctrl + L` zárolja a gépet. Ez futtatja a zárolási képernyőt az Omarchy shellből, elsötétíti a kijelzőt, visszaállítja a billentyűzetkiosztást az elsőre, hogy ne rossz ábécében gépeld a jelszavadat, és ha fut nálad, kifelé menet zárolja a 1Passwordöt.

A zárolási képernyő jelszót fogad, és ujjlenyomatot is elfogad, ha már beállítottál egyet. Ezt és a hitelesítés többi módját a [hardveres hitelesítés](38-hardware-authentication.md) tárgyalja.
