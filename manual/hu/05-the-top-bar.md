# A felső sáv

A képernyő tetején végigfutó csík az Omarchy sáv. Nem egy rácsavarozott állapotsáv, hanem az Omarchy shell része, azé az egyetlen, hosszan futó Quickshell folyamaté, amely a menüt, az értesítéseket, az OSD felugró ablakokat és a zárolási képernyőt is rajzolja. Ezért illeszkedik tökéletesen minden máshoz a témája, és ezért nyílik meg egy panel azonnal, új alkalmazás indítása helyett.

Ez az egyetlen olyan része az asztalnak, amely mindig a képernyőn van, ezért érdemes tudni, mit csinálnak azok a kis jelek.

## Mi van rajta alapértelmezetten

A sávnak három szakasza van. Bal oldalt ül az Omarchy logó (a menüindító) és a munkaterület-jelzők. Középen kapod az állapotjelzőket, az órát, az Elsewhen-t (egy világórát), az időjárást és egy Omarchy frissítési jelvényt. Jobb oldalt: a rendszertálca, a billentyűzetkiosztás (amikor egynél több kiosztás vagy beviteli módszer van beállítva), az ügynökök, a Bluetooth, a hálózat, a hang, a kijelző és az energia.

Ezek közül néhány csak akkor jelenik meg, amikor van mondanivalója. A billentyűzetkiosztás csak akkor jelenik meg, ha egynél több kiosztást vagy beviteli módszert állítottál be. A frissítési jelvény csak akkor jelenik meg, amikor Omarchy frissítés vár.

## Kattintgatás

Szinte minden widget csinál valamit bal, jobb és középső kattintásra, és több reagál a görgetésre is. Ez az a rész, amelyet az emberek kihagynak — a jobb és a középső gomb rejti a jó dolgok nagy részét.

| Widget | Bal | Jobb | Középső / görgetés |
| --- | --- | --- | --- |
| Menü | Omarchy menü | Új terminál | — |
| Munkaterületek | Fókusz arra a munkaterületre ezen a monitoron | — | Görgetés: következő/előző munkaterület |
| Óra | Naptár felugró ablak | A címkeformátum váltása | Középső: időzóna-választó |
| Világóra | Világóra panel | Frissítés | Középső: frissítés |
| Időjárás | Előrejelzés felugró ablak | Teljes időjárás értesítésként | Középső: frissítés |
| Hang | Hangpanel | Némítás | Középső: panel · görgetés: hangerő |
| Mikrofon | Mikrofon némítása | — | Középső: hangpanel · görgetés: bemeneti hangerő |
| Hálózat | Hálózat panel | — | — |
| Bluetooth | Bluetooth panel | A rádió be-/kikapcsolása | — |
| Kijelző | Kijelző panel | — | Görgetés: fényerő |
| Energia | Energia panel | Az akkumulátorszázalék be-/kikapcsolása | — |
| Média | Lejátszás/szünet | Borítókép felugró ablak | Középső: következő · görgetés: előző/következő |
| Ügynökök | Ügynökök panel | Az ügynököd indítása | Középső: használat frissítése |
| Tálca | Vidd fölé az egeret a fiók felfedéséhez | Kattints jobb gombbal a jelre a kezeléshez | — |
| Omarchy frissítés | A frissítés futtatása | — | — |

Nem minden szerepel azonnal a sávodon abból, ami ebben a táblázatban van. A média widget (MPRIS most szóló, görgetődő számmal és előadóval) és a mikrofon widget is be van építve, de alapértelmezetten ki van kapcsolva — add hozzá őket, ha akarod, az alábbiakban leírtak szerint.

## A panelek

Egy sávikonra kattintva panel nyílik meg, amely egy rendes felugró ablak csúszkákkal, listákkal és billentyűzetes navigációval, nem pedig egy eszköztipp. Mindegyiknek van gyorsbillentyűje is, így soha nem kell egy 16 képpontos jelre célódnod:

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
| `Super + Ctrl + 1-9` | Az n-edik panel be-/kikapcsolása a jobb szakaszban |

A panelek nem csak kijelzők. Ott végzed el ténylegesen a dolgot:

