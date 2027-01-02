# Oznámení a upozornění

Oznámení z aplikací i od samotného Omarchy se zobrazují v pravém horním rohu zaměřeného displeje, pokud je vaše téma neumisťuje jinam. Upozornění jsou oznámení, která si sami vyžádáte klávesovou zkratkou: datum a čas, stav baterie a aktuální počasí.

## Oznámení

Oznámení ze stejné aplikace nebo webu se skládají do balíčku, takže upovídaný kanál ve Slacku neodstrčí z obrazovky vaše selhání buildu. Najetím na balíček ho rozložíte do vějíře; zatímco čtete, nic nového vám pod ukazatel nevklouzne. Kliknutím na kartu přejdete tam, odkud přišla. Zavřete ji kliknutím pravým tlačítkem, kliknutím prostředním tlačítkem nebo stisknutím ✕.

Karty nabízejí to, co nesou: _Zkopírovat kód_ u ověřovacích kódů (neukládají se do [historie schránky](11-unified-clipboard-history.md) a po minutě se vymažou) a všechna tlačítka, která aplikace poskytne. Odkazy v textu oznámení se otevřou po kliknutí.

### Klávesové zkratky pro oznámení

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + ,` | Zavřít nejnovější oznámení, nebo otevřít to, na co odkazuje, pokud takovou možnost nabízí |
| `Super + Alt + ,` | Zavřít jen to poslední |
| `Super + Shift + ,` | Zavřít je všechna |
| `Super + Shift + Alt + ,` | Otevřít historii |
| `Super + Ctrl + ,` | Ovládat oznámení klávesnicí |
| `Super + Ctrl + Alt + ,` | Ztlumit oznámení, nebo ztlumení zrušit |

`Super + Ctrl + ,` vám umožní používat oznámení bez myši. Vybere se nejnovější oznámení a jeho tlačítka se očíslují: stisknutím čísla některé použijete, pomocí `Return` na oznámení kliknete, pomocí `↑` a `↓` se přesouváte mezi oznámeními, pomocí `Delete` některé zavřete a pomocí `Esc` klávesnici uvolníte. Po několika sekundách nečinnosti se také samo uvolní.

### Ztlumení oznámení

`Super + Ctrl + Alt + ,` ztlumí oznámení (nerušit). Dokud je zapnuté, nic nevyskakuje a přeškrtnutý zvonek v horní liště vám připomíná, proč je na ploše takové ticho. Najdete ho také v nabídce Omarchy pod _Trigger > Toggle_, spolu s dalšími [přepínači](16-toggles-idle-screensaver.md).

Tři druhy zpráv přesto projdou: vlastní potvrzení Omarchy o něčem, co jste právě udělali ("Theme changed", "Screenshot saved"), kritická upozornění odeslaná z příkazového řádku a ověřovací kódy. Chatovací aplikace, které označují všechno jako kritické, aby se vám vnutily do popředí, na to nemají nárok.

Stejným způsobem se oznámení zadržují, když je na daném displeji okno přes celou obrazovku, takže hru ani video nic nepřeruší.

Nic se ale neztratí. Posledních několik jich vrátíte na obrazovku, ať už byla zadržená, nebo ne, pomocí `Super + Shift + Alt + ,`. Historie se uchovává jeden den.

## Upozornění vyvolaná klávesovou zkratkou

### Datum a čas

`Super + Ctrl + Alt + T`

![Upozornění zobrazující den, čas, datum a číslo týdne](images/notice-datetime.webp)

### Počasí

`Super + Ctrl + Alt + W`

![Upozornění o počasí s aktuální teplotou, větrem, vlhkostí a třídenní předpovědí](images/notice-weather.webp)

Polohu určuje vaše IP adresa, což obvykle stačí, ale ne vždy. Můžete ji upřesnit příkazem `omarchy weather location --set Malibu`, nebo být přesní přidáním souřadnic: `omarchy weather location --set Malibu 34.0259,-118.7798`. Spuštěním samotného `omarchy weather location` zjistíte, kde si myslí, že jste, a pomocí `--clear` se vrátíte k automatickému určování.

Jednotky (°C nebo °F) se řídí zemí přiřazeného místa, pokud je nějaké uložené, a výběr návrhu z vyhledávání jeho zemi uloží za vás. Z terminálu předejte dvoupísmenný kód země: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ponechá Melbourne ve °C, i když je jazykem vašeho systému americká angličtina. Bez uložené země se jednotky řídí zemí, kterou nahlásí služba počasí, a poté jazykem a formáty vašeho systému.

### Baterie

`Super + Ctrl + Alt + B`

![Upozornění zobrazující procento baterie, čas do plného nabití a odběr energie](images/notice-battery.webp)
