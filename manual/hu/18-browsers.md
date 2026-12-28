# Böngészők

Az Omarchy alapértelmezett böngészőként a [Google Chrome](https://www.google.com/chrome/) böngészővel érkezik. A `Super + Shift + Return` (vagy a `Super + Shift + B`) nyitja meg, a `Super + Shift + Alt + B` pedig privát ablakot nyit. A témája illeszkedik a rendszered többi részéhez, és minden [webalkalmazás](19-web-apps.md) ebben fut.

![Google Chrome az Omarchy témával, az omarchy.org oldalt mutatja](images/browsers-chrome.webp)

A Chrome egyenesen egy böngészőablakkal indul: nincs üdvözlőképernyő vagy bejelentkezésre felszólító üzenet, a használati statisztikákat és az összeomlási jelentéseket nem küldi el a Google-nak, a hirdetési adatvédelmi felszólítások pedig ki vannak kapcsolva. Ettől még bármikor bejelentkezhetsz a Google-fiókodba a profilgombbal, ha szinkronizálni szeretnél.

Ha a Chrome nem a te ízlésed szerint való, nem vagy hozzákötve. Az Omarchy menü _Install > Browser_ pontja alatt megtalálod a [Chromium](https://www.chromium.org/) böngészőt (azt az egyszerű, nyílt forráskódú buildet, amelyből a Chrome készül), az Edge-et, a Brave-et, a Brave Origint, a Firefoxot, a [Zen](https://zen-browser.app/) böngészőt és a [Ladybird](https://ladybird.org/) böngészőt (az Edge csak x86-os gépeken). Válassz egyet, és az Omarchy telepíti, értelmes alapbeállításokkal beállítja, és alkalmazza rá az aktuális témádat.

## Az egyik beállítása alapértelmezettként

Egy böngésző telepítése még nem teszi alapértelmezetté. A váltáshoz menj a _Setup > Defaults > Browser_ pontra, és válassz egyet. Az aktuális alapértelmezettet egy pipa jelöli, és ha olyan böngészőt választasz, amely még nincs meg neked, először telepíti azt.

Terminálból így megy:

```bash
omarchy default browser firefox
```

Futtasd argumentum nélkül, és megmondja az aktuális alapértelmezettet. Ez az egész rendszerre vonatkozó alapértelmezést állítja be, tehát nem csak az Omarchy gyorsbillentyűi követik azt. Minden, ami linket nyit meg, egy csevegőalkalmazástól egy terminálparancsig, a kiválasztott böngészőbe megy.

## Copy URL és Download Video

A Chromium-családba tartozó böngészők (maga a Chromium, a Chrome, az Edge, a Brave és a Brave Origin) három Omarchy-bővítménnyel érkeznek: kettővel, amely kilép a böngészőből a rendszered többi részébe, és eggyel, amely rendbe teszi a WhatsAppot.

A **Copy URL** az aktuális lap címét teszi a vágólapodra az `Alt + Shift + L` billentyűkombinációval. Ez gyorsabb, mint belekattintani a címsorba és másolni, és mivel a rendszer vágólapján keresztül megy, nem a böngészőén, Omarchy-értesítés erősíti meg, és az URL azonnal elérhető a [vágólaptörténetben](11-unified-clipboard-history.md) és minden más alkalmazásban. Van eszköztárgomb is, ha inkább kattintanál.

A **Download Video** az `Alt + Shift + D` billentyűkombinációval leszedni az éppen nézett oldalon játszott videót. Átadja az URL-t a [yt-dlp](https://github.com/yt-dlp/yt-dlp) programnak, így jóval több oldalon működik, mint csak a YouTube-on, és a letöltés a `~/Videos` mappába érkezik. Egy értesítés követi a letöltést a nevével és a méretével, és a végén rákattintva lejátssza a videót. Ha a letöltés sikertelen, megmondja, miért, és felajánlja az újrapróbálkozást. Állítsd be az `OMARCHY_YTDLP_DIR` változót, ha inkább máshová szeretnéd tenni a fájlokat. A környezeti változók helyéről lásd a [GYIK](51-faq.md) oldalt.

Mindkét bővítmény egy kis segédprogramon keresztül beszél az Omarchyval, amelyet a böngészővel együtt telepít neked. Ez az a darab, amely lehetővé teszi, hogy egy weboldal videója a saját könyvtáradba kerüljön, egy URL pedig a vágólaptörténetedbe, amit egy szokványos bővítmény önmagában nem tud megtenni.

A **WhatsApp Slim** hatására a WhatsApp Web követi a rendszertémádat, és összecsukja a csevegéslistáját, amikor az ablak keskeny.

Ezek csak a Chromium-családhoz járnak. A Firefox és a Zen nem kapja meg őket.

## Firefox és Zen

A Firefox és a Zen másik családba tartozik, így más bánásmódban részesülnek: az Omarchy értelmes alapbeállításokkal állítja be őket, és natív Wayland módba kapcsolja őket (a Wayland az a megjelenítőrendszer, amelyen az Omarchy fut), amit a tört léptékű skálázáshoz és a sima érintőpados görgetéshez akarsz.

Nem kapják meg a fenti Chromium-bővítményeket, és az Omarchy nem is témázza őket, így az élménynek ezeket a részeit neked kell beállítanod.

## Ladybird

A Ladybird egy nulláról írt böngésző, saját motorral, nem a Chromiuméval vagy a Firefoxéval. Még alfában van, így számíts olyan webhelyekre, amelyek még nem működnek, és az Omarchy úgy telepíti, ahogy van: bővítmények, téma és házirendek nélkül. Privát ablaka sincs, így a `Super + Shift + Alt + B` ideiglenes profillal nyitja meg, amely törlődik, amikor bezárod. A [webalkalmazások](19-web-apps.md) továbbra is a Chrome-ban vagy a Chromiumban futnak.

## Újra eltávolítani egyet

Ezek bármelyike, a Chrome-ot is beleértve, ismét levehető a _Remove > Browser_ alatt. A linkek ezután a Chrome-ba vagy a Chromiumba mennek, ha a másik még telepítve van.
