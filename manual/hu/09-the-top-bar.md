# A felső sáv

A képernyőd tetején végigfutó sáv a felső sáv. Megmutatja a munkaterületeidet, az órát, valamint a hang, a hálózat, az akkumulátor és a többi állapotát, és minden ikonja egy panelt nyit meg, ahol ezeket módosíthatod. Ez az asztal egyetlen darabja, amely mindig a képernyőn van, ezért érdemes tudnod, mit csinálnak azok a kis jelek.

A felső sáv az Omarchy shell része, annak az egyetlen programnak, amely a menüt, az értesítéseket, a hangerő- és fényerő-felugrókat, valamint a zárolási képernyőt is rajzolja. Ezért illeszkedik a témája tökéletesen minden máshoz, és ezért nyílik meg egy panel azonnal, új alkalmazás indítása helyett.

## Mi van rajta alapértelmezetten

A felső sávnak három szakasza van:

- **Bal:** az Omarchy logó (amely az Omarchy menüt nyitja meg) és a munkaterület-jelzők.
- **Közép:** az állapot[jelzők](#indicators), az óra, az Elsewhen (egy világóra), az időjárás és egy Omarchy frissítési jelvény.
- **Jobb:** a rendszertálca (a futó alkalmazások ikonjai), a billentyűzetkiosztás, az ügynökök, a bluetooth, a hang, a hálózat, a kijelző és az energia.

![A felső sáv bal oldala: az Omarchy logó és a munkaterületek számai](images/top-bar-left.webp)
![A felső sáv közepe: állapotjelzők, az óra, a világóra és az időjárás](images/top-bar-center.webp)

![A felső sáv jobb oldala: a tálca, majd az ügynökök, a bluetooth, a hang, a kijelző, a hálózat és az energia](images/top-bar-right.webp)

Néhány közülük csak akkor jelenik meg, amikor van mondanivalója:

- A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módot állítottál be.
- A frissítési jelvény csak akkor jelenik meg, amikor egy Omarchy frissítés várakozik.
- Egy kamera-widget jelenik meg a jobb oldalon, amíg a webkamerád használatban van, a képéhez tartozó gammával, kontraszttal és telítettséggel.
- Egy Shure MV7+ widget jelenik meg a jobb oldalon, amíg az a mikrofon csatlakoztatva van.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több reagál a görgetésre is. Ezt szokták az emberek kihagyni: a jobb és a középső gomb rejti a jó dolgok nagy részét.

| Widget | Bal | Jobb | Középső / görgetés |
| --- | --- | --- | --- |
| Menü | Omarchy menü | Új terminál | — |
| Munkaterületek | Fókusz arra a munkaterületre ezen a monitoron | — | Görgetés: következő/előző munkaterület |
| Óra | Naptár felugró | A címke formátumának váltása | Középső: időzóna-választó |
| Világóra | Világóra panel | Frissítés | Középső: frissítés |
| Időjárás | Előrejelzés felugró | Teljes időjárás értesítésként | Középső: frissítés |
| Hang | Hangpanel | Némítás | Középső: panel · görgetés: hangerő |
| Mikrofon | A mikrofon némítása | — | Középső: hangpanel · görgetés: bemeneti hangerő |
| Hálózat | Hálózati panel | — | — |
| Bluetooth | Bluetooth panel | A rádió ki-/bekapcsolása | — |
| Kijelző | Kijelzőpanel | — | Görgetés: fényerő |
| Energia | Energiapanel | Az akkumulátorszázalék ki-/bekapcsolása | — |
| Média | Lejátszás/szünet | Borítókép felugró | Középső: következő · görgetés: előző/következő |
| Ügynökök | Ügynökök panel | Az ügynököd indítása | Középső: használat frissítése |
| Tálca | Vidd fölé az egeret a fiók felfedéséhez | Jobb kattintás a chevronra a kezeléshez | — |
| Omarchy frissítés | A frissítés futtatása | — | — |

Nem minden szerepel abból a táblázatból a felső sávodon gyárilag. A média-widget (ami éppen szól, görgetődő számmal és előadóval) és a mikrofon-widget is beépített, de alapértelmezetten ki van kapcsolva. Add hozzá őket, ha szeretnéd, ahogy [a sáv átrendezése](#rearranging-the-bar) alatt szerepel.

## A panelek

Egy ikonra kattintva a felső sávon egy panel nyílik meg, amely egy igazi felugró csúszkákkal, listákkal és billentyűzetes navigációval, nem pedig egy eszköztipp. Mindegyiknek van gyorsbillentyűje is, így sosem kell egy 16 képpontos jelre céloznod:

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
| `Super + Ctrl + 1-9` | Az n-edik panel ki-/bekapcsolása a jobb oldali szakaszban |

A Bluetooth, a Hang, a Kijelző és az Energia az Omarchy menüben is ott van a _Setup > Hardware_ alatt, a Wi-Fi pedig a _Setup > Network_ alatt, mindegyik addig, amíg az ikonja a sávon van.

A panelek nem kijelzők. Ott végzed el ténylegesen a dolgot:

- A **Hang** tartalmaz egy fő hangerőcsúszkát, egy kimeneti eszköz választót és egy alkalmazásonkénti keverőt, így lehalkíthatod azt az egyetlen böngészőlapot anélkül, hogy minden máshoz hozzányúlnál.
- A **Hálózat** Wi-Fi-hálózatokat keres, mutatja a jelerősséget, csatlakozik, és lehetővé teszi egy DNS-szolgáltató kiválasztását.
- A **Bluetooth** felsorolja az eszközeidet csatlakoztatással/leválasztással és akkumulátorszinttel. Egy új párosítása a [hang és Bluetooth](#sound-and-bluetooth) alatt szerepel.
- Az **Energia** megmutatja az akkumulátorod töltöttségét, méretét és állapotát, és hogy az utolsó alvás mennyi akkumulátort használt. Grafikonon ábrázolja az utolsó 24 óra akkumulátorszintjét és a hálózati töltésen töltött időt (vidd az egeret egy óra fölé, hogy lásd, mit használt) a képernyő bekapcsolt ideje mellett. Korlátozza a töltést is az akkumulátor kímélése érdekében (egyszeri 100%-ra feltöltéssel arra az esetre, amikor utazol), és energia-profilokat vált (külön választást jegyez meg akkumulátorhoz és AC-hez).
- A **Kijelző** egyszerre egy kijelzőt mutat, annak fényerejével, szövegméretével, méretezésével, felbontásával és frissítési gyakoriságával. Egynél több képernyő esetén egy térkép mutatja lent az összeset a relatív méreteikkel: húzz egyet a másik mellé az elrendezésükhöz, kattints egyre jobb gombbal az elforgatásához, vagy váltsd az egész összeállítást Extend és Mirror között. Lásd a [monitorok](34-monitors.md) részt további részletekért.
- Az **Óra** egy havi rácsot nyit meg ISO hétszámokkal és hónapok közötti léptetéssel.
- A **Világóra** városonként egy sort tart, annak időjárásával és azzal, hogyan telik ott a nap. A keresés városokat és időzónákat is talál, így Fort Lauderdale Fort Lauderdale, és nem New York. Ha a felső sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy. Válassz valahol egy másik időzónában, és a rendszeróra is oda költözik, ami utazáskor hasznos. Vidd az egeret egy város fölé, és kattints a személy gombra, hogy megmondd, ki lakik ott: egyszerű neveket, vagy `@` GitHub-felhasználóneveket, hogy az arcuk is velük jöjjön.

Minden panel a billentyűzetet is elfogadja az egér mellett: a nyilak mozgatnak, a `Return` aktivál, a `Tab` a szomszédos panelre lép, az `Esc` pedig bezár.

A `Super + Ctrl + 1-9` balról jobbra számolja a paneleket a jobb oldali szakaszban, kihagyva a tálcát, mivel annak nincs saját panelje. Így a szám megegyezik azzal az ikonnal, amelyre mutatnál.

### Tailscale és Dropbox

Két további widget csak akkor jelenik meg a felső sávon, miután telepíted a hozzá tartozó szolgáltatást az _Install > Service_ alól, és mindkettő többet tesz az állapotjelentésnél. Magukról a szolgáltatásokról lásd a [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md) részt.

A **Tailscale** panel csatlakoztatja és leválasztja a tailnetedet (azt a privát hálózatot, amelyet a Tailscale a gépeidből hoz létre), vált a fiókok között, és kiválaszt egy kilépési csomópontot, egy gépet, amelyen keresztül a internetforgalmad kilép (a saját gépeid és a Mullvad régiók is megjelennek azon a listán).

A gépeidet is böngészi. Egy kiválasztott géppel az `s` fájlokat küld rá a Taildropon, a Tailscale fájlátvitelén keresztül, amely a leggyorsabb módja annak, hogy egy fájlt a telefonodra vagy egy másik laptopra juttass. A `c` a gép IP-jét másolja, az `n` a nevét, a `d` pedig a teljes DNS-nevét. Minden gép sorában van egy küldés gomb is, ha inkább kattintanál. Ugyanez a terminálból: `omarchy tailscale send <machine> [file...]`. Lásd a [hálózat](36-networking.md) részt további részletekért.

A **Dropbox** panel kezeli a bejelentkezést, megmutatja, mennyi tárhelyet használtál, és felsorolja a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása leveszi a widgetét a felső sávról.

## Hang és Bluetooth

Két panel fed le mindent arról, amit hallasz, és ami hall téged: a Hang a `Super + Ctrl + A` billentyűvel és a Bluetooth a `Super + Ctrl + B` billentyűvel. Mindkettő megnyílik a felső sávon lévő ikonjáról is.

### Bluetooth fejhallgatók, hangszórók, egerek és billentyűzetek csatlakoztatása

1. Tedd az eszközt párosítási módba. Ez általában a bekapcsoló- vagy Bluetooth gombjának hosszú megnyomása, amíg egy fény villogni nem kezd.
2. Nyisd meg a Bluetooth panelt a `Super + Ctrl + B` billentyűvel. Megnyitásakor azonnal keres. Ha a Bluetooth ki van kapcsolva, először kapcsold be a panelen.
3. Keresd meg az eszközt az _AVAILABLE_ alatt, és nyomd meg a _Pair_ gombot.

Ennyi. Az eszköz felkerül a _CONNECTED_ alá, és attól kezdve magától újracsatlakozik, amikor a közelben bekapcsolod. Távollétében a panelen a _PAIRED_ alatt marad, ahol kézzel _Connect_ segítségével csatlakoztathatod, _Disconnect_ segítségével leválaszthatod, vagy _Forget_ segítségével elfelejtheted, hogy elölről kezdd.

Ha a hang továbbra is a laptopból jön a fejhallgató csatlakoztatása után, válaszd ki azt kimenetként a Hang panelen.

### Annak kiválasztása, honnan jön ki és hová megy be a hang

A Hang panelnek három része van:

- Az _OUTPUT_ tartalmazza a hangerőt és minden helyet, ahová a hang mehet: laptop hangszóróit, fejhallgatót, egy monitort HDMI-n keresztül, egy Bluetooth hangszórót. Kattints egyre, hogy mindent oda küldj, beleértve azt is, ami már szól. A zajszűrős AirPods itt az akkumulátorát és három hallgatási módját is mutatja: a _Noiseless_ kizárja a világot, az _Adaptive_ alkalmazkodik hozzá, a _Transparent_ pedig beengedi.
- Az _INPUT_ ugyanezt teszi a mikrofonokkal.
- A _SOURCES_ felsorolja minden alkalmazást, amely éppen hangot ad ki, saját hangerővel, így lehalkíthatsz egy böngészőlapot vagy egy játékot anélkül, hogy a többihez hozzányúlnál. Csak akkor jelenik meg, amíg valami szól.

A billentyűzeten a hangerő- és némítógombok azt teszik, amit várnál, az `Alt` a hangerő fel vagy le gombbal pedig finomabb lépésekben mozog. A `Shift + Mute` a következő kimenetre ugrik, amely a gyors módja a hangszórók és a fejhallgató közötti váltásnak. A mikrofonnémító gomb némítja a mikrofont.

### A terminálból

| Parancs | Mit csinál |
| --- | --- |
| `omarchy bluetooth status` | Be van-e kapcsolva a Bluetooth, és mi van csatlakoztatva |
| `omarchy bluetooth on`, `off`, `toggle` | A Bluetooth rádió, újraindításokon át megjegyezve |
| `omarchy bluetooth scan` | Közeli eszközök keresése |
| `omarchy bluetooth pair "AirPods Pro"` | Egy eszköz párosítása, megbízhatóvá tétele és csatlakoztatása név vagy cím alapján |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Ugyanaz, mint a panel gombjai |
| `omarchy audio output switch` | Ugrás a következő kimenetre |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hangerő, vagy `+1` és `-1` finom lépésekhez |
| `omarchy audio input mute` | A mikrofon némítása vagy némításának feloldása |

Ha a hang vagy a Bluetooth teljesen leáll, lásd a [hibaelhárítás](50-troubleshooting.md) részt.

## Jelzők

A középen lévő kis csoport a jelzők widget. Ezek állapotjelek a bekapcsolt módjaidhoz: ne zavarjanak, éjszakai fény, egy sorban álló [emlékeztető](13-reminders.md), egy aktív képernyőfelvétel és ébren maradás, plusz piros figyelmeztetések, amíg a jelszó nélküli sudo vagy a [jelszó nélküli bejelentkezés](49-security.md#passwordless-login) be van kapcsolva. Kivilágosodnak, amikor a mód aktív, egyébként eltűnnek az útból. Vidd az egeret közvetlenül melléjük, ahol az inaktívak ülnének, és azok elhalványulva megjelennek, így rákattinthatsz egyre a bekapcsolásához anélkül, hogy ismernéd a gyorsbillentyűjét. Egy aktívra kattintva kikapcsolod azt. Van még egy, amely csak állapot: egy távoli munkamenet pirosan világít, amíg valaki a gliff segítségével csatlakozik ehhez a géphez. Magukat a módokat a [kapcsolók](16-toggles-idle-screensaver.md) tárgyalják.

Ha inkább azt szeretnéd, hogy mindig láthatók legyenek, állítsd az `alwaysShow` értékét `true` értékre az `omarchy.indicators` bejegyzésen [a konfigurációs fájlban](#the-config-file). És ha csak néhányuk érdekel, sorold fel a kívántakat az `items` mezőben: `["Dnd", "Reminder", "NightLight"]`. Egynél több jelzőwidgeted is lehet, így különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

Nem kell konfigurációs fájlt megnyitnod a dolgok mozgatásához. Az egérrel csinálod:

- **A sáv mozgatása.** Fogj meg egy üres foltot a sávon a közép körül, és húzd egy másik képernyőél felé, és a sáv oda költözik. Bal, jobb, fent vagy lent egyaránt működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonból álló formákra váltanak vissza). A kattintás és nyomva tartás ugyanezt a húzást indítja.
- **A hátterének megváltoztatása.** Kattints duplán bal gombbal ugyanarra az üres helyre a sáv hátterének átlátszótól üvegesen át átlátszatlanig történő váltásához.
- **Egy widget mozgatása.** Húzz bármely widgetet az átrendezéséhez, vagy dobj át egy másik szakaszba. A többi widget szétcsúszik, hogy helyet csináljon ott, ahová érkezni fog.

A sáv közepe egy doboz: ami benne van, egy csoportként középen marad, és a két oldalán lévő widgetek a széleiről lógnak. Amíg egy widgetet húzol, a doboz körvonalként jelenik meg, vagy egy vonalként a sávon át, amikor üres, és beleejtheted vagy mellé ejtheted. Amikor egy ejtés a dobozba érkezne, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amelyet szeretnél magad körül tudni, de nem mindig szem előtt, bekerülhet a tálca fiókjába: húzd a tálcára, és a fiók kinyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, valahányszor a fiók megjelenik, és nyitva tartja a fiókját, amíg a panelje fent van. Húzd vissza a sávra, hogy visszategyed.

Ha inkább menüből választanál, az _Appearance > Menu Bar_ tartalmazza a pozíciót, a _Background_ pedig kiválasztja, hogyan rajzolódik a sáv: _Opaque_, _Glassy_ (átlátszó, a mögötte lévő elmosásával) vagy _Clear_.

Ugyanezeknek parancsaik is vannak, amelyre egy [dotfiles](44-dotfiles.md) beállításhoz van szükséged:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Egy widget teljes hozzáadásához vagy eltávolításához használd a pluginparancsokat. Az `omarchy plugin list` kinyomtat minden widgetet, amelyről a shell tud, az azonosítójával együtt, majd:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Tálcasáv vagy menüsáv

Három további widget beépített és alapértelmezetten ki van kapcsolva, egy olyan sávhoz, amely úgy működik, mint azon a számítógépen, amelyről jöttél. Egy fent vagy lent lévő sávon jelennek meg.

| Widget | Mi ez | Bekapcsolás |
| --- | --- | --- |
| Ablaklista | A munkaterület ablakai ikon és cím szerint. Kattints egyre a fókuszálásához, vagy a jelenlegi minimalizálásához; középső kattintás bezárja | `omarchy plugin enable omarchy.window-list` |
| Menüsáv | Menük az éppen használt alkalmazáshoz és ablakaihoz, és egy a rendszerhez, amikor az Omarchy menü nincs a sávon | `omarchy plugin enable omarchy.menu-bar` |
| Képernyőcím | Az Omarchy verziója és a szabad memória | `omarchy plugin enable omarchy.screen-title` |

Az ablaklista és a menüsáv a minimalizált ablakokat is visszahozza. Egyik nélkül egy kikapcsolt dokk előjön, amíg egy ablak minimalizálva van.

Az Omarchy menü egy szót is viselhet a logója mellett, például Start szót:

```bash
omarchy bar set omarchy.menu label Start
```

## A sáv elrejtése

A `Super + Shift + Space` kikapcsolja a sávot és visszakapcsolja. A panelek és gyorsbillentyűk tovább működnek, csak visszakapod a képpontokat. A menüben is ott van az _Appearance > Menu Bar > Hide_ alatt.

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

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai soron belül, azon a bejegyzésen ülnek. Nincs külön beállításfájl és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás vált) és `verticalFormat` értéke mind ott él a `{ "id": "omarchy.clock" }` bejegyzésen.

A `center` a sáv közepén lévő doboz: minden, ami benne van, egy csoportként a képernyő közepén van. A `centerBegin` és a `centerEnd` a doboz két oldaláról lóg, ezért marad az óra pontosan középen, miközben az időjárás és a frissítési jelvény jön és megy. Tegyél egynél több widgetet a `center` mezőbe, és együtt kerülnek középre; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkozik.

Egy szabály, amelyet érdemes megjegyezned: **miután megvan a saját `shell.json` fájlod, az számít**. Amíg semmit sem testreszabsz, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, amikor elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tiéd lesz. Az Omarchy nem egyesíti az alapértelmezéseit a fájlodba, így a jövőbeli Omarchy kiadások új alapértelmezett widgetei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` visszaállítja a gyári elrendezést, valahányszor tiszta lapot szeretnél.

Ugyanez a fájl tartalmazza a tétlenségi időzítéseidet is a legfelső szinten, a `bar` kulcson kívül. Lásd a [tétlenség](16-toggles-idle-screensaver.md#idle) részt.
