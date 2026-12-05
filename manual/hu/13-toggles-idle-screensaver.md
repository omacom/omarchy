# Kapcsolók, tétlenség és a képernyővédő

Sok minden, amit nap mint nap megváltoztatsz, valójában nem beállítás. Olyan mód, amelyet bekapcsolsz egy órára, majd újra kikapcsolsz: éjszakai fény, miközben későig dolgozol, ne zavarjanak mód, miközben prezentálsz, ébren maradás, miközben nézel valamit. Az Omarchy ezeket kapcsolóknak hívja, és mindegyik ugyanúgy működik — egy gyorsbillentyű, egy menüpont és egy parancs, mind ugyanazt a kapcsolót működteti.

### A kapcsolómenü

A `Super + Ctrl + O` közvetlenül megnyitja a _Trigger > Toggle_ menüt, vagy az Omarchy menüből (`Super + Space`) is odajuthatsz. A listában minden olyan kapcsoló, amelyet átbillenthetsz anélkül, hogy azon kellene gondolkodnod, hol él az állapota. Az asztal megjelenését szabályozó kapcsolók mellette, az _Appearance_ alatt találhatók.

Terminálból ugyanazok a kapcsolók az `omarchy toggle <thing>` paranccsal érhetők el. Futtasd önmagában az `omarchy toggle` parancsot az egész csoport megtekintéséhez.

| Kapcsoló | Gyorsbillentyű | Parancs |
| ------ | ------ | ------- |
| Éjszakai fény | — | `omarchy toggle nightlight` |
| Értesítések némítása | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Ébren maradás (nincs tétlenségi zárolás) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Összeomlás rögzítése | — | `omarchy toggle crash-capture` |
| Képernyővédő | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) témaszinkronizálás | — | `omarchy toggle theme sync` |
| Menüsor | `Super + Shift + Space` | `omarchy toggle bar` |
| Teljes képernyős asztal (nincs sáv, nincsenek közök) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animációk, elmosás és árnyékok | — | `omarchy toggle animations` |
| Érintőpad | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Érintőképernyő | — | `omarchy device touchscreen` |
| Felfüggesztés | — | `omarchy toggle suspend` |
| Hibrid GPU | — | `omarchy device gpu hybrid` |

Az érintőpad, az érintőképernyő és a hibrid GPU kapcsolói a _Trigger > Hardware_ (`Super + Ctrl + H`) alatt találhatók a Toggle helyett, mivel csak akkor jelennek meg, ha ténylegesen rendelkezel ilyen hardverrel. Az érintőpad és az érintőképernyő kapcsolói túlélnek egy Hyprland újratöltést — a letiltott eszköz neve egy kis állapotfájlba kerül, amelyet a Hyprland induláskor beolvas, hogy újra letiltsa.

Az _Appearance_ tartalmazza a menüsort és az animációkat, plusz néhány olyan dolgot, amelyek nem `omarchy toggle` parancsok, de ugyanúgy viselkednek: az akkumulátor százalékos töltöttségét a sávban, az alapértelmezett munkaterület-elrendezést, valamint a _Windows_ alatt az ablakközöket (`Super + Shift + Backspace`) és az 1 ablakos négyzetes képarányt (`Super + Ctrl + Backspace`).

Amikor a Hyprlandnek nincs GPU-ja, amellyel rajzolhatna, és helyette a CPU-n renderel (llvmpipe), ahogyan a még nem támogatott GPU-val rendelkező Mac gépeken, a legtöbb virtuális gépben, vagy amikor egy grafikus illesztőprogram nem töltődik be, az Omarchy kikapcsolja az animációkat, az elmosást és az árnyékokat arra a munkamenetre, és erről egyszer értesítéssel tájékoztat. Az _Appearance > Animations On_ visszahozza őket, és az Omarchy erre a későbbi munkamenetekben is emlékezni fog.

Ezek többsége csupán egy jelzőfájl a `~/.local/state/omarchy/toggles/` alatt. Ha egy szkriptben szeretnél elágazni valamelyik alapján, az `omarchy-toggle-enabled` kilépési kódot ad, ahelyett hogy neked kellene keresgélned:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

A jelzők a kikapcsolt állapotról kapták a nevüket — `screensaver-off`, `suspend-off`, `bar-off` —, így a jelenlétük azt jelenti, hogy a funkció le van tiltva.

### Jelzők a sávban

Amikor egy mód be van kapcsolva, egy kis glifa jelenik meg a felső sáv közepén az óra mellett. Ez a jelzők widget, és magában foglalja a képernyőfelvételt, a függőben lévő emlékeztetőket, az éjszakai fényt, a ne zavarjanak módot és az ébren maradást, plusz figyelmeztetéseket, amíg a jelszó nélküli sudo vagy a jelszó nélküli bejelentkezés be van kapcsolva, vagy valaki egy távoli munkamenethez csatlakozik.

Az inaktív jelzők rejtve vannak. Vidd az egérmutatót közvetlenül az aktívak mellé, oda, ahol a rejtettek lennének, és halványan megjelennek, így rákattinthatsz egyre a bekapcsolásához anélkül, hogy ismernéd a gyorsbillentyűjét. Egy aktívra kattintva újra kikapcsolod. Ha inkább mindig mindegyiket látni szeretnéd, állítsd az `alwaysShow` értékét `true`-ra az `omarchy.indicators` bejegyzésben a `~/.config/omarchy/shell.json` fájlban — lásd [a felső sáv](05-the-top-bar.md) leírását a sáv widgetjeinek konfigurálásáról.

