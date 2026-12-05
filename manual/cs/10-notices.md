# Oznámení

Oznámení se zobrazují v pravém horním rohu zaměřeného displeje. Pomocí klávesových zkratek pro oznámení se také rychle dostanete k datu a času, stavu baterie a aktuálnímu počasí.

## Oznámení

Oznámení ze stejné aplikace nebo webu se skládají do balíčku, takže upovídaný kanál na Slacku nevytlačí z obrazovky selhání vašeho buildu. Najeďte na balíček, aby se rozvinul do vějíře; zatímco čtete, nic nového vám pod ukazatel nevklouzne. Kliknutím na kartu přejdete tam, odkud pochází, kliknutím pravým tlačítkem, prostředním tlačítkem nebo stisknutím ✕ ji zrušíte.

Karty nabízejí to, co nesou: _Kopírovat kód_ pro ověřovací kódy (neukládají se do [historie schránky](08-unified-clipboard-history.md) a po minutě se vymažou) a všechna tlačítka, která aplikace poskytuje. Odkazy v textu oznámení se otevřou po kliknutí.

`Super + ,` zruší nejnovější oznámení, nebo otevře to, na co ukazuje, když to nabízí, `Super + Alt + ,` zruší pouze to poslední, `Super + Shift + ,` zruší všechna a `Super + Shift + Alt + ,` otevře historii. Chcete-li je používat bez myši, stiskněte `Super + Ctrl + ,`. Vybere se nejnovější oznámení a jeho tlačítka se očíslují: stisknutím čísla jedno použijete, `Enter` na oznámení kliknete, `↑` a `↓` se přesouváte mezi oznámeními, `Delete` jedno zrušíte a `Esc` vrátíte ovládání klávesnici. Po několika sekundách nečinnosti se také samo uvolní.

Ztlumení oznámení je zadrží, kromě vlastních potvrzení systému Omarchy, nouzových upozornění a ověřovacích kódů, o které jste před chvílí požádali. Oznámení se stejným způsobem zadržují, když je na daném displeji okno přes celou obrazovku, takže hra ani video nejsou přerušovány. Posledních několik jich vrátíte na obrazovku, ať už byla zadržena, nebo ne, pomocí `Super + Shift + Alt + ,`. Historie se uchovává jeden den.

## Oznámení na klávesové zkratky

### Datum a čas

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Počasí

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Poloha se určuje z vaší IP adresy, což je obvykle dostatečně přesné, ale ne vždy. Můžete ji upřesnit pomocí `omarchy weather location --set Malibu`, nebo být přesní přidáním souřadnic: `omarchy weather location --set Malibu 34.0259,-118.7798`. Spuštěním `omarchy weather location` samostatně zjistíte, kde si myslí, že se nacházíte, a pomocí `--clear` se vrátíte k automatické detekci.

Jednotky se řídí zemí připnutého místa, když je nějaká uložená, a výběr návrhu z vyhledávání za vás uloží jeho zemi. Z CLI předejte dvoupísmenný kód: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` zachová Melbourne ve °C v relaci `en_US`, i když wttr.in není k dispozici. Bez uložené země se jednotky řídí zemí hlášenou službou wttr.in a poté národním prostředím relace.

### Baterie

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
