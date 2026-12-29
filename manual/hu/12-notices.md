# Értesítések és tájékoztatók

Az alkalmazásoktól és magától az Omarchytól érkező értesítések a fókuszban lévő kijelző jobb felső sarkában jelennek meg, hacsak a témád máshová nem helyezi őket. A tájékoztatók olyan értesítések, amelyeket te kérsz le egy gyorsbillentyűvel: a dátum és az idő, az akkumulátor állapota és az aktuális időjárás.

## Értesítések

Az ugyanattól az alkalmazástól vagy webhelytől érkező értesítések egy pakliba rendeződnek, így egy fecsegős Slack-csatorna nem tolja le a képernyőről a builded hibáját. Vidd az egeret egy pakli fölé, hogy szétterüljön; olvasás közben semmi új nem csúszik be a mutatód alá. Kattints egy kártyára, hogy oda ugorj, ahonnan érkezett. Jobb kattintással, középső kattintással vagy a ✕ megnyomásával elvetheted.

A kártyák azt kínálják, amit hordoznak: _Kód másolása_ lehetőséget az ellenőrző kódokhoz (ezek kimaradnak a [vágólap-előzményekből](11-unified-clipboard-history.md), és egy perc után törlődnek), valamint minden gombot, amit az alkalmazás biztosít. Az értesítés szövegében lévő hivatkozások kattintásra megnyílnak.

### Értesítési gyorsbillentyűk

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + ,` | A legújabb értesítés elvetése, vagy annak megnyitása, amire mutat, ha felkínálja ezt |
| `Super + Alt + ,` | Csak az utolsó elvetése |
| `Super + Shift + ,` | Mind elvetése |
| `Super + Shift + Alt + ,` | Az előzmények megnyitása |
| `Super + Ctrl + ,` | Az értesítések kezelése a billentyűzettel |
| `Super + Ctrl + Alt + ,` | Az értesítések némítása, vagy a némítás megszüntetése |

A `Super + Ctrl + ,` lehetővé teszi, hogy egér nélkül használd az értesítéseket. A legújabb értesítés lesz kiválasztva, a gombjai pedig számozva jelennek meg: nyomj meg egy számot az egyik használatához, a `Return` billentyűt az értesítésre kattintáshoz, a `↑` és `↓` billentyűt az értesítések közötti mozgáshoz, a `Delete` billentyűt az egyik elvetéséhez, az `Esc` billentyűt pedig ahhoz, hogy visszaadd a billentyűzetet. Néhány tétlen másodperc után magától is elenged.

### Értesítések némítása

A `Super + Ctrl + Alt + ,` elnémítja az értesítéseket (ne zavarjanak mód). Amíg be van kapcsolva, semmi nem ugrik fel, és az áthúzott harang jelzője ott ül a felső sávban, hogy emlékeztessen, miért lett csendes az asztal. Az Omarchy menüben a _Trigger > Toggle_ alatt is megtalálod, a többi [kapcsolóval](16-toggles-idle-screensaver.md) együtt.

Háromféle üzenet azért átjut: az Omarchy saját visszaigazolásai olyasmiről, amit épp most tettél ("Téma megváltoztatva", "Képernyőkép elmentve"), a parancssorból küldött kritikus riasztások és az ellenőrző kódok. Azok a csevegőalkalmazások, amelyek mindent kritikusnak jelölnek, hogy erőszakkal eléd tolakodjanak, nem felelnek meg ennek.

Az értesítések ugyanígy vissza vannak tartva, amíg egy ablak teljes képernyős azon a kijelzőn, így egy játékot vagy videót nem szakítanak félbe.

Semmi nem vész el azonban. Tedd vissza a képernyőre az utolsó néhányat, akár vissza voltak tartva, akár nem, a `Super + Shift + Alt + ,` billentyűkombinációval. Az előzmények egy napig megmaradnak.

## Gyorsbillentyűs tájékoztatók

### Dátum és idő

`Super + Ctrl + Alt + T`

![Egy tájékoztató, amely a napot, az időt, a dátumot és a hét számát mutatja](images/notice-datetime.webp)

### Időjárás

`Super + Ctrl + Alt + W`

![Egy időjárási tájékoztató az aktuális hőmérséklettel, széllel, páratartalommal és háromnapos előrejelzéssel](images/notice-weather.webp)

A tartózkodási helyet az IP-címed alapján észleli a rendszer, ami általában elég pontos, de nem mindig. Rögzítheted a `omarchy weather location --set Malibu` paranccsal, vagy pontos lehetsz koordináták megadásával: `omarchy weather location --set Malibu 34.0259,-118.7798`. Futtasd a `omarchy weather location` parancsot önmagában, hogy lásd, szerinte hol vagy, a `--clear` kapcsolóval pedig visszatérhetsz az automatikus észleléshez.

A mértékegységek (°C vagy °F) a rögzített hely országát követik, ha van elmentett hely, és egy keresési javaslat kiválasztása elmenti neked annak országát is. A terminálból adj meg egy kétbetűs országkódot: a `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` Melbourne-t °C-ban tartja akkor is, ha a rendszered nyelve amerikai angol. Elmentett ország nélkül a mértékegységek az időjárás-szolgáltatás által jelentett országot követik, aztán a rendszered nyelvét és formátumait.

### Akkumulátor

`Super + Ctrl + Alt + B`

![Egy tájékoztató, amely az akkumulátor töltöttségi százalékát, a teljes töltésig hátralévő időt és az energiafelvételt mutatja](images/notice-battery.webp)
