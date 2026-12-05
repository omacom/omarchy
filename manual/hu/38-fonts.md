# Betűtípusok

Az Omarchy alapértelmezés szerint a JetBrainsMono Nerd Font betűtípust használja terminál- és rendszerbetűtípusként is, kivéve az egyszerűsített kínai nyelven telepített rendszereket, amelyek a Maple Mono CN betűtípussal indulnak (lásd alább).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Ezt az Omarchy menü (`Super + Space`) _Megjelenés > Betűtípus_ menüpontjában változtathatod meg. Ez mindenhol beállítja a monospace betűtípust: a terminálban, a sávon és minden más helyen, ami azt kéri.

Más népszerű programozói betűtípusokat is telepíthetsz az Omarchy menü _Telepítés > Stílus > Betűtípus_ menüpontján keresztül: a Cascadia Mono, a Meslo LG Mono, a Fira Code, a Victor Code, a Bitstream Vera Mono, az Iosevka és a Maple Mono CN mind egyetlen kattintásra vannak, a Nerd Font változataikban, hogy a sávban és a terminálban lévő glifák továbbra is működjenek. Egyikük telepítése az egész rendszert is átállítja rá, és bármikor visszaválthatsz a _Megjelenés > Betűtípus_ alatt.

## Kínai, japán és koreai

A kínai, a japán és a koreai sok karakteren osztozik, de néhányat másképp rajzolnak meg, így ugyanaz a karakter az egyik olvasónak helyesnek, a másiknak idegennek tűnik. Ha kiválasztod ezen nyelvek egyikét a _Beállítás > Régió > Nyelv_ alatt, vagy annak beviteli módját, az beállítja a megfelelő formákat. Ha magad szeretnéd kiválasztani őket, futtasd terminálban az `omarchy font cjk jp`, `kr`, `sc`, `tc` (Tajvan) vagy `hk` (Hongkong) parancsot; az `omarchy font cjk default` visszatér a rendszer választásához, ami a japán forma. Az a szöveg, amelyet egy weboldal vagy dokumentum a saját nyelvével jelöl meg, és az egész asztali környezet, amíg ezen nyelvek egyikét használja, megtartja az adott nyelv formáit.

Egy kínai szöveget megjelenítő terminálhoz a Maple Mono CN maga rajzolja meg a Han karaktereket, mindegyiket pontosan két cella szélességben, a latin betűivel és ikonaival azonos stílusban. Az egyszerűsített kínaira telepített Omarchy ezzel indul; a nyelv későbbi megváltoztatása nem változtatja meg a betűtípust. Mivel maga rajzolja meg a Han karaktereket, Kína szárazföldi formáiban, a fenti formabeállítás és az a nyelv, amellyel egy oldal vagy dokumentum megjelöli a szövegét, csak a tartalék betűtípusokat éri el: ahol a Maple Mono a monospace betűtípus, ott a monospace szövegben a Han karakterek az ő módján jelennek meg.
