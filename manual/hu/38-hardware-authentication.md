# Hardveres hitelesítés

Nem kell minden alkalommal beírnod a jelszavadat. Az Omarchy az ujjlenyomat-olvasóddal vagy egy FIDO2 biztonsági kulccsal is hitelesíteni tud. Mindkettő az Omarchy menüből (`Super + Space`) állítható be.

| | Ujjlenyomat | FIDO2-kulcs |
| --- | --- | --- |
| Feloldás a zárolási képernyőről | Igen | Nem |
| `sudo` a terminálban | Igen | Igen |
| Rendszerszintű hitelesítési kérések | Igen | Igen |

### Ujjlenyomatos hitelesítés

Futtasd a _Setup > Security > Fingerprint_ pontot az Omarchy menüben. Ez egy teljes képernyős ujjlenyomatot nyit meg, amely fokozatosan kitöltődik, ahogy megérinted az olvasót. A háttérben az Omarchy telepíti az ujjlenyomat-csomagot, rögzíti a lenyomatodat, és ellenőrzi azt.

Ettől kezdve az ujjlenyomatoddal feloldhatod a zárolási képernyőt (amelyet a `Super + Ctrl + L` billentyűkombinációval hívhatsz elő), beléphetsz sudo módba, és jóváhagyhatod a rendszerszintű kéréseket.

Néhány dolog, amit érdemes tudni:

- Miután a zárolási képernyő kikapcsolta a kijelzőt, az olvasó energiatakarékosságból pihenő állapotba lép, ezért az érintés előtt ébreszd fel a képernyőt bármelyik billentyűvel vagy az érintőpaddal.
- Ha a laptop fedele le van csukva, az ujjlenyomat-kérés automatikusan kimarad, így rögtön a jelszókéréshez jutsz, ahelyett hogy egy elérhetetlen olvasóra várnál.
- Ha külső, olvasó nélküli billentyűzeten kell dolgoznod, nyomd meg a `Ctrl + C` billentyűkombinációt, amikor a `sudo` az ujjlenyomatodat kéri.

Az ujjlenyomatos hitelesítést a _Remove > Security > Fingerprint_ ponttal távolíthatod el.

### FIDO2-hitelesítés

Ha FIDO2-eszközt használsz, a _Setup > Security > Security Key_ ponttal állíthatod be. Ez a `sudo` és a rendszerszintű hitelesítési kérések esetére vonatkozik, a számítógép feloldására viszont nem.

A _Remove > Security > Security Key_ ponttal távolíthatod el.
