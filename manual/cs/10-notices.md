# Oznámení

Oznámení se objevují v pravém horním rohu zaměřeného displeje. Pomocí oznamovacích klávesových zkratek se také rychle dostanete k datu a času, stavu baterie a aktuálnímu počasí.

## Notifikace

Notifikace ze stejné aplikace nebo webu se skládají do balíčku, takže ukecaný kanál na Slacku neodstrčí z obrazovky informaci o selhání buildu. Najetím myší na balíček ho rozložíte do vějíře; zatímco čtete, nic nového se vám pod kurzor nezasune. Kliknutím na kartu přejdete tam, odkud pochází, kliknutím pravým tlačítkem, prostředním tlačítkem nebo stisknutím ✕ ji zavřete.

Karty nabízejí to, co nesou: _Zkopírovat kód_ u ověřovacích kódů (uchovávaných mimo [historii schránky](08-unified-clipboard-history.md) a po minutě vymazaných) plus všechna tlačítka, která aplikace poskytuje. Odkazy v textu notifikace se po kliknutí otevřou.

`Super + ,` zavře nejnovější notifikaci, nebo otevře to, na co ukazuje, když to nabízí, `Super + Alt + ,` zavře pouze tu poslední, `Super + Shift + ,` zavře všechny a `Super + Shift + Alt + ,` otevře historii. Chcete-li je používat bez myši, stiskněte `Super + Ctrl + ,`. Vybere se nejnovější notifikace a její tlačítka se očíslují: stisknutím čísla jedno použijete, klávesou `Enter` na notifikaci kliknete, klávesami `↑` a `↓` se přesouváte mezi notifikacemi, klávesou `Delete` jednu zavřete a klávesou `Esc` klávesnici opět uvolníte. Po několika sekundách nečinnosti se uvolní i sama.

Ztlumení notifikací je pozdrží, s výjimkou vlastních potvrzení Omarchy, nouzových upozornění a ověřovacích kódů, které jste si před chvílí vyžádali. Posledních několik jich vrátíte na obrazovku, ať už pozdržených, nebo ne, pomocí `Super + Shift + Alt + ,`. Historie se uchovává jeden den.

## Oznámení klávesových zkratek

### Datum a čas

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Počasí

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Poloha se zjišťuje z vaší IP adresy, což obvykle stačí, ale ne vždy. Můžete ji upřesnit pomocí `omarchy weather location --set Malibu`, nebo být přesní přidáním souřadnic: `omarchy weather location --set Malibu 34.0259,-118.7798`. Samotné spuštění `omarchy weather location` ukáže, kde si myslí, že jste, a `--clear` vrátí zpět automatické zjišťování.

Jednotky se řídí zemí připnutého místa, pokud je nějaká uložená, a výběr návrhu z vyhledávání vám jeho zemi uloží. Z CLI předejte dvoupísmenný kód: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ponechá Melbourne ve °C v relaci `en_US`, i když je wttr.in nedostupný. Bez uložené země se jednotky řídí zemí hlášenou službou wttr.in a poté národním prostředím relace.

### Baterie

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
