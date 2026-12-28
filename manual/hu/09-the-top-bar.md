# A felső sáv

A képernyő tetején végigfutó csík a felső sáv. Megmutatja a munkatereidet, az órát, valamint a hang, a hálózat, az akkumulátor és a többi állapotát, és minden ikonja egy panelt nyit meg, ahol ezeket módosíthatod. Ez az asztal egyetlen része, amely mindig a képernyőn van, ezért érdemes tudni, mit csinálnak ezek a kis jelek.

A felső sáv az Omarchy shell része, azé az egyetlen programé, amely a menüt, az értesítéseket, a hangerő- és fényerő-felugró ablakokat és a zárolási képernyőt is rajzolja. Ezért illeszkedik tökéletesen minden máshoz témában, és ezért nyílik meg egy panel azonnal, új alkalmazás indítása nélkül.

## Mi van rajta alapból

A felső sávnak három szakasza van:

- **Bal:** az Omarchy logó (amely az Omarchy menüt nyitja meg) és a munkatérjelzők.
- **Közép:** az állapot[indikátorok](#indicators), az óra, az Elsewhen (egy világóra), az időjárás és egy Omarchy-frissítésjelvény.
- **Jobb:** a rendszertálca (a futó alkalmazások ikonjai), a billentyűzetkiosztás, az ügynökök, a bluetooth, a hang, a hálózat, a kijelző és az energiaellátás.

![A felső sáv bal oldala: az Omarchy logó és a munkatérszámok](images/top-bar-left.webp)
![A felső sáv közepe: állapotindikátorok, az óra, a világóra és az időjárás](images/top-bar-center.webp)

![A felső sáv jobb oldala: a tálca, majd az ügynökök, a bluetooth, a hang, a kijelző, a hálózat és az energiaellátás](images/top-bar-right.webp)

Ezek közül néhány csak akkor jelenik meg, ha van mondanivalója:

- A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módot állítottál be.
- A frissítésjelvény csak akkor jelenik meg, ha Omarchy-frissítés vár rád.
- A jobb oldalon kamerawidget jelenik meg, amíg a webkamerád használatban van, a képéhez gammával, kontraszttal és telítettséggel.
- A jobb oldalon Shure MV7+ widget jelenik meg, amíg az a mikrofon csatlakoztatva van.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több reagál a görgetésre is. Ezt szokták elszalasztani az emberek: a jobb és a középső gomb mögött rejtőzik a jó dolgok nagy része.

| Widget | Bal | Jobb | Középső / görgetés |
| --- | --- | --- | --- |
| Menü | Omarchy menü | Új terminál | — |
| Munkaterek | Fókusz arra a munkatérre ezen a monitoron | — | Görgetés: következő/előző munkatér |
| Óra | Naptár felugró ablak | A felirat formátumának váltogatása | Középső: időzóna-választó |
| Világóra | Világóra panel | Frissítés | Középső: frissítés |
| Időjárás | Előrejelzés felugró ablak | A teljes időjárás értesítésként | Középső: frissítés |
| Hang | Hangpanel | Némítás | Középső: panel · görgetés: hangerő |
| Mikrofon | A mikrofon némítása | — | Középső: hangpanel · görgetés: bemeneti hangerő |
| Hálózat | Hálózat panel | — | — |
| Bluetooth | Bluetooth panel | A rádió ki-/bekapcsolása | — |
| Kijelző | Kijelzőpanel | — | Görgetés: fényerő |
| Energiaellátás | Energiapanel | Az akkumulátorszázalék ki-/bekapcsolása | — |
| Média | Lejátszás/szünet | Borítókép felugró ablak | Középső: következő · görgetés: előző/következő |
| Ügynökök | Ügynökpanel | Az ügynököd indítása | Középső: használat frissítése |
| Tálca | Vidd fölé az egeret a fiók felfedéséhez | Kattints jobb gombbal a chevronra a kezeléshez | — |
| Omarchy-frissítés | A frissítés futtatása | — | — |

Nem minden, ami abban a táblázatban szerepel, van alapból a felső sávodon. A médiawidget (ami éppen játszik, görgethető számmal és előadóval) és a mikrofonwidget is be van építve, de alapból ki van kapcsolva. Add hozzá őket, ha akarod, ahogy [a sáv átrendezése](#rearranging-the-bar) alatt le van írva.

## A panelek

Ha rákattintasz egy ikonra a felső sávon, egy panel nyílik meg, amely rendes felugró ablak csúszkákkal, listákkal és billentyűzetes navigációval, nem pedig egy eszköztipp. Mindegyikhez tartozik gyorsbillentyű is, így sosem kell egy 16 képpontos jelre céloznod:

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

A Bluetooth, a Hang, a Kijelző és az Energiaellátás az Omarchy menüben is megtalálható a _Setup > Hardware_ alatt, a Wi-Fi pedig a _Setup > Network_ alatt, mindegyik addig, amíg az ikonja a sávon van.

A panelek nem kijelzők. Ott végzed el ténylegesen a dolgot:

- **Hang** fő hangerőcsúszkával, kimeneti eszközválasztóval és alkalmazásonkénti keverővel rendelkezik, így lehalkíthatod azt az egy böngészőlapot anélkül, hogy minden máshoz hozzányúlnál.
- **Hálózat** Wi-Fi-hálózatokat keres, mutatja a jelerősséget, csatlakozik, és lehetővé teszi DNS-szolgáltató választását.
- **Bluetooth** felsorolja az eszközeidet csatlakozással/leválasztással és akkumulátorszinttel. Új eszköz párosítását a [hang és Bluetooth](#sound-and-bluetooth) tárgyalja.
- **Energiaellátás** mutatja az akkumulátorod töltöttségét, méretét és állapotát, és hogy az utolsó alvás mennyi akkumulátort használt. Diagramon mutatja az elmúlt 24 óra akkumulátorszintjét és hálózati áramon töltött idejét (vidd az egeret egy óra fölé, hogy lásd, mit használt) a képernyőn töltött időd mellett. Korlátozza a töltést is az akkumulátor kímélése érdekében (egyszeri feltöltéssel 100%-ra, amikor utazol), és kapcsol az energiaprofilok között (külön választást jegyez meg akkumulátorra és AC-re).
- **Kijelző** egyszerre egy kijelzőt mutat, annak fényerejével, szövegméretével, méretezésével, felbontásával és frissítési gyakoriságával. Egynél több képernyő esetén alul egy térkép mutatja mindet a relatív méretükben: húzz egyet egy másik mellé az elrendezésükhöz, kattints jobb gombbal egyre az elforgatásához, vagy kapcsold az egész összeállítást Extend és Mirror között. Lásd a [monitorok](34-monitors.md) részt továbbiakért.
- **Óra** havi rácsot nyit ISO-hétszámokkal és hónapok közötti léptetéssel.
- **Világóra** városonként egy sort tart, annak időjárásával és azzal, hogyan telik a napja. A keresés településeket és időzónákat is talál, így Fort Lauderdale Fort Lauderdale, és nem New York. Ha a felül lévő sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy. Válassz ki valahol egy másik időzónában lévő helyet, és a rendszeróra is oda költözik, ami utazáskor hasznos. Vidd az egeret egy város fölé, és kattints a személy gombra, hogy megmondd, ki lakik ott: egyszerű neveket, vagy `@` GitHub-felhasználóneveket, hogy az arcuk is velük jöjjön.

Minden panel fogadja a billentyűzetet is az egér mellett: a nyilak mozognak, a `Return` aktivál, a `Tab` a szomszédos panelre lép, az `Esc` pedig bezár.

A `Super + Ctrl + 1-9` balról jobbra számolja a paneleket a jobb oldali szakaszban, kihagyva a tálcát, mivel annak nincs saját panelje. Így a szám megegyezik azzal az ikonnal, amelyre mutatnál.

### Tailscale és Dropbox

Két további widget jelenik meg a felső sávon, amint telepíted a megfelelő szolgáltatást az _Install > Service_ alól, és mindkettő többet tesz a státusz jelentésénél. Magukról a szolgáltatásokról lásd a [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md) részt.

A **Tailscale** panel csatlakoztatja és leválasztja a tailnetedet (azt a privát hálózatot, amelyet a Tailscale a gépeidből hoz létre), vált a fiókok között, és kiválaszt egy exit node-ot, egy gépet, amelyen keresztül az internetes forgalmad távozik (a saját gépeid és a Mullvad-régiók is megjelennek azon a listán).

A gépeid között is böngészik. Eggyel kiválasztva az `s` fájlokat küld neki Taildropon, a Tailscale fájlátvitelén keresztül, amely a leggyorsabb módja annak, hogy egy fájlt a telefonodra vagy egy másik laptopra mozgass. A `c` a gép IP-jét másolja, az `n` a nevét, a `d` pedig a teljes DNS-nevét. Minden gépsoron van küldés gomb is, ha inkább kattintanál. Ugyanez terminálból: `omarchy tailscale send <machine> [file...]`. Lásd a [hálózatkezelés](36-networking.md) részt továbbiakért.

A **Dropbox** panel kezeli a bejelentkezést, mutatja, mennyi tárhelyet használtál, és felsorolja a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása leveszi a widgetjét a felső sávról.

## Hang és Bluetooth

Két panel fed le mindent arról, amit hallasz, és ami hall téged: a Hang a `Super + Ctrl + A` billentyűkombinációval és a Bluetooth a `Super + Ctrl + B` billentyűkombinációval. Mindkettő megnyílik a felső sávon lévő ikonjáról is.

### Bluetooth-fejhallgatók, hangszórók, egerek és billentyűzetek csatlakoztatása

1. Tedd az eszközt párosítási módba. Ez általában a bekapcsoló- vagy Bluetooth-gomb hosszú megnyomása, amíg egy fény villogni nem kezd.
2. Nyisd meg a Bluetooth-panelt a `Super + Ctrl + B` billentyűkombinációval. Amint megnyílik, keresni kezd. Ha a Bluetooth ki van kapcsolva, először kapcsold be a panelen.
3. Keresd meg az eszközt az _AVAILABLE_ alatt, és nyomd meg a _Pair_ gombot.

Ennyi. Az eszköz felkerül a _CONNECTED_ alá, és onnantól magától újracsatlakozik, amikor a közelben bekapcsolják. Távollétében a panelen a _PAIRED_ alatt marad, ahol kézzel _Connect_ kapcsolhatod, _Disconnect_ leválaszthatod, vagy _Forget_ elfelejtheted, hogy elölről kezdhesd.

Ha a hang továbbra is a laptopból jön, miután a fejhallgató csatlakozott, válaszd ki azt kimenetként a Hang panelen.

### Annak kiválasztása, honnan jön ki és hová megy be a hang

A Hang panelnek három része van:

- Az _OUTPUT_ tartalmazza a hangerőt, és minden helyet, ahová a hang mehet: laptop hangszórókat, fejhallgatót, egy monitort HDMI-n keresztül, egy Bluetooth-hangszórót. Kattints egyre, hogy mindent oda küldj, beleértve azt is, ami már játszik. A zajszűrős AirPods eszközök itt mutatják az akkumulátorukat és három hallgatási módjukat is: a _Noiseless_ kizárja a világot, az _Adaptive_ alkalmazkodik hozzá, a _Transparent_ pedig beengedi azt.
- Az _INPUT_ ugyanezt teszi a mikrofonokkal.
- A _SOURCES_ felsorol minden alkalmazást, amely éppen hangot ad ki, saját hangerővel, így lehalkíthatsz egy böngészőlapot vagy egy játékot anélkül, hogy a többihez hozzányúlnál. Csak akkor jelenik meg, amíg valami játszik.

A billentyűzeten a hangerő- és némítógombok azt teszik, amit várnál, az `Alt` a hangerő fel vagy le gombbal pedig finomabb lépésekben mozog. A `Shift + Mute` a következő kimenetre ugrik, amely a gyors módja a hangszórók és a fejhallgató közötti váltásnak. A mikrofonnémító gomb némítja a mikrofont.

### Terminálból

| Parancs | Mit csinál |
| --- | --- |
| `omarchy bluetooth status` | Hogy be van-e kapcsolva a Bluetooth, és mi van csatlakoztatva |
| `omarchy bluetooth on`, `off`, `toggle` | A Bluetooth-rádió, újraindításokon át megjegyezve |
| `omarchy bluetooth scan` | Közeli eszközök keresése |
| `omarchy bluetooth pair "AirPods Pro"` | Eszköz párosítása, megbízhatóvá tétele és csatlakoztatása név vagy cím alapján |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Ugyanaz, mint a panel gombjai |
| `omarchy audio output switch` | Ugrás a következő kimenetre |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hangerő, vagy `+1` és `-1` a finom lépésekhez |
| `omarchy audio input mute` | A mikrofon némítása vagy némításának feloldása |

Ha a hang vagy a Bluetooth teljesen leáll, lásd a [hibaelhárítás](50-troubleshooting.md) részt.

## Indikátorok

A középen lévő kis csoport az indikátorwidget. Ezek állapotjelek a bekapcsolt módjaidhoz: ne zavarjanak, éjszakai fény, egy sorba állított [emlékeztető](13-reminders.md), egy aktív képernyőfelvétel és ébren maradás, plusz figyelmeztetések, a legtöbb témában pirosan, amíg a jelszó nélküli sudo vagy a [jelszó nélküli bejelentkezés](49-security.md#passwordless-login) be van kapcsolva. Kivilágosodnak, amikor a mód aktív, egyébként nem állnak útban. Vidd az egeret közvetlenül melléjük, ahol az inaktívak ülnének, és azok elhalványulva megjelennek, így rákattinthatsz egyre a bekapcsolásához anélkül, hogy ismernéd a gyorsbillentyűjét. Egy aktívra kattintva az kikapcsol. Van még egy, amely csak állapotot jelez: egy távoli munkamenet pirosan világít, amíg valaki gliff-en keresztül csatlakozik ehhez a géphez. Magukat a módokat a [kapcsolók](16-toggles-idle-screensaver.md) tárgyalják.

Amíg az [Omarchy Dictation](15-text-extraction-dictation.md) hallgat, egy mikrofon jelenik meg a sávban. Kattints rá a felvétel leállításához és a szöveg beillesztéséhez.

Ha inkább mindig láthatóak lennének, állítsd az `alwaysShow` értékét `true`-ra az `omarchy.indicators` bejegyzésen [a konfigurációs fájlban](#the-config-file). És ha csak néhányuk érdekel, sorold fel a kívántakat az `items` mezőben: `["Dnd", "Reminder", "NightLight"]`. Egynél több indikátorwidgeted is lehet, így különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

Nem kell konfigurációs fájlt nyitnod a dolgok mozgatásához. Egérrel csinálod:

- **A sáv mozgatása.** Fogj meg egy üres foltot a sávon a közép körül, és húzd egy másik képernyőszél felé, és a sáv oda költözik. Bal, jobb, fent vagy lent mind működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonos formákra váltanak vissza). A kattintás és nyomva tartás ugyanezt a húzást indítja.
- **A hátterének megváltoztatása.** Kattints duplán bal gombbal ugyanarra az üres helyre, hogy a sáv hátterét átlátszóból üvegesbe, majd átlátszatlanba váltsd körbe.
- **Widget mozgatása.** Húzz bármely widgetet az átrendezéséhez, vagy dobd át egy másik szakaszba. A többi widget szétcsúszik, hogy helyet csináljon ott, ahová érkezni fog.

A sáv közepe egy doboz: ami benne van, egy csoportként középen marad, és a két oldalán lévő widgetek a széleiről lógnak. Amíg egy widgetet húzol, a doboz körvonalként jelenik meg, vagy vonalként a sávon keresztül, amikor üres, és beleejtheted vagy mellé ejtheted. Amikor egy ejtés a dobozba érkezne, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amelyet szeretnél kéznél tartani, de nem mindig látni, mehet a tálca fiókjába: húzd a tálcára, és a fiók kinyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, amikor a fiók megjelenik, és nyitva tartja a fiókját, amíg a panelje fent van. Húzd vissza a sávra, hogy visszategyed.

Ha inkább menüből választanál, az _Appearance > Menu Bar_ tartalmazza a pozíciót, a _Background_ pedig azt választja ki, hogyan rajzolódik a sáv: _Opaque_, _Glassy_ (átlátszó, a mögötte lévő elmosásával) vagy _Clear_.

Ugyanezekhez parancsok is tartoznak, ami az, amit egy [dotfiles](44-dotfiles.md) összeállításhoz akarsz:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Widget teljes hozzáadásához vagy eltávolításához használd a pluginparancsokat. Az `omarchy plugin list` kinyomtat minden widgetet, amelyet a shell ismer, az azonosítójával együtt, ezután pedig:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Feladatsáv vagy menüsáv

Három további widget van beépítve és alapból kikapcsolva egy olyan sávhoz, amely úgy működik, mint azé a számítógépé, amelyről jöttél. Egy fent vagy lent lévő sávon jelennek meg.

| Widget | Mi ez | Bekapcsolás |
| --- | --- | --- |
| Ablaklista | A munkatér ablakai ikon és cím szerint. Kattints egyre a fókuszálásához, vagy annak minimalizálásához, amelyben vagy; középső kattintás bezárja | `omarchy plugin enable omarchy.window-list` |
| Menüsáv | Menük az alkalmazáshoz, amelyben vagy, és annak ablakaihoz, és egy a rendszerhez, amikor az Omarchy menü nincs a sávon | `omarchy plugin enable omarchy.menu-bar` |
| Képernyőcím | Az Omarchy verziója és a szabad memória | `omarchy plugin enable omarchy.screen-title` |

Az ablaklista és a menüsáv a minimalizált ablakokat is visszahozza. Egyik nélkül egy kikapcsolt dock jön elő, amíg egy ablak minimalizálva van.

Az Omarchy menü egy szót is viselhet a logója mellett, például Start:

```bash
omarchy bar set omarchy.menu label Start
```

## A sáv elrejtése

A `Super + Shift + Space` kikapcsolja a sávot, majd vissza. A panelek és gyorsbillentyűk tovább működnek, csak visszakapod a képpontokat. A menüben is megtalálható az _Appearance > Menu Bar > Hide_ alatt.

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

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai soron belül azon a bejegyzésen ülnek. Nincs külön beállításfájl és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás váltogat) és `verticalFormat` értékei mind ott élnek a `{ "id": "omarchy.clock" }` bejegyzésen.

A `center` a doboz a sáv közepén: minden, ami benne van, egy csoportként van középre igazítva a képernyőn. A `centerBegin` és a `centerEnd` a doboz két oldaláról lóg, így marad az óra pontosan középen akkor is, amikor az időjárás és a frissítésjelvény jön és megy. Tegyél egynél több widgetet a `center` mezőbe, és együtt lesznek középre igazítva; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkozik.

Egy szabályt érdemes megjegyezni: **amint megvan a saját `shell.json` fájlod, az számít**. Amíg nem szabtál testre semmit, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, amikor elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tiéd lesz. Az Omarchy nem vonja össze az alapértékeit a fájloddal, így a jövőbeli Omarchy-kiadások új alapértelmezett widgetjei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` visszaállítja a szállított elrendezést, amikor tiszta lapot akarsz.

Ugyanez a fájl tartalmazza az üresjárati időzítéseidet is a legfelső szinten, a `bar` kulcson kívül. Lásd az [üresjárat](16-toggles-idle-screensaver.md#idle) részt.
