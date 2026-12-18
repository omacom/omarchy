# A felső sáv

A képernyőd tetején végigfutó csík a felső sáv. Megmutatja a munkatereidet, az órát, valamint a hang, a hálózat, az akkumulátor és a többi állapotát, és minden ikonja egy panelt nyit meg, ahol ezeket módosíthatod. Ez az asztal egyetlen darabja, ami mindig a képernyőn van, ezért érdemes tudni, mit csinálnak azok a kis jelek.

A felső sáv az Omarchy shell része, annak az egyetlen programnak, ami a menüt, az értesítéseket, a hangerő- és fényerő-felugrókat, valamint a zárolási képernyőt is rajzolja. Ezért illeszkedik tökéletesen minden máshoz témában, és ezért nyílik meg egy panel azonnal, új alkalmazás indítása helyett.

## Mi van rajta alapból

A felső sávnak három szakasza van:

- **Bal:** az Omarchy logó (ami az Omarchy menüt nyitja meg) és a munkatérjelzők.
- **Közép:** az állapot[jelzők](#indicators), az óra, az Elsewhen (egy világóra), az időjárás és egy Omarchy-frissítési jelvény.
- **Jobb:** a rendszertálca (a futó alkalmazások ikonjai), a billentyűzetkiosztás, az agentek, a bluetooth, a hang, a hálózat, a kijelző és az energiaellátás.

![A felső sáv bal oldala: az Omarchy logó és a munkatérszámok](images/top-bar-left.webp)
![A felső sáv közepe: állapotjelzők, az óra, a világóra és az időjárás](images/top-bar-center.webp)

![A felső sáv jobb oldala: a tálca, majd az agentek, a bluetooth, a hang, a kijelző, a hálózat és az energiaellátás](images/top-bar-right.webp)

Ezek közül néhány csak akkor jelenik meg, amikor van mondanivalója:

- A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módot állítottál be.
- A frissítési jelvény csak akkor jelenik meg, ha Omarchy-frissítés vár rád.
- A jobb oldalon megjelenik egy kamera widget, amíg a webkamerád használatban van, a képéhez tartozó gammával, kontraszttal és telítettséggel.
- A jobb oldalon megjelenik egy Shure MV7+ widget, amíg az a mikrofon csatlakoztatva van.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több reagál a görgetésre is. Ezt szokták elszalasztani az emberek: a jobb és a középső gomb rejti a jó dolgok nagy részét.

| Widget | Bal | Jobb | Középső / görgetés |
| --- | --- | --- | --- |
| Menü | Omarchy menü | Új terminál | — |
| Munkaterek | Az adott munkatérre fókuszál ezen a monitoron | — | Görgetés: következő/előző munkatér |
| Óra | Naptár felugró | A címkeformátum váltása | Középső: időzóna-választó |
| Világóra | Világóra panel | Frissítés | Középső: frissítés |
| Időjárás | Előrejelzés felugró | Teljes időjárás értesítésként | Középső: frissítés |
| Hang | Hang panel | Némítás | Középső: panel · görgetés: hangerő |
| Mikrofon | A mikrofon némítása | — | Középső: hang panel · görgetés: bemeneti hangerő |
| Hálózat | Hálózat panel | — | — |
| Bluetooth | Bluetooth panel | A rádió ki-/bekapcsolása | — |
| Kijelző | Kijelző panel | — | Görgetés: fényerő |
| Energiaellátás | Energiaellátás panel | Az akkumulátorszázalék ki-/bekapcsolása | — |
| Média | Lejátszás/szünet | Borítókép felugró | Középső: következő · görgetés: előző/következő |
| Agentek | Agentek panel | Az agented indítása | Középső: használat frissítése |
| Tálca | Lebegtetés a fiók felfedéséhez | Jobb kattintás a kibontónyílra a kezeléshez | — |
| Omarchy-frissítés | A frissítés futtatása | — | — |

Nem minden, ami abban a táblázatban szerepel, van rajta a felső sávodon gyárilag. A média widget (ami épp játszik, görgetődő számmal és előadóval) és a mikrofon widget is be van építve, de alapból ki van kapcsolva. Add hozzá őket, ha akarod, ahogy [a sáv átrendezése](#rearranging-the-bar) alatt szerepel.

## A panelek

Ha rákattintasz egy ikonra a felső sávon, egy panel nyílik meg, ami egy rendes felugró csúszkákkal, listákkal és billentyűzetes navigációval, nem pedig egy tooltip. Mindegyiknek van gyorsbillentyűje is, így sosem kell egy 16 pixeles jelre céloznod:

| Gyorsbillentyű | Panel |
| --- | --- |
| `Super + Ctrl + A` | Hang |
| `Super + Ctrl + N` | Hálózat |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Kijelző |
| `Super + Ctrl + P` | Energiaellátás |
| `Super + Ctrl + Alt + D` | Naptár |
| `Super + Ctrl + Alt + E` | Világóra |
| `Super + Ctrl + X` | Agentek |
| `Super + Ctrl + 1-9` | Az n-edik panel ki-/bekapcsolása a jobb szakaszban |

A panelek nem kijelzők. Ezek azok, ahol ténylegesen elvégzed a dolgot:

- **Hang** tartalmaz egy fő hangerőcsúszkát, egy kimeneti eszközválasztót és egy alkalmazásonkénti keverőt, így lehalkíthatod azt az egy böngészőlapot anélkül, hogy minden máshoz hozzányúlnál.
- **Hálózat** Wi-Fi-hálózatokat keres, mutatja a jelerősséget, csatlakozik, és lehetővé teszi DNS-szolgáltató választását.
- **Bluetooth** felsorolja az eszközeidet csatlakozással/leválasztással és akkumulátorszintekkel. Egy új párosítását a [hang és Bluetooth](#sound-and-bluetooth) tárgyalja.
- **Energiaellátás** mutatja az akkumulátorod töltöttségét, méretét és állapotát, és hogy az utolsó alvás mennyi akkumulátort használt. Grafikonon ábrázolja az elmúlt 24 óra akkumulátorszintjét és hálózati áramon töltött idejét (vidd az egeret egy óra fölé, hogy lásd, mit használt) a képernyő bekapcsolva töltött idejed mellett. Korlátozza a töltést is az akkumulátor kímélésére (egyszeri 100%-ra feltöltéssel arra az esetre, amikor utazol), és vált az energiaprofilok között (külön választást jegyez meg akkumulátorhoz és AC-hez).
- **Kijelző** egyszerre egy kijelzőt mutat, annak fényerejével, szövegméretével, méretezésével, felbontásával és frissítési gyakoriságával. Több képernyő esetén alul egy térkép mutatja mindet a relatív méretükben: húzz egyet egy másik mellé az elrendezésükhöz, kattints jobb gombbal egyre az elforgatásához, vagy váltsd át az egész összeállítást Kiterjesztés és Tükrözés között. További részletekért lásd a [monitorok](34-monitors.md) fejezetet.
- **Óra** egy havi rácsot nyit ISO-hétszámokkal és hónapok közötti léptetéssel.
- **Világóra** városonként egy sort tart, annak időjárásával és azzal, hogyan áll ott a nap. A keresés településeket is talál, nemcsak időzónákat, így Fort Lauderdale az Fort Lauderdale, és nem New York. Ha a felül lévő sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy. Válassz valahol egy másik időzónában, és a rendszeróra is oda ugrik, ami utazáskor hasznos. Vidd az egeret egy város fölé, és kattints a személy gombra, hogy megmondd, ki lakik ott: sima nevek, vagy `@` GitHub-felhasználónevek, hogy az arcuk is jöjjön velük.

Minden panel a billentyűzetet is elfogadja az egér mellett: a nyilak mozognak, a `Return` aktivál, a `Tab` a szomszédos panelre lép, az `Esc` pedig bezár.

A `Super + Ctrl + 1-9` balról jobbra számolja a paneleket a jobb szakaszban, kihagyva a tálcát, mivel annak nincs saját panelje. Így a szám ahhoz az ikonhoz illik, amelyre mutatnál.

### Tailscale és Dropbox

Két további widget csak akkor jelenik meg a felső sávon, ha telepíted a hozzá tartozó szolgáltatást a _Install > Service_ alatt, és mindkettő többet tesz az állapotjelentésnél. Magukról a szolgáltatásokról lásd a [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md) fejezetet.

A **Tailscale** panel csatlakoztatja és leválasztja a tailnetedet (azt a privát hálózatot, amelyet a Tailscale a gépeidből hoz létre), vált a fiókok között, és kilépési csomópontot választ, egy gépet, amelyen keresztül az internetforgalmad távozik (a saját gépeid és a Mullvad-régiók is megjelennek azon a listán).

A gépeid között is böngészik. Ha egy ki van választva, az `s` fájlokat küld neki Taildrop-on, a Tailscale fájlátvitelén keresztül, ami a leggyorsabb módja annak, hogy egy fájlt a telefonodra vagy egy másik laptopra juttass. A `c` a gép IP-címét másolja, az `n` a nevét, a `d` pedig a teljes DNS-nevét. Minden gépsoron van egy küldés gomb is, ha inkább kattintanál. Ugyanez terminálból: `omarchy tailscale send <machine> [file...]`. További részletekért lásd a [hálózatkezelés](36-networking.md) fejezetet.

A **Dropbox** panel kezeli a bejelentkezést, mutatja, mennyi tárhelyet használtál, és felsorolja a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása leveszi a widgetjét a felső sávról.

## Hang és Bluetooth

Két panel fed le mindent arról, mit hallasz és mi hall téged: a Hang a `Super + Ctrl + A` billentyűvel és a Bluetooth a `Super + Ctrl + B` billentyűvel. Mindkettő megnyílik a felső sávon lévő ikonjáról is.

### Bluetooth-fejhallgatók, hangszórók, egerek és billentyűzetek csatlakoztatása

1. Tedd az eszközt párosítási módba. Ez általában a bekapcsoló- vagy Bluetooth-gombjának hosszú lenyomása, amíg egy fény villogni nem kezd.
2. Nyisd meg a Bluetooth panelt a `Super + Ctrl + B` billentyűvel. Amint megnyílik, keresni kezd. Ha a Bluetooth ki van kapcsolva, előbb kapcsold be a panelen.
3. Keresd meg az eszközt az _AVAILABLE_ alatt, és kattints a _Pair_ gombra.

Ennyi. Az eszköz felkerül a _CONNECTED_ alá, és onnantól magától újracsatlakozik, amikor a közelben bekapcsolják. Amíg távol van, a panelen a _PAIRED_ alatt marad, ahol kézzel _Connect_ segítségével csatlakoztathatod, _Disconnect_ segítségével leválaszthatod, vagy _Forget_ segítségével elfelejtheted, hogy elölről kezdhesd.

Ha a hang továbbra is a laptopból jön a fejhallgató csatlakozása után, válaszd ki azt kimenetként a Hang panelen.

### Annak kiválasztása, honnan jön ki és hová megy be a hang

A Hang panelnek három része van:

- Az _OUTPUT_ tartalmazza a hangerőt és minden helyet, ahová a hang mehet: laptop hangszórók, fejhallgató, egy monitor HDMI-n keresztül, egy Bluetooth-hangszóró. Kattints egyre, hogy mindent oda küldj, beleértve azt is, ami már játszik.
- Az _INPUT_ ugyanezt teszi a mikrofonokkal.
- A _SOURCES_ felsorol minden alkalmazást, ami épp hangot ad ki, saját hangerővel, így lehalkíthatsz egy böngészőlapot vagy egy játékot anélkül, hogy a többihez hozzányúlnál. Csak akkor jelenik meg, amíg valami játszik.

A billentyűzeten a hangerő- és némítóbillentyűk azt teszik, amit várnál, és az `Alt` a hangerő fel vagy le billentyűvel finomabb lépésekben mozog. A `Shift + Mute` a következő kimenetre ugrik, ami a gyors módja a hangszórók és a fejhallgató közötti váltásnak. A mikrofonnémító billentyű némítja a mikrofont.

### Terminálból

| Parancs | Mit csinál |
| --- | --- |
| `omarchy bluetooth status` | Hogy a Bluetooth be van-e kapcsolva, és mi van csatlakoztatva |
| `omarchy bluetooth on`, `off`, `toggle` | A Bluetooth-rádió, újraindításokon át megjegyezve |
| `omarchy bluetooth scan` | Közeli eszközök keresése |
| `omarchy bluetooth pair "AirPods Pro"` | Egy eszköz párosítása, megbízhatóvá tétele és csatlakoztatása név vagy cím alapján |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Ugyanaz, mint a panel gombjai |
| `omarchy audio output switch` | Ugrás a következő kimenetre |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hangerő, vagy `+1` és `-1` a finom lépésekhez |
| `omarchy audio input mute` | A mikrofon némítása vagy némításának feloldása |

Ha a hang vagy a Bluetooth teljesen leáll, lásd a [hibaelhárítás](50-troubleshooting.md) fejezetet.

## Jelzők

A középen lévő kis csoport a jelzők widget. Ezek állapotjelek a bekapcsolt módjaidhoz: ne zavarjanak, éjszakai fény, egy sorba állított [emlékeztető](13-reminders.md), egy aktív képernyőfelvétel és ébren maradás, plusz piros figyelmeztetések, amíg a jelszó nélküli sudo vagy a [jelszó nélküli bejelentkezés](49-security.md#passwordless-login) be van kapcsolva. Kigyulladnak, amikor a mód aktív, és egyébként félreállnak az útból. Vidd az egeret közvetlenül melléjük, oda, ahol az inaktívak ülnének, és azok halványan megjelennek, így rákattinthatsz egyre a bekapcsolásához anélkül, hogy tudnád a gyorsbillentyűjét. Egy aktívra kattintva az kikapcsol. Egy további csak állapotot jelez: egy távoli munkamenet pirosan világít, amíg valaki gliff-en keresztül csatlakozik ehhez a géphez. Magukat a módokat a [kapcsolók](16-toggles-idle-screensaver.md) tárgyalja.

Ha inkább azt szeretnéd, hogy mindig láthatók legyenek, állítsd az `alwaysShow` értékét `true`-ra az `omarchy.indicators` bejegyzésen [a konfigurációs fájlban](#the-config-file). És ha csak néhányuk érdekel, sorold fel azokat, amelyeket akarsz, az `items` mezőben: `["Dnd", "Reminder", "NightLight"]`. Egynél több jelző widgeted is lehet, így a különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

Nem kell konfigurációs fájlt nyitnod ahhoz, hogy áthelyezz dolgokat. Egérrel csinálod:

- **A sáv mozgatása.** Fogj meg egy üres foltot a sávon a közép körül, és húzd egy másik képernyőszél felé, és a sáv oda költözik. Bal, jobb, fent vagy lent mind működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonos formákra váltanak vissza). A kattintva tartás ugyanezt a húzást indítja.
- **A hátterének megváltoztatása.** Kattints duplán bal gombbal ugyanarra az üres helyre, hogy a sáv hátterét átlátszóról üvegesre, majd átlátszatlanra váltsd körbe.
- **Egy widget mozgatása.** Húzz bármely widgetet az átrendezéséhez, vagy dobd át egy másik szakaszba. A többi widget szétcsúszik, hogy helyet csináljon ott, ahová érkezni fog.

A sáv közepe egy doboz: ami benne van, egy csoportként középen marad, és a két oldalán lévő widgetek a széleiről lógnak. Amíg egy widgetet húzol, a doboz körvonalként jelenik meg, vagy egy vonalként a sávon keresztül, amikor üres, és beleejtheted vagy mellé ejtheted. Amikor egy ejtés a dobozba érkezne, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amelyet szeretnél kéznél tartani, de nem mindig szem előtt, bekerülhet a tálca fiókjába: húzd a tálcára, és a fiók kinyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, valahányszor a fiók megjelenik, és nyitva tartja a fiókját, amíg a panelje fent van. Húzd vissza a sávra, hogy visszategyed.

Ha inkább menüből választanál, a _Appearance > Menu Bar_ tartalmazza a pozíciót, a _Bar Background_ pedig kiválasztja, hogyan rajzolódjon a sáv: _Opaque Bar_, _Glassy Bar_ (átlátszó, a mögötte lévő elmosásával) vagy _Clear Bar_.

Ugyanezeknek vannak parancsaik is, amire egy [dotfiles](44-dotfiles.md) beállításnál van szükséged:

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

## A sáv elrejtése

A `Super + Shift + Space` kikapcsolja a sávot, majd vissza. A panelek és a gyorsbillentyűk továbbra is működnek, csak visszakapod a pixeleket. A menüben is ott van a _Appearance > Menu Bar > Hide Bar_ alatt.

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

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai soron belül, azon a bejegyzésen ülnek. Nincs külön beállításfájl, és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás vált körbe) és `verticalFormat` értéke mind ott él a `{ "id": "omarchy.clock" }` bejegyzésen.

A `center` a sáv közepén lévő doboz: minden, ami benne van, egy csoportként a képernyő közepére kerül. A `centerBegin` és a `centerEnd` a doboz két oldaláról lóg, így marad az óra pontosan középen akkor is, amikor az időjárás és a frissítési jelvény jön és megy. Tegyél egynél több widgetet a `center` mezőbe, és azok együtt kerülnek középre; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkozik.

Egy szabály, amit érdemes megjegyezni: **amint megvan a saját `shell.json` fájlod, az számít**. Amíg semmit nem szabtál testre, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, amikor elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tiéd lesz. Az Omarchy nem egyesíti az alapértelmezéseit a fájlodba, így a jövőbeli Omarchy-kiadások új alapértelmezett widgetjei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` visszaállítja a gyári elrendezést, valahányszor tiszta lapot akarsz.

Ugyanez a fájl tartalmazza a tétlenségi időzítéseidet is a legfelső szinten, a `bar` kulcson kívül. Lásd a [tétlenség](16-toggles-idle-screensaver.md#idle) részt.
