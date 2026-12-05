# Jelzések

Az értesítések a fókuszban lévő kijelző jobb felső sarkában jelennek meg. A gyorsbillentyűs jelzésekkel gyorsan elérheted a dátumot és az időt, az akkumulátor állapotát és az aktuális időjárást is.

## Értesítések

Az ugyanattól az alkalmazástól vagy webhelytől érkező értesítések egy pakliba rendeződnek, így egy fecsegős Slack-csatorna nem tolja le a képernyőről a builded hibáját. Vidd az egeret egy pakli fölé a szétterítéséhez; amíg olvasol, semmi új nem csúszik be a mutatód alá. Kattints egy kártyára, hogy oda ugorj, ahonnan érkezett, az elvetéséhez pedig kattints jobb gombbal, középső gombbal, vagy kattints a ✕ gombra.

A kártyák azt kínálják, amit hordoznak: _Kód másolása_ az ellenőrző kódokhoz (ezek nem kerülnek be a [vágólap-előzményekbe](08-unified-clipboard-history.md), és egy perc múlva törlődnek), valamint minden gombot, amelyet az alkalmazás biztosít. Az értesítés szövegében lévő hivatkozások kattintásra megnyílnak.

A `Super + ,` elveti a legújabb értesítést, vagy megnyitja azt, amire mutat, ha felkínálja azt, a `Super + Alt + ,` csak az utolsót veti el, a `Super + Shift + ,` mindet elveti, a `Super + Shift + Alt + ,` pedig megnyitja az előzményeket. Egér nélküli használatukhoz nyomd meg a `Super + Ctrl + ,` billentyűkombinációt. A legújabb értesítés lesz kijelölve, a gombjai pedig megszámozva: nyomj meg egy számot az egyik használatához, az `Enter` billentyűt az értesítésre kattintáshoz, a `↑` és `↓` billentyűt az értesítések közötti mozgáshoz, a `Delete` billentyűt az egyik elvetéséhez, az `Esc` billentyűt pedig a billentyűzet visszaadásához. Néhány másodpercnyi tétlenség után magától is elenged.

Az értesítések némítása visszatartja őket, kivéve az Omarchy saját megerősítéseit, a vészjelzéseket és az ellenőrző kódokat, amelyeket egy pillanattal korábban kértél. Az értesítések ugyanígy visszatartásra kerülnek, amíg egy ablak teljes képernyős azon a kijelzőn, így egy játékot vagy egy videót nem szakítanak félbe. A `Super + Shift + Alt + ,` billentyűkombinációval tedd vissza az utolsó néhányat a képernyőre, akár visszatartották őket, akár nem. Az előzmények egy napig maradnak meg.

## Gyorsbillentyűs jelzések

### Dátum és idő

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Időjárás

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

A helyet az IP-címed alapján észleli a rendszer, ami általában elég pontos, de nem mindig. Pontosíthatod az `omarchy weather location --set Malibu` paranccsal, vagy megadhatod egészen pontosan koordináták hozzáadásával: `omarchy weather location --set Malibu 34.0259,-118.7798`. Futtasd önmagában az `omarchy weather location` parancsot, hogy lásd, szerinte hol vagy, a `--clear` kapcsolóval pedig visszatérhetsz az automatikus észleléshez.

A mértékegységek a rögzített hely országát követik, ha van mentett ország, és egy keresési javaslat kiválasztása elmenti neked annak országát. A CLI-ből adj meg egy kétbetűs kódot: az `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` parancs °C-ban tartja Melbourne-t egy `en_US` munkamenetben akkor is, ha a wttr.in nem érhető el. Mentett ország nélkül a mértékegységek a wttr.in által jelentett országot, majd a munkamenet területi beállítását követik.

### Akkumulátor

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
