# Kapcsolók, tétlenség és a képernyővédő

Sok minden, amit nap mint nap állítasz, valójában nem beállítás. Egy mód, amit bekapcsolsz egy órára, aztán megint kikapcsolsz: éjszakai fény, amikor későig dolgozol, Ne zavarjanak mód, amikor prezentálsz, ébren maradás, amikor épp nézel valamit. Az Omarchy ezeket kapcsolóknak hívja, és mindegyik ugyanúgy működik: egy gyorsbillentyű, egy menübejegyzés és egy parancs, mind ugyanazt a kapcsolót nyomja meg.

Ez a fejezet azt is tárgyalja, mi történik, amikor otthagyod a gépet: a képernyővédőt, a tétlenségi zárolást és a zárolási képernyőt.

### A kapcsolómenü

A `Super + Ctrl + O` közvetlenül megnyitja a _Trigger > Toggle_ részt, vagy odasétálhatsz az Omarchy menüből (`Super + Space`). Az asztal megjelenésére vonatkozó kapcsolók mellette ülnek, az _Appearance_ alatt.

A terminálból ugyanazok a kapcsolók az `omarchy toggle <thing>` formában érhetők el. Futtasd az `omarchy toggle` parancsot önmagában, hogy lásd az egész csoportot.

| Kapcsoló | Gyorsbillentyű | Parancs |
| ------ | ------ | ------- |
| Éjszakai fény | — | `omarchy toggle nightlight` |
| Értesítések némítása | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ébren maradás (nincs tétlenségi zárolás) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Összeomlásrögzítés | — | `omarchy toggle crash-capture` |
| Képernyővédő | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) témaszinkronizálás | — | `omarchy toggle theme sync` |
| Felső sáv | `Super + Shift + Space` | `omarchy toggle bar` |
| Teljes képernyős asztal (nincs sáv, nincsenek hézagok) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animációk, elmosás és árnyékok | — | `omarchy toggle animations` |
| Érintőpad | `Touchpad Toggle` billentyű | `omarchy device touchpad` |
| Érintőképernyő | — | `omarchy device touchscreen` |
| Felfüggesztés | — | `omarchy toggle suspend` |
| Hibrid GPU | — | `omarchy device gpu hybrid` |

Az érintőpad, az érintőképernyő és a hibrid GPU kapcsolói a _Trigger > Hardware_ alatt találhatók (`Super + Ctrl + H`), nem a Toggle alatt, mivel csak akkor jelennek meg, ha ténylegesen van ilyen hardvered. A kikapcsolt érintőpad vagy érintőképernyő újraindítás után is kikapcsolva marad.

Az _Appearance_ alatt található a felső sáv (a _Menu Bar_ alatt) és az animációk, plusz néhány dolog, ami nem `omarchy toggle` parancs, de ugyanúgy viselkedik: az akkumulátor százalékos kijelzése a felső sávban, az alapértelmezett munkaterület-elrendezés, és a _Windows_ alatt az ablakok közötti hézagok (`Super + Shift + Backspace`) és az 1 ablakos négyzetes képarány (`Super + Ctrl + Backspace`).

Amikor az asztalnak nincs GPU-ja, amivel rajzolhatna, és helyette a CPU-val kell rajzolnia, ahogy a még nem támogatott GPU-val rendelkező Mac gépeken, a legtöbb virtuális gépen, vagy amikor egy grafikus illesztőprogram nem töltődik be, az Omarchy arra a munkamenetre kikapcsolja az animációkat, az elmosást és az árnyékokat, és erről egyszer értesítéssel szól. Az _Appearance > Animations On_ visszahozza őket, és az Omarchy ezt a későbbi munkamenetekre is megjegyzi.

Ha egy kapcsolót szkriptből akarsz ellenőrizni, használd az `omarchy toggle enabled` parancsot, amely a kilépési kódjával válaszol:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

A legtöbb kapcsoló egy jelzőfájl a `~/.local/state/omarchy/toggles/` alatt. A jelzők a kikapcsolt állapotról vannak elnevezve (`screensaver-off`, `suspend-off`, `bar-off`), így a jelenlétük azt jelenti, hogy a funkció le van tiltva.

### Jelzők a felső sávban

