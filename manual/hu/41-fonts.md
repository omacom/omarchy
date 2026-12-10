# Betűtípusok

Az Omarchy egyetlen monospace betűtípust használ mindenhez: a terminálhoz, a felső sávhoz és minden máshoz, ami ilyet kér. Alapból ez a JetBrainsMono Nerd Font, kivéve az egyszerűsített kínai nyelvű telepítést, amely a Maple Mono CN betűtípussal indul (lásd alább).

![Neovim Ruby kódot mutat JetBrainsMono Nerd Font betűtípussal](images/fonts-jetbrainsmono.webp)

Módosíthatod az Omarchy menüben a _Megjelenés > Betűtípus_ alatt (`Super + Space`).

Más népszerű programozói betűtípusokat a _Telepítés > Stílus > Betűtípus_ útvonalon telepíthetsz: a Cascadia Mono, a Meslo LG Mono, a Fira Code, a Victor Code, a Bitstream Vera Mono, az Iosevka és a Maple Mono CN mindegyike egyetlen kattintásra van. Nerd Font változatban érkeznek, amelyek hozzáadják az ikonjeleket, amelyekre a felső sáv és a terminál támaszkodik. Egyik telepítése az egész rendszert is átállítja rá, és bármikor visszaválthatsz a _Megjelenés > Betűtípus_ alatt.

## Kínai, japán és koreai

A kínai, a japán és a koreai sok karakteren osztozik, de néhányat eltérően rajzolnak meg, így ugyanaz a karakter az egyik olvasónak helyesnek, a másiknak idegennek tűnik. Ha kiválasztod e nyelvek egyikét a _Beállítás > Régió > Nyelv_ alatt, vagy annak beviteli módját, az beállítja neked a megfelelő alakokat.

Ha magad akarod kiválasztani őket, futtasd egy terminálban az `omarchy font cjk` parancsot az alábbiak egyikével:

| Argumentum | Alakok |
| --- | --- |
| `jp` | Japán |
| `kr` | Koreai |
| `sc` | Egyszerűsített kínai |
| `tc` | Hagyományos kínai (Tajvan) |
| `hk` | Hagyományos kínai (Hongkong) |
| `default` | A rendszer választása, amely a japán alakok |

Két dolog megtartja a saját alakjait, bármit is állítasz be: az a szöveg, amelyet egy weboldal vagy dokumentum a saját nyelvével jelöl meg, és az egész asztal, amíg a nyelve e három egyike.

Kínai szöveget megjelenítő terminálhoz a Maple Mono CN betűtípust használd. Maga rajzolja meg a Han karaktereket, mindegyiket pontosan két cella szélességben, a latin betűivel és ikonaival azonos stílusban. Az egyszerűsített kínai nyelven telepített Omarchy ezzel indul, és a későbbi nyelvváltoztatás nem módosítja a betűtípust.

A Maple Mono CN mindig a szárazföldi Kína alakjaiban rajzolja meg a Han karaktereket. Így ahol ez a monospace betűtípusod, ott a monospace Han szöveg az ő módján néz ki, és ezen sem a fenti alakbeállítás, sem egy oldal saját nyelvi címkéje nem változtat. Azok csak a többi betűtípusra hatnak.
