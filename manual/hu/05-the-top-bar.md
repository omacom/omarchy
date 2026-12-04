# A felső sáv

A képernyőd tetején végigfutó sáv az Omarchy sáv. Nem egy ráaggatott állapotsáv, hanem az Omarchy shell része, annak az egyetlen, hosszan futó Quickshell-folyamatnak a része, amely a menüt, az értesítéseket, az OSD felugró ablakokat és a zárolási képernyőt is rajzolja. Ezért illeszkedik tökéletesen minden máshoz a témája, és ezért nyílik meg egy panel azonnal, ahelyett hogy új alkalmazást indítana.

Ez az asztal egyetlen olyan darabja is, amely mindig a képernyőn van, úgyhogy érdemes tudni, mit csinálnak azok a kis jelek.

## Mi van rajta alapból

A sávnak három szakasza van. A bal oldalon ül az Omarchy logó (a menüindító) és a munkaterület-jelzők. Középen kapod az állapotjelzőket, az órát, az Elsewhen-t (egy világórát), az időjárást és egy Omarchy-frissítési jelvényt. A jobb oldalon: a rendszertálca, a billentyűzetkiosztás (amikor egynél több kiosztás vagy beviteli módszer van beállítva), az ágensek, a bluetooth, a hang, a hálózat, a kijelző és az energia.

Ezek közül néhány csak akkor jelenik meg, amikor mondanivalója van. A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módszert állítottál be. A frissítési jelvény csak akkor jelenik meg, amikor Omarchy-frissítés vár rád. Két további widget ül a jobb oldalon, és csak akkor jelenik meg, amikor érvényes: egy kamera widget, amíg a webkamerád használatban van, a képéhez tartozó gammával, kontraszttal és telítettséggel, és egy Shure MV7+ widget, amíg az a mikrofon csatlakoztatva van.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több reagál a görgetésre is. Ez az a rész, amelyet az emberek kihagynak — a jobb és a középső gomb rejti a jó dolgok nagy részét.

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
| Bluetooth | Bluetooth panel | A rádió be-/kikapcsolása | — |
| Kijelző | Kijelzőpanel | — | Görgetés: fényerő |
| Energia | Energiapanel | Az akkumulátorszázalék be-/kikapcsolása | — |
| Média | Lejátszás/szünet | Borítókép felugró ablak | Középső: következő · görgetés: előző/következő |
| Ágensek | Ágensek panel | Az ágensed indítása | Középső: használat frissítése |
| Tálca | Lebegtetés a fiók felfedéséhez | Jobb kattintás a chevronra a kezeléshez | — |
| Omarchy-frissítés | A frissítés futtatása | — | — |

Nem minden szerepel a dobozból kivéve a sávodon abból a táblázatból. A média widget (MPRIS most-játszott, görgetődő számmal és előadóval) és a mikrofon widget is be van építve, de alapból ki van kapcsolva — add hozzá őket, ha akarod, az alábbiak szerint.

## A panelek

Egy sávikonra kattintva panel nyílik meg, amely egy rendes felugró ablak csúszkákkal, listákkal és billentyűzetes navigációval, nem pedig egy tooltip. Mindegyiknek van gyorsbillentyűje is, így sosem kell egy 16 pixeles jelre céloznod:

| Gyorsbillentyű | Panel |
| --- | --- |
| `Super + Ctrl + A` | Hang |
| `Super + Ctrl + N` | Hálózat |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Kijelző |
| `Super + Ctrl + P` | Energia |
| `Super + Ctrl + Alt + D` | Naptár |
| `Super + Ctrl + Alt + E` | Világóra |
| `Super + Ctrl + X` | Ágensek |
| `Super + Ctrl + 1-9` | A jobb oldali szakasz n-edik paneljének be-/kikapcsolása |

A panelek nem csak kiolvasásra valók. Itt csinálod meg ténylegesen a dolgot:

