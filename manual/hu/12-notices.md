# Értesítések és tájékoztatók

Az alkalmazásoktól és magától az Omarchy-tól érkező értesítések a fókuszban lévő kijelző jobb felső sarkában jelennek meg. A tájékoztatók olyan értesítések, amelyeket gyorsbillentyűvel kérsz le: a dátumot és az időt, az akkumulátor állapotát és az aktuális időjárást.

## Értesítések

Az ugyanattól az alkalmazástól vagy webhelytől érkező értesítések egy pakliba rendeződnek, így egy fecsegős Slack-csatorna nem tolja le a képernyőről a builded hibáját. Vidd a pakli fölé a mutatót, hogy szétnyíljon; amíg olvasol, semmi új nem csúszik be a mutatód alá. Kattints egy kártyára, hogy oda ugorj, ahonnan érkezett. A jobb kattintás, a középső kattintás vagy a ✕ elveti.

A kártyák felkínálják, amit hoznak: _Copy code_ az ellenőrző kódokhoz (ezek kimaradnak a [vágólap-előzményekből](11-unified-clipboard-history.md), és egy perc múlva törlődnek), plusz minden gombot, amit az alkalmazás ad. Az értesítés szövegében lévő hivatkozások kattintásra megnyílnak.

### Értesítési gyorsbillentyűk

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + ,` | A legújabb értesítés elvetése, vagy annak megnyitása, amire mutat, ha felkínálja ezt |
| `Super + Alt + ,` | Csak az utolsó elvetése |
| `Super + Shift + ,` | Az összes elvetése |
| `Super + Shift + Alt + ,` | Az előzmények megnyitása |
| `Super + Ctrl + ,` | Az értesítések vezérlése a billentyűzettel |
| `Super + Ctrl + Alt + ,` | Az értesítések némítása, vagy a némítás megszüntetése |

A `Super + Ctrl + ,` lehetővé teszi, hogy egér nélkül használd az értesítéseket. A legújabb értesítés van kijelölve, a gombjai pedig számozva vannak: nyomj meg egy számot az egyik használatához, a `Return` billentyűt az értesítésre kattintáshoz, a `↑` és `↓` billentyűt az értesítések közötti mozgáshoz, a `Delete` billentyűt az egyik elvetéséhez, az `Esc` billentyűt pedig ahhoz, hogy visszaadd a billentyűzetet. Néhány másodperc tétlenség után magától is elenged.

### Értesítések némítása

A `Super + Ctrl + Alt + ,` elnémítja az értesítéseket (ne zavarjanak üzemmód). Amíg be van kapcsolva, semmi nem ugrik fel, az áthúzott harang jelző pedig ott ül a felső sávban, hogy emlékeztessen, miért lett ilyen csendes az asztal. Az Omarchy menüben is megtalálod a _Trigger > Toggle_ alatt, a többi [kapcsolóval](16-toggles-idle-screensaver.md) együtt.

Háromféle üzenet ilyenkor is átjut: az Omarchy saját visszaigazolásai valamiről, amit az előbb tettél ("Theme changed", "Screenshot saved"), a parancssorból küldött kritikus riasztások és az ellenőrző kódok. Azok a chatalkalmazások, amelyek mindent kritikusnak jelölnek meg, hogy erőszakkal eléd tolakodjanak, nem számítanak ide.

Az értesítések ugyanígy visszamaradnak, amíg egy ablak teljes képernyős azon a kijelzőn, így egy játékot vagy videót semmi nem szakít meg.

De semmi nem vész el. Az utolsó néhányat visszateheted a képernyőre, akár visszamaradtak, akár nem, a `Super + Shift + Alt + ,` kombinációval. Az előzmények egy napig megmaradnak.

## Gyorsbillentyűs tájékoztatók

### Dátum és idő

`Super + Ctrl + Alt + T`

![Egy tájékoztató a nappal, az idővel, a dátummal és a hét számával](images/notice-datetime.webp)

### Időjárás

`Super + Ctrl + Alt + W`

![Egy időjárási tájékoztató az aktuális hőmérséklettel, széllel, páratartalommal és háromnapos előrejelzéssel](images/notice-weather.webp)

A helyet az IP-címed alapján észleli a rendszer, ami általában elég közel van, de nem mindig. Rögzítheted az `omarchy weather location --set Malibu` paranccsal, vagy pontosan is megadhatod koordináták hozzáadásával: `omarchy weather location --set Malibu 34.0259,-118.7798`. Futtasd az `omarchy weather location` parancsot önmagában, hogy lásd, szerinte hol vagy, a `--clear` kapcsolóval pedig visszatérhetsz az automatikus észleléshez.

A mértékegységek (°C vagy °F) a rögzített hely országát követik, amikor van mentett hely, egy keresési javaslat kiválasztása pedig elmenti neked annak országát. A terminálból adj meg egy kétbetűs országkódot: az `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` Melbourne-t °C-ban tartja akkor is, ha a rendszered nyelve US English. Mentett ország nélkül a mértékegységek az időjárás-szolgáltatás által jelentett országot követik, azután a rendszered nyelvét és formátumait.

### Akkumulátor

`Super + Ctrl + Alt + B`

![Egy tájékoztató az akkumulátor százalékos töltöttségével, a teljes töltésig hátralévő idővel és az energiafogyasztással](images/notice-battery.webp)
