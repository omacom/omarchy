# Oznámenia a upozornenia

Oznámenia z aplikácií a zo samotného Omarchy pristávajú v pravom hornom rohu zameraného displeja, pokiaľ ich vaša téma neumiestňuje inam. Upozornenia sú oznámenia, ktoré si vyžiadate klávesovou skratkou: dátum a čas, stav batérie a aktuálne počasie.

## Oznámenia

Oznámenia z tej istej aplikácie alebo stránky sa skladajú na seba do balíčka, takže ukecaný kanál v Slacku vám nevytlačí z obrazovky informáciu o zlyhaní buildu. Keď na balíček prejdete kurzorom, rozprestrie sa; kým čítate, nič nové sa vám pod kurzor nepodstrčí. Kliknutím na kartu prejdete tam, odkiaľ pochádza. Zavriete ju kliknutím pravým tlačidlom, stredným tlačidlom alebo stlačením ✕.

Karty ponúkajú to, čo prinášajú: _Kopírovať kód_ pre overovacie kódy (uchovávané mimo [histórie schránky](11-unified-clipboard-history.md) a po minúte vymazané) plus všetky tlačidlá, ktoré aplikácia poskytne. Odkazy v texte oznámenia sa otvárajú kliknutím.

### Klávesové skratky pre oznámenia

| Klávesová skratka | Funkcia |
| --- | --- |
| `Super + ,` | Zavrieť najnovšie oznámenie, alebo otvoriť to, na čo odkazuje, keď to ponúka |
| `Super + Alt + ,` | Zavrieť iba to posledné |
| `Super + Shift + ,` | Zavrieť všetky |
| `Super + Shift + Alt + ,` | Otvoriť históriu |
| `Super + Ctrl + ,` | Ovládať oznámenia klávesnicou |
| `Super + Ctrl + Alt + ,` | Stlmiť oznámenia, alebo stlmenie zrušiť |

`Super + Ctrl + ,` vám umožňuje používať oznámenia bez myši. Najnovšie oznámenie je vybrané a jeho tlačidlá sú očíslované: stlačením čísla jedno z nich použijete, klávesom `Return` kliknete na oznámenie, klávesmi `↑` a `↓` sa presúvate medzi oznámeniami, klávesom `Delete` jedno zavriete a klávesom `Esc` vrátite klávesnicu späť. Po niekoľkých sekundách nečinnosti sa ovládanie uvoľní aj samo.

### Stlmenie oznámení

`Super + Ctrl + Alt + ,` stlmí oznámenia (nerušiť). Kým je stlmenie zapnuté, nič nevyskakuje a prečiarknutý indikátor zvončeka sedí v hornom paneli, aby vám pripomínal, prečo na pracovnej ploche nastalo ticho. Nájdete ho aj pod _Trigger > Toggle_ v ponuke Omarchy spolu s ostatnými [prepínačmi](16-toggles-idle-screensaver.md).

Tri druhy správ sa aj tak dostanú dnu: vlastné potvrdenia Omarchy o niečom, čo ste práve urobili („Theme changed“, „Screenshot saved“), kritické upozornenia odoslané z príkazového riadka a overovacie kódy. Chatovacie aplikácie, ktoré označujú všetko za kritické, aby si vynútili vašu pozornosť, do tejto skupiny nepatria.

Oznámenia sa rovnako zadržiavajú, kým je na danom displeji okno na celú obrazovku, takže hra ani video nebudú prerušené.

Nič sa však nestratí. Posledných niekoľko ich vrátite na obrazovku, zadržaných alebo nie, pomocou `Super + Shift + Alt + ,`. História sa uchováva jeden deň.

## Upozornenia cez klávesové skratky

### Dátum a čas

`Super + Ctrl + Alt + T`

![Upozornenie zobrazujúce deň, čas, dátum a číslo týždňa](images/notice-datetime.webp)

### Počasie

`Super + Ctrl + Alt + W`

![Upozornenie o počasí s aktuálnou teplotou, vetrom, vlhkosťou a trojdňovou predpoveďou](images/notice-weather.webp)

Poloha sa zisťuje z vašej IP adresy, čo je zvyčajne dosť blízko, ale nie vždy. Môžete ju presnejšie určiť príkazom `omarchy weather location --set Malibu` alebo byť úplne presní pridaním súradníc: `omarchy weather location --set Malibu 34.0259,-118.7798`. Spustite `omarchy weather location` samostatne, ak chcete vidieť, kde si myslí, že ste, a `--clear`, ak sa chcete vrátiť k automatickému zisťovaniu.

Jednotky (°C alebo °F) sa riadia krajinou pripnutého miesta, keď je uložená, a výber návrhu z vyhľadávania vám jej krajinu uloží. Z terminálu zadajte dvojpísmenový kód krajiny: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` zachová pre Melbourne °C aj vtedy, keď je jazykom vášho systému americká angličtina. Bez uloženej krajiny sa jednotky riadia krajinou, ktorú nahlási služba počasia, a potom jazykom a formátmi vášho systému.

### Batéria

`Super + Ctrl + Alt + B`

![Upozornenie zobrazujúce percento batérie, čas do úplného nabitia a odber energie](images/notice-battery.webp)