- A **Hang** fő hangerőcsúszkával, kimenetieszköz-választóval és alkalmazásonkénti keverővel rendelkezik, így lehalkíthatod azt az egy böngészőlapot anélkül, hogy minden máshoz hozzányúlnál.
- A **Hálózat** Wi-Fi-hálózatokat keres, mutatja a jelerősséget, csatlakozik, és lehetővé teszi DNS-szolgáltató választását.
- A **Bluetooth** felsorolja az eszközeidet csatlakozással/leválasztással és akkumulátorszinttel.
- Az **Energia** mutatja az akkumulátorod töltöttségét, méretét és állapotát, az utolsó 24 óra akkumulátorszintjét és hálózati tápláláson töltött idejét grafikonon ábrázolja (lebegtess egy óra fölé, hogy lásd, mit használt) a képernyő-bekapcsolási időd mellett, mutatja, mennyi akkumulátort használt az utolsó alvás, korlátozza a töltést az akkumulátor kímélésére (egyszeri 100%-ra feltöltéssel arra az esetre, amikor utazol), és energiaprofilokat vált (külön választást jegyez meg akkumulátorra és AC-re).
- A **Kijelző** egyszerre egy kijelzőt mutat, annak fényerejével, szövegméretével, méretezésével, felbontásával és frissítési gyakoriságával. Egynél több képernyő esetén egy térkép mutatja lent az összeset a relatív méretükben: húzz egyet a másik mellé az elrendezésükhöz, kattints egyre jobb gombbal az elforgatásához, vagy váltsd át az egész összeállítást Extend és Mirror között. Lásd a [monitorok](33-monitors.md) oldalt a mélyebb történetért.
- Az **Óra** egy havi rácsot nyit meg ISO hétszámokkal és hónapok közötti léptetéssel.
- A **Világóra** városonként egy sort tart, annak időjárásával és azzal, hogyan áll a napja. A keresés városokat is talál, nem csak időzónákat, így Fort Lauderdale Fort Lauderdale, és nem New York. Ha a felül lévő sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy; válassz valahol egy másik időzónán, és a rendszerórád is oda költözik, ami utazáskor jól jön. Lebegtess egy város fölé, és kattints a személy gombra, hogy megmondd, ki lakik ott — sima nevek, vagy `@` GitHub-azonosítók, hogy az arcukat is magukkal hozzák.

Minden panel fogadja a billentyűzetet az egér mellett: a nyilak mozgatnak, a Return aktivál, a Tab a szomszédos panelre lép, az Escape pedig bezár.

A `Super + Ctrl + 1-9` a jobb oldali szakaszban balról jobbra számolja a paneleket, kihagyva a tálcát, mivel annak nincs saját panelje. Így a szám megegyezik azzal az ikonnal, amelyre mutatnál.

### Tailscale és Dropbox

Két további widget csak akkor jelenik meg a sávon, amikor telepíted a hozzá illő szolgáltatást a **Telepítés → Szolgáltatás** helyről, és mindkettőt érdemes ismerni, mert többet tesznek, mint hogy állapotot jelentenek.

A **Tailscale** panel csatlakoztatja és leválasztja a tailnetet, fiókok között vált, és kilépési csomópontot választ (a saját gépeid és a Mullvad régiók is megjelennek azon a listán). Böngészi a gépeidet is — és ha egy ki van választva, az `s` fájlokat küld neki Taildrop-on keresztül, ami a leggyorsabb módja annak, hogy egy fájlt a telefonodra vagy egy másik laptopra juttass. A `c` a gép IP-jét másolja, az `n` a nevét, a `d` pedig a teljes DNS-nevét. Minden gépsoron van küldés gomb is, ha inkább kattintanál. Ugyanez a terminálból: `omarchy tailscale send <machine> [file...]`.

A **Dropbox** panel kezeli a bejelentkezést, mutatja, mennyi tárhelyet használtál, és felsorolja a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása leveszi a widgetjét a sávról.

## Jelzők

