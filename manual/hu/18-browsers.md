# Böngészők

Az Omarchy alapértelmezett böngészőként a [Google Chrome](https://www.google.com/chrome/) böngészővel érkezik. A `Super + Shift + Return` (vagy a `Super + Shift + B`) nyitja meg, a `Super + Shift + Alt + B` pedig privát ablakot nyit. A témája illeszkedik a rendszered többi részéhez, és ebben fut minden [webalkalmazás](19-web-apps.md) is.

![A Google Chrome az Omarchy témában az omarchy.org oldallal](images/browsers-chrome.webp)

A Chrome rögtön egy böngészőablakkal nyílik: nincs üdvözlőképernyő vagy bejelentkezési felszólítás, a használati statisztikák és összeomlási jelentések nem mennek el a Google-nak, a hirdetések adatvédelmével kapcsolatos felszólítások pedig ki vannak kapcsolva. A profilgombbal ettől még bármikor bejelentkezhetsz a Google-fiókodba, amikor szinkronizálni szeretnél.

Ha a Chrome nem jön be, nem kell vele együtt élned. Az Omarchy menü _Install > Browser_ pontja alatt megtalálod a [Chromium](https://www.chromium.org/) böngészőt (azt a sima, nyílt forráskódú buildet, amelyből a Chrome készül), az Edge-et, a Brave-et, a Brave Origint, a Firefoxot, a [Zen](https://zen-browser.app/) böngészőt és a [Ladybird](https://ladybird.org/) böngészőt (az Edge csak x86-os gépeken érhető el). Válassz ki egyet, és az Omarchy telepíti, értelmes alapbeállításokkal beállítja, és ráteszi az aktuális témádat.

## Az egyik beállítása alapértelmezettként

Egy böngésző telepítése nem teszi alapértelmezetté. A váltáshoz menj a _Setup > Defaults > Browser_ pontba, és válassz egyet. Az aktuális alapértelmezettet egy pipa jelöli, és ha olyan böngészőt választasz, amely még nincs meg, az először települ.

Terminálból így megy:

```bash
omarchy default browser firefox
```

Futtasd argumentum nélkül, és megmondja az aktuális alapértelmezettet. Ez az egész rendszerre beállítja az alapértelmezettet, így nem csak az Omarchy gyorsbillentyűi követik. Minden, ami linket nyit meg, egy csevegőalkalmazástól egy terminálparancsig, a választott böngésződhöz megy.

## URL másolása és videó letöltése

A Chromium-család böngészői (maga a Chromium, a Chrome, az Edge, a Brave és a Brave Origin) három Omarchy-bővítménnyel érkeznek: kettő kinyúl a böngészőből a rendszered többi részébe, egy pedig rendet tesz a WhatsAppban.

**Copy URL** az `Alt + Shift + L` billentyűkombinációval a vágólapodra teszi az aktuális lap címét. Ez gyorsabb, mint belekattintani a címsorba és másolni, és mivel a rendszer vágólapján megy keresztül, nem a böngészőén, kapsz róla egy Omarchy-értesítést, és az URL rögtön elérhető lesz a [vágólapelőzményekben](11-unified-clipboard-history.md) és minden más alkalmazásban is. Van hozzá eszköztárgomb is, ha inkább kattintanál.

**Download Video** az `Alt + Shift + D` billentyűkombinációval elkapja az éppen nézett oldalon játszott videót. Átadja az URL-t a [yt-dlp](https://github.com/yt-dlp/yt-dlp) programnak, így messze nem csak a YouTube-on működik, a letöltés pedig a `~/Videos` mappába érkezik. A folyamat ugyanabban a képernyőn megjelenő kijelzőben látszik, amelyet a hangerő és a fényerő is használ, és helyben frissül, nem halmoz fel értesítéseket. Állítsd be az `OMARCHY_YTDLP_DIR` változót, ha inkább máshová szeretnéd a fájlokat. A környezeti változók helyéről lásd a [GYIK](51-faq.md) részt.

Mindkét bővítmény egy kis segédprogramon keresztül beszél az Omarchyval, amely a böngészővel együtt települ neked. Ez az a darab, amely lehetővé teszi, hogy egy weboldal videója a saját könyvtáradban kössön ki, egy URL pedig a vágólapelőzményeidben, amire egy normál bővítmény önmagában nem képes.

**WhatsApp Slim** hatására a WhatsApp Web követi a rendszertémádat, és összecsukja a csevegéslistáját, ha az ablak keskeny.

Ezek csak a Chromium-családhoz járnak. A Firefox és a Zen nem kapja meg őket.

## Firefox és Zen

A Firefox és a Zen másik család, ezért más bánásmódban részesülnek: az Omarchy értelmes alapbeállításokkal állítja be őket, és natív Wayland módba kapcsolja őket (a Wayland az a megjelenítőrendszer, amelyen az Omarchy fut), amelyet a tört léptékű méretezéshez és a sima érintőpados görgetéshez akarsz.

Nem kapják meg a fenti Chromium-bővítményeket, és az Omarchy nem is témázza őket, így az élménynek ezeket a részeit neked kell beállítanod.

## Ladybird

A Ladybird egy nulláról írt böngésző, saját motorral a Chromium vagy a Firefox motorja helyett. Még alfa állapotban van, így számíts olyan oldalakra, amelyek még nem működnek, és az Omarchy úgy telepíti, ahogy van: bővítmények, téma és házirendek nélkül. Privát ablaka sincs, így a `Super + Shift + Alt + B` egy ideiglenes profillal nyitja meg, amely törlődik, amikor bezárod. A [webalkalmazások](19-web-apps.md) továbbra is a Chrome-ban vagy a Chromiumban futnak.

## Eltávolítás

E böngészők bármelyike, a Chrome-ot is beleértve, levehető a _Remove > Browser_ pont alatt. A linkek ezután a Chrome-hoz vagy a Chromiumhoz mennek, ha a másik még telepítve van.
