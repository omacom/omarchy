# A felső sáv

A képernyőd tetején végigfutó csík a felső sáv. Megmutatja a munkaterületeidet, az órát, valamint a hang, a hálózat, az akkumulátor és a többi állapotát, és minden ikonja egy panelt nyit meg, ahol ezeket módosíthatod. Ez az asztal egyetlen eleme, amely mindig a képernyőn van, ezért érdemes tudni, mit csinálnak azok a kis jelek.

A felső sáv az Omarchy shell része, annak az egyetlen programnak, amely a menüt, az értesítéseket, a hangerő- és fényerő-felugrókat, valamint a lezárási képernyőt is rajzolja. Ezért illeszkedik tökéletesen minden máshoz a témája, és ezért nyílik meg egy panel azonnal, új alkalmazás indítása helyett.

## Mi van rajta alapértelmezés szerint

A felső sávnak három szakasza van:

- **Bal:** az Omarchy logó (amely megnyitja az Omarchy menüt) és a munkaterület-jelzők.
- **Közép:** az állapot[jelzők](#indicators), az óra, az Elsewhen (egy világóra), az időjárás és egy Omarchy-frissítési jelvény.
- **Jobb:** a rendszertálca (a futó alkalmazások ikonjai), a billentyűzetkiosztás, az ügynökök, a bluetooth, a hang, a hálózat, a kijelző és az energiaellátás.

![A felső sáv bal oldala: az Omarchy logó és a munkaterületek számai](images/top-bar-left.webp)
![A felső sáv közepe: állapotjelzők, az óra, a világóra és az időjárás](images/top-bar-center.webp)

![A felső sáv jobb oldala: a tálca, majd az ügynökök, a bluetooth, a hang, a kijelző, a hálózat és az energiaellátás](images/top-bar-right.webp)

Néhány közülük csak akkor jelenik meg, amikor van mondanivalója:

- A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módot állítottál be.
- A frissítési jelvény csak akkor jelenik meg, amikor Omarchy-frissítés vár rád.
- Egy kamera-widget jelenik meg a jobb oldalon, amíg a webkamerád használatban van, a képéhez tartozó gamma-, kontraszt- és telítettség-beállításokkal.
- Egy Shure MV7+ widget jelenik meg a jobb oldalon, amíg az a mikrofon csatlakoztatva van.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több reagál a görgetésre is. Ezt szokták az emberek kihagyni: a jobb és a középső gomb rejti a jó dolgok nagy részét.

| Widget | Bal | Jobb | Középső / görgetés |
| --- | --- | --- | --- |
| Menü | Omarchy menü | Új terminál | — |
| Munkaterületek | Fókusz arra a munkaterületre ezen a monitoron | — | Görgetés: következő/előző munkaterület |
| Óra | Naptár felugró | A címkeformátum léptetése | Középső: időzóna-választó |
| Világóra | Világóra panel | Frissítés | Középső: frissítés |
| Időjárás | Előrejelzés felugró | Teljes időjárás értesítésként | Középső: frissítés |
| Hang | Hang panel | Némítás | Középső: panel · görgetés: hangerő |
| Mikrofon | A mikrofon némítása | — | Középső: hang panel · görgetés: bemeneti hangerő |
| Hálózat | Hálózat panel | — | — |
| Bluetooth | Bluetooth panel | A rádió be-/kikapcsolása | — |
| Kijelző | Kijelző panel | — | Görgetés: fényerő |
| Energiaellátás | Energiaellátás panel | Az akkumulátorszázalék be-/kikapcsolása | — |
| Média | Lejátszás/szünet | Borítókép felugró | Középső: következő · görgetés: előző/következő |
| Ügynökök | Ügynökök panel | Az ügynököd indítása | Középső: használat frissítése |
| Tálca | Vidd fölé az egeret a fiók felfedéséhez | Jobb kattintás a sarokjelre a kezeléséhez | — |
| Omarchy-frissítés | A frissítés futtatása | — | — |

A táblázatban nem minden van rajta a felső sávodon dobozból kivéve. A média-widget (mi szól éppen, görgetődő számmal és előadóval) és a mikrofon-widget is be van építve, de alapértelmezés szerint ki van kapcsolva. Add hozzá őket, ha akarod, ahogy [a sáv átrendezése](#rearranging-the-bar) alatt szerepel.

## A panelek

A felső sáv egyik ikonjára kattintva egy panel nyílik meg, amely egy igazi felugró csúszkákkal, listákkal és billentyűzetes navigációval, nem egy eszköztipp. Mindegyiknek van gyorsbillentyűje is, így sosem kell egy 16 pixeles jelre céloznod:

| Gyorsbillentyű | Panel |
| --- | --- |
| `Super + Ctrl + A` | Hang |
| `Super + Ctrl + N` | Hálózat |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Kijelző |
| `Super + Ctrl + P` | Energiaellátás |
| `Super + Ctrl + Alt + D` | Naptár |
| `Super + Ctrl + Alt + E` | Világóra |
| `Super + Ctrl + X` | Ügynökök |
| `Super + Ctrl + 1-9` | A jobb szakasz n-edik paneljének be-/kikapcsolása |

A Bluetooth, a Hang, a Kijelző és az Energiaellátás az Omarchy menüben is megtalálható a _Beállítás > Hardver_ alatt, a Wi-Fi pedig a _Beállítás > Hálózat_ alatt, mindegyik addig, amíg az ikonja rajta van a sávon.

A panelek nem kijelzők. Ott csinálod meg ténylegesen a dolgot:

- A **Hang** panelben van egy fő hangerő-csúszka, egy kimeneti eszközválasztó és egy alkalmazásonkénti keverő, így lehalkíthatod azt az egy böngészőfület anélkül, hogy minden máshoz hozzányúlnál.
- A **Hálózat** panel Wi-Fi-hálózatokat keres, mutatja a jelerősséget, csatlakozik, és lehetővé teszi DNS-szolgáltató választását.
- A **Bluetooth** panel listázza az eszközeidet csatlakozással/leválasztással és akkumulátorszintekkel. Egy új párosítását a [hang és Bluetooth](#sound-and-bluetooth) tárgyalja.
- Az **Energiaellátás** panel mutatja az akkumulátorod töltöttségét, méretét és állapotát, és hogy mennyit fogyasztott az utolsó alvás. Grafikonon ábrázolja az elmúlt 24 óra akkumulátorszintjét és hálózati áramon töltött idejét (vidd az egeret egy óra fölé, hogy lásd, mit használt) a képernyő-be kapcsolási időd mellett. Korlátozza a töltést is az akkumulátor kímélésére (egyszeri 100%-ra feltöltéssel utazáshoz), és energiaellátási profilokat vált (külön választást jegyez meg akkumulátorra és AC-re).
- A **Kijelző** panel egyszerre egy kijelzőt mutat, annak fényerejével, szövegméretével, méretezésével, felbontásával és frissítési gyakoriságával. Egynél több képernyő esetén egy térkép mutatja alatta mindet a relatív méretükben: húzz egyet a másik mellé az elrendezésükhöz, jobb kattintással forgass el egyet, vagy váltsd az egész összeállítást Extend és Mirror között. Lásd a [monitorok](34-monitors.md) részt bővebben.
- Az **Óra** egy havi rácsot nyit ISO-hétszámokkal és hónapléptetéssel.
- A **Világóra** városonként egy sort tart, annak időjárásával és azzal, hogyan telik ott a nap. A keresés településeket is talál, nem csak időzónákat, így Fort Lauderdale Fort Lauderdale, és nem New York. Ha a felül lévő sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy. Válassz valahol egy másik időzónában, és a rendszeróra is oda költözik, ami utazáskor hasznos. Vidd az egeret egy város fölé, és kattints a személy gombra, hogy megmondd, ki lakik ott: sima nevek, vagy `@` GitHub-fogantyúk, hogy az arcuk is jöjjön velük.

Minden panel fogadja a billentyűzetet is az egér mellett: a nyilak mozgatnak, a `Return` aktivál, a `Tab` a szomszédos panelre lép, az `Esc` pedig bezár.

A `Super + Ctrl + 1-9` a jobb szakasz paneljeit számolja balról jobbra, kihagyva a tálcát, mivel annak nincs saját panelje. Így a szám ahhoz az ikonhoz illik, amelyre mutatnál.

### Tailscale és Dropbox

Két további widget csak akkor jelenik meg a felső sávon, ha telepíted a hozzá tartozó szolgáltatást a _Telepítés > Szolgáltatás_ alól, és mindkettő többet tesz a státuszjelentésnél. Magukat a szolgáltatásokat lásd a [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md) részben.

A **Tailscale** panel csatlakozik a tailnetedhez és leválaszt róla (arról a privát hálózatról, amelyet a Tailscale készít a gépeidből), fiókok között vált, és kilépési csomópontot választ, egy gépet, amelyen keresztül az internetforgalmad távozik (a saját gépeid és a Mullvad régiók is megjelennek azon a listán).

A gépeidet is böngészi. Egy kiválasztottal az `s` fájlokat küld neki Taildropon, a Tailscale fájlátvitelén keresztül, amely a leggyorsabb módja egy fájl telefonodra vagy egy másik laptopra juttatásának. A `c` a gép IP-jét másolja, az `n` a nevét, a `d` pedig a teljes DNS-nevét. Minden gépsoron van küldés gomb is, ha inkább kattintanál. Ugyanez a terminálból: `omarchy tailscale send <machine> [file...]`. Lásd a [hálózatkezelés](36-networking.md) részt bővebben.

A **Dropbox** panel kezeli a bejelentkezést, mutatja, mennyi tárhelyet használtál, és listázza a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása leveszi a widgetjét a felső sávról.

## Hang és Bluetooth

Két panel fed le mindent arról, amit hallasz, és ami téged hall: a Hang a `Super + Ctrl + A` billentyűvel és a Bluetooth a `Super + Ctrl + B` billentyűvel. Mindkettő megnyílik a felső sávbeli ikonjáról is.

### Bluetooth-fejhallgatók, hangszórók, egerek és billentyűzetek csatlakoztatása

1. Tedd az eszközt párosítási módba. Ez általában a bekapcsoló- vagy Bluetooth-gomb hosszú nyomva tartása, amíg egy fény villogni nem kezd.
2. Nyisd meg a Bluetooth panelt a `Super + Ctrl + B` billentyűvel. Amint megnyílik, keres. Ha a Bluetooth ki van kapcsolva, először kapcsold be a panelben.
3. Keresd meg az eszközt az _ELÉRHETŐ_ alatt, és nyomd meg a _Párosítás_ gombot.

Ennyi. Az eszköz felkerül a _CSATLAKOZTATVA_ alá, és onnantól magától újracsatlakozik, amikor a közelben bekapcsolják. Távollétében a panelben marad a _PÁROSÍTVA_ alatt, ahol kézzel _Csatlakoztathatod_, _Leválaszthatod_, vagy _Elfelejtheted_ az újrakezdéshez.

Ha a hang továbbra is a laptopból jön a fejhallgató csatlakozása után, válaszd ki azt kimenetként a Hang panelben.

### Annak kiválasztása, honnan jön ki és hová megy be a hang

A Hang panelnek három része van:

- Az _KIMENET_ részben van a hangerő, és minden hely, ahová a hang mehet: laptop hangszórók, fejhallgató, egy monitor HDMI-n keresztül, egy Bluetooth hangszóró. Kattints egyre, hogy mindent oda küldj, beleértve azt is, ami már szól. A zajszűrős AirPods itt mutatja az akkumulátorát és három hallgatási módját is: a _Noiseless_ kizárja a világot, az _Adaptive_ alkalmazkodik hozzá, a _Transparent_ pedig beengedi.
- A _BEMENET_ ugyanezt teszi a mikrofonokkal.
- A _FORRÁSOK_ minden éppen hangot adó alkalmazást felsorol saját hangerővel, így lehalkíthatsz egy böngészőfület vagy egy játékot anélkül, hogy a többihez hozzányúlnál. Csak akkor jelenik meg, amíg valami szól.

A billentyűzeten a hangerő- és némítóbillentyűk azt teszik, amit várnál, és az `Alt` a hangerő fel- vagy lebillentyűvel finomabb lépésekben mozgat. A `Shift + Mute` a következő kimenetre ugrik, amely a gyors módja a hangszórók és a fejhallgató közötti váltásnak. A mikrofonnémító billentyű némítja a mikrofont.

### A terminálból

| Parancs | Mit csinál |
| --- | --- |
| `omarchy bluetooth status` | Be van-e kapcsolva a Bluetooth, és mi van csatlakoztatva |
| `omarchy bluetooth on`, `off`, `toggle` | A Bluetooth rádió, újraindításokon át megjegyzett módon |
| `omarchy bluetooth scan` | Közeli eszközök keresése |
| `omarchy bluetooth pair "AirPods Pro"` | Egy eszköz párosítása, megbízhatóvá tétele és csatlakoztatása név vagy cím alapján |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Ugyanaz, mint a panel gombjai |
| `omarchy audio output switch` | Ugrás a következő kimenetre |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hangerő, vagy `+1` és `-1` a finom lépésekhez |
| `omarchy audio input mute` | A mikrofon némítása vagy némításának feloldása |

Ha a hang vagy a Bluetooth teljesen leáll, lásd a [hibaelhárítás](50-troubleshooting.md) részt.

## Jelzők

A középen lévő kis csoport a jelzők widget. Ezek állapotjelek a bekapcsolt módjaidhoz: ne zavarjanak, éjszakai fény, egy sorban álló [emlékeztető](13-reminders.md), egy aktív képernyőfelvétel és ébren maradás, plusz piros figyelmeztetések, amíg a jelszó nélküli sudo vagy a [jelszó nélküli bejelentkezés](49-security.md#passwordless-login) be van kapcsolva. Kivilágosodnak, amikor a mód aktív, egyébként félreállnak. Vidd az egeret közvetlenül melléjük, oda, ahol az inaktívak ülnének, és azok elhalványulva beúsznak, így rákattinthatsz egyre a bekapcsolásához anélkül, hogy tudnád a gyorsbillentyűjét. Egy aktívra kattintva újra kikapcsolod. Egy további csak állapotot jelez: egy távoli munkamenet pirosan világít, amíg valaki gliff-en keresztül csatlakozik ehhez a géphez. Magukat a módokat a [kapcsolók](16-toggles-idle-screensaver.md) tárgyalja.

Ha inkább mindig láthatók legyenek, állítsd az `alwaysShow` értékét `true`-ra az `omarchy.indicators` bejegyzésen [a konfigurációs fájlban](#the-config-file). És ha csak néhányuk érdekel, sorold fel a kívántakat az `items` mezőben: `["Dnd", "Reminder", "NightLight"]`. Egynél több jelzők widgeted is lehet, így a különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

Nem kell konfigurációs fájlt megnyitnod a dolgok mozgatásához. Az egérrel csinálod:

- **A sáv mozgatása.** Ragadj meg egy üres foltot a sávon a közép körül, és húzd egy másik képernyőszél felé, és a sáv oda költözik. Bal, jobb, fent vagy lent egyaránt működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonos formákra váltanak vissza). A kattintva tartás ugyanezt a húzást indítja.
- **A hátterének megváltoztatása.** Kattints duplán bal gombbal ugyanarra az üres helyre a sáv hátterének léptetéséhez átlátszóról üvegesre, majd átlátszatlanra.
- **Egy widget mozgatása.** Húzz bármely widgetet az átrendezéséhez vagy egy másik szakaszba dobásához. A többi widget szétcsúszik, hogy helyet csináljon ott, ahol landolni fog.

A sáv közepe egy doboz: ami benne van, egy csoportként középen marad, és a két oldalán lévő widgetek a széleiről lógnak. Amíg egy widgetet húzol, a doboz körvonalként jelenik meg, vagy egy vonalként a sávon át, amikor üres, és bele vagy mellé ejtheted. Amikor egy ejtés a dobozban landolna, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amelyet szeretnél kéznél tartani, de nem mindig szem előtt, mehet a tálca fiókjába: húzd a tálcára, és a fiók kinyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, valahányszor a fiók megjelenik, és nyitva tartja a fiókját, amíg a panelje fent van. Húzd vissza a sávra, hogy visszategyed.

Ha inkább menüből választanál, a _Megjelenés > Menüsáv_ alatt van a pozíció, a _Háttér_ pedig kiválasztja, hogyan rajzolódik a sáv: _Átlátszatlan_, _Üveges_ (átlátszó, a mögötte lévő elmosásával), vagy _Átlátszó_.

Ugyanezeknek parancsaik is vannak, ami az, amit egy [dotfiles](44-dotfiles.md) összeállításhoz akarsz:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Egy widget teljes hozzáadásához vagy eltávolításához használd a plugin parancsokat. Az `omarchy plugin list` kiír minden widgetet, amelyről a shell tud, az azonosítójával együtt, és aztán:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Egy tálca vagy egy menüsáv

Három további widget van beépítve és alapértelmezés szerint kikapcsolva, egy olyan sávhoz, amely úgy működik, mint amelyikről a számítógépedről jöttél. A sávon jelennek meg fent vagy lent.

| Widget | Mi ez | Bekapcsolása |
| --- | --- | --- |
| Ablaklista | Az munkaterület ablakai ikon és cím szerint. Kattints egyre a fókuszálásához, vagy a jelenlegi minimalizálásához; a középső kattintás bezárja | `omarchy plugin enable omarchy.window-list` |
| Menüsáv | Menük az éppen használt alkalmazáshoz és annak ablakaihoz, és egy a rendszerhez, amikor az Omarchy menü nincs a sávon | `omarchy plugin enable omarchy.menu-bar` |
| Képernyőcím | Az Omarchy verzió és a szabad memória | `omarchy plugin enable omarchy.screen-title` |

Az ablaklista és a menüsáv a minimalizált ablakokat is visszahozza, így bármelyik bekapcsolásával kikapcsolhatod a dokkot, és még mindig minimalizálhatsz.

Az Omarchy menü egy szót is hordozhat a logója mellett, például Start:

```bash
omarchy bar set omarchy.menu label Start
```

## A sáv elrejtése

A `Super + Shift + Space` kapcsolja ki és vissza a sávot. A panelek és gyorsbillentyűk továbbra is működnek, csak visszakapod a pixeleket. A menüben is megtalálható a _Megjelenés > Menüsáv > Elrejtés_ alatt.

## A konfigurációs fájl

Mindez a `~/.config/omarchy/shell.json` fájlban tárolódik, a `bar` kulcs alatt. Íme egy rövidített változat:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai soron belül ülnek azon a bejegyzésen. Nincs külön beállításfájl és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás léptet) és `verticalFormat` értékei mind ott élnek a `{ "id": "omarchy.clock" }` bejegyzésen.

A `center` a doboz a sáv közepén: minden, ami benne van, egy csoportként a képernyő közepére kerül. A `centerBegin` és a `centerEnd` a doboz két oldaláról lóg, így marad az óra pontosan középen, miközben az időjárás és a frissítési jelvény jön és megy. Tégy egynél több widgetet a `center` mezőbe, és együtt kerülnek középre; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkozik.

Egy szabály, amelyet érdemes magadévá tenni: **amint megvan a saját `shell.json` fájlod, az számít**. Amíg semmit sem szabtál testre, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, amikor elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tiéd lesz. Az Omarchy nem egyesíti az alapértelmezéseit a fájlodba, így a jövőbeli Omarchy-kiadások új alapértelmezett widgetjei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` bármikor visszaállítja a szállított elrendezést, amikor tiszta lapot akarsz.

Ugyanez a fájl tartja a tétlenségi időzítéseidet is a legfelső szinten, a `bar` kulcson kívül. Lásd a [tétlenség](16-toggles-idle-screensaver.md#idle) részt.
