# Jelzések

Az értesítések a fókuszban lévő kijelző jobb felső sarkában jelennek meg. A dátumot és az időt, az akkumulátor állapotát és az aktuális időjárást is gyorsan megnézheted a gyorsbillentyűs jelzésekkel.

## Értesítések

Az ugyanattól az alkalmazástól vagy webhelytől érkező értesítések egy csomagba rendeződnek, így egy bőbeszédű Slack-csatorna nem tolja le a képernyőről a build hibáját. Vidd az egérmutatót egy csomag fölé, hogy szétterüljön; amíg olvasol, semmi új nem csúszik be a mutatód alá. Kattints egy kártyára, hogy oda ugorj, ahonnan érkezett, a bezáráshoz pedig kattints jobb gombbal, középső gombbal, vagy használd a ✕ gombot.

A kártyák azt kínálják, amit hordoznak: _Copy code_ lehetőséget az ellenőrző kódokhoz (ezek nem kerülnek be a [vágólap-előzményekbe](08-unified-clipboard-history.md), és egy perc után törlődnek), valamint minden olyan gombot, amelyet az alkalmazás biztosít. Az értesítés szövegében lévő linkek kattintásra megnyílnak.

A `Super + ,` bezárja a legújabb értesítést, vagy megnyitja, amire mutat, ha kínál ilyet, a `Super + Alt + ,` csak az utolsót zárja be, a `Super + Shift + ,` mindet bezárja, a `Super + Shift + Alt + ,` pedig megnyitja az előzményeket. Egér nélküli használatukhoz nyomd meg a `Super + Ctrl + ,` billentyűkombinációt. A legújabb értesítés lesz kiválasztva, a gombjai pedig számozva jelennek meg: nyomj meg egy számot az egyik használatához, az `Enter` billentyűt az értesítésre kattintáshoz, a `↑` és `↓` billentyűt az értesítések közötti mozgáshoz, a `Delete` billentyűt az egyik bezárásához, az `Esc` billentyűt pedig a billentyűzet visszaadásához. Néhány másodpercnyi tétlenség után magától is elenged.

Az értesítések elnémítása visszatartja őket, kivéve az Omarchy saját megerősítéseit, a vészjelzéseket és az ellenőrző kódokat, amelyeket egy pillanattal ezelőtt kértél. Az utolsó néhányat — visszatartottakat és nem visszatartottakat egyaránt — a `Super + Shift + Alt + ,` billentyűkombinációval teheted vissza a képernyőre. Az előzmények egy napig maradnak meg.

## Gyorsbillentyűs jelzések

### Dátum és idő

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Időjárás

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

A helyet az IP-címed alapján érzékeli a rendszer, ami általában elég pontos, de nem mindig. Rögzítheted az `omarchy weather location --set Malibu` paranccsal, vagy pontos lehetsz koordináták hozzáadásával: `omarchy weather location --set Malibu 34.0259,-118.7798`. Futtasd az `omarchy weather location` parancsot önmagában, hogy lásd, szerinte hol vagy, a `--clear` kapcsolóval pedig visszatérhetsz az automatikus érzékeléshez.

A mértékegységek a rögzített hely országát követik, ha van mentett ország, egy keresési javaslat kiválasztása pedig elmenti annak országát helyetted. A CLI-ből kétbetűs kódot adj meg: az `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` parancs °C-ban tartja Melbourne-t egy `en_US` munkamenetben akkor is, ha a wttr.in nem érhető el. Mentett ország nélkül a mértékegységek a wttr.in által jelentett országot követik, majd a munkamenet területi beállítását.

### Akkumulátor

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