### Éjszakai fény

Az éjszakai fény 4000K-re melegíti a képernyőt, és újbóli átkapcsolása visszaállítja 6500K-re. Billentsd át a kapcsolómenüből (`Super + Ctrl + O`) vagy az `omarchy toggle nightlight` paranccsal. A hyprsunset hajtja, amelyet a kapcsoló elindít helyetted, ha még nem fut.

Alapértelmezés szerint a hyprsunset egyáltalán semmit sem tesz a képernyőddel. A `~/.config/hypr/hyprsunset.conf` identitásprofillal érkezik, pontosan azért, hogy a kijelző érintetlen maradjon, amíg meleget nem kérsz. Ha inkább az óra alapján szeretnéd kapcsoltatni, cseréld le egy időprofilra:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ezután indítsd el a hyprsunsetet bejelentkezéskor az `o.launch_on_start("hyprsunset")` hozzáadásával a `~/.config/hypr/autostart.lua` fájlhoz. A kapcsoló által használt 4000K/6500K pár rögzített, így a konfigurációs fájl az a hely, ahová akkor mész, ha más hőmérsékletet szeretnél.

### Ne zavarjanak

A `Super + Ctrl + Alt + ,` elnémítja az értesítéseket. Amíg be van kapcsolva, nem ugranak fel értesítési buborékok, és az áthúzott harang jelző ott ül a sávban, hogy emlékeztessen, miért lett csendes az asztal.

Semmi sem vész el azonban. Az elnémított értesítések visszatarthatók: tedd vissza az utolsó néhányat a képernyőre a `Super + Shift + Alt + ,` billentyűkombinációval. A többit lásd az [értesítések](10-notices.md) fejezetben.

Háromféle üzenet továbbra is átjut: az Omarchy saját megerősítő buborékai valamiért, amit éppen tettél ("Theme changed", "Screenshot saved"), a parancssorból küldött kritikus riasztások és az ellenőrző kódok. Azok a csevegőalkalmazások, amelyek mindent kritikusnak jelölnek, hogy erőszakkal eléd tolakodjanak, nem tartoznak ide.

### Tétlenség

Az Omarchy shell birtokolja a tétlenségi viselkedést, és az időzítések egy legfelső szintű `idle` blokkban vannak a `~/.config/omarchy/shell.json` fájlban:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Mindkét szám másodperc, attól a pillanattól számolva, amikor tétlenné váltál — nem egymástól. Így az alapértelmezésekkel a képernyővédő két és fél perc után megjelenik, és a zárolási képernyő öt percnél átveszi a helyét, függetlenül attól, hogy a képernyővédő futott-e. Mentsd el a fájlt, és a shell azonnal átveszi az új időzítéseket.

Ha a zárolási határidő előtt elveted a képernyővédőt, az tevékenységnek számít, és a függőben lévő zárolás törlődik. Nem zárod ki magad azért, mert rápillantottál a gépedre.

A tétlenségi zárolás teljes leállításához a `Super + Ctrl + I` — vagy az `omarchy toggle idle` — bekapcsolja az ébren maradást, és a kávéscsésze jelző megjelenik a sávban. Ez az, amit egy hosszú prezentáció vagy egy figyelni kívánt build előtt meg kell nyomnod. Nyomd meg újra a normál állapotba való visszatéréshez. Az `omarchy toggle idle status` JSON-ként kiírja az aktuális állapotot, ha szkriptből van rá szükséged.

Ez a zárolásról és a képernyővédőről szól, nem az energiagazdálkodásról. A felfüggesztésnek és a hibernálásnak saját beállítása van a [rendszeralvás](36-system-sleep.md) fejezetben.

### A képernyővédő

Az Omarchy képernyővédője véletlenszerű szövegeffektusokon átfutó ASCII art, monitoronként egy példányban. Bármely billentyű vagy egérmozgás kilép belőle.

Igény szerint elindíthatod a _System > Screensaver_ (`Super + Esc`) menüből, amely akkor is felkényszeríti, ha kikapcsoltad a tétlenségi képernyővédőt. Alapértelmezés szerint nincs gyorsbillentyű hozzárendelve.

Az `omarchy toggle screensaver` kapcsolja ki a tétlenségit, ha inkább egyenesen a munkából a zárolt állapotba szeretnél jutni. Bármely billentyű, kattintás, görgetés vagy egérmozgás bezárja.

Az általa rajzolt logó a tiéd, megváltoztathatod az _Appearance > Branding > Screensaver_ alatt. Tölts fel egy png-t vagy svg-t, és az Omarchy ASCII-vé alakítja. Lásd az [arculat](41-branding.md) fejezetet.

### A zárolási képernyő

A `Super + Ctrl + L` zárolja a gépet. Ez futtatja az Omarchy shell zárolási képernyőjét, elsötétíti a kijelzőt, visszaállítja a billentyűzetkiosztást az elsőre, hogy ne rossz ábécében gépeld a jelszavadat, és — ha fut nálad — kilépéskor zárolja a 1Passwordöt.

A zárolási képernyő jelszót fogad, és ujjlenyomatot is fogadni fog, amint beállítottál egyet. Ezt és a hitelesítés egyéb módjait a [hardveres hitelesítés](37-hardware-authentication.md) fejezet tárgyalja.
