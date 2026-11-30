# Betűtípusok

Az Omarchy alapértelmezés szerint a JetBrainsMono Nerd Font betűtípust használja terminál- és rendszerbetűtípusként is, kivéve a szárazföldi Kínába szánt telepítést (a `cn` régiót), amely a Maple Mono CN betűtípussal indul (lásd alább).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Ezt az Omarchy menü (`Super + Space`) _Megjelenés > Betűtípus_ menüpontjában változtathatod meg. Ez mindenhol beállítja a monospace betűtípust: a terminálban, a sávban, és minden másban, ami azt kéri.

Más népszerű programozói betűtípusokat az Omarchy menü _Telepítés > Stílus > Betűtípus_ pontjában telepíthetsz: a Cascadia Mono, a Meslo LG Mono, a Fira Code, a Victor Code, a Bitstream Vera Mono, az Iosevka és a Maple Mono CN mind egy kattintásra vannak, Nerd Font változatukban, hogy a sávban és a terminálban a glifák továbbra is működjenek. Egyikük telepítése az egész rendszert is átállítja rá, és bármikor visszaválthatsz a _Megjelenés > Betűtípus_ alatt.

## Kínai, japán és koreai

A kínai, a japán és a koreai sok karakteren osztozik, de némelyiket eltérően rajzolják meg, így ugyanaz a karakter az egyik olvasónak helyesnek, a másiknak idegennek tűnik. Ezek egyikének kiválasztása a _Beállítás > Régió > Nyelv_ alatt, vagy a hozzá tartozó beviteli mód, beállítja a megfelelő alakokat. Ha magad akarod kiválasztani őket, futtasd terminálban az `omarchy font cjk jp`, `kr`, `sc`, `tc` (Tajvan) vagy `hk` (Hongkong) parancsot; az `omarchy font cjk default` visszaáll a rendszer választására, amely a japán alak. Az a szöveg, amelyet egy weboldal vagy dokumentum a saját nyelvével jelöl meg, és az egész asztali környezet, amíg ezen nyelvek egyikén van, megtartja az adott nyelv alakjait.

Kínai szöveget megjelenítő terminálhoz a Maple Mono CN maga rajzolja meg a Han karaktereket, mindegyiket pontosan két cella szélességben, a latin betűivel és ikonaival azonos stílusban. A szárazföldi Kínába szánt telepítés ezzel indul. Mivel maga rajzolja meg a Han karaktereket, szárazföldi kínai alakokban, a fenti alakbeállítás, valamint az a nyelv, amellyel egy oldal vagy dokumentum megjelöli a szövegét, csak a tartalék betűtípusokat éri el: ahol a Maple Mono a monospace betűtípus, ott a monospace szövegben a Han karakterek az ő módján jelennek meg.
