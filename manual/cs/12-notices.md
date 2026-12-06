# Oznámení a upozornění

Oznámení z aplikací a ze samotného Omarchy přistávají v pravém horním rohu zaměřeného displeje. Upozornění jsou oznámení, o která si řeknete klávesovou zkratkou: datum a čas, stav baterie a aktuální počasí.

## Oznámení

Oznámení ze stejné aplikace nebo webu se skládají do balíčku, takže upovídaný kanál na Slacku nevytlačí z obrazovky vaše selhání buildu. Když na balíček najedete, rozloží se do vějíře; zatímco čtete, nic nového vám pod ukazatel nevklouzne. Kliknutím na kartu skočíte tam, odkud přišla. Zavřete ji kliknutím pravým tlačítkem, prostředním tlačítkem nebo stisknutím ✕.

Karty nabízejí to, co nesou: _Kopírovat kód_ u ověřovacích kódů (neukládají se do [historie schránky](11-unified-clipboard-history.md) a po minutě se mažou) a k tomu všechna tlačítka, která aplikace poskytne. Odkazy v textu oznámení se po kliknutí otevřou.

### Klávesové zkratky oznámení

| Klávesová zkratka | Funkce |
| --- | --- |
| `Super + ,` | Zrušit nejnovější oznámení, nebo otevřít to, na co odkazuje, když to nabízí |
| `Super + Alt + ,` | Zrušit jen to poslední |
| `Super + Shift + ,` | Zrušit všechna |
| `Super + Shift + Alt + ,` | Otevřít historii |
| `Super + Ctrl + ,` | Ovládat oznámení klávesnicí |
| `Super + Ctrl + Alt + ,` | Ztišit oznámení, nebo ztišení zrušit |

`Super + Ctrl + ,` vám umožní používat oznámení bez myši. Nejnovější oznámení je vybrané a jeho tlačítka jsou očíslovaná: stisknutím čísla některé použijete, `Return` kliknete na oznámení, `↑` a `↓` se přesouváte mezi oznámeními, `Delete` některé zrušíte a `Esc` vrátíte klávesnici zpět. Po několika sekundách nečinnosti se také samo pustí.

### Ztišení oznámení

`Super + Ctrl + Alt + ,` ztiší oznámení (nerušit). Dokud je zapnuté, nic nevyskakuje a v horní liště sedí přeškrtnutý indikátor zvonku, aby vám připomínal, proč desktop ztichl. Je také v nabídce Omarchy pod _Trigger > Toggle_ spolu s ostatními [přepínači](16-toggles-idle-screensaver.md).

Tři druhy zpráv přesto projdou: vlastní potvrzení Omarchy o něčem, co jste právě udělali („Motiv změněn“, „Snímek obrazovky uložen“), kritická upozornění odeslaná z příkazového řádku a ověřovací kódy. Chatovací aplikace, které označují všechno jako kritické, aby si vynutily cestu před vás, se nepočítají.

Oznámení se stejným způsobem zadržují, když je okno na daném displeji přes celou obrazovku, takže hru ani video nic nepřeruší.

Nic se ale neztratí. Posledních pár jich vrátíte na obrazovku, ať už byla zadržena, nebo ne, pomocí `Super + Shift + Alt + ,`. Historie se uchovává jeden den.

## Upozornění na klávesovou zkratku

### Datum a čas

`Super + Ctrl + Alt + T`

![Upozornění zobrazující den, čas, datum a číslo týdne](images/notice-datetime.webp)

### Počasí

`Super + Ctrl + Alt + W`

![Upozornění o počasí s aktuální teplotou, větrem, vlhkostí a třídenní předpovědí](images/notice-weather.webp)

Poloha se zjišťuje z vaší IP adresy, což obvykle stačí, ale ne vždy. Můžete ji upřesnit pomocí `omarchy weather location --set Malibu`, nebo být přesní přidáním souřadnic: `omarchy weather location --set Malibu 34.0259,-118.7798`. Spuštěním samotného `omarchy weather location` zjistíte, kde si myslí, že jste, a pomocí `--clear` se vrátíte k automatické detekci.

Jednotky (°C nebo °F) se řídí zemí připnutého místa, když je uložená, a výběr návrhu z vyhledávání vám její zemi uloží. Z terminálu zadejte dvoupísmenný kód země: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ponechá Melbourne ve °C, i když je váš systémový jazyk americká angličtina. Bez uložené země se jednotky řídí zemí, kterou nahlásí služba počasí, a poté jazykem a formáty vašeho systému.

### Baterie

`Super + Ctrl + Alt + B`

![Upozornění zobrazující procento baterie, čas do plného nabití a odběr energie](images/notice-battery.webp)
