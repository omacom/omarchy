# Upozornenia

Oznámenia sa zobrazujú v pravom hornom rohu zameraného displeja. Pomocou upozornení z klávesových skratiek môžete tiež rýchlo zobraziť dátum a čas, stav batérie a aktuálne počasie.

## Oznámenia

Oznámenia z rovnakej aplikácie alebo stránky sa skladajú do balíčka, takže ukecaný kanál na Slacku nevytlačí z obrazovky zlyhanie vášho buildu. Prejdením myšou nad balíček ho rozviniete; kým čítate, nič nové sa vám pod ukazovateľ nezasunie. Kliknutím na kartu prejdete na miesto, odkiaľ pochádza, kliknutím pravým tlačidlom, kliknutím stredným tlačidlom alebo kliknutím na ✕ ju zrušíte.

Karty ponúkajú to, čo obsahujú: _Kopírovať kód_ na overovacie kódy (nezapisujú sa do [histórie schránky](08-unified-clipboard-history.md) a po minúte sa vymažú), plus všetky tlačidlá, ktoré aplikácia poskytuje. Odkazy v texte oznámenia sa po kliknutí otvoria.

`Super + ,` zruší najnovšie oznámenie, alebo otvorí to, na čo odkazuje, keď to ponúka, `Super + Alt + ,` zruší iba to posledné, `Super + Shift + ,` zruší všetky a `Super + Shift + Alt + ,` otvorí históriu. Ak ich chcete používať bez myši, stlačte `Super + Ctrl + ,`. Vyberie sa najnovšie oznámenie a jeho tlačidlá sa očíslujú: stlačením čísla jedno z nich použijete, `Enter` klikne na oznámenie, `↑` a `↓` presúvajú medzi oznámeniami, `Delete` jedno zruší a `Esc` vráti ovládanie klávesnici. Po niekoľkých sekundách nečinnosti sa tiež samo uvoľní.

Stíšenie oznámení ich zadrží, okrem vlastných potvrdení Omarchy, núdzových upozornení a overovacích kódov, ktoré ste si pred chvíľou vyžiadali. Pomocou `Super + Shift + Alt + ,` vráťte posledných pár z nich späť na obrazovku, či už boli zadržané, alebo nie. História sa uchováva jeden deň.

## Upozornenia z klávesových skratiek

### Dátum a čas

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Počasie

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Poloha sa zisťuje z vašej IP adresy, čo je zvyčajne dosť presné, ale nie vždy. Môžete ju spresniť pomocou `omarchy weather location --set Malibu`, alebo byť úplne presní pridaním súradníc: `omarchy weather location --set Malibu 34.0259,-118.7798`. Spustite `omarchy weather location` samostatne, aby ste videli, kde si myslí, že sa nachádzate, a `--clear` na návrat k automatickej detekcii.

Jednotky sa riadia krajinou pripnutého miesta, keď je nejaká uložená, a výber návrhu z vyhľadávania za vás uloží jeho krajinu. Z CLI zadajte dvojpísmenový kód: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ponechá Melbourne v °C v relácii `en_US`, aj keď je wttr.in nedostupný. Bez uloženej krajiny sa jednotky riadia krajinou nahlásenou službou wttr.in a potom národným prostredím relácie.

### Batéria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
