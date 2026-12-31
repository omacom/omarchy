# Betűtípusok

Az Omarchy mindenhol egyetlen monospace betűtípust használ: a terminálban, a felső sávban és minden más helyen, ahol ilyenre van szükség. Alapértelmezetten ez a JetBrainsMono Nerd Font, kivéve az egyszerűsített kínaira telepített Omarchyt, amely a Maple Mono CN betűtípussal indul (lásd alább).

![Neovim Ruby kódot mutat JetBrainsMono Nerd Font betűtípussal](images/fonts-jetbrainsmono.webp)

Az Omarchy menüben (`Super + Space`) az _Appearance > Font_ alatt módosíthatod.

Más népszerű programozói betűtípusokat az _Appearance > Font > Install_ alatt telepíthetsz: a Cascadia Mono, a Meslo LG Mono, a Fira Code, a Victor Code, a Bitstream Vera Mono, az Iosevka és a Maple Mono CN mind egy kattintásnyira vannak. Ezek a Nerd Font változataikban érkeznek, amelyek hozzáadják azokat az ikonglifákat, amelyekre a felső sáv és a terminál támaszkodik. Egy ilyen betűtípus telepítése az egész rendszert is átállítja rá, és bármikor visszaválthatsz az _Appearance > Font_ alatt.

## Kínai, japán és koreai

A kínai, a japán és a koreai sok karakteren osztozik, de némelyiket eltérően rajzolják meg, ezért ugyanaz a karakter az egyik olvasónak helyesnek, a másiknak idegennek tűnik. Ha e nyelvek egyikét vagy a hozzá tartozó beviteli módot választod ki a _Setup > Region > Language_ alatt, az beállítja neked a megfelelő alakzatokat.

Ha magad akarod kiválasztani őket, futtasd a terminálban az `omarchy font cjk` parancsot az alábbiak egyikével:

| Argumentum | Alakzatok |
| --- | --- |
| `jp` | japán |
| `kr` | koreai |
| `sc` | egyszerűsített kínai |
| `tc` | hagyományos kínai (Tajvan) |
| `hk` | hagyományos kínai (Hongkong) |
| `default` | A rendszer választása, amely a japán alakzatok |

Két dolog a beállításodtól függetlenül megtartja a saját alakzatait: az a szöveg, amelyet egy weboldal vagy dokumentum a saját nyelvével jelöl meg, és az egész asztali környezet, amíg a nyelve e három egyike.

Olyan terminálhoz, amely kínait jelenít meg, használd a Maple Mono CN betűtípust. Ez maga rajzolja meg a Han karaktereket, mindegyiket pontosan két cella szélességben, a latin betűivel és ikonaival azonos stílusban. Az egyszerűsített kínaira telepített Omarchy ezzel indul, és a későbbi nyelvváltás nem változtatja meg a betűtípust.

A Maple Mono CN mindig a kontinentális Kína alakzataival rajzolja meg a Han karaktereket. Ezért ahol ez a monospace betűtípusod, ott a monospace Han szöveg az ő módján néz ki, és ezen sem a fenti alakzatbeállítás, sem egy oldal saját nyelvi címkéje nem változtat. Azok csak a többi betűtípusra hatnak.