- A **Hang** rendelkezik fő hangerő-csúszkával, kimeneti eszközválasztóval és alkalmazásonkénti keverővel, így lehalkíthatod azt az egy böngészőlapot anélkül, hogy minden máshoz hozzányúlnál.
- A **Hálózat** Wi-Fi hálózatokat keres, mutatja a jelerősséget, csatlakozik, és lehetővé teszi DNS-szolgáltató választását.
- A **Bluetooth** felsorolja az eszközeidet csatlakozással/leválasztással és akkumulátorszinttel.
- Az **Energia** akkumulátorstatisztikát mutat, grafikont készít az elmúlt 24 óra akkumulátorszintjéről és hálózatról töltött idejéről (vidd az egeret egy óra fölé, hogy lásd, mit használt) a képernyő bekapcsolt ideje mellett, korlátozza a töltést az akkumulátor kímélése érdekében, vált az energiaprofilok között (külön választást jegyez meg akkumulátorra és AC-re), és megjelenít néhány rendszerinformációt.
- A **Kijelző** fényerő-csúszkát, betűméretet, monitor-méretezési előbeállításokat tartalmaz, és — amikor egynél több képernyőd van — monitoronkénti vezérlőket. A mélyebb történethez lásd: [monitorok](33-monitors.md).
- Az **Óra** egy havi rácsot nyit meg ISO hétszámokkal és hónapok közötti léptetéssel.
- A **Világóra** városonként egy sort tart, annak időjárásával és azzal, hogyan alakul a napja. A keresés településeket is talál, nemcsak időzónákat, így Fort Lauderdale Fort Lauderdale, nem New York. Ha a felül lévő sor rossz várost nevez meg, kattints rá, és mondd meg, hol vagy; válassz valahol egy másik időzónán, és a rendszeróra is oda ugrik, ami hasznos utazáskor. Vidd az egeret egy város fölé, és kattints a személy gombra, hogy megmondd, ki lakik ott — egyszerű nevek, vagy `@` GitHub azonosítók, hogy az arcuk is jöjjön velük.

Minden panel fogadja a billentyűzetet is az egér mellett: a nyilak mozognak, a Return aktivál, a Tab a szomszédos panelre lép, az Escape pedig bezár.

A `Super + Ctrl + 1-9` a jobb szakaszban balról jobbra számozza a paneleket, kihagyva a tálcát, mivel annak nincs saját panelje. Így a szám megegyezik azzal az ikonnal, amelyre mutatnál.

### Tailscale és Dropbox

Két további widget jelenik meg a sávon csak akkor, ha telepíted a megfelelő szolgáltatást a **Telepítés → Szolgáltatás** menüpontból, és mindkettőt érdemes ismerni, mert többet tesznek, mint állapotot jelentenek.

A **Tailscale** panel csatlakoztat a tailnethez és leválaszt róla, vált a fiókok között, és kilépési csomópontot választ (saját gépeid és a Mullvad régiók is megjelennek azon a listán). Tallózza a gépeidet is — és egy kiválasztott géppel az `s` fájlokat küld neki Taildrop-on keresztül, ami a leggyorsabb módja annak, hogy fájlt juttass a telefonodra vagy egy másik laptopra. A `c` másolja a gép IP-címét, az `n` a nevét, a `d` pedig a teljes DNS-nevét. Minden gépsoron van küldés gomb is, ha inkább kattintanál. Ugyanez a terminálból: `omarchy tailscale send <machine> [file...]`.

A **Dropbox** panel kezeli a bejelentkezést, megmutatja, mennyi tárhelyet használtál, és felsorolja a nemrég szinkronizált fájlokat.

Bármelyik szolgáltatás eltávolítása leveszi a widgetjét a sávról.

## Jelzők

A középen lévő kis csoport a jelzők widget. Ezek állapotjelek azokhoz a módokhoz, amelyeket bekapcsoltál: ne zavarj, éjszakai fény, sorba állított [emlékeztető](09-reminders.md), aktív képernyőfelvétel és ébren maradás, plusz figyelmeztetések, amíg a jelszó nélküli sudo be van kapcsolva, vagy valaki távoli munkamenethez csatlakozik. Kigyulladnak, amikor a mód aktív, egyébként félreállnak — vidd az egeret közvetlenül melléjük, oda, ahol az inaktívak ülnének, hogy meglesd azokat. Egy jelzőre kattintva átváltod azt a módot. Egy további csak állapotot jelez: egy távoli munkamenet pirosan világít, amíg valaki gliff-en keresztül csatlakozik ehhez a géphez.

Ha inkább mindig láthatók lennének, állítsd a widgeten az `alwaysShow` értékét `true`-ra. És ha csak néhány érdekel közülük, sorold fel azokat, amelyeket akarsz, az `items`-ben: `["Dnd", "Reminder", "NightLight"]`. Egynél több jelző widgeted is lehet, így a különböző szakaszok különböző részhalmazokat mutathatnak.

## A sáv átrendezése

