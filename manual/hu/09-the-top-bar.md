# A felső sáv

A képernyő tetején végigfutó csík a felső sáv. Megmutatja a munkaterületeidet, az órát, valamint a hang, a hálózat, az akkumulátor és a többi állapotát, és minden ikonja egy panelt nyit meg, ahol ezeket módosíthatod. Ez az asztal egyetlen olyan része, amely mindig a képernyőn van, ezért érdemes tudni, mit csinálnak azok a kis jelek.

A felső sáv az Omarchy shell része, annak az egyetlen programnak, amely a menüt, az értesítéseket, a hangerő- és fényerő-felugrókat, valamint a zárolási képernyőt is rajzolja. Ezért illeszkedik tökéletesen minden máshoz, és ezért nyílik meg egy panel azonnal, új alkalmazás indítása helyett.

## Mi van rajta alapértelmezetten

A felső sávnak három szakasza van:

- **Bal:** az Omarchy logó (amely az Omarchy menüt nyitja meg) és a munkaterület-jelzők.
- **Középső:** az állapot[jelzők](#indicators), az óra, az Elsewhen (egy világóra), az időjárás és egy Omarchy frissítési jelvény.
- **Jobb:** a rendszertálca (a futó alkalmazások ikonjai), a billentyűzetkiosztás, az ügynökök, a bluetooth, a hang, a hálózat, a kijelző és az energiaellátás.

![A felső sáv bal oldala: az Omarchy logó és a munkaterületek számai](images/top-bar-left.webp)
![A felső sáv közepe: állapotjelzők, az óra, a világóra és az időjárás](images/top-bar-center.webp)

![A felső sáv jobb oldala: a tálca, majd az ügynökök, a bluetooth, a hang, a kijelző, a hálózat és az energiaellátás](images/top-bar-right.webp)

Ezek közül néhány csak akkor jelenik meg, amikor van mondanivalója:

- A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módot állítottál be.
- A frissítési jelvény csak akkor jelenik meg, amikor Omarchy frissítés vár rád.
- Egy kamera widget jelenik meg a jobb oldalon, amíg a webkamerád használatban van, a képéhez tartozó gammával, kontraszttal és telítettséggel.
- Egy Shure MV7+ widget jelenik meg a jobb oldalon, amíg az a mikrofon csatlakoztatva van.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több reagál a görgetésre is. Ezt szokták az emberek kihagyni: a jobb és a középső gomb rejti a jó dolgok nagy részét.

| Widget | Bal | Jobb | Középső / görgetés |
| --- | --- | --- | --- |
| Menü | Omarchy menü | Új terminál | — |
| Munkaterületek | Az adott munkaterület fókuszálása ezen a monitoron | — | Görgetés: következő/előző munkaterület |
| Óra | Naptár felugró ablak | A címkeformátum váltása | Középső: időzóna-választó |
| Világóra | Világóra panel | Frissítés | Középső: frissítés |
| Időjárás | Előrejelzés felugró ablak | Teljes időjárás értesítésként | Középső: frissítés |
| Hang | Hang panel | Némítás | Középső: panel · görgetés: hangerő |
| Mikrofon | A mikrofon némítása | — | Középső: hang panel · görgetés: bemeneti hangerő |
| Hálózat | Hálózat panel | — | — |
| Bluetooth | Bluetooth panel | A rádió ki-/bekapcsolása | — |
| Kijelző | Kijelző panel | — | Görgetés: fényerő |
| Energiaellátás | Energiaellátás panel | Az akkumulátor százalékos értékének ki-/bekapcsolása | — |
| Média | Lejátszás/szüneteltetés | Borítókép felugró ablak | Középső: következő · görgetés: előző/következő |
| Ügynökök | Ügynökök panel | Az ügynököd indítása | Középső: használati adatok frissítése |
| Tálca | Mutass rá a fiók megjelenítéséhez | Jobb kattintás a nyílra a kezeléshez | — |
| Omarchy frissítés | A frissítés futtatása | — | — |

A táblázatban szereplő dolgok közül nem minden van ott a felső sávodon gyárilag. A média widget (mi szól most, görgetődő számmal és előadóval) és a mikrofon widget is be van építve, de alapértelmezetten ki van kapcsolva. Add hozzá őket, ha szeretnéd, a [sáv átrendezése](#rearranging-the-bar) alatt leírtak szerint.

## A panelek

Egy ikonra kattintva a felső sávon egy panel nyílik meg, amely egy igazi felugró ablak csúszkákkal, listákkal és billentyűzetes navigációval, nem egy eszköztipp. Mindegyikhez tartozik egy gyorsbillentyű is, így sosem kell egy 16 képpontos jelre céloznod:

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
| `Super + Ctrl + 1-9` | A jobb oldali szakasz n-edik paneljének ki-/bekapcsolása |

A Bluetooth, a Hang, a Kijelző és az Energiaellátás az Omarchy menüben is ott van a _Beállítás > Hardver_ alatt, a Wi-Fi pedig a _Beállítás > Hálózat_ alatt, mindegyik addig, amíg az ikonja a sávon van.

A panelek nem kijelzők. Ezeken végzed el ténylegesen a dolgot:

- A **Hang** panelen van egy fő hangerőcsúszka, egy kimeneti eszközválasztó és egy alkalmazásonkénti keverő, így lejjebb veheted azt az egyetlen böngészőlapot anélkül, hogy minden máshoz hozzányúlnál.
- A **Hálózat** Wi-Fi hálózatokat keres, mutatja a jelerősséget, csatlakozik, és lehetővé teszi egy DNS-szolgáltató kiválasztását.
- A **Bluetooth** felsorolja az eszközeidet csatlakoztatással/leválasztással és akkumulátorszinttel. Egy új párosítását a [hang és Bluetooth](#sound-and-bluetooth) tárgyalja.
- Az **Energiaellátás** megmutatja az akkumulátorod töltöttségét, méretét és állapotát, és azt, hogy mennyi akkumulátort használt az utolsó alvás. Grafikonon ábrázolja az elmúlt 24 óra akkumulátorszintjét és a hálózati áramon töltött időt (mutass egy órára, hogy lásd, mennyit használt) a képernyő-bekapcsolási időd mellett. Korlátozza a töltést is az akkumulátor kímélése érdekében (egy egyszeri 100%-ra töltéssel arra az esetre, amikor utazol), és energiaellátási profilokat is vált (külön választást jegyez meg akkumulátorra és AC-re).
- A **Kijelző** egyszerre egy kijelzőt mutat, annak fényerejével, szövegméretével, méretezésével, felbontásával és frissítési gyakoriságával. Egynél több képernyő esetén alul egy térkép mutatja mindet a relatív méretükben: húzz egyet egy másik mellé az elrendezésükhöz, kattints egyre jobb gombbal az elforgatásához, vagy váltsd át az egész összeállítást Kiterjesztés és Tükrözés között. Lásd a [monitorok](34-monitors.md) részt bővebben.
- Az **Óra** egy hónapos rácsot nyit meg ISO hétszámokkal és hónapok közötti léptetéssel.
- A **Világóra** városonként egy sort tart meg, annak időjárásával és azzal, hogyan telik a napja. A keresés településeket és időzónákat is talál, így Fort Lauderdale Fort Lauderdale, és nem New York. Ha a felül lévő sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy. Válassz valahol egy másik időzónában, és a rendszeróra is oda ugrik, ami hasznos utazáskor. Mutass egy városra, és kattints a személy gombra, hogy megmondd, ki lakik ott: egyszerű nevek, vagy `@` GitHub azonosítók, hogy az arcuk is megjelenjen.

Minden panel fogadja a billentyűzetet is az egér mellett: a nyilak mozgatnak, a `Return` aktivál, a `Tab` a szomszédos panelre lép, az `Esc` pedig bezár.

A `Super + Ctrl + 1-9` balról jobbra számolja a paneleket a jobb oldali szakaszban, kihagyva a tálcát, mivel annak nincs saját panelje. Így a szám megegyezik azzal az ikonnal, amelyre mutatnál.

### Tailscale és Dropbox

Két további widget csak akkor jelenik meg a felső sávon, miután telepíted a megfelelő szolgáltatást a _Telepítés > Szolgáltatás_ alatt, és mindkettő többet tesz az állapotjelentésnél. Magukat a szolgáltatásokat lásd a [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md) részben.

A **Tailscale** panel csatlakoztatja és leválasztja a tailnetedet (azt a privát hálózatot, amelyet a Tailscale a gépeidből hoz létre), fiókok között vált, és kilépési csomópontot választ, egy gépet, amelyen keresztül a internetforgalmad távozik (a saját gépeid és a Mullvad régiók is megjelennek azon a listán).

A gépeidet is böngészi. Egy kiválasztott gép esetén az `s` fájlokat küld neki a Taildropon, a Tailscale fájlátvitelén keresztül, amely a leggyorsabb módja egy fájl telefonra vagy másik laptopra mozgatásának. A `c` a gép IP címét másolja, az `n` a nevét, a `d` pedig a teljes DNS nevét. Minden gépsoron van egy küldés gomb is, ha inkább kattintanál. Ugyanez a terminálból: `omarchy tailscale send <machine> [file...]`. Lásd a [hálózatkezelés](36-networking.md) részt bővebben.

A **Dropbox** panel kezeli a bejelentkezést, megmutatja, mennyi tárhelyet használtál, és felsorolja a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása leveszi a widgetjét is a felső sávról.

## Hang és Bluetooth

Két panel fed le mindent arról, amit hallasz, és ami hall téged: a Hang a `Super + Ctrl + A` billentyűvel és a Bluetooth a `Super + Ctrl + B` billentyűvel. Mindkettő megnyílik a felső sávon lévő ikonjáról is.

### Bluetooth fejhallgatók, hangszórók, egerek és billentyűzetek csatlakoztatása

1. Állítsd az eszközt párosítási módba. Ez általában a bekapcsoló- vagy Bluetooth gombjának hosszú megnyomása, amíg egy fény villogni nem kezd.
2. Nyisd meg a Bluetooth panelt a `Super + Ctrl + B` billentyűvel. Megnyitáskor azonnal keres. Ha a Bluetooth ki van kapcsolva, először kapcsold be a panelen.
3. Keresd meg az eszközt az _ELÉRHETŐ_ alatt, és nyomd meg a _Párosítás_ gombot.

Ennyi. Az eszköz felkerül a _CSATLAKOZTATVA_ részbe, és attól kezdve magától újracsatlakozik, amikor a közelben bekapcsolod. Távollétében a panelen marad a _PÁROSÍTVA_ alatt, ahol kézzel _Csatlakoztathatod_, _Leválaszthatod_, vagy _Elfelejtheted_ az újrakezdéshez.

Ha a hang továbbra is a laptopból szól a fejhallgató csatlakoztatása után, válaszd ki azt kimenetként a Hang panelen.

### Annak kiválasztása, honnan jön és hová megy a hang

A Hang panelnek három része van:

- A _KIMENET_ tartalmazza a hangerőt és minden helyet, ahová a hang mehet: laptop hangszórók, fejhallgató, egy monitor HDMI-n keresztül, egy Bluetooth hangszóró. Kattints egyre, hogy mindent oda küldj, beleértve azt is, ami már szól.
- A _BEMENET_ ugyanezt teszi a mikrofonokkal.
- A _FORRÁSOK_ felsorol minden alkalmazást, amely éppen hangot ad ki, saját hangerővel, így levveheted egy böngészőlap vagy egy játék hangerejét anélkül, hogy a többihez hozzányúlnál. Csak akkor jelenik meg, amíg valami szól.

A billentyűzeten a hangerő- és némítógombok azt teszik, amit várnál, és az `Alt` a hangerő fel- vagy lekapcsolásával finomabb lépésekben mozog. A `Shift + Mute` a következő kimenetre ugrik, ami a gyors módja a hangszórók és a fejhallgató közötti váltásnak. A mikrofonnémító gomb némítja a mikrofont.

### A terminálból

| Parancs | Mit csinál |
| --- | --- |
| `omarchy bluetooth status` | Be van-e kapcsolva a Bluetooth, és mi van csatlakoztatva |
| `omarchy bluetooth on`, `off`, `toggle` | A Bluetooth rádió, újraindítások között is megjegyezve |
| `omarchy bluetooth scan` | Közeli eszközök keresése |
| `omarchy bluetooth pair "AirPods Pro"` | Eszköz párosítása, megbízhatóként jelölése és csatlakoztatása név vagy cím alapján |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Ugyanaz, mint a panel gombjai |
| `omarchy audio output switch` | Ugrás a következő kimenetre |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hangerő, vagy `+1` és `-1` a finom lépésekhez |
| `omarchy audio input mute` | A mikrofon némítása vagy némításának feloldása |

Ha a hang vagy a Bluetooth teljesen leáll, lásd a [hibaelhárítás](50-troubleshooting.md) részt.

## Jelzők

A középen lévő kis csoport a jelzők widget. Ezek állapotjelek a bekapcsolt módokhoz: ne zavarjanak, éjszakai fény, egy sorban álló [emlékeztető](13-reminders.md), egy aktív képernyőfelvétel és ébren maradás, plusz piros figyelmeztetések, amíg a jelszó nélküli sudo vagy a [jelszó nélküli bejelentkezés](49-security.md#passwordless-login) be van kapcsolva. Kivilágosodnak, amikor a mód aktív, egyébként félreállnak az útból. Mutass közvetlenül melléjük, ahol az inaktívak ülnének, és azok elhalványulva megjelennek, így rákattinthatsz egyre a bekapcsolásához anélkül, hogy ismernéd a gyorsbillentyűjét. Egy aktívra kattintva az kikapcsol. Egy további csak állapotot mutat: egy távoli munkamenet pirosan világít, amíg valaki a gliff segítségével csatlakozik ehhez a géphez. Magukat a módokat a [kapcsolók](16-toggles-idle-screensaver.md) tárgyalja.

Ha inkább mindig láthatók lennének, állítsd az `alwaysShow` értékét `true`-ra az `omarchy.indicators` bejegyzésben a [konfigurációs fájlban](#the-config-file). És ha csak néhányuk érdekel, sorold fel a kívántakat az `items` mezőben: `["Dnd", "Reminder", "NightLight"]`. Egynél több jelző widgeted is lehet, így különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

Nem kell konfigurációs fájlt megnyitnod a dolgok mozgatásához. Az egérrel csinálod:

- **A sáv mozgatása.** Fogj meg egy üres foltot a sávon a középpont körül, és húzd egy másik képernyőszél felé, és a sáv oda költözik. A bal, a jobb, a felső és az alsó is működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonokból álló formákra váltanak vissza). A kattintás és nyomva tartás ugyanezt a húzást indítja el.
- **A hátterének módosítása.** Kattints duplán bal gombbal ugyanarra az üres helyre a sáv hátterének átlátszótól üvegesen át átlátszatlanra történő ciklikus váltásához.
- **Egy widget mozgatása.** Húzz bármely widgetet az átrendezéséhez vagy egy másik szakaszba dobásához. A többi widget szétcsúszik, hogy helyet csináljon ott, ahová kerülni fog.

A sáv közepe egy doboz: ami benne van, egy csoportként középen marad, és a két oldalán lévő widgetek a széleiről lógnak. Amíg egy widgetet húzol, a doboz körvonalként jelenik meg, vagy egy vonalként a sávon át, amikor üres, és beleejtheted vagy mellé ejtheted. Amikor egy ejtés a dobozba kerülne, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amelyet szeretnél magad körül tudni, de nem mindig szem előtt, bekerülhet a tálca fiókjába: húzd a tálcára, és a fiók kinyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, valahányszor a fiók megjelenik, és nyitva tartja a fiókját, amíg a panelje fent van. Húzd vissza a sávra, hogy visszategyed.

Ha inkább menüből választanál, a _Megjelenés > Menüsáv_ alatt van a pozíció, és a _Háttér_ választja ki, hogyan rajzolódik a sáv: _Átlátszatlan_, _Üveges_ (átlátszó, a mögötte lévő elmosódva), vagy _Átlátszó_.

Ugyanezekhez parancsok is tartoznak, amire egy [dotfiles](44-dotfiles.md) beállításhoz van szükséged:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Egy widget teljes hozzáadásához vagy eltávolításához használd a plugin parancsokat. Az `omarchy plugin list` kinyomtat minden widgetet, amelyet a shell ismer, az azonosítójával együtt, majd:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## A sáv elrejtése

A `Super + Shift + Space` kikapcsolja a sávot, majd visszakapcsolja. A panelek és a gyorsbillentyűk továbbra is működnek, csak visszakapod a képpontokat. A menüben is ott van a _Megjelenés > Menüsáv > Elrejtés_ alatt.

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

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai közvetlenül azon a bejegyzésen ülnek. Nincs külön beállításfájl és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás vált) és `verticalFormat` értékei mind ott élnek közvetlenül a `{ "id": "omarchy.clock" }` bejegyzésen.

A `center` a sáv közepén lévő doboz: minden benne lévő a képernyőn középre kerül egy csoportként. A `centerBegin` és a `centerEnd` a doboz két oldaláról lóg, így marad az óra pontosan középen, még akkor is, amikor az időjárás és a frissítési jelvény jön és megy. Tegyél egynél több widgetet a `center` mezőbe, és együtt lesznek középre igazítva; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkoznak.

Egy szabály, amelyet érdemes megjegyezni: **amint megvan a saját `shell.json` fájlod, az számít**. Amíg nem szabod testre semmit, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, amikor elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tiéd lesz. Az Omarchy nem olvasztja össze az alapértelmezéseit a fájloddal, így a jövőbeli Omarchy kiadások új alapértelmezett widgetjei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` visszaállítja a gyári elrendezést, valahányszor tiszta lapot szeretnél.

Ugyanez a fájl tartalmazza a tétlenségi időzítéseidet is a legfelső szinten, a `bar` kulcson kívül. Lásd a [tétlenség](16-toggles-idle-screensaver.md#idle) részt.
