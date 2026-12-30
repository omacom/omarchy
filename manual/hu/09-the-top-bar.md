# A felső sáv

A képernyőd tetején végighúzódó sáv a felső sáv. Megmutatja a munkatereidet, az órát, valamint a hang, a hálózat, az akkumulátor és a többi állapotát, és rajta minden ikon egy panelt nyit meg, ahol ezeket megváltoztathatod. Ez az asztal egyetlen eleme, amely mindig a képernyőn van, ezért érdemes tudni, mit csinálnak azok a kis jelek.

A felső sáv az Omarchy shell része, annak az egyetlen programnak, amely a menüt, az értesítéseket, a hangerő- és fényerő-felugró ablakokat és a zárolási képernyőt is rajzolja. Ezért illeszkedik tökéletesen minden máshoz a témában, és ezért nyílik meg egy panel azonnal, új alkalmazás indítása helyett.

## Mi van rajta alapértelmezés szerint

A felső sávnak három szakasza van:

- **Bal:** az Omarchy logó (amely megnyitja az Omarchy menüt) és a munkatérjelzők.
- **Közép:** az állapot[jelzők](#indicators), az óra, az Elsewhen (egy világóra), az időjárás és egy Omarchy frissítési jelvény.
- **Jobb:** a rendszertálca (a futó alkalmazások ikonjai), a billentyűzetkiosztás, az ügynökök, a bluetooth, a hang, a hálózat, a kijelző és az energia.

![A felső sáv bal oldala: az Omarchy logó és a munkatérszámok](images/top-bar-left.webp)
![A felső sáv közepe: állapotjelzők, az óra, a világóra és az időjárás](images/top-bar-center.webp)

![A felső sáv jobb oldala: a tálca, majd az ügynökök, a bluetooth, a hang, a kijelző, a hálózat és az energia](images/top-bar-right.webp)

Ezek közül néhány csak akkor jelenik meg, amikor mondanivalója van:

- A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módot állítottál be.
- A frissítési jelvény csak akkor jelenik meg, amikor Omarchy frissítés vár rád.
- A jobb oldalon egy kamera widget jelenik meg, amíg használatban van a webkamerád, a képéhez tartozó gammával, kontraszttal és telítettséggel.
- A jobb oldalon egy Shure MV7+ widget jelenik meg, amíg csatlakoztatva van az a mikrofon.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több közülük a görgetésre is reagál. Ez az a rész, amelyet az emberek kihagynak: a jobb és középső gombok rejtenek sok jó dolgot.

| Widget | Bal | Jobb | Középső / görgetés |
| --- | --- | --- | --- |
| Menü | Omarchy menü | Új terminál | — |
| Munkaterek | Arra a munkatérre fókuszál ezen a monitoron | — | Görgetés: következő/előző munkatér |
| Óra | Naptár felugró ablak | A címke formátumának váltogatása | Középső: időzóna-választó |
| Világóra | Világóra panel | Frissítés | Középső: frissítés |
| Időjárás | Előrejelzés felugró ablak | Teljes időjárás értesítésként | Középső: frissítés |
| Hang | Hangpanel | Némítás | Középső: panel · görgetés: hangerő |
| Mikrofon | A mikrofon némítása | — | Középső: hangpanel · görgetés: bemeneti hangerő |
| Hálózat | Hálózat panel | — | — |
| Bluetooth | Bluetooth panel | A rádió be-/kikapcsolása | — |
| Kijelző | Kijelzőpanel | — | Görgetés: fényerő |
| Energia | Energiapanel | Az akkumulátorszázalék be-/kikapcsolása | — |
| Média | Lejátszás/szünet | Borítókép felugró ablak | Középső: következő · görgetés: előző/következő |
| Ügynökök | Ügynökök panel | Az ügynököd indítása | Középső: a használat frissítése |
| Tálca | Tartsd fölötte a mutatót a fiók felfedéséhez | Jobb kattintás a chevronra a kezeléshez | — |
| Omarchy frissítés | A frissítés futtatása | — | — |

A táblázatban nem minden van alapból a felső sávodon. A média widget (ami éppen szól, görgetődő számmal és előadóval) és a mikrofon widget is be van építve, de alapértelmezés szerint ki van kapcsolva. Add hozzá őket, ha szeretnéd, ahogy [a sáv átrendezése](#rearranging-the-bar) alatt le van írva.

## A panelek

Egy ikonra kattintva a felső sávon megnyílik egy panel, amely egy rendes felugró ablak csúszkákkal, listákkal és billentyűzetes navigációval, nem pedig egy eszköztipp. Mindegyiknek van gyorsbillentyűje is, így soha nem kell egy 16 képpontos jelre célodnod:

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
| `Super + Ctrl + 1-9` | A jobb szakasz n-edik paneljének be-/kikapcsolása |

A Bluetooth, a Hang, a Kijelző és az Energia az Omarchy menüben is megtalálható a _Setup > Hardware_ alatt, a Wi-Fi pedig a _Setup > Network_ alatt, mindegyik addig, amíg az ikonja a sávon van.

A panelek nem csak kijelzők. Ezeken végzed el ténylegesen a dolgot:

- A **Hang** fő hangerőcsúszkával, kimenetieszköz-választóval és alkalmazásonkénti keverővel rendelkezik, így lehalkíthatod azt az egyetlen böngészőlapot anélkül, hogy minden máshoz hozzáérnél.
- A **Hálózat** Wi-Fi hálózatokat keres, mutatja a jelerősséget, csatlakozik, és lehetővé teszi egy DNS-szolgáltató kiválasztását.
- A **Bluetooth** felsorolja az eszközeidet csatlakozással/leválasztással és akkumulátorszinttel. Egy új párosítása a [hang és Bluetooth](#sound-and-bluetooth) alatt van leírva.
- Az **Energia** megmutatja az akkumulátorod töltöttségét, méretét és állapotát, és hogy az utolsó alvás mennyi akkumulátort használt. Grafikonon ábrázolja az elmúlt 24 óra akkumulátorszintjét és hálózati áramon töltött időt (tartsd a mutatót egy óra fölött, hogy lásd, mit használt) a képernyő bekapcsolva töltött időd mellett. Korlátozza a töltést is az akkumulátor kímélése érdekében (egyszeri 100%-ra feltöltéssel utazáshoz), és vált az energiaprofilok között (külön választást jegyez meg akkumulátorra és AC-re).
- A **Kijelző** egyszerre egy kijelzőt mutat, annak fényerejével, szövegméretével, méretezésével, felbontásával és frissítési gyakoriságával. Több képernyő esetén egy térkép mutatja lent az összeset a relatív méretükben: húzz egyet egy másik mellé az elrendezésükhöz, kattints jobb gombbal egyre az elforgatásához, vagy váltsd az egész összeállítást Extend és Mirror között. Továbbiakért lásd a [monitorok](34-monitors.md) oldalt.
- Az **Óra** egy hónapos rácsot nyit ISO hétszámokkal és hónapok közötti léptetéssel.
- A **Világóra** városonként egy sort tart, annak időjárásával és azzal, hogyan telik ott a nap. A keresés városokat és időzónákat is talál, így a Fort Lauderdale Fort Lauderdale, és nem New York. Ha a felső sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy. Válassz valahol egy másik időzónában, és a rendszeróra is oda költözik, ami utazáskor hasznos. Tartsd a mutatót egy város fölött, és kattints a személy gombra, hogy megmondd, ki lakik ott: egyszerű nevekkel, vagy `@` GitHub azonosítókkal, hogy az arcuk is velük jöjjön.

Minden panel fogadja a billentyűzetet az egér mellett: a nyilak mozognak, a `Return` aktivál, a `Tab` a szomszédos panelre lép, az `Esc` pedig bezár.

A `Super + Ctrl + 1-9` balról jobbra számolja a paneleket a jobb szakaszban, kihagyva a tálcát, mivel annak nincs saját panelje. Így a szám megegyezik azzal az ikonnal, amelyre mutatnál.

### Tailscale és Dropbox

Még két widget jelenik meg a felső sávon csak akkor, amikor telepíted a megfelelő szolgáltatást az _Install > Service_ alól, és mindkettő többet tesz, mint állapotot jelent. Magukat a szolgáltatásokat lásd a [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md) oldalon.

A **Tailscale** panel csatlakoztatja és leválasztja a tailnetedet (azt a privát hálózatot, amelyet a Tailscale a gépeidből hoz létre), vált a fiókok között, és kiválaszt egy exit node-ot, egy gépet, amelyen át kilép az internetforgalmad (a saját gépeid és a Mullvad régiók is megjelennek azon a listán).

Böngészi a gépeidet is. Egy kiválasztottal az `s` fájlokat küld neki Taildrop-on, a Tailscale fájlátvitelén át, amely a leggyorsabb módja annak, hogy fájlt mozgass a telefonodra vagy egy másik laptopra. A `c` másolja a gép IP-címét, az `n` a nevét, a `d` pedig a teljes DNS-nevét. Minden gépsoron van küldés gomb is, ha inkább kattintanál. Ugyanez a terminálból: `omarchy tailscale send <machine> [file...]`. Továbbiakért lásd a [hálózatkezelés](36-networking.md) oldalt.

A **Dropbox** panel kezeli a bejelentkezést, megmutatja, mennyi tárhelyet használtál, és felsorolja a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása leveszi a widgetjét a felső sávról.

## Hang és Bluetooth

Két panel fed le mindent arról, amit hallasz, és ami hall téged: a Hang a `Super + Ctrl + A` billentyűvel és a Bluetooth a `Super + Ctrl + B` billentyűvel. Mindkettő megnyílik az ikonjaikról is a felső sávon.

### Bluetooth fejhallgatók, hangszórók, egerek és billentyűzetek csatlakoztatása

1. Tedd az eszközt párosítási módba. Ez általában a bekapcsoló- vagy Bluetooth gombjának hosszú nyomva tartása, amíg egy fény villogni nem kezd.
2. Nyisd meg a Bluetooth panelt a `Super + Ctrl + B` billentyűvel. Amint megnyílik, keres. Ha a Bluetooth ki van kapcsolva, először kapcsold be a panelen.
3. Keresd meg az eszközt az _AVAILABLE_ alatt, és üsd le a _Pair_ gombot.

Ennyi. Az eszköz felkerül a _CONNECTED_ alá, és attól kezdve magától újracsatlakozik, amikor a közelben bekapcsolják. Távollétében a panelen marad a _PAIRED_ alatt, ahol kézzel _Connect_ kapcsolhatod, _Disconnect_ leválaszthatod, vagy _Forget_ elfelejtheted, hogy elölről kezdhesd.

Ha a hang a fejhallgató csatlakozása után továbbra is a laptopból jön, válaszd ki őket kimenetként a Hang panelen.

### Annak kiválasztása, honnan jön ki és hová megy be a hang

A Hang panelnek három része van:

- Az _OUTPUT_ tartalmazza a hangerőt és minden helyet, ahová hang mehet: laptop hangszórókat, fejhallgatót, egy monitort HDMI-n keresztül, egy Bluetooth hangszórót. Kattints egyre, hogy mindent oda küldj, beleértve azt is, ami már szól. A zajszűrős AirPods itt mutatja az akkumulátorát és három hallgatási módját is: a _Noiseless_ kizárja a világot, az _Adaptive_ alkalmazkodik hozzá, a _Transparent_ pedig beengedi.
- Az _INPUT_ ugyanezt teszi a mikrofonokkal.
- A _SOURCES_ felsorol minden alkalmazást, amely éppen hangot ad ki, saját hangerővel, így lehalkíthatsz egy böngészőlapot vagy egy játékot anélkül, hogy a többihez hozzáérnél. Csak akkor jelenik meg, amíg valami szól.

A billentyűzeten a hangerő- és némítógombok azt teszik, amit várnál, és az `Alt` a hangerő fel vagy le gombbal finomabb lépésekben mozog. A `Shift + Mute` a következő kimenetre ugrik, ami a gyors módja a hangszórók és a fejhallgató közötti váltásnak. A mikrofon némítógombja némítja a mikrofont.

### Terminálból

| Parancs | Mit csinál |
| --- | --- |
| `omarchy bluetooth status` | Be van-e kapcsolva a Bluetooth, és mi van csatlakoztatva |
| `omarchy bluetooth on`, `off`, `toggle` | A Bluetooth rádió, újraindításokon át megjegyezve |
| `omarchy bluetooth scan` | Közeli eszközök keresése |
| `omarchy bluetooth pair "AirPods Pro"` | Egy eszköz párosítása, megbízhatónak jelölése és csatlakoztatása név vagy cím alapján |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Ugyanaz, mint a panel gombjai |
| `omarchy audio output switch` | Ugrás a következő kimenetre |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hangerő, vagy `+1` és `-1` a finom lépésekhez |
| `omarchy audio input mute` | A mikrofon némítása vagy némításának feloldása |

Ha a hang vagy a Bluetooth teljesen leáll, lásd a [hibaelhárítás](50-troubleshooting.md) oldalt.

## Jelzők

A kis csoport a középpontban a jelzők widget. Ezek állapotjelek a bekapcsolt módjaidhoz: ne zavarj, éjszakai fény, egy sorban álló [emlékeztető](13-reminders.md), egy aktív képernyőfelvétel és ébren maradás, plusz figyelmeztetések, a legtöbb témában pirosan, amíg a jelszó nélküli sudo vagy a [jelszó nélküli bejelentkezés](49-security.md#passwordless-login) be van kapcsolva. Kivilágosodnak, amikor a mód aktív, egyébként eltűnnek az útból. Tartsd a mutatót közvetlenül mellettük, ahol az inaktívak ülnének, és azok elhalványulva megjelennek, így rákattinthatsz egyre a bekapcsolásához anélkül, hogy ismernéd a gyorsbillentyűjét. Egy aktívra kattintva vissza kikapcsolja. Egy további csak állapotot mutat: egy távoli munkamenet pirosan világít, amíg valaki gliff-en keresztül csatlakozik ehhez a géphez. Magukat a módokat a [kapcsolók](16-toggles-idle-screensaver.md) tárgyalják.

Amíg az [Omarchy Dictation](15-text-extraction-dictation.md) hallgat, egy mikrofon jelenik meg a sávban. Kattints rá a felvétel leállításához és a szöveg beillesztéséhez.

Ha inkább mindig láthatók lennének, állítsd az `alwaysShow` értékét `true`-ra az `omarchy.indicators` bejegyzésen [a konfigurációs fájlban](#the-config-file). És ha csak néhányuk érdekel, sorold fel a kívántakat az `items` mezőben: `["Dnd", "Reminder", "NightLight"]`. Egynél több jelző widgeted is lehet, így különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

Nem kell konfigurációs fájlt megnyitnod a dolgok mozgatásához. Az egérrel csinálod:

- **A sáv mozgatása.** Fogj meg egy üres foltot a sávon a közép körül, és húzd egy másik képernyőszél felé, és a sáv oda költözik. Balra, jobbra, fent vagy lent mind működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonokat tartalmazó formákra váltanak vissza). A kattintva tartás ugyanazt a húzást indítja.
- **A hátterének megváltoztatása.** Kattints dupla bal kattintással ugyanarra az üres helyre, hogy a sáv hátterét áttetszőről üvegesre, majd átlátszatlanra váltsd körbe.
- **Egy widget mozgatása.** Húzz bármely widgetet az átrendezéséhez, vagy dobj át egy másik szakaszba. A többi widget szétcsúszik, hogy helyet csináljon ott, ahová érkezni fog.

A sáv közepe egy doboz: ami benne van, az egy csoportként középen marad, és a két oldalán lévő widgetek a széleihez lógnak. Amíg egy widgetet húzol, a doboz körvonalként jelenik meg, vagy vonalként a sávon át, amikor üres, és beleejtheted vagy mellé ejtheted. Amikor egy ejtés a dobozba érkezne, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amelyet kéznél szeretnél, de nem mindig szem előtt, a tálca fiókjába kerülhet: húzd a tálcára, és a fiók kinyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, amikor a fiók is, és nyitva tartja a fiókját, amíg a panelje fel van nyitva. Húzd vissza a sávra, hogy visszategyed.

Ha inkább menüből választanál, az _Appearance > Menu Bar_ tartalmazza a pozíciót, a _Background_ pedig kiválasztja, hogyan rajzolódik a sáv: _Opaque_, _Glassy_ (átlátszó, a mögötte lévő elmosásával) vagy _Clear_.

Ugyanezeknek vannak parancsaik, ami az, amit egy [dotfiles](44-dotfiles.md) összeállításhoz szeretnél:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Egy widget teljes hozzáadásához vagy eltávolításához használd a plugin parancsokat. Az `omarchy plugin list` minden widgetet kiír, amelyet a shell ismer, az azonosítójával, majd:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Feladatsáv vagy menüsáv

Még három widget van beépítve és alapértelmezés szerint kikapcsolva, egy olyan sávhoz, amely úgy működik, mint azon a számítógépen, amelyről jöttél. Egy fent vagy lent végighúzódó sávon jelennek meg.

| Widget | Mi ez | Bekapcsolás |
| --- | --- | --- |
| Ablaklista | A munkatér ablakai ikon és cím szerint. Kattints egyre a fókuszálásához, vagy a benne lévő minimalizálásához; középső kattintás bezárja | `omarchy plugin enable omarchy.window-list` |
| Menüsáv | Menük az alkalmazáshoz, amelyben vagy, és annak ablakaihoz, és egy a rendszerhez, amikor az Omarchy menü nincs a sávon | `omarchy plugin enable omarchy.menu-bar` |
| Képernyőcím | Az Omarchy verzió és a szabad memória | `omarchy plugin enable omarchy.screen-title` |

Az ablaklista és a menüsáv a minimalizált ablakokat is visszahozza. Egyik nélkül sem egy kikapcsolt dokkoló előjön, amíg egy ablak minimalizált.

Az Omarchy menü egy szót viselhet a logója mellett, például Start:

```bash
omarchy bar set omarchy.menu label Start
```

A menü a képernyő közepén nyílik meg. Ahhoz, hogy ehelyett a gombjához tapadva nyíljon meg, ahogy egy start menü teszi:

```bash
omarchy bar set omarchy.menu attached true --json
```

## A sáv elrejtése

A `Super + Shift + Space` kikapcsolja a sávot és vissza. A panelek és gyorsbillentyűk továbbra is működnek, csak visszakapod a képpontokat. A menüben is ott van az _Appearance > Menu Bar > Hide_ alatt.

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

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai soron belül ülnek azon a bejegyzésen. Nincs külön beállításfájl és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás váltogat) és `verticalFormat` értékei mind ott élnek a `{ "id": "omarchy.clock" }` elemen.

A `center` a doboz a sáv közepén: minden, ami benne van, egy csoportként a képernyő közepére kerül. A `centerBegin` és a `centerEnd` a doboz két oldalához lóg, így marad az óra pontosan középen, ahogy az időjárás és a frissítési jelvény jön és megy. Tegyél egynél több widgetet a `center` mezőbe, és együtt kerülnek középre; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkozik.

Egy szabály, amelyet érdemes magadévá tenni: **amint megvan a saját `shell.json` fájlod, az számít**. Amíg semmit nem testreszabsz, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, amikor elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tiéd lesz. Az Omarchy nem egyesíti az alapértelmezéseit a fájlodba, így a jövőbeli Omarchy kiadások új alapértelmezett widgetjei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` visszaállítja a szállított elrendezést, amikor tiszta lapot szeretnél.

Ugyanez a fájl tartalmazza az üresjárati időzítéseidet is a legfelső szinten, a `bar` kulcson kívül. Lásd az [üresjárat](16-toggles-idle-screensaver.md#idle) oldalt.