A középen lévő kis csoport a jelzők widget. Ezek állapotjelek a bekapcsolt módjaidhoz: ne zavarj, éjszakai fény, egy sorban álló [emlékeztető](09-reminders.md), egy aktív képernyőfelvétel és ébren maradás, plusz piros figyelmeztetések, amíg a jelszó nélküli sudo vagy a [jelszó nélküli bejelentkezés](48-security.md#passwordless-login) be van kapcsolva. Kivilágosodnak, amikor a mód aktív, egyébként félreállnak — lebegtess közvetlenül mellettük, ahol az inaktívak ülnének, hogy meglesd azokat. Egy jelzőre kattintva az adott mód kapcsolódik. Egy további csak állapotot mutat: egy távoli munkamenet pirosan világít, amíg valaki gliff-en keresztül csatlakozik ehhez a géphez.

Ha inkább azt szeretnéd, hogy mindig láthatók legyenek, állítsd az `alwaysShow` értéket `true`-ra a widgeten. És ha csak néhányuk érdekel, sorold fel a kívántakat az `items`-ben: `["Dnd", "Reminder", "NightLight"]`. Egynél több jelző widgeted is lehet, így különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

A sáv maga állítja be magát. Nem kell konfigurációs fájlt megnyitnod ahhoz, hogy dolgokat mozgass.

Fogj meg a sáv közepén egy üres foltot, és húzd egy másik képernyőszél felé, és a sáv oda költözik — a bal, jobb, felső és alsó egyaránt működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonos formákra váltanak vissza). A kattintva tartás ugyanezt a húzást indítja. Dupla bal kattintás ugyanarra az üres helyre a sáv hátterét átlátszóról üvegesre, majd átlátszatlanra váltja. És bármely widgetet húzz az átrendezéséhez vagy egy másik szakaszba dobásához; a többi widget szétcsúszik, hogy helyet csináljon ott, ahol landolni fog.

A sáv közepe egy doboz: ami benne van, egy csoportként középen marad, és a két oldalán lévő widgetek a széleihez lógnak. Amíg egy widgetet húzol, a doboz körvonalként jelenik meg, vagy egy vonalként a sávon át, amikor üres, és beleejtheted vagy mellé ejtheted. Amikor egy ejtés a dobozban landolna, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amelyet szeretnél magad körül, de nem mindig szem előtt, a tálca fiókjába mehet: húzd a tálcára, és a fiók megnyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, amikor a fiók megjelenik, és nyitva tartja a fiókját, amíg a panelje fent van. Húzd vissza a sávra, hogy visszategyed.

Ha inkább menüből választanál, a **Megjelenés → Menüsáv** tartalmazza a pozíciót, és a **Sáv háttere** választja ki, hogyan rajzolódik a sáv: **Átlátszatlan sáv**, **Üveges sáv** (átlátszó, a mögötte lévő elmosásával) vagy **Átlátszó sáv**.

Ugyanezeknek parancsaik is vannak, ami az, amit egy [dotfiles](31-dotfiles.md) összeállításhoz akarsz:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Egy widget teljes hozzáadásához vagy eltávolításához használd a plugin parancsokat. Az `omarchy plugin list` minden, a shell által ismert widgetet kiír az azonosítójával, és utána:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## A sáv elrejtése

A `Super + Shift + Space` a sávot ki- és visszakapcsolja a shell megölése nélkül — a panelek és gyorsbillentyűk továbbra is működnek, csak visszakapod a pixeleket. A menüben is ott van a **Megjelenés → Menüsáv → Sáv elrejtése** alatt.

## A konfigurációs fájl

Mindez a `~/.config/omarchy/shell.json` fájlban tárolódik, a `bar` kulcs alatt. Itt egy rövidített változat:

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

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai soron belül ülnek azon a bejegyzésen — nincs külön beállításfájl, és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás vált) és `verticalFormat` értéke mind ott él a `{ "id": "omarchy.clock" }` bejegyzésen.

A `center` a sáv közepén lévő doboz: minden, ami benne van, egy csoportként a képernyő közepére kerül. A `centerBegin` és a `centerEnd` a doboz két oldalához lóg, így marad az óra halálpontosan középen akkor is, amikor az időjárás és a frissítési jelvény jön-megy. Tegyél egynél több widgetet a `center`-be, és együtt kerülnek középre; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkoznak.

Egy szabály, amelyet érdemes magadévá tenni: **amint megvan a saját `shell.json` fájlod, az a mérvadó**. Amíg semmit nem szabtál testre, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, amikor elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tiéd lesz — nincs mély összefésülés, így a jövőbeli Omarchy-kiadások új alapértelmezett widgetjei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` bármikor visszaállítja a szállított elrendezést, amikor tiszta lappal akarsz indulni.

Ugyanez a fájl tartja az üresjárati időzítéseidet is a felső szinten, a `bar` kulcson kívül: az `idle.screensaver` és az `idle.lock`, mindkettő másodpercben azóta, hogy üresjáratba kerültél. Így az alapértelmezett képernyővédő 150 másodpercnél kapcsol be, a zárolás pedig 300-nál.