Amikor egy mód be van kapcsolva, egy kis jel jelenik meg a felső sáv közepén, az óra mellett. Kattints rá, hogy a módot újra kikapcsold. Lásd a [jelzők](09-the-top-bar.md#indicators) részt arról, mit jelent mindegyik, és hogyan tarthatod őket mindig láthatóan.

### Éjszakai fény

Az éjszakai fény 4000K-re melegíti a képernyőt, újbóli átkapcsolása pedig visszaállítja 6500K-re. A kapcsolómenüből (`Super + Ctrl + O`) vagy az `omarchy toggle nightlight` paranccsal kapcsolhatod. Egy hyprsunset nevű program hajtja, amelyet a kapcsoló elindít neked, ha még nem fut.

Alapértelmezés szerint a képernyő érintetlen marad, amíg nem kérsz meleget. Ha inkább azt szeretnéd, hogy az óra szerint kapcsoljon, nyisd meg a _Setup > Config > Hyprsunset_ részt, és cseréld le a profilt egy időprofilra:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ezután indítsd el a hyprsunsetet bejelentkezéskor azzal, hogy hozzáadod az `o.launch_on_start("hyprsunset")` sort a `~/.config/hypr/autostart.lua` fájlhoz. A kapcsoló által használt 4000K/6500K pár rögzített, így a _Setup > Config > Hyprsunset_ az a hely is, ahová akkor mész, ha más hőmérsékletet szeretnél.

### Ne zavarjanak

A `Super + Ctrl + Alt + ,` elnémítja az értesítéseket, és amíg be van kapcsolva, az áthúzott harang jelzője ott ül a felső sávban. Semmi sem vész el: a lenémított értesítések vissza vannak tartva, és a `Super + Shift + Alt + ,` az utolsó néhányat visszateszi a képernyőre. Lásd az [értesítések némítása](12-notices.md#silencing-notifications) részt arról, mi jut át mégis.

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

Mindkét szám másodperc, és attól a pillanattól számítódik, amikor tétlenné váltál, nem egymástól. Így az alapértelmezésekkel a zárolási képernyő öt percnél veszi át az irányítást, függetlenül attól, hogy futott-e a képernyővédő vagy sem. Mentsd el a fájlt, és a shell azonnal átveszi az új időzítéseket.

Ha a zárolási határidő előtt elveted a képernyővédőt, az aktivitásnak számít, és a függőben lévő zárolás törlődik. Nem záródsz ki azért, mert ránéztél a gépedre.

A tétlenségi zárolás teljes leállításához a `Super + Ctrl + I` (vagy az `omarchy toggle idle`) bekapcsolja az ébren maradást, és a kávéscsésze jelzője megjelenik a felső sávban. Ezt kell megnyomnod egy hosszú prezentáció vagy egy olyan build előtt, amelyet végig akarsz nézni. Nyomd meg újra, hogy visszatérj a normál működéshez. Az `omarchy toggle idle status` JSON-ként írja ki az aktuális állapotot, ha szkriptből van rá szükséged.

Ez a zárolásról és a képernyővédőről szól, nem az energiagazdálkodásról. A felfüggesztésnek és a hibernálásnak saját beállítása van a [rendszer alvása](37-system-sleep.md) részben.

### A képernyővédő

Az Omarchy képernyővédője ASCII-művészet, amely véletlenszerű szöveges effekteken fut keresztül, monitoronként egy példányban. Bármelyik billentyű, kattintás, görgetés vagy egérmozgatás bezárja.

Igény szerint elindíthatod a _System > Screensaver_ helyről (`Super + Esc` nyitja meg a System menüt), amely akkor is erővel felhozza, ha kikapcsoltad a tétlenségi képernyővédőt. Alapértelmezés szerint nincs saját gyorsbillentyűje.

Az `omarchy toggle screensaver` kapcsolja ki a tétlenségit, ha inkább közvetlenül a munkából mennél a zárolt állapotba.

Az általa rajzolt logót megváltoztathatod az _Appearance > Branding > Screensaver_ alatt. Tölts fel egy png-t vagy svg-t, és az Omarchy ASCII-vé alakítja. Lásd a [márkajelzés](42-branding.md) részt.

Azt Terminal Effectsnek hívják, és az az alapértelmezett, de nem az az egyetlen. Válaszd a _Medusa_ lehetőséget az _Appearance > Screensaver_ alatt az áttetsző medúzákhoz, amelyek a fény felé úsznak, a témád színeiben. Ha kiválasztasz egyet, azonnal meg is mutatja.

A lista alatti _Install_ egy git-tárházból ad hozzá egyet (`omarchy screensaver install <url>`), az _Update_ és a _Remove_ pedig akkor jelenik meg, ha már van sajátod. Vagy készíttess egyet az agenteddel a semmiből: kérj repülő kenyérpirítókat, csillagmezőt, vagy bármit, amire szívesen emlékszel, és az omarchy-make-screensaver skill onnan átveszi. A más által készített képernyővédő kód, amely a gépeden fut, mint egy [plugin](46-shell-plugins.md), ezért csak olyan emberektől telepíts, akikben megbízol. Olyan gépen, amelynek nincs GPU-ja, amivel rajzolhatna, mint a legtöbb virtuális gép, az Omarchy a Terminal Effectset mutatja, bármit is választottál.

### A zárolási képernyő

A `Super + Ctrl + L` zárolja a gépet. Ez elindítja az Omarchy shell zárolási képernyőjét, elsötétíti a kijelzőt, visszaállítja a billentyűzetkiosztást az elsőre, hogy ne rossz ábécében gépeld be a jelszavadat, és ha fut nálad, kilépéskor zárolja a 1Passwordot is.

A zárolási képernyő jelszót fogad, és ujjlenyomatot is fogad majd, amint beállítottál egyet. Ezt és a többi hitelesítési módot a [hardveres hitelesítés](38-hardware-authentication.md) tárgyalja.

Az `omarchy lock screen layout` választja ki, hogyan nézzen ki: `field` csak a jelszómezőhöz, `clock` egy nagy órához fölötte, `corner` egy kis órához a sarokban, vagy `splash` ugyanahhoz a képernyőhöz, amely feloldja a meghajtódat. Az `omarchy lock screen blur off` élesen hagyja a háttérképet, az `omarchy-shell lock preview` pedig zárolás nélkül mutatja meg az eredményt. Egyes témák saját zárolási képernyőt hoznak, és a tiéd visszajön, amikor a következő témára váltasz. Ha másik megjelenést választasz fölé, az `omarchy lock screen layout theme` visszamegy a témáéhoz.
