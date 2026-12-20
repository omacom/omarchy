# Oznámenia a hlásenia

Oznámenia z aplikácií a zo samotného Omarchy pristávajú v pravom hornom rohu zaostreného displeja. Hlásenia sú oznámenia, ktoré si vyžiadate klávesovou skratkou: dátum a čas, stav batérie a aktuálne počasie.

## Oznámenia

Oznámenia z tej istej aplikácie alebo stránky sa skladajú do balíčka, takže ukecaný kanál na Slacku nevytlačí z obrazovky vaše zlyhanie buildu. Prejdením na balíček ho rozložíte do vejára; kým čítate, pod ukazovateľ vám nevkĺzne nič nové. Kliknutím na kartu skočíte tam, odkiaľ prišla. Pravým kliknutím, kliknutím stredným tlačidlom alebo stlačením ✕ ju zavriete.

Karty ponúkajú to, čo prinášajú: _Kopírovať kód_ pre overovacie kódy (uchovávané mimo [histórie schránky](11-unified-clipboard-history.md) a vymazané po minúte), plus všetky tlačidlá, ktoré aplikácia poskytne. Odkazy v texte oznámenia sa otvoria po kliknutí.

### Klávesové skratky pre oznámenia

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + ,` | Zavrie najnovšie oznámenie alebo otvorí to, na čo odkazuje, keď to ponúka |
| `Super + Alt + ,` | Zavrie iba posledné |
| `Super + Shift + ,` | Zavrie všetky |
| `Super + Shift + Alt + ,` | Otvorí históriu |
| `Super + Ctrl + ,` | Ovláda oznámenia klávesnicou |
| `Super + Ctrl + Alt + ,` | Stíši oznámenia alebo ich stíšenie zruší |

`Super + Ctrl + ,` vám umožňuje používať oznámenia bez myši. Najnovšie oznámenie je vybrané a jeho tlačidlá sú očíslované: stlačením čísla niektoré použijete, `Return` kliknete na oznámenie, `↑` a `↓` sa presúvate medzi oznámeniami, `Delete` jedno zavriete a `Esc` vrátite klávesnicu späť. Po niekoľkých sekundách nečinnosti sa aj samo uvoľní.

### Stíšenie oznámení

`Super + Ctrl + Alt + ,` stíši oznámenia (nerušiť). Kým je zapnuté, nič nevyskakuje a indikátor prečiarknutého zvončeka sedí v hornom paneli, aby vám pripomínal, prečo plocha stíchla. Je aj v časti _Trigger > Toggle_ v menu Omarchy, s ostatnými [prepínačmi](16-toggles-idle-screensaver.md).

Tri druhy správ sa aj tak dostanú dnu: vlastné potvrdenia Omarchy o niečom, čo ste práve urobili ("Theme changed", "Screenshot saved"), kritické upozornenia odoslané z príkazového riadka a overovacie kódy. Chatovacie aplikácie, ktoré označujú všetko ako kritické, aby si vynútili cestu pred vás, sa nekvalifikujú.

Oznámenia sa rovnako zadržiavajú, kým je okno na tom displeji v režime celej obrazovky, takže hra alebo video nie je prerušené.

Nič sa však nestratí. Posledných pár vráťte na obrazovku, či boli zadržané alebo nie, pomocou `Super + Shift + Alt + ,`. História sa uchováva jeden deň.

## Hlásenia na klávesovú skratku

### Dátum a čas

`Super + Ctrl + Alt + T`

![Hlásenie zobrazujúce deň, čas, dátum a číslo týždňa](images/notice-datetime.webp)

### Počasie

`Super + Ctrl + Alt + W`

![Hlásenie o počasí s aktuálnou teplotou, vetrom, vlhkosťou a trojdňovou predpoveďou](images/notice-weather.webp)

Poloha sa zisťuje z vašej IP adresy, čo je zvyčajne dosť blízko, ale nie vždy. Môžete ju spresniť pomocou `omarchy weather location --set Malibu`, alebo byť pri nej presní pridaním súradníc: `omarchy weather location --set Malibu 34.0259,-118.7798`. Spustite samotné `omarchy weather location`, aby ste videli, kde si myslí, že ste, a `--clear`, aby ste sa vrátili k automatickému zisťovaniu.

Jednotky (°C alebo °F) sa riadia krajinou pripnutého miesta, keď je jedna uložená, a výber návrhu vyhľadávania za vás uloží jeho krajinu. Z terminálu zadajte dvojpísmenový kód krajiny: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` zachová Melbourne v °C, aj keď je jazykom vášho systému americká angličtina. Bez uloženej krajiny sa jednotky riadia krajinou, ktorú hlási služba počasia, potom jazykom a formátmi vášho systému.

### Batéria

`Super + Ctrl + Alt + B`

![Hlásenie zobrazujúce percento batérie, čas do úplného nabitia a odber energie](images/notice-battery.webp)