A sáv magát konfigurálja. Nem kell konfigurációs fájlt megnyitnod ahhoz, hogy áthelyezd a dolgokat.

Fogj meg egy üres foltot a sávon a közép körül, és húzd egy másik képernyőszél felé, és a sáv oda mozdul — bal, jobb, fent vagy lent mind működik, és minden widget alkalmazkodik (a függőleges sávok kompakt, csak ikonokat tartalmazó formákra váltanak vissza). A kattintva tartás ugyanezt a húzást indítja. Dupla bal kattintás ugyanarra az üres helyre váltja a sáv hátterét átlátszóról üvegesre, majd átlátszatlanra. És bármely widgetet húzhatsz az átrendezéséhez vagy egy másik szakaszba dobásához; a többi widget szétcsúszik, hogy helyet csináljon ott, ahol landolni fog.

A sáv közepe egy doboz: ami benne van, egy csoportként középen marad, és a két oldalán lévő widgetek a széleihez tapadnak. Amíg húzol egy widgetet, a doboz körvonalként jelenik meg, vagy egy vonalként a sávon keresztül, amikor üres, és beleejtheted, vagy mellé ejtheted. Amikor egy ejtés a dobozban landolna, a doboz megnő, hogy befogadja a widgetet.

Egy widget, amelyet szeretnél kéznél tartani, de nem mindig szem előtt, bekerülhet a tálca fiókjába: húzd a tálcára, és a fiók kinyílik, hogy befogadja. Ott ül az alkalmazásikonok után, megjelenik, amikor a fiók megjelenik, és nyitva tartja a fiókját, amíg a panelje fent van. Húzd vissza a sávra, hogy visszahelyezd.

Ha inkább menüből választanál, a **Megjelenés → Menüsáv** tartalmazza a pozíciót, a **Sáv háttere** pedig azt választja ki, hogyan rajzolódik ki a sáv: **Átlátszatlan sáv**, **Üveges sáv** (átlátszó, a mögötte lévő elmosásával), vagy **Átlátszó sáv**.

Ugyanezekhez parancsok is tartoznak, ami az, amit egy [dotfiles](31-dotfiles.md) beállításhoz akarsz:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Egy widget teljes hozzáadásához vagy eltávolításához használd a bővítményparancsokat. Az `omarchy plugin list` kinyomtat minden widgetet, amelyet a shell ismer, az azonosítójával együtt, és ezután:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## A sáv elrejtése

A `Super + Shift + Space` kapcsolja ki és vissza a sávot a shell leölése nélkül — a panelek és gyorsbillentyűk továbbra is működnek, csak visszakapod a képpontokat. A menüben is megtalálható a **Megjelenés → Menüsáv → Sáv elrejtése** alatt.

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

Minden widget egy bejegyzés az öt elrendezési tömb egyikében, és a beállításai soron belül, azon a bejegyzésen ülnek — nincs külön beállításfájl és nincs `config` alobjektum. Az óra `format`, `formatAlt` (amire a jobb kattintás vált) és `verticalFormat` értéke mind ott él közvetlenül a `{ "id": "omarchy.clock" }` bejegyzésen.

A `center` a sáv közepén lévő doboz: minden, ami benne van, egy csoportként a képernyő közepére kerül. A `centerBegin` és a `centerEnd` a doboz két oldalán lógnak, így marad az óra hajszálpontosan középen, miközben az időjárás és a frissítési jelvény jön és megy. Tegyél egynél több widgetet a `center`-be, és együtt kerülnek középre; hagyd üresen, és a `centerBegin` és a `centerEnd` a sáv közepén találkoznak.

Egy szabály, amelyet érdemes megjegyezni: **amint megvan a saját `shell.json` fájlod, az a mérvadó**. Amíg semmit nem szabtál testre, a shell az Omarchy alapértelmezett fájlját olvassa. Abban a pillanatban, amikor elhúzol egy widgetet, futtatod az `omarchy bar` parancsot, vagy magad szerkeszted a fájlt, a tiéd — nincs mély összeolvasztás, így a jövőbeli Omarchy kiadások új alapértelmezett widgetjei nem jelennek meg automatikusan a sávodon. Az `omarchy bar defaults` visszaállítja a szállított elrendezést, amikor tiszta lappal akarsz indulni.

Ugyanez a fájl tartalmazza az üresjárati időzítéseidet is a legfelső szinten, a `bar` kulcson kívül: az `idle.screensaver` és az `idle.lock`, mindkettő másodpercben számítva attól, hogy üresjáratba kerültél. Így az alapértelmezett képernyővédő 150 másodpercnél kapcsol be, a zárolás pedig 300-nál.
