# A felső sáv

A képernyő tetején végigfutó csík a felső sáv. Megmutatja a munkatereidet, az órát, valamint a hang, a hálózat, az akkumulátor és a többi állapotát, és minden ikonja megnyit egy panelt, ahol ezeket módosíthatod. Ez az asztal egyetlen darabja, ami mindig a képernyőn van, szóval érdemes tudni, mit csinálnak azok a kis jelek.

A felső sáv az Omarchy shell része, azé az egyetlen programé, amely a menüt, az értesítéseket, a hangerő- és fényerő-felbukkanókat, valamint a zárolási képernyőt is rajzolja. Ezért illeszkedik tökéletesen minden máshoz a témája, és ezért nyílik meg egy panel azonnal, új alkalmazás indítása helyett.

## Mi van rajta alapból

A felső sávnak három szakasza van:

- **Bal:** az Omarchy logó (amely megnyitja az Omarchy menüt) és a munkaterület-jelzők.
- **Közép:** az állapot[jelzők](#indicators), az óra, az Elsewhen (egy világóra), az időjárás és egy Omarchy-frissítési jelvény.
- **Jobb:** a rendszertálca (a futó alkalmazások ikonjai), a billentyűzetkiosztás, az ügynökök, a bluetooth, a hang, a hálózat, a kijelző és az energia.

![A felső sáv bal oldala: az Omarchy logó és a munkaterület-számok](images/top-bar-left.webp)
![A felső sáv közepe: állapotjelzők, az óra, a világóra és az időjárás](images/top-bar-center.webp)

![A felső sáv jobb oldala: a tálca, majd ügynökök, bluetooth, hang, kijelző, hálózat és energia](images/top-bar-right.webp)

Ezek közül néhány csak akkor jelenik meg, amikor mondanivalója van:

- A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módot állítottál be.
- A frissítési jelvény csak akkor jelenik meg, amikor Omarchy-frissítés vár rád.
- Egy kamera-widget jelenik meg a jobb oldalon, amíg a webkamerád használatban van, a képéhez tartozó gamma-, kontraszt- és telítettségbeállításokkal.
- Egy Shure MV7+ widget jelenik meg a jobb oldalon, amíg az a mikrofon csatlakoztatva van.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több reagál a görgetésre is. Ezt szokták elszalasztani az emberek: a jobb és a középső gomb rejti a jó dolgok nagy részét.

| Widget | Bal | Jobb | Középső / görgetés |
| --- | --- | --- | --- |
| Menü | Omarchy menü | Új terminál | — |
| Munkaterek | Az adott munkaterületre fókuszál ezen a monitoron | — | Görgetés: következő/előző munkaterület |
| Óra | Naptár felbukkanó | Vált a címkeformátumok között | Középső: időzóna-választó |
| Világóra | Világóra-panel | Frissítés | Középső: frissítés |
| Időjárás | Előrejelzés felbukkanó | Teljes időjárás értesítésként | Középső: frissítés |
| Hang | Hangpanel | Némítás | Középső: panel · görgetés: hangerő |
| Mikrofon | A mikrofon némítása | — | Középső: hangpanel · görgetés: bemeneti hangerő |
| Hálózat | Hálózati panel | — | — |
| Bluetooth | Bluetooth-panel | A rádió ki-/bekapcsolása | — |
| Kijelző | Kijelzőpanel | — | Görgetés: fényerő |
| Energia | Energiapanel | Az akkumulátorszázalék ki-/bekapcsolása | — |
| Média | Lejátszás/szünet | Borítókép felbukkanó | Középső: következő · görgetés: előző/következő |
| Ügynökök | Ügynökök panel | Az ügynököd indítása | Középső: használat frissítése |
| Tálca | Vidd fölé az egeret a fiók felfedéséhez | Jobb kattintás a sarokjelre a kezeléséhez | — |
| Omarchy-frissítés | A frissítés futtatása | — | — |

A táblázatban szereplő dolgok nem mind vannak ott a felső sávodon gyárilag. A média-widget (ami éppen szól, görgetett számcímmel és előadóval) és a mikrofon-widget is be van építve, de alapból ki van kapcsolva. Add hozzá őket, ha akarod, ahogy [a sáv átrendezése](#rearranging-the-bar) alatt szerepel.

## A panelek

Egy ikonra kattintva a felső sávon megnyílik egy panel, ami rendes felbukkanó ablak csúszkákkal, listákkal és billentyűzetes navigációval, nem holmi eszköztipp. Mindegyiknek van gyorsbillentyűje is, szóval sosem kell egy 16 pixeles jelre céloznod:

| Gyorsbillentyű | Panel |
| --- | --- |
| `Super + Ctrl + A` | Hang |
| `Super + Ctrl + N` | Hálózat |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Kijelző |
| `Super + Ctrl + P` | Energia |
| `Super + Ctrl + Alt + D` | Naptár |
| `Super + Ctrl + Alt + E` | Világóra |
| `Super + Ctrl + X` | Ügynökök |
| `Super + Ctrl + 1-9` | A jobb oldali szakasz n-edik paneljének ki-/bekapcsolása |

A Bluetooth, a Hang, a Kijelző és az Energia az Omarchy menüben is megtalálható a _Setup > Hardware_ alatt, a Wi-Fi pedig a _Setup > Network_ alatt, mindegyik addig, amíg az ikonja a sávon van.

A panelek nem kijelzők. Ezeken ténylegesen elintézed a dolgot:

- A **Hang** panelen van egy fő hangerőcsúszka, egy kimeneti eszközválasztó és egy alkalmazásonkénti keverő, szóval lehalkíthatod azt az egy böngészőlapot anélkül, hogy minden máshoz hozzányúlnál.
- A **Hálózat** Wi-Fi-hálózatokat keres, mutatja a jelerősséget, csatlakozik, és engedi kiválasztani a DNS-szolgáltatót.
- A **Bluetooth** felsorolja az eszközeidet csatlakozás-/lecsatlakozáslehetőséggel és akkumulátorszintekkel. Egy új párosítását a [hang és Bluetooth](#sound-and-bluetooth) tárgyalja.
- Az **Energia** mutatja az akkumulátorod töltöttségét, méretét és egészségét, és hogy mennyit fogyasztott az utolsó alvás. Diagramon ábrázolja az elmúlt 24 óra akkumulátorszintjét és hálózati áramon töltött idejét (vidd az egeret egy óra fölé, hogy lásd, mennyit használt) a képernyőd bekapcsolva töltött ideje mellett. Korlátozza a töltést is az akkumulátor kímélésére (egyszeri 100%-ra feltöltéssel utazáshoz), és vált az energiaprofilok között (külön választást jegyez meg akkumulátorra és AC-re).
- A **Kijelző** egyszerre egy kijelzőt mutat, annak fényerejével, szövegméretével, méretezésével, felbontásával és frissítési gyakoriságával. Egynél több képernyő esetén egy térkép mutatja alatta mindet a relatív méreteikkel: húzz egyet egy másik mellé az elrendezésükhöz, kattints jobb gombbal egyre az elforgatásához, vagy váltsd át az egész összeállítást Extend és Mirror között. Lásd a [monitorok](34-monitors.md) oldalt továbbiakért.
- Az **Óra** egy havi rácsot nyit meg ISO-hétszámokkal és hónapok közötti léptetéssel.
- A **Világóra** városonként egy sort tart, annak időjárásával és azzal, hogyan telik ott a nap. A keresés településeket is talál időzónák mellett, szóval a Fort Lauderdale Fort Lauderdale, és nem New York. Ha a felül lévő sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy. Válassz valahol egy másik időzónában, és a rendszerórád is oda költözik, ami utazáskor kapóra jön. Vidd az egeret egy város fölé, és kattints a személy gombra, hogy megmondd, ki lakik ott: sima nevek, vagy `@` GitHub-azonosítók, hogy az arcuk is jöjjön velük.

Minden panel fogadja a billentyűzetet az egér mellett: a nyilak mozognak, a `Return` aktivál, a `Tab` a szomszédos panelre lép, az `Esc` pedig bezár.

A `Super + Ctrl + 1-9` balról jobbra számolja a paneleket a jobb oldali szakaszban, kihagyva a tálcát, mivel annak nincs saját panelje. Szóval a szám ahhoz az ikonhoz illik, amelyre mutatnál.

### Tailscale és Dropbox

Két további widget csak akkor jelenik meg a felső sávon, ha telepíted a hozzá illő szolgáltatást az _Install > Service_ alól, és mindkettő többet tesz az állapotjelentésnél. Magukért a szolgáltatásokért lásd a [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md) oldalt.

A **Tailscale** panel csatlakoztatja és lecsatlakoztatja a tailnetedet (azt a privát hálózatot, amelyet a Tailscale a gépeidből csinál), vált a fiókok között, és kiválaszt egy exit node-ot, egy gépet, amelyen keresztül a internetforgalmad kilép (a saját gépeid és a Mullvad-régiók is megjelennek azon a listán).

A gépeid között is böngészik. Eggyel kiválasztva az `s` fájlokat küld neki Taildropon át, a Tailscale fájlátvitelén, ami a leggyorsabb módja egy fájl átjuttatásának a telefonodra vagy egy másik laptopra. A `c` kimásolja a gép IP-jét, az `n` a nevét, a `d` pedig a teljes DNS-nevét. Minden gépsoron van küldés gomb is, ha inkább kattintanál. Ugyanez terminálból: `omarchy tailscale send <machine> [file...]`. Lásd a [hálózat](36-networking.md) oldalt továbbiakért.

A **Dropbox** panel kezeli a bejelentkezést, mutatja, mennyi tárhelyet használtál, és felsorolja a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása leveszi a widgetjét a felső sávról.

## Hang és Bluetooth

Két panel fed le mindent arról, amit hallasz és ami téged hall: a Hang a `Super + Ctrl + A` billentyűvel és a Bluetooth a `Super + Ctrl + B` billentyűvel. Mindkettő megnyílik a felső sávon lévő ikonjáról is.

### Bluetooth-fejhallgatók, hangszórók, egerek és billentyűzetek csatlakoztatása

1. Tedd az eszközt párosítási módba. Ez általában hosszú nyomás a bekapcsoló- vagy Bluetooth-gombján, amíg egy fény villogni nem kezd.
2. Nyisd meg a Bluetooth-panelt a `Super + Ctrl + B` billentyűvel. Amint megnyílik, keres. Ha a Bluetooth ki van kapcsolva, előbb kapcsold be a panelen.
3. Keresd meg az eszközt az _AVAILABLE_ alatt, és nyomd meg a _Pair_ gombot.

Ennyi. Az eszköz felkerül a _CONNECTED_ alá, és onnantól magától újracsatlakozik, amikor a közelben bekapcsolod. Amíg távol van, a panelben marad a _PAIRED_ alatt, ahol kézzel _Connect_ segítségével csatlakoztathatod, _Disconnect_ segítségével lecsatlakoztathatod, vagy _Forget_ segítségével elfelejtetheted, hogy elölről kezdhesd.

Ha a hang továbbra is a laptopból jön, miután a fejhallgató csatlakozott, válaszd ki azt kimenetként a Hang panelen.

### Annak kiválasztása, honnan jön ki és hová megy be a hang

A Hang panelnek három része van:

- Az _OUTPUT_ részben van a hangerő, és minden hely, ahová a hang mehet: laptop-hangszórók, fejhallgató, egy monitor HDMI-n át, egy Bluetooth-hangszóró. Kattints egyre, hogy mindent oda küldj, beleértve azt is, ami már szól. A zajszűrős AirPods itt mutatja az akkumulátorát és három hallgatási módját is: a _Noiseless_ kizárja a világot, az _Adaptive_ alkalmazkodik hozzá, a _Transparent_ pedig beengedi.
- Az _INPUT_ ugyanezt teszi a mikrofonokkal.
- A _SOURCES_ felsorol minden alkalmazást, amely éppen hangot ad ki, saját hangerővel, szóval lehalkíthatsz egy böngészőlapot vagy egy játékot anélkül, hogy a többihez hozzányúlnál. Csak akkor jelenik meg, amikor valami szól.

A billentyűzeten a hangerő- és némítógombok azt teszik, amit várnál, az `Alt` a hangerő fel- vagy lebillentyűvel finomabb lépésekben mozog. A `Shift + Mute` a következő kimenetre ugrik, ami a gyors módja a hangszórók és a fejhallgató közötti váltásnak. A mikrofonnémító gomb némítja a mikrofont.

### Terminálból

| Parancs | Mit csinál |
| --- | --- |
| `omarchy bluetooth status` | Hogy a Bluetooth be van-e kapcsolva, és mi csatlakozik |
| `omarchy bluetooth on`, `off`, `toggle` | A Bluetooth-rádió, újraindításokon át megjegyezve |
| `omarchy bluetooth scan` | Közeli eszközök keresése |
| `omarchy bluetooth pair "AirPods Pro"` | Egy eszköz párosítása, megbízhatóvá tétele és csatlakoztatása névről vagy címről |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Ugyanaz, mint a panel gombjai |
| `omarchy audio output switch` | Ugrás a következő kimenetre |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hangerő, vagy `+1` és `-1` finom lépésekhez |
| `omarchy audio input mute` | A mikrofon némítása vagy némításának feloldása |

Ha a hang vagy a Bluetooth teljesen leáll, lásd a [hibaelhárítás](50-troubleshooting.md) oldalt.

## Jelzők

A középen lévő kis csoport a jelzők widget. Ezek állapotjelek a bekapcsolt módjaidhoz: ne zavarjanak, éjszakai fény, egy sorba állított [emlékeztető](13-reminders.md), egy aktív képernyőfelvétel és ébren maradás, valamint vörös figyelmeztetések, amíg a jelszó nélküli sudo vagy a [jelszó nélküli bejelentkezés](49-security.md#passwordless-login) be van kapcsolva. Kivilágosodnak, amikor a mód aktív, egyébként félreállnak. Vidd az egeret közvetlenül melléjük, ahol az inaktívak ülnének, és azok elhalványítva beúsznak, szóval rákattinthatsz egyre a bekapcsolásához anélkül, hogy tudnád a gyorsbillentyűjét. Egy aktívra kattintva az kikapcsol. Egy további csak állapotot jelez: egy távoli munkamenet vörösen világít, amíg valaki gliff-en át csatlakozik ehhez a géphez. Magukat a módokat a [kapcsolók](16-toggles-idle-screensaver.md) tárgyalják.

Amíg az [Omarchy Dictation](15-text-extraction-dictation.md) hallgat, egy mikrofon jelenik meg a sávban. Kattints rá a felvétel leállításához és a szöveg beillesztéséhez.

Ha inkább mindig láthatók lennének, állítsd az `alwaysShow` értékét `true`-ra az `omarchy.indicators` bejegyzésen [a konfigurációs fájlban](#the-config-file). És ha csak néhányuk érdekel, sorold fel a kívántakat az `items` mezőben: `["Dnd", "Reminder", "NightLight"]`. Egynél több jelzőwidgeted is lehet, szóval különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

Nem kell konfigurációs fájlt nyitnod a dolgok mozgatásához. Egérrel csinálod:

- **A sáv mozgatása.** Ragadj meg egy üres foltot a sávon a közép körül, és húzd egy másik képernyőszél felé, és a sáv oda költözik. Balra, jobbra, felülre vagy alulra mind működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonból álló formákra esnek vissza). A kattintva tartás ugyanezt a húzást indítja.
- **A hátterének megváltoztatása.** Kattints dupla bal kattintással ugyanarra az üres helyre, hogy a sáv hátterét átlátszóról üvegesre, majd átlátszatlanra váltsd körben.
- **Egy widget mozgatása.** Húzz bármely widgetet az átrendezéséhez vagy egy másik szakaszba dobásához. A többi widget szétcsúszik, hogy helyet csináljon ott, ahová érkezni fog.

A sáv közepe egy doboz: ami benne van, az egy csoportként középen marad, és a két oldalán lévő widgetek a széleihez lógnak. Amíg egy widgetet húzol, a doboz körvonalként látszik, vagy egy vonalként a sávon át, amikor üres, és beleejtheted vagy mellé ejtheted. Amikor egy ejtés a dobozba érkezne, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amelyet kéznél akarsz, de nem mindig szem előtt, mehet a tálca fiókjába: húzd a tálcára, és a fiók megnyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, amikor a fiók is, és nyitva tartja a fiókját, amíg a panelje fent van. Húzd vissza a sávra, hogy visszategyed.

Ha inkább menüből választanál, az _Appearance > Menu Bar_ helyen van a pozíció, a _Background_ pedig kiválasztja, hogyan rajzolódjon a sáv: _Opaque_, _Glassy_ (átlátszó, a mögötte lévő elmosásával), vagy _Clear_.

Ugyanezekhez parancsok is tartoznak, ami az, amit egy [dotfiles](44-dotfiles.md) összeállításhoz akarsz:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Egy widget teljes hozzáadásához vagy eltávolításához használd a pluginparancsokat. Az `omarchy plugin list` kiír minden widgetet, amelyről a shell tud, az azonosítójával együtt, és aztán:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tálca vagy menüsáv

Három további widget van beépítve és alapból kikapcsolva, egy olyan sávhoz, amely úgy működik, mint amelyik arról a számítógépről származik, ahonnan jöttél. Egy felül vagy alul lévő sávon jelennek meg.

| Widget | Mi ez | Bekapcsolás |
| --- | --- | --- |
| Ablaklista | A munkaterület ablakai ikon és cím szerint. Kattints egyre a fókuszálásához, vagy a sajátod minimalizálásához; középső kattintás bezárja | `omarchy plugin enable omarchy.window-list` |
| Menüsáv | Menük az alkalmazáshoz, amelyben vagy, és annak ablakaihoz, és egy a rendszerhez, amikor az Omarchy menü nincs a sávon | `omarchy plugin enable omarchy.menu-bar` |
| Képernyőcím | Az Omarchy verziója és a szabad memória | `omarchy plugin enable omarchy.screen-title` |

Az ablaklista és a menüsáv a minimalizált ablakokat is visszahozza. Egyik nélkül egy kikapcsolt dokkoló előjön, amíg egy ablak minimalizálva van.

Az Omarchy menü egy szót is viselhet a logója mellett, például Start:

```bash
omarchy bar set omarchy.menu label Start
```

## A sáv elrejtése

A `Super + Shift + Space` ki- és visszakapcsolja a sávot. A panelek és gyorsbillentyűk tovább működnek, csak visszakapod a pixeleket. A menüben is ott van az _Appearance > Menu Bar > Hide_ alatt.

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

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai soron belül, azon a bejegyzésen ülnek. Nincs külön beállításfájl és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás vált körben) és `verticalFormat` mezője mind ott él a `{ "id": "omarchy.clock" }` bejegyzésen.

A `center` a doboz a sáv közepén: minden, ami benne van, a képernyőn középre van igazítva egy csoportként. A `centerBegin` és a `centerEnd` a doboz két oldalához lóg, ettől marad az óra halálpontosan középen, ahogy az időjárás és a frissítési jelvény jön és megy. Tégy egynél több widgetet a `center` mezőbe, és együtt lesznek középre igazítva; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkoznak.

Egy szabály, amit érdemes észben tartani: **amint megvan a saját `shell.json` fájlod, az az, ami számít**. Amíg semmit sem szabtál testre, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, amikor elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tied. Az Omarchy nem keveri bele az alapértelmezéseit a fájlodba, szóval a jövőbeli Omarchy-kiadások új alapértelmezett widgetjei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` visszateszi a gyári elrendezést, amikor tiszta lapot akarsz.

Ugyanaz a fájl tartja az üresjárati időzítéseidet is a legfelső szinten, a `bar` kulcson kívül. Lásd a [tétlenség](16-toggles-idle-screensaver.md#idle) oldalt.
