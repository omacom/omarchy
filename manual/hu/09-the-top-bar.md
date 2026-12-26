# A felső sáv

A képernyőd tetején végigfutó csík a felső sáv. Megmutatja a munkaterületeidet, az órát, valamint a hang, a hálózat, az akkumulátor és a többi állapotát, és minden ikonja megnyit egy panelt, ahol ezeket módosíthatod. Ez az asztal egyetlen eleme, amely mindig a képernyőn van, ezért érdemes tudnod, mit csinálnak azok a kis jelek.

A felső sáv az Omarchy shell része, annak az egyetlen programnak, amely a menüt, az értesítéseket, a hangerő- és fényerő-felugró ablakokat, valamint a zárolási képernyőt is rajzolja. Ezért illeszkedik tökéletesen minden máshoz, és ezért nyílik meg egy panel azonnal, új alkalmazás indítása helyett.

## Mi van rajta alapértelmezetten

A felső sávnak három szakasza van:

- **Bal oldal:** az Omarchy logó (amely megnyitja az Omarchy menüt) és a munkaterület-jelzők.
- **Közép:** az állapot[jelzők](#indicators), az óra, az Elsewhen (egy világóra), az időjárás és egy Omarchy frissítési jelvény.
- **Jobb oldal:** a rendszertálca (a futó alkalmazások ikonjai), a billentyűzetkiosztás, az ügynökök, a bluetooth, a hang, a hálózat, a kijelző és a tápellátás.

![A felső sáv bal oldala: az Omarchy logó és a munkaterületszámok](images/top-bar-left.webp)
![A felső sáv közepe: állapotjelzők, az óra, a világóra és az időjárás](images/top-bar-center.webp)

![A felső sáv jobb oldala: a tálca, majd ügynökök, bluetooth, hang, kijelző, hálózat és tápellátás](images/top-bar-right.webp)

Ezek közül néhány csak akkor jelenik meg, amikor mondanivalója van:

- A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módot állítottál be.
- A frissítési jelvény csak akkor jelenik meg, ha Omarchy frissítés vár.
- A jobb oldalon kamera widget jelenik meg, amíg a webkamerád használatban van, a képéhez gamma-, kontraszt- és telítettség-beállítással.
- A jobb oldalon Shure MV7+ widget jelenik meg, amíg az a mikrofon csatlakoztatva van.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több reagál a görgetésre is. Ezt szokták elszalasztani az emberek: a jobb és a középső gomb rejti a jó dolgok nagy részét.

| Widget | Bal | Jobb | Középső / görgetés |
| --- | --- | --- | --- |
| Menü | Omarchy menü | Új terminál | — |
| Munkaterületek | Az adott munkaterület fókuszba helyezése ezen a monitoron | — | Görgetés: következő/előző munkaterület |
| Óra | Naptár felugró ablak | A címkeformátum váltása | Középső: időzóna-választó |
| Világóra | Világóra panel | Frissítés | Középső: frissítés |
| Időjárás | Előrejelzés felugró ablak | Teljes időjárás értesítésként | Középső: frissítés |
| Hang | Hangpanel | Némítás | Középső: panel · görgetés: hangerő |
| Mikrofon | A mikrofon némítása | — | Középső: hangpanel · görgetés: bemeneti hangerő |
| Hálózat | Hálózatpanel | — | — |
| Bluetooth | Bluetooth panel | A rádió ki-/bekapcsolása | — |
| Kijelző | Kijelzőpanel | — | Görgetés: fényerő |
| Tápellátás | Tápellátás panel | Az akkumulátorszázalék ki-/bekapcsolása | — |
| Média | Lejátszás/szünet | Borítókép felugró ablak | Középső: következő · görgetés: előző/következő |
| Ügynökök | Ügynökök panel | Az ügynököd indítása | Középső: használat frissítése |
| Tálca | Lebegtetés a fiók felfedéséhez | Jobb kattintás a nyílra a kezeléshez | — |
| Omarchy frissítés | A frissítés futtatása | — | — |

A táblázatban szereplők közül nem minden van rajta a felső sávodon gyárilag. A média widget (ami éppen játszik, görgetődő számmal és előadóval) és a mikrofon widget is be van építve, de alapértelmezetten ki van kapcsolva. Add hozzá őket, ha akarod, ahogy a [sáv átrendezése](#rearranging-the-bar) alatt szerepel.

## A panelek

A felső sáv egyik ikonjára kattintva panel nyílik meg, amely egy rendes felugró ablak csúszkákkal, listákkal és billentyűzetes navigációval, nem pedig egy eszköztipp. Mindegyikhez tartozik gyorsbillentyű is, így sosem kell egy 16 pixeles jelre céloznod:

| Gyorsbillentyű | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | A jobb oldali szakasz n-edik paneljének ki-/bekapcsolása |

A Bluetooth, az Audio, a Display és a Power az Omarchy menüben is megtalálható a _Setup > Hardware_ alatt, a Wi-Fi pedig a _Setup > Network_ alatt, mindegyik addig, amíg az ikonja a sávon van.

A panelek nem kijelzők. Ott végzed el ténylegesen a dolgokat:

- **Audio** fő hangerőcsúszkával, kimeneti eszközválasztóval és alkalmazásonkénti keverővel rendelkezik, így lehalkíthatsz egyetlen böngészőlapot anélkül, hogy minden máshoz hozzányúlnál.
- **Network** Wi-Fi-t keres, mutatja a jelerősséget, csatlakozik, és lehetővé teszi DNS-szolgáltató választását.
- **Bluetooth** felsorolja az eszközeidet csatlakozással/leválasztással és akkumulátorszinttel. Új eszköz párosítását a [hang és Bluetooth](#sound-and-bluetooth) tárgyalja.
- **Power** mutatja az akkumulátorod töltöttségét, méretét és állapotát, és hogy az utolsó alvás mennyi akkumulátort használt. Grafikonon ábrázolja az elmúlt 24 óra akkumulátorszintjét és a hálózati tápláláson töltött időt (lebegtess egy óra fölé, hogy lásd, mit használt), a képernyő bekapcsolt ideje mellett. Korlátozza a töltést is az akkumulátor kímélése érdekében (egyszeri 100%-ra feltöltéssel, amikor utazol), és vált a táplálási profilok között (külön választást jegyez meg akkumulátorra és AC-re).
- **Display** egyszerre egy kijelzőt mutat, annak fényerejével, szövegméretével, méretezésével, felbontásával és frissítési gyakoriságával. Több képernyő esetén alul egy térkép mutatja mindet a relatív méretükben: húzz egyet a másik mellé az elrendezéséhez, kattints jobb gombbal egyre az elforgatásához, vagy váltsd az egész összeállítást Extend és Mirror között. Lásd a [monitorok](34-monitors.md) részt továbbiakért.
- **Clock** egy havi rácsot nyit ISO hétszámokkal és hónapok közötti lépkedéssel.
- **World clock** soronként egy várost tart, annak időjárásával és azzal, hogyan telik ott a nap. A keresés városokat és időzónákat is talál, így Fort Lauderdale Fort Lauderdale, és nem New York. Ha a felső sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy. Válassz valahol egy másik időzónában, és a rendszeróra is oda költözik, ami utazáskor hasznos. Lebegtess egy város fölé, és kattints a személy gombra, hogy megmondd, ki lakik ott: egyszerű neveket, vagy `@` GitHub-felhasználóneveket, hogy az arcuk is velük jöjjön.

Minden panel fogadja a billentyűzetet is az egér mellett: a nyilak mozgatnak, a `Return` aktivál, a `Tab` a szomszédos panelre lép, az `Esc` pedig bezár.

A `Super + Ctrl + 1-9` a jobb oldali szakaszban számolja a paneleket balról jobbra, kihagyva a tálcát, mivel annak nincs saját panelje. Így a szám megfelel annak az ikonnak, amelyre mutatnál.

### Tailscale és Dropbox

Két további widget csak akkor jelenik meg a felső sávon, ha telepíted a megfelelő szolgáltatást az _Install > Service_ alól, és mindkettő többet tesz, mint állapotot jelent. Magukért a szolgáltatásokért lásd a [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md) részt.

A **Tailscale** panel csatlakoztatja és leválasztja a tailnetedet (azt a privát hálózatot, amelyet a Tailscale hoz létre a gépeidből), vált a fiókok között, és kiválaszt egy kilépési csomópontot, egy gépet, amelyen keresztül az internetforgalmad távozik (a saját gépeid és a Mullvad régiók is megjelennek azon a listán).

A gépeidet is böngészi. Ha egy ki van választva, az `s` fájlokat küld neki Taildrop-on keresztül, amely a Tailscale fájlátvitele, és ez a leggyorsabb módja annak, hogy fájlt juttass a telefonodra vagy egy másik laptopra. A `c` másolja a gép IP-jét, az `n` a nevét, a `d` pedig a teljes DNS-nevét. Minden gépsoron van küldés gomb is, ha inkább kattintanál. Ugyanez a terminálból: `omarchy tailscale send <machine> [file...]`. Lásd a [hálózatkezelés](36-networking.md) részt továbbiakért.

A **Dropbox** panel kezeli a bejelentkezést, mutatja, mennyi tárhelyet használtál, és felsorolja a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása visszaveszi a widgetjét a felső sávról.

## Hang és Bluetooth

Két panel fed le mindent arról, amit hallasz, és ami hall téged: az Audio a `Super + Ctrl + A` billentyűvel és a Bluetooth a `Super + Ctrl + B` billentyűvel. Mindkettő megnyílik a felső sávon lévő ikonjáról is.

### Bluetooth fejhallgatók, hangszórók, egerek és billentyűzetek csatlakoztatása

1. Tedd az eszközt párosítási módba. Ez általában a bekapcsoló- vagy Bluetooth gomb hosszú nyomva tartása, amíg egy fény villogni nem kezd.
2. Nyisd meg a Bluetooth panelt a `Super + Ctrl + B` billentyűvel. Amint megnyílik, keres. Ha a Bluetooth ki van kapcsolva, először kapcsold be a panelen.
3. Keresd meg az eszközt az _AVAILABLE_ alatt, és nyomd meg a _Pair_ gombot.

Ennyi. Az eszköz felkerül a _CONNECTED_ alá, és attól kezdve magától újracsatlakozik, amikor a közelben bekapcsolják. Távollétében a panelen marad a _PAIRED_ alatt, ahol kézzel _Connect_ segítségével csatlakoztathatod, _Disconnect_ segítségével leválaszthatod, vagy _Forget_ segítségével elfelejtheted, hogy elölről kezdhesd.

Ha a hang továbbra is a laptopból jön a fejhallgató csatlakozása után, válaszd ki őket kimenetként az Audio panelen.

### Annak kiválasztása, honnan jön ki és hová megy be a hang

Az Audio panelnek három része van:

- Az _OUTPUT_ tartalmazza a hangerőt és minden helyet, ahová a hang mehet: laptop hangszórók, fejhallgató, HDMI-n keresztüli monitor, Bluetooth hangszóró. Kattints egyre, hogy mindent oda küldj, beleértve azt is, ami már játszik. A zajszűrős AirPods eszközök itt mutatják az akkumulátorukat és három hallgatási módjukat is: a _Noiseless_ kizárja a világot, az _Adaptive_ alkalmazkodik hozzá, a _Transparent_ pedig beengedi.
- Az _INPUT_ ugyanezt teszi a mikrofonokkal.
- A _SOURCES_ felsorol minden alkalmazást, amely éppen hangot ad ki, saját hangerővel, így lehalkíthatsz egy böngészőlapot vagy egy játékot anélkül, hogy a többihez hozzányúlnál. Csak akkor jelenik meg, amíg valami játszik.

A billentyűzeten a hangerő- és némítógombok azt teszik, amit várnál, és az `Alt` a hangerő fel vagy le gombbal finomabb lépésekben mozog. A `Shift + Mute` a következő kimenetre ugrik, ami a gyors módja a hangszórók és a fejhallgató közötti váltásnak. A mikrofon némítógombja némítja a mikrofont.

### A terminálból

| Parancs | Mit csinál |
| --- | --- |
| `omarchy bluetooth status` | Hogy a Bluetooth be van-e kapcsolva, és mi van csatlakoztatva |
| `omarchy bluetooth on`, `off`, `toggle` | A Bluetooth rádió, újraindítások között megjegyezve |
| `omarchy bluetooth scan` | Közeli eszközök keresése |
| `omarchy bluetooth pair "AirPods Pro"` | Eszköz párosítása, megbízhatóvá tétele és csatlakoztatása név vagy cím alapján |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Ugyanaz, mint a panel gombjai |
| `omarchy audio output switch` | Ugrás a következő kimenetre |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hangerő, vagy `+1` és `-1` finom lépésekhez |
| `omarchy audio input mute` | A mikrofon némítása vagy némításának feloldása |

Ha a hang vagy a Bluetooth teljesen leáll, lásd a [hibaelhárítás](50-troubleshooting.md) részt.

## Jelzők

A középen lévő kis csoport a jelzők widget. Ezek állapotjelek a bekapcsolt módokhoz: ne zavarjanak, éjszakai fény, sorban álló [emlékeztető](13-reminders.md), aktív képernyőfelvétel és ébren maradás, plusz piros figyelmeztetések, amíg a jelszó nélküli sudo vagy a [jelszó nélküli bejelentkezés](49-security.md#passwordless-login) be van kapcsolva. Kigyulladnak, amikor a mód aktív, egyébként félreállnak. Lebegtess közvetlenül mellettük, ahol az inaktívak ülnének, és azok elhalványulva megjelennek, így rákattinthatsz egyre a bekapcsolásához anélkül, hogy tudnád a gyorsbillentyűjét. Egy aktívra kattintva kikapcsolod. Még egy csak állapotot mutat: egy távoli munkamenet pirosan világít, amíg valaki gliff-en keresztül csatlakozik ehhez a géphez. Magukat a módokat a [kapcsolók](16-toggles-idle-screensaver.md) tárgyalják.

Ha inkább mindig láthatóak lennének, állítsd az `alwaysShow` értékét `true`-ra az `omarchy.indicators` bejegyzésen a [konfigurációs fájlban](#the-config-file). És ha csak néhányuk érdekel, sorold fel azokat, amelyeket akarsz, az `items` mezőben: `["Dnd", "Reminder", "NightLight"]`. Több jelző widgeted is lehet, így a különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

Nem kell konfigurációs fájlt megnyitnod a dolgok mozgatásához. Az egérrel csinálod:

- **A sáv mozgatása.** Fogj meg egy üres foltot a sávon a közép körül, és húzd egy másik képernyőszél felé, és a sáv oda költözik. Bal, jobb, fent vagy lent mind működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonokat tartalmazó formákra váltanak vissza). A kattintás és nyomva tartás ugyanazt a húzást indítja.
- **A hátterének megváltoztatása.** Kattints duplán bal gombbal ugyanarra az üres helyre, hogy a sáv hátterét átlátszóról üvegesre, majd átlátszatlanra váltsd.
- **Widget mozgatása.** Húzz bármely widgetet az átrendezéséhez, vagy dobj át egy másik szakaszba. A többi widget szétcsúszik, hogy helyet csináljon ott, ahol landolni fog.

A sáv közepe egy doboz: ami benne van, egy csoportként középen marad, és a két oldalán lévő widgetek a széleiről lógnak le. Amíg egy widgetet húzol, a doboz körvonalként jelenik meg, vagy vonalként a sávon keresztül, amikor üres, és beleejtheted vagy mellé ejtheted. Amikor egy ejtés a dobozba landolna, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amelyet szeretnél kéznél tartani, de nem mindig látni, mehet a tálca fiókjába: húzd a tálcára, és a fiók kinyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, amikor a fiók megjelenik, és nyitva tartja a fiókját, amíg a panelje fent van. Húzd vissza a sávra, hogy visszategyed.

Ha inkább menüből választanál, az _Appearance > Menu Bar_ tartalmazza a pozíciót, a _Background_ pedig kiválasztja, hogyan rajzolódjon a sáv: _Opaque_, _Glassy_ (átlátszó, a mögötte lévő elmosásával) vagy _Clear_.

Ugyanezekhez parancsok is tartoznak, amire egy [dotfiles](44-dotfiles.md) összeállításhoz van szükséged:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Widget teljes hozzáadásához vagy eltávolításához használd a plugin parancsokat. Az `omarchy plugin list` kinyomtat minden widgetet, amelyet a shell ismer, az azonosítójával együtt, majd:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## A sáv elrejtése

A `Super + Shift + Space` kikapcsolja a sávot, majd visszakapcsolja. A panelek és a gyorsbillentyűk továbbra is működnek, csak visszakapod a pixeleket. A menüben is megtalálható az _Appearance > Menu Bar > Hide_ alatt.

## A konfigurációs fájl

Minden a `~/.config/omarchy/shell.json` fájlban tárolódik, a `bar` kulcs alatt. Íme egy rövidített változat:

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

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai soron belül, azon a bejegyzésen ülnek. Nincs külön beállításfájl és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás vált) és `verticalFormat` értékei mind ott élnek a `{ "id": "omarchy.clock" }` bejegyzésen.

A `center` a sáv közepén lévő doboz: minden, ami benne van, egy csoportként a képernyő közepére kerül. A `centerBegin` és a `centerEnd` a doboz két oldaláról lóg le, így marad az óra pontosan középen, miközben az időjárás és a frissítési jelvény jön és megy. Tegyél egynél több widgetet a `center` mezőbe, és együtt kerülnek középre; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkozik.

Egy szabály, amelyet érdemes megjegyezned: **amint megvan a saját `shell.json` fájlod, az számít**. Amíg semmit nem testreszabsz, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, amikor elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tiéd lesz. Az Omarchy nem egyesíti az alapértelmezéseit a fájlodba, így a jövőbeli Omarchy kiadások új alapértelmezett widgetjei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` bármikor visszaállítja a gyári elrendezést, amikor tiszta lapot akarsz.

Ugyanez a fájl tartalmazza a tétlenségi időzítéseidet is a legfelső szinten, a `bar` kulcson kívül. Lásd az [üresjárat](16-toggles-idle-screensaver.md#idle) részt.
