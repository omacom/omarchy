# Betűtípusok

Az Omarchy mindenhol egyetlen monospace betűtípust használ: a terminálban, a felső sávban és minden más helyen, ahol ilyenre van szükség. Alapból ez a JetBrainsMono Nerd Font, kivéve az egyszerűsített kínai nyelvű telepítéseket, amelyek a Maple Mono CN betűtípussal indulnak (lásd alább).

![A Neovim Ruby-kódot jelenít meg JetBrainsMono Nerd Font betűtípussal](images/fonts-jetbrainsmono.webp)

Ezt az Omarchy menü _Megjelenés > Betűtípus_ pontjában változtathatod meg (`Super + Space`).

A listában más népszerű programozói betűtípusok is szerepelnek: Cascadia Mono (CaskaydiaMono néven), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (BitstromWera néven), Iosevka és Maple Mono CN. Válassz olyat, amelyik még nincs meg, és az Omarchy letölti, mielőtt átváltana rá. Ezek a Nerd Font változataikban érkeznek, amelyek hozzáadják azokat az ikonglifákat, amelyekre a felső sáv és a terminál támaszkodik.

## Kínai, japán és koreai

A kínai, a japán és a koreai sok karakteren osztozik, de némelyiket eltérően rajzolják meg, ezért ugyanaz a karakter az egyik olvasónak helyesnek, a másiknak idegennek tűnik. Ha e nyelvek egyikét vagy a hozzá tartozó beviteli módot választod a _Beállítás > Régió > Nyelv_ alatt, az beállítja neked a megfelelő formákat.

Ha magad szeretnéd kiválasztani őket, futtasd az `omarchy font cjk` parancsot egy terminálban az alábbiak egyikével:

| Argumentum | Formák |
| --- | --- |
| `jp` | Japán |
| `kr` | Koreai |
| `sc` | Egyszerűsített kínai |
| `tc` | Hagyományos kínai (Tajvan) |
| `hk` | Hagyományos kínai (Hongkong) |
| `default` | A rendszer választása, amely a japán formák |

Két dolog a beállításodtól függetlenül megtartja a saját formáit: az a szöveg, amelyet egy weboldal vagy dokumentum a saját nyelvével jelöl meg, és az egész asztali környezet, amíg annak nyelve e három egyike.

Kínait megjelenítő terminálhoz használd a Maple Mono CN betűtípust. Ez maga rajzolja meg a Han karaktereket, mindegyiket pontosan két cella szélességben, a latin betűivel és ikonaival azonos stílusban. Az egyszerűsített kínai nyelven telepített Omarchy ezzel indul, és a nyelv későbbi átváltása nem változtatja meg a betűtípust.

A Maple Mono CN mindig Kína kontinentális részének formáiban rajzolja meg a Han karaktereket. Így ahol ez a monospace betűtípusod, ott a monospace Han szöveg az ő módján néz ki, és ezen sem a fenti formabeállítás, sem egy oldal saját nyelvi címkéje nem változtat. Azok csak a többi betűtípusra hatnak.
