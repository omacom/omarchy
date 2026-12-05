# Hardveres hitelesítés

Nem kell minden alkalommal beírnod a jelszavadat. Az Omarchy a laptopod ujjlenyomat-olvasójával vagy egy FIDO2 biztonsági kulccsal is hitelesíthet. Mindkettő az Omarchy menüből (`Super + Space`) állítható be.

| | Ujjlenyomat | FIDO2 kulcs |
| --- | --- | --- |
| Feloldás a zárolási képernyőről | Igen | Nem |
| `sudo` a terminálban | Igen | Igen |
| Rendszerbeli engedélykérő üzenetek | Igen | Igen |

### Ujjlenyomatos hitelesítés

Futtasd a _Beállítás > Biztonság > Ujjlenyomat_ menüpontot az Omarchy menüben. Ez megnyit egy teljes képernyős ujjlenyomatot, amely kitöltődik, ahogy megérinted az érzékelőt. A háttérben az Omarchy telepíti az ujjlenyomathoz szükséges csomagot, rögzíti a lenyomatodat, és ellenőrzi azt.

Attól kezdve az ujjlenyomatoddal feloldhatod a zárolási képernyőt (amelyet a `Super + Ctrl + L` billentyűkombinációval hívhatsz elő), beléphetsz sudo módba, és engedélyezheted a rendszerbeli kéréseket.

Néhány dolog, amit érdemes tudni:

- Amint a zárolási képernyő kikapcsolta a kijelzőt, az érzékelő energiatakarékosságból pihenőre vált, ezért érintése előtt ébreszd fel a képernyőt bármelyik billentyűvel vagy az érintőpaddal.
- Ha a laptopod fedele le van csukva, az ujjlenyomat kérése automatikusan kimarad, így egyenesen a jelszókéréshez jutsz, ahelyett hogy egy elérhetetlen érzékelőre várnál.
- Ha egyébként olyan külső billentyűzeten kell dolgoznod, amelyen nincs érzékelő, nyomd meg a `Ctrl + C` billentyűkombinációt, amikor a `sudo` az ujjlenyomatodat kéri.

Az ujjlenyomatos hitelesítést a _Eltávolítás > Biztonság > Ujjlenyomat_ menüponttal távolíthatod el.

### FIDO2 hitelesítés

Ha FIDO2 eszközt használsz, a _Beállítás > Biztonság > Fido2_ menüponttal állítsd be. Ez a `sudo` parancsra és a rendszerbeli engedélykérő üzenetekre terjed ki, de a számítógéped feloldására nem.

A _Eltávolítás > Biztonság > Fido2_ menüponttal távolíthatod el.
