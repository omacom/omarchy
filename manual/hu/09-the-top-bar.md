# A felső sáv

A képernyőd tetején végigfutó sáv a felső sáv. Megmutatja a munkatereidet, az órát, valamint a hang, a hálózat, az akkumulátor és a többi állapotát, és minden ikonja egy panelt nyit meg, ahol ezeket módosíthatod. Ez az asztal egyetlen olyan része, amely mindig a képernyőn van, ezért érdemes tudnod, mit csinálnak ezek a kis jelek.

A felső sáv az Omarchy shell része, annak az egyetlen programnak, amely a menüt, az értesítéseket, a hangerő- és fényerő-felugrókat, valamint a zárolási képernyőt is rajzolja. Ezért illeszkedik tökéletesen minden máshoz a témája, és ezért nyílik meg egy panel azonnal, új alkalmazás indítása nélkül.

## Mi van rajta alapértelmezetten

A felső sávnak három szakasza van:

- **Bal:** az Omarchy logó (amely az Omarchy menüt nyitja meg) és a munkaterület-jelzők.
- **Közép:** az állapot[jelzők](#indicators), az óra, az Elsewhen (egy világóra), az időjárás és egy Omarchy-frissítési jelvény.
- **Jobb:** a rendszertálca (a futó alkalmazások ikonjai), a billentyűzetkiosztás, az ágensek, a bluetooth, a hang, a hálózat, a kijelző és az energiaellátás.

![A felső sáv bal oldala: az Omarchy logó és a munkaterületek számai](images/top-bar-left.webp)
![A felső sáv közepe: állapotjelzők, az óra, a világóra és az időjárás](images/top-bar-center.webp)

![A felső sáv jobb oldala: a tálca, majd az ágensek, a bluetooth, a hang, a kijelző, a hálózat és az energiaellátás](images/top-bar-right.webp)

Ezek közül néhány csak akkor jelenik meg, ha van mondanivalója:

- A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módot állítottál be.
- A frissítési jelvény csak akkor jelenik meg, ha Omarchy-frissítés vár rád.
- A jobb oldalon egy kamera widget jelenik meg, amíg a webkamerád használatban van, a képéhez tartozó gammával, kontraszttal és telítettséggel.
- A jobb oldalon egy Shure MV7+ widget jelenik meg, amíg az a mikrofon csatlakoztatva van.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több reagál a görgetésre is. Ezt szokták elszalasztani az emberek: a jobb és a középső gomb rejti a jó dolgok nagy részét.

| Widget | Bal | Jobb | Középső / görgetés |
| --- | --- | --- | --- |
| Menü | Omarchy menü | Új terminál | — |
| Munkaterületek | Az adott munkaterület fókuszba helyezése ezen a monitoron | — | Görgetés: következő/előző munkaterület |
| Óra | Naptár felugró ablak | A címkeformátum léptetése | Középső: időzóna-választó |
| Világóra | Világóra panel | Frissítés | Középső: frissítés |
| Időjárás | Előrejelzés felugró ablak | Teljes időjárás értesítésként | Középső: frissítés |
| Hang | Hang panel | Némítás | Középső: panel · görgetés: hangerő |
| Mikrofon | A mikrofon némítása | — | Középső: hang panel · görgetés: bemeneti hangerő |
| Hálózat | Hálózat panel | — | — |
| Bluetooth | Bluetooth panel | A rádió be-/kikapcsolása | — |
| Kijelző | Kijelző panel | — | Görgetés: fényerő |
| Energiaellátás | Energiaellátás panel | Az akkumulátorszázalék be-/kikapcsolása | — |
| Média | Lejátszás/szünet | Borítókép felugró ablak | Középső: következő · görgetés: előző/következő |
| Ágensek | Ágensek panel | Az ágensed indítása | Középső: használat frissítése |
| Tálca | Lebegtetés a fiók felfedéséhez | Jobb kattintás a chevronon a kezeléshez | — |
| Omarchy-frissítés | A frissítés futtatása | — | — |

A táblázatban szereplő dolgok közül nem minden van ott a felső sávodon alapból. A média widget (ami éppen szól, görgetődő számmal és előadóval) és a mikrofon widget is be van építve, de alapértelmezetten ki van kapcsolva. Add hozzá őket, ha akarod, ahogy [a sáv átrendezése](#rearranging-the-bar) alatt le van írva.

## A panelek

A felső sáv egy ikonjára kattintva egy panel nyílik meg, amely egy igazi felugró ablak csúszkákkal, listákkal és billentyűzetes navigációval, nem pedig egy eszköztipp. Mindegyiknek van gyorsbillentyűje is, így sosem kell egy 16 pixeles jelre céloznod:

| Gyorsbillentyű | Panel |
| --- | --- |
| `Super + Ctrl + A` | Hang |
| `Super + Ctrl + N` | Hálózat |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Kijelző |
| `Super + Ctrl + P` | Energiaellátás |
| `Super + Ctrl + Alt + D` | Naptár |
| `Super + Ctrl + Alt + E` | Világóra |
| `Super + Ctrl + X` | Ágensek |
| `Super + Ctrl + 1-9` | Az n-edik panel be-/kikapcsolása a jobb oldali szakaszban |

A panelek nem kijelzők. Ott csinálod meg ténylegesen a dolgot:

- A **Hang** panelben van egy fő hangerőcsúszka, egy kimeneti eszközválasztó és egy alkalmazásonkénti keverő, így lehalkíthatod azt az egy böngészőlapot anélkül, hogy minden máshoz hozzányúlnál.
- A **Hálózat** Wi-Fi-t keres, mutatja a jelerősséget, csatlakozik, és lehetővé teszi, hogy DNS-szolgáltatót válassz.
- A **Bluetooth** felsorolja az eszközeidet csatlakozással/leválasztással és akkumulátorszintekkel. Egy új párosítása a [hang és Bluetooth](#sound-and-bluetooth) alatt van leírva.
- Az **Energiaellátás** mutatja az akkumulátorod töltöttségét, méretét és állapotát, és hogy az utolsó alvás mennyi akkumulátort használt. Grafikonon ábrázolja az elmúlt 24 óra akkumulátorszintjét és hálózatról töltött idejét (lebegtess egy óra fölé, hogy lásd, mit használt), a képernyő bekapcsolva töltött idejed mellett. Korlátozza a töltést is az akkumulátor kímélése érdekében (egyszeri 100%-ra feltöltéssel utazáshoz), és energiaellátási profilokat vált (külön választást jegyez meg akkumulátorra és AC-re).
- A **Kijelző** egyszerre egy kijelzőt mutat, annak fényerejével, szövegméretével, méretezésével, felbontásával és frissítési gyakoriságával. Egynél több képernyő esetén egy térkép mutatja lent az összeset a relatív méretükben: húzz egyet egy másik mellé az elrendezésükhöz, kattints jobb gombbal egyre az elforgatásához, vagy váltsd át az egész összeállítást Extend és Mirror között. Lásd a [monitors](34-monitors.md) részt további részletekért.
- Az **Óra** egy havi rácsot nyit meg ISO hétszámokkal és hónapok közötti léptetéssel.
- A **Világóra** városonként egy sort tart meg, az időjárásával és azzal, hogyan telik ott a nap. A keresés településeket is talál, nemcsak időzónákat, így Fort Lauderdale Fort Lauderdale, és nem New York. Ha a felül lévő sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy. Válassz ki valahol egy másik időzónát, és a rendszeróra is oda költözik, ami utazáskor hasznos. Lebegtess egy város fölé, és kattints a személy gombra, hogy megmondd, ki lakik ott: egyszerű neveket, vagy `@` GitHub-felhasználóneveket, hogy az arcuk is megjelenjen.

Minden panel a billentyűzetet is elfogadja az egér mellett: a nyilak mozognak, a `Return` aktivál, a `Tab` a szomszédos panelre lép, az `Esc` pedig bezár.

A `Super + Ctrl + 1-9` a jobb oldali szakaszban balról jobbra számolja a paneleket, kihagyva a tálcát, mivel annak nincs saját panelje. Így a szám megegyezik azzal az ikonnal, amelyre mutatnál.

### Tailscale és Dropbox

Két további widget csak akkor jelenik meg a felső sávon, ha telepíted a megfelelő szolgáltatást az _Install > Service_ alól, és mindkettő többet tesz, mint állapotot jelez. Magukról a szolgáltatásokról lásd a [commercial apps & services](22-commercial-apps-services.md) részt.

A **Tailscale** panel csatlakoztatja és leválasztja a tailnetedet (azt a privát hálózatot, amelyet a Tailscale hoz létre a gépeidből), fiókok között vált, és kilépési csomópontot választ, egy gépet, amelyen keresztül a internetforgalmad távozik (a saját gépeid és a Mullvad régiók is megjelennek azon a listán).

A gépeidet is böngészi. Ha ki van választva egy, az `s` fájlokat küld neki Taildrop-pal, a Tailscale fájlátvitelével, amely a leggyorsabb módja annak, hogy egy fájlt a telefonodra vagy egy másik laptopra juttass. A `c` a gép IP-jét másolja, az `n` a nevét, a `d` pedig a teljes DNS-nevét. Minden gépsoron van egy küldés gomb is, ha inkább kattintanál. Ugyanez a terminálból: `omarchy tailscale send <machine> [file...]`. Lásd a [networking](36-networking.md) részt további részletekért.

A **Dropbox** panel kezeli a bejelentkezést, mutatja, mennyi tárhelyet használtál, és felsorolja a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása leveszi a widgetjét a felső sávról.

## Hang és Bluetooth

Két panel fed le mindent arról, amit hallasz, és ami téged hall: a Hang a `Super + Ctrl + A` billentyűvel és a Bluetooth a `Super + Ctrl + B` billentyűvel. Mindkettő megnyílik a felső sávban lévő ikonjaikról is.

### Bluetooth fejhallgatók, hangszórók, egerek és billentyűzetek csatlakoztatása

1. Tedd az eszközt párosítási módba. Ez általában a bekapcsoló- vagy Bluetooth gombjának hosszú nyomva tartása, amíg egy fény villogni nem kezd.
2. Nyisd meg a Bluetooth panelt a `Super + Ctrl + B` billentyűvel. Megnyitásakor azonnal keres. Ha a Bluetooth ki van kapcsolva, előbb kapcsold be a panelben.
3. Keresd meg az eszközt az _AVAILABLE_ alatt, és nyomd meg a _Pair_ gombot.

Ennyi. Az eszköz felkerül a _CONNECTED_ alá, és attól kezdve magától újracsatlakozik, amikor a közelben bekapcsolják. Távollétében a panelben marad a _PAIRED_ alatt, ahol kézzel _Connect_-tel csatlakoztathatod, _Disconnect_-tel leválaszthatod, vagy _Forget_-tel elfelejtheted, hogy elölről kezdhesd.

Ha a hang továbbra is a laptopból jön a fejhallgató csatlakoztatása után, válaszd ki azt kimenetként a Hang panelben.

### Annak kiválasztása, honnan jön ki és hová megy be a hang

A Hang panelnek három része van:

- Az _OUTPUT_ tartalmazza a hangerőt, és minden helyet, ahová a hang mehet: laptop hangszórói, fejhallgató, egy monitor HDMI-n keresztül, egy Bluetooth hangszóró. Kattints egyre, hogy mindent oda küldj, beleértve azt is, ami már szól.
- Az _INPUT_ ugyanezt teszi a mikrofonokkal.
- A _SOURCES_ felsorol minden alkalmazást, amely éppen hangot ad ki, saját hangerővel, így lehalkíthatsz egy böngészőlapot vagy egy játékot anélkül, hogy a többihez hozzányúlnál. Csak akkor jelenik meg, amíg valami szól.

A billentyűzeten a hangerő- és némítógombok azt teszik, amit várnál, és az `Alt` a hangerő fel vagy le gombbal finomabb lépésekben mozog. A `Shift + Mute` a következő kimenetre ugrik, amely a gyors módja a hangszórók és a fejhallgató közötti váltásnak. A mikrofon némítógombja némítja a mikrofont.

### Terminálból

| Parancs | Mit csinál |
| --- | --- |
| `omarchy bluetooth status` | Hogy a Bluetooth be van-e kapcsolva, és mi van csatlakoztatva |
| `omarchy bluetooth on`, `off`, `toggle` | A Bluetooth rádió, újraindítások között megjegyzett állapottal |
| `omarchy bluetooth scan` | Közeli eszközök keresése |
| `omarchy bluetooth pair "AirPods Pro"` | Egy eszköz párosítása, megbízhatóként megjelölése és csatlakoztatása név vagy cím alapján |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Ugyanaz, mint a panel gombjai |
| `omarchy audio output switch` | Ugrás a következő kimenetre |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hangerő, vagy `+1` és `-1` finom lépésekhez |
| `omarchy audio input mute` | A mikrofon némítása vagy némításának feloldása |

Ha a hang vagy a Bluetooth teljesen leáll, lásd a [troubleshooting](50-troubleshooting.md) részt.

## Jelzők

A középen lévő kis csoport a jelzők widget. Ezek állapotjelek a bekapcsolt módjaidhoz: ne zavarjanak, éjszakai fény, egy sorban álló [reminder](13-reminders.md), egy aktív képernyőfelvétel és ébren maradás, plusz piros figyelmeztetések, amíg a jelszó nélküli sudo vagy a [passwordless login](49-security.md#passwordless-login) be van kapcsolva. Kivilágosodnak, amikor a mód aktív, egyébként eltűnnek az útból. Lebegtess közvetlenül mellettük, ahol az inaktívak ülnének, és azok halványan megjelennek, így rákattinthatsz egyre a bekapcsolásához anélkül, hogy tudnád a gyorsbillentyűjét. Egy aktívra kattintva vissza kapcsolod ki. Egy további csak állapotot jelez: egy távoli munkamenet pirosan világít, amíg valaki gliff-en keresztül csatlakozik ehhez a géphez. Magukat a módokat a [toggles](16-toggles-idle-screensaver.md) tárgyalja.

Ha inkább mindig láthatók lennének, állítsd az `alwaysShow` értékét `true`-ra az `omarchy.indicators` bejegyzésen [a konfigurációs fájlban](#the-config-file). És ha csak néhányuk érdekel, sorold fel azokat, amelyeket akarsz, az `items` mezőben: `["Dnd", "Reminder", "NightLight"]`. Egynél több jelzők widgeted is lehet, így különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

Nem kell konfigurációs fájlt megnyitnod a dolgok mozgatásához. Az egérrel csinálod:

- **A sáv mozgatása.** Fogj meg egy üres foltot a sávon a közép körül, és húzd egy másik képernyőszél felé, és a sáv oda költözik. Bal, jobb, fent vagy lent mind működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonokat tartalmazó formákra váltanak vissza). A kattintva tartás ugyanezt a húzást indítja el.
- **A hátterének megváltoztatása.** Kattints duplán bal gombbal ugyanarra az üres helyre, hogy a sáv hátterét átlátszóról üvegesre, majd átlátszatlanra léptesd.
- **Egy widget mozgatása.** Húzz bármely widgetet az átrendezéséhez vagy egy másik szakaszba dobásához. A többi widget szétcsúszik, hogy helyet csináljon ott, ahol landolni fog.

A sáv közepe egy doboz: ami benne van, az egy csoportként középen marad, és a két oldalán lévő widgetek a széleiről lógnak le. Amíg egy widgetet húzol, a doboz körvonalként jelenik meg, vagy egy vonalként a sávon át, amikor üres, és beleejtheted vagy mellé ejtheted. Amikor egy ejtés a dobozban landolna, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amelyet szeretnél kéznél tartani, de nem mindig szem előtt, a tálca fiókjába kerülhet: húzd a tálcára, és a fiók kinyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, valahányszor a fiók megjelenik, és nyitva tartja a fiókját, amíg a panelje fent van. Húzd vissza a sávra, hogy visszategyed.

Ha inkább menüből választanál, az _Appearance > Menu Bar_ tartalmazza a pozíciót, a _Background_ pedig azt választja ki, hogyan rajzolódik a sáv: _Opaque_, _Glassy_ (átlátszó, a mögötte lévő elmosásával) vagy _Clear_.

Ugyanezeknek parancsaik is vannak, amelyekre egy [dotfiles](44-dotfiles.md) összeállításhoz van szükséged:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Egy widget teljes hozzáadásához vagy eltávolításához használd a plugin parancsokat. Az `omarchy plugin list` kinyomtatja minden widgetet, amelyet a shell ismer, az azonosítójával együtt, és aztán:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## A sáv elrejtése

A `Super + Shift + Space` ki- és visszakapcsolja a sávot. A panelek és gyorsbillentyűk továbbra is működnek, csak visszakapod a pixeleket. A menüben is ott van az _Appearance > Menu Bar > Hide_ alatt.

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

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai közvetlenül azon a bejegyzésen szerepelnek. Nincs külön beállításfájl és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás léptet) és `verticalFormat` beállítása mind ott él közvetlenül a `{ "id": "omarchy.clock" }` bejegyzésen.

A `center` a doboz a sáv közepén: minden, ami benne van, egy csoportként a képernyő közepére kerül. A `centerBegin` és a `centerEnd` a doboz két oldaláról lóg le, így marad az óra pontosan középen, miközben az időjárás és a frissítési jelvény jön-megy. Tegyél egynél több widgetet a `center` mezőbe, és együtt kerülnek középre; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkozik.

Egy szabály, amelyet érdemes megjegyezned: **amint megvan a saját `shell.json` fájlod, az számít**. Amíg semmit sem szabtál testre, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, hogy elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tiéd lesz. Az Omarchy nem olvasztja bele az alapértelmezéseit a fájlodba, így a jövőbeli Omarchy-kiadások új alapértelmezett widgetjei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` bármikor visszaállítja a szállított elrendezést, amikor tiszta lapot akarsz.

Ugyanez a fájl tartalmazza az üresjárati időzítéseidet is a legfelső szinten, a `bar` kulcson kívül. Lásd az [idle](16-toggles-idle-screensaver.md#idle) részt.
