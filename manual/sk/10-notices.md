# Oznámenia

Notifikácie sa zobrazujú v pravom hornom rohu zaostreného displeja. Pomocou oznámení na klávesových skratkách máte tiež rýchly prístup k dátumu a času, stavu batérie a aktuálnemu počasiu.

## Notifikácie

Notifikácie z rovnakej aplikácie alebo stránky sa skladajú do balíčka, takže ukecaný kanál na Slacku nevytlačí z obrazovky informáciu o zlyhaní buildu. Prejdením kurzora nad balíček ho rozviniete; kým čítate, nič nové sa vám pod kurzor nevkĺzne. Kliknutím na kartu prejdete na miesto, odkiaľ pochádza; kliknutím pravým tlačidlom, kliknutím stredným tlačidlom alebo stlačením ✕ ju zrušíte.

Karty ponúkajú to, čo prinášajú: _Kopírovať kód_ pre overovacie kódy (nezahrnuté do [histórie schránky](08-unified-clipboard-history.md) a vymazané po minúte), plus akékoľvek tlačidlá, ktoré poskytuje aplikácia. Odkazy v texte notifikácie sa po kliknutí otvoria.

`Super + ,` zruší najnovšiu notifikáciu, alebo otvorí to, na čo odkazuje, keď to ponúka, `Super + Alt + ,` zruší len tú poslednú, `Super + Shift + ,` zruší všetky a `Super + Shift + Alt + ,` otvorí históriu. Ak ich chcete používať bez myši, stlačte `Super + Ctrl + ,`. Vyberie sa najnovšia notifikácia a jej tlačidlá sa očíslujú: stlačením čísla jedno použijete, `Enter` kliknete na notifikáciu, `↑` a `↓` sa presúvate medzi notifikáciami, `Delete` jednu zrušíte a `Esc` vrátite ovládanie klávesnici. Po niekoľkých sekundách nečinnosti sa ovládanie uvoľní aj samo.

Stíšenie notifikácií ich pozdrží, okrem vlastných potvrdení Omarchy, núdzových upozornení a overovacích kódov, o ktoré ste pred chvíľou požiadali. Notifikácie sa rovnakým spôsobom pozdržia, kým je na danom displeji okno na celú obrazovku, takže hru ani video nič nepreruší. Posledných pár ich vrátite späť na obrazovku, pozdržaných či nie, pomocou `Super + Shift + Alt + ,`. História sa uchováva jeden deň.

## Oznámenia na klávesových skratkách

### Dátum a čas

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Počasie

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Poloha sa zisťuje z vašej IP adresy, čo je zvyčajne dosť presné, ale nie vždy. Môžete ju upresniť pomocou `omarchy weather location --set Malibu`, alebo byť úplne presní pridaním súradníc: `omarchy weather location --set Malibu 34.0259,-118.7798`. Spustením samotného `omarchy weather location` zistíte, kde si myslí, že sa nachádzate, a pomocou `--clear` sa vrátite k automatickému zisťovaniu.

Jednotky sa riadia krajinou pripnutého miesta, keď je nejaká uložená, a výberom návrhu z vyhľadávania sa jeho krajina uloží za vás. Z CLI zadajte dvojpísmenový kód: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ponechá Melbourne v °C v relácii `en_US`, aj keď je wttr.in nedostupný. Bez uloženej krajiny sa jednotky riadia krajinou nahlásenou službou wttr.in a potom miestnym nastavením relácie.

### Batéria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
