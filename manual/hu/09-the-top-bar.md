# A felső sáv

A képernyőd tetején végigfutó sáv a felső sáv. Megmutatja a munkatereidet, az órát, valamint a hang, a hálózat, az akkumulátor és a többi állapotát, és minden ikonja egy panelt nyit meg, ahol ezeket módosíthatod. Ez az asztal egyetlen darabja, ami mindig a képernyőn van, ezért érdemes tudni, mit csinálnak azok a kis jelek.

A felső sáv az Omarchy shell része, annak az egyetlen programnak, ami a menüt, az értesítéseket, a hangerő- és fényerő-felugrókat, valamint a zárolási képernyőt is rajzolja. Ezért illeszkedik tökéletesen minden máshoz a témája, és ezért nyílik meg egy panel azonnal, új alkalmazás indítása helyett.

## Mi van rajta alapértelmezetten

A felső sávnak három szakasza van:

- **Bal:** az Omarchy logó (ami az Omarchy menüt nyitja) és a munkatér-jelzők.
- **Közép:** az állapot[jelzők](#indicators), az óra, az Elsewhen (egy világóra), az időjárás és egy Omarchy frissítési jelvény.
- **Jobb:** a rendszertálca (a futó alkalmazások ikonjai), a billentyűzetkiosztás, az agentek, a bluetooth, a hang, a hálózat, a kijelző és az energia. Amikor többen [megosztják a számítógépet](49-security.md#sharing-a-computer), a végén ott van egy ikon a köztük való váltáshoz is.

![A felső sáv bal oldala: az Omarchy logó és a munkatérszámok](images/top-bar-left.webp)
![A felső sáv közepe: állapotjelzők, az óra, a világóra és az időjárás](images/top-bar-center.webp)

![A felső sáv jobb oldala: a tálca, majd az agentek, a bluetooth, a hang, a kijelző, a hálózat és az energia](images/top-bar-right.webp)

Ezek közül néhány csak akkor jelenik meg, amikor van mondanivalója:

- A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módot állítottál be.
- A frissítési jelvény csak akkor jelenik meg, ha Omarchy frissítés vár.
- Egy kamera-widget jelenik meg a jobb oldalon, amíg a webkamerád használatban van, a képéhez tartozó gammával, kontraszttal és telítettséggel.
- Egy Shure MV7+ widget jelenik meg a jobb oldalon, amíg az a mikrofon csatlakoztatva van.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több reagál a görgetésre is. Ezt szokták elszalasztani az emberek: a jobb és a középső gomb rejti a jó dolgok nagy részét.

| Widget | Bal | Jobb | Középső / görgetés |
| --- | --- | --- | --- |
| Menü | Omarchy menü | Új terminál | — |
| Munkaterek | Fókusz arra a munkatérre ezen a monitoron | — | Görgetés: következő/előző munkatér |
| Óra | Naptár felugró | A címkeformátum léptetése | Középső: időzóna-választó |
| Világóra | Világóra panel | Frissítés | Középső: frissítés |
| Időjárás | Előrejelzés felugró | Teljes időjárás értesítésként | Középső: frissítés |
| Hang | Hang panel | Némítás | Középső: panel · görgetés: hangerő |
| Mikrofon | A mikrofon némítása | — | Középső: hang panel · görgetés: bemeneti hangerő |
| Hálózat | Hálózat panel | — | — |
| Bluetooth | Bluetooth panel | A rádió be-/kikapcsolása | — |
| Kijelző | Kijelző panel | — | Görgetés: fényerő |
| Energia | Energia panel | Az akkumulátorszázalék be-/kikapcsolása | — |
| Média | Lejátszás/szünet | Borítókép felugró | Középső: következő · görgetés: előző/következő |
| Agentek | Agentek panel | Az agented indítása | Középső: használat frissítése |
| Tálca | Lebegtesd fölé a fiók felfedéséhez | Jobb kattintás a chevronra a kezeléshez | — |
| Omarchy frissítés | A frissítés futtatása | — | — |

Nem minden van rajta abból a táblázatból a felső sávodon gyárilag. A média-widget (ami éppen játszik, gördülő számmal és előadóval) és a mikrofon-widget is be van építve, de alapértelmezetten ki van kapcsolva. Add hozzá őket, ha akarod, ahogy [a sáv átrendezése](#rearranging-the-bar) alatt szerepel.

## A panelek

Egy ikonra kattintva a felső sávon egy panel nyílik meg, ami egy rendes felugró csúszkákkal, listákkal és billentyűzetes navigációval, nem egy tooltip. Mindegyiknek van gyorsbillentyűje is, így sosem kell egy 16 pixeles jelre céloznod:

| Gyorsbillentyű | Panel |
| --- | --- |
| `Super + Ctrl + A` | Hang |
| `Super + Ctrl + N` | Hálózat |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Kijelző |
| `Super + Ctrl + P` | Energia |
| `Super + Ctrl + Alt + D` | Naptár |
| `Super + Ctrl + Alt + E` | Világóra |
| `Super + Ctrl + X` | Agentek |
| `Super + Ctrl + 1-9` | Az n-edik panel be-/kikapcsolása a jobb oldali szakaszban |

A Bluetooth, a Hang, a Kijelző és az Energia az Omarchy menüben is ott van a _Beállítás > Hardver_ alatt, a Wi-Fi pedig a _Beállítás > Hálózat_ alatt, mindegyik addig, amíg az ikonja rajta van a sávon.

A panelek nem csak kijelzők. Ott végzed el ténylegesen a dolgot:

- A **Hang** panelen van egy fő hangerőcsúszka, egy kimeneti eszközválasztó és egy alkalmazásonkénti keverő, így lejjebb veheted azt az egyetlen böngészőlapot anélkül, hogy minden máshoz hozzányúlnál.
- A **Hálózat** Wi-Fi-t keres, mutatja a jelerősséget, csatlakozik, és DNS-szolgáltatót választhatsz vele.
- A **Bluetooth** felsorolja az eszközeidet csatlakozással/leválasztással és akkumulátorszintekkel. Egy új párosítása a [hang és Bluetooth](#sound-and-bluetooth) alatt szerepel.
- Az **Energia** megmutatja az akkumulátorod töltöttségét, méretét és egészségi állapotát, és hogy az utolsó alvás mennyi akkumulátort használt. Grafikont rajzol az akkumulátorszint és a hálózati tápláláson töltött idő elmúlt 24 órájáról (lebegtess egy óra fölé, hogy lásd, mit használt) a képernyő bekapcsolva töltött ideje mellett. Korlátozza is a töltést az akkumulátor kímélésére (egyszeri feltöltéssel 100%-ra, amikor utazol), és energia-profilokat vált (külön választást jegyez meg akkumulátorra és AC-re).
- A **Kijelző** egyszerre egy kijelzőt mutat, annak fényerejével, szövegméretével, méretezésével, felbontásával és frissítési gyakoriságával. Egynél több képernyővel alatta egy térkép mutatja mindet a relatív méretükben: húzz egyet egy másik mellé az elrendezésükhöz, kattints egyre jobb gombbal az elforgatásához, vagy váltsd át az egész felállást Extend és Mirror között. Lásd a [monitorok](34-monitors.md) részt bővebben.
- Az **Óra** egy havi rácsot nyit ISO hétszámokkal és hónapok léptetésével.
- A **Világóra** városonként egy sort tart, annak időjárásával és azzal, hogy halad a napja. A keresés városokat is talál az időzónák mellett, így Fort Lauderdale Fort Lauderdale, és nem New York. Ha a felül lévő sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy. Válassz ki egy másik időzónán lévő helyet, és a rendszerórád is oda költözik, ami utazáskor hasznos. Lebegtess egy város fölé, és kattints a személy gombra, hogy megmondd, ki lakik ott: sima nevek, vagy `@` GitHub handle-ök, hogy az arcukat is magukkal hozzák.

Minden panel a billentyűzetet is elfogadja az egér mellett: a nyilak mozgatnak, a `Return` aktivál, a `Tab` a szomszédos panelre lép, az `Esc` pedig bezár.

A `Super + Ctrl + 1-9` balról jobbra számolja a paneleket a jobb oldali szakaszban, kihagyva a tálcát, mivel annak nincs saját panelje. Így a szám megegyezik azzal az ikonnal, amire mutatnál.

### Tailscale és Dropbox

Két további widget jelenik meg a felső sávon csak akkor, amikor telepíted a megfelelő szolgáltatást a _Telepítés > Szolgáltatás_ alól, és mindkettő többet tesz az állapot jelentésénél. Magukat a szolgáltatásokat lásd a [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md) alatt.

A **Tailscale** panel csatlakoztatja és leválasztja a tailnetedet (azt a privát hálózatot, amit a Tailscale csinál a gépeidből), fiókok között vált, és kilépési csomópontot választ, egy gépet, amelyen keresztül a internetforgalmad kilép (a saját gépeid és a Mullvad régiók is megjelennek azon a listán).

A gépeidet is böngészi. Egy kiválasztottal az `s` fájlokat küld rá Taildropon, a Tailscale fájlátvitelén keresztül, ami a leggyorsabb módja egy fájl átjuttatásának a telefonodra vagy egy másik laptopra. A `c` a gép IP-jét másolja, az `n` a nevét, a `d` pedig a teljes DNS-nevét. Minden gépsoron van egy küldés gomb is, ha inkább kattintanál. Ugyanez a terminálból: `omarchy tailscale send <machine> [file...]`. Lásd a [hálózat](36-networking.md) részt bővebben.

A **Dropbox** panel kezeli a bejelentkezést, megmutatja, mennyi tárhelyet használtál, és felsorolja a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása leveszi a widgetjét a felső sávról.

## Hang és Bluetooth

Két panel fed le mindent arról, amit hallasz, és ami hall téged: a Hang a `Super + Ctrl + A` és a Bluetooth a `Super + Ctrl + B` billentyűvel. Mindkettő a felső sávon lévő ikonjairól is megnyílik.

### Bluetooth fejhallgatók, hangszórók, egerek és billentyűzetek csatlakoztatása

1. Tedd az eszközt párosítási módba. Az általában hosszú nyomás a bekapcsoló- vagy Bluetooth gombján, amíg egy fény villogni nem kezd.
2. Nyisd meg a Bluetooth panelt a `Super + Ctrl + B` billentyűvel. Amint megnyílik, keres. Ha a Bluetooth ki van kapcsolva, először kapcsold be a panelen.
3. Keresd meg az eszközt az _AVAILABLE_ alatt, és üsd le a _Pair_ gombot.

Ennyi. Az eszköz felkerül a _CONNECTED_ alá, és onnantól magától újracsatlakozik, amikor a közelben bekapcsolják. A panelen a _PAIRED_ alatt marad, amíg távol van, ahol kézzel _Connect_ segítségével csatlakoztathatod, _Disconnect_ segítségével leválaszthatod, vagy _Forget_ segítségével elfelejtheted, hogy elölről kezdhesd.

Ha a hang továbbra is a laptopból jön a fejhallgató csatlakozása után, válaszd ki azt kimenetnek a Hang panelen.

### A hang forrásának és céljának kiválasztása

A Hang panelnek három része van:

- Az _OUTPUT_ alatt van a hangerő, és minden hely, ahova hang mehet: laptop hangszórók, fejhallgató, egy monitor HDMI-n keresztül, egy Bluetooth hangszóró. Kattints egyre, hogy mindent oda küldj, beleértve azt is, ami már játszik. A zajszűrős AirPods eszközök itt mutatják az akkumulátorszintjüket és három hallgatási módjukat is: a _Noiseless_ kizárja a világot, az _Adaptive_ alkalmazkodik hozzá, a _Transparent_ pedig beengedi.
- Az _INPUT_ ugyanezt teszi a mikrofonokkal.
- A _SOURCES_ felsorol minden alkalmazást, ami éppen hangot ad, mindegyiket saját hangerővel, így lejjebb vehetsz egy böngészőlapot vagy egy játékot anélkül, hogy a többihez hozzányúlnál. Csak akkor jelenik meg, amíg valami játszik.

A billentyűzeten a hangerő- és némítógombok azt teszik, amit várnál, az `Alt` pedig a hangerő fel- vagy lekapcsolásával finomabb lépésekben mozog. A `Shift + Mute` a következő kimenetre ugrik, ami a gyors módja a hangszórók és a fejhallgató közötti váltásnak. A mikrofon némítógombja némítja a mikrofont.

### A terminálból

| Parancs | Mit csinál |
| --- | --- |
| `omarchy bluetooth status` | Be van-e kapcsolva a Bluetooth, és mi van csatlakoztatva |
| `omarchy bluetooth on`, `off`, `toggle` | A Bluetooth rádió, újraindításokon át megjegyezve |
| `omarchy bluetooth scan` | Közeli eszközök keresése |
| `omarchy bluetooth pair "AirPods Pro"` | Egy eszköz párosítása, megbízhatónak jelölése és csatlakoztatása, név vagy cím alapján |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Ugyanaz, mint a panel gombjai |
| `omarchy audio output switch` | Ugrás a következő kimenetre |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hangerő, vagy `+1` és `-1` a finom lépésekhez |
| `omarchy audio input mute` | A mikrofon némítása vagy némításának feloldása |

Ha a hang vagy a Bluetooth egyáltalán nem működik, lásd a [hibaelhárítás](50-troubleshooting.md) részt.

## Jelzők

A középen lévő kis csoport a jelzők widget. Ezek állapotjelek a bekapcsolt módjaidhoz: ne zavarjanak, éjszakai fény, egy sorba állított [emlékeztető](13-reminders.md), egy aktív képernyőfelvétel és ébren maradás, plusz figyelmeztetések, a legtöbb témában pirosan, amíg a jelszó nélküli sudo vagy a [jelszó nélküli bejelentkezés](49-security.md#passwordless-login) be van kapcsolva. Kivilágosodnak, amikor a mód aktív, egyébként félreállnak. Lebegtess közvetlenül mellettük, ahol az inaktívak ülnének, és azok elhalványulva megjelennek, így rákattinthatsz egyre a bekapcsolásához anélkül, hogy tudnád a gyorsbillentyűjét. Egy aktívra kattintva újra kikapcsolod. Egy további csak állapotot mutat: egy távoli munkamenet pirosan világít, amíg valaki gliff-en keresztül csatlakozik ehhez a géphez. Magukat a módokat a [kapcsolók](16-toggles-idle-screensaver.md) tárgyalja.

Amíg az [Omarchy Dictation](15-text-extraction-dictation.md) figyel, egy mikrofon jelenik meg a sávon. Kattints rá a felvétel leállításához és a szöveg beillesztéséhez.

Ha inkább mindig láthatók lennének, állítsd az `alwaysShow` értékét `true`-ra az `omarchy.indicators` bejegyzésen [a konfigurációs fájlban](#the-config-file). És ha csak néhányuk érdekel, sorold fel a kívántakat az `items` alatt: `["Dnd", "Reminder", "NightLight"]`. Egynél több jelzők widgeted is lehet, így különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

Nem kell konfigurációs fájlt megnyitnod a dolgok mozgatásához. Az egérrel teszed:

- **A sáv mozgatása.** Ragadj meg egy üres foltot a sávon a közép körül, és húzd egy másik képernyőszél felé, és a sáv oda költözik. Balra, jobbra, felülre vagy alulra is működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonos formákra váltanak vissza). A kattintva tartás ugyanezt a húzást indítja el.
- **A hátterének megváltoztatása.** Kattints duplán bal gombbal ugyanarra az üres helyre a sáv hátterének léptetéséhez átlátszóról üvegesre, majd átlátszatlanra.
- **Widget mozgatása.** Húzz bármely widgetet az átrendezéséhez, vagy dobj át egy másik szakaszba. A többi widget szétcsúszik, hogy helyet csináljon ott, ahova érkezni fog.

A sáv közepe egy doboz: ami benne van, az egy csoportként középen marad, és a két oldalán lévő widgetek a széleihez lógnak. Amíg egy widgetet húzol, a doboz körvonalként jelenik meg, vagy egy vonalként a sávon át, amikor üres, és beleejtheted vagy mellé ejtheted. Amikor egy ejtés a dobozba érkezne, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amit magad körül akarsz tartani, de nem mindig szem előtt, bekerülhet a tálca fiókjába: húzd a tálcára, és a fiók kinyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, amikor a fiók is, és nyitva tartja a fiókját, amíg a panelje nyitva van. Húzd vissza a sávra, hogy visszategyed.

Ha inkább menüből választanál, a _Megjelenés > Menüsáv_ alatt van a pozíció, a _Háttér_ pedig kiválasztja, hogyan rajzolódik a sáv: _Opaque_, _Glassy_ (átlátszó, a mögötte lévő elmosásával) vagy _Clear_.

Ugyanezeknek parancsaik is vannak, ami az, amit egy [dotfiles](44-dotfiles.md) felálláshoz akarsz:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Egy widget teljes hozzáadásához vagy eltávolításához használd a plugin parancsokat. Az `omarchy plugin list` kinyomtat minden widgetet, amit a shell ismer, az azonosítójával együtt, és utána:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Feladatsáv vagy menüsáv

Három további widget van beépítve és alapértelmezetten kikapcsolva, egy olyan sávhoz, ami úgy működik, mint amelyikről a számítógépedről jöttél. Egy felül vagy alul végigfutó sávon jelennek meg.

| Widget | Mi ez | Bekapcsolás |
| --- | --- | --- |
| Ablaklista | A munkatér ablakai ikon és cím szerint. Kattints egyre a fókuszálásához, vagy a jelenlegi minimalizálásához; középső kattintás bezárja | `omarchy plugin enable omarchy.window-list` |
| Menüsáv | Menük az alkalmazáshoz, amiben vagy, és annak ablakaihoz, és egy a rendszerhez, amikor az Omarchy menü nincs a sávon | `omarchy plugin enable omarchy.menu-bar` |
| Képernyőcím | Az Omarchy verziója és a szabad memória | `omarchy plugin enable omarchy.screen-title` |

Az ablaklista és a menüsáv a minimalizált ablakokat is visszahozza. Egyik nélkül egy kikapcsolt dock előjön, amíg egy ablak minimalizálva van.

Az Omarchy menü egy szót is hordozhat a logója mellett, például Start:

```bash
omarchy bar set omarchy.menu label Start
```

A menü a képernyő közepén nyílik meg. Ahhoz, hogy helyette a gombjához tapadva nyíljon meg, ahogy egy start menü teszi:

```bash
omarchy bar set omarchy.menu attached true --json
```

## A sáv elrejtése

A `Super + Shift + Space` kapcsolja ki és vissza a sávot. A panelek és gyorsbillentyűk továbbra is működnek, csak visszakapod a pixeleket. A menüben is ott van a _Megjelenés > Menüsáv > Elrejtés_ alatt.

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

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai soron belül, azon a bejegyzésen ülnek. Nincs külön beállításfájl és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás léptet) és `verticalFormat` értékei mind ott élnek a `{ "id": "omarchy.clock" }` elemen.

A `center` a sáv közepén lévő doboz: minden, ami benne van, egy csoportként a képernyő közepére kerül. A `centerBegin` és a `centerEnd` a doboz két oldalához lóg, így marad az óra pontosan középen akkor is, amikor az időjárás és a frissítési jelvény jön-megy. Tegyél egynél több widgetet a `center` alá, és együtt kerülnek középre; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkoznak.

Egy szabály, amit érdemes megjegyezni: **amint megvan a saját `shell.json` fájlod, az számít**. Amíg semmit nem szabtál testre, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, amikor elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tied lesz. Az Omarchy nem keveri bele az alapértelmezettjeit a fájlodba, így a jövőbeli Omarchy kiadások új alapértelmezett widgetjei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` visszaállítja a gyári elrendezést, amikor tiszta lapot akarsz.

Ugyanez a fájl tartja a tétlenségi időzítéseidet is a legfelső szinten, a `bar` kulcson kívül. Lásd a [tétlenség](16-toggles-idle-screensaver.md#idle) részt.
