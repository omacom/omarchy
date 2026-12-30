# Hibaelhárítás

Ez a fejezet arra való, ha valami elromlott. Keresd ki alább a tünetet. A „hogyan kell...” jellegű kérdésekhez lásd [a GYIK-et](51-faq.md).

Ha a problémád nincs itt, futtasd az `omarchy debug` parancsot egy terminálban. Válaszd a _Log feltöltése_ lehetőséget, és oszd meg a linket az #omarchy-help csatornában a [Discordon](https://omarchy.org/discord). Ha offline vagy, válaszd a _Mentés az aktuális könyvtárba_ lehetőséget, és oszd meg a logot, amikor újra online leszel.

## Telepítés és indulás

### Az USB-pendrive nem bootol

Kapcsold ki a **Secure Boot** funkciót az UEFI-beállításokban (a firmware beállítóképernyőjén, más néven a BIOS-ban), mielőtt a pendrive-ról bootolnál, de a **TPM 2.0**-t hagyd bekapcsolva. A telepítő nem tud elindulni bekapcsolt Secure Boot mellett. Miután az Omarchy települt, újra [beállíthatod a Secure Bootot](49-security.md#secure-boot). Lásd [Az Omarchy telepítése](02-getting-started.md) fejezetet.

### Nem tudom beírni a lemez jelszavát induláskor

Valószínűleg Bluetooth-billentyűzetet használsz. Induláskor arról nem lehet beírni a lemez jelszavát, ahogy PC-n a BIOS-ba sem lehet belépni Bluetooth-billentyűzettel. Használj kábeles billentyűzetet vagy 2.4GHz-es dongle-lel működő billentyűzetet. Lásd [Az Omarchy telepítése](02-getting-started.md) fejezetet.

### A Windows eltűnt a bootmenüből

Futtasd az `omarchy boot backend` parancsot, hogy lásd, melyik bootloadered van. `systemd-boot` esetén tartsd nyomva a `Space` billentyűt a számítógép indulása közben a menü megjelenítéséhez, és ha a Windows nincs a listában, válaszd inkább a Windows Boot Manager elemet a számítógép saját bootmenüjéből. `limine` esetén futtasd a `limine-scan` parancsot a Windows hozzáadásához. Lásd a [kettős rendszerindítás](04-dual-boot-install.md#choosing-your-os-at-boot) fejezetet.

### A Windows BitLocker-helyreállítási kulcsot kér

Ez akkor történik, ha a BitLockerrel védett Windowst az Omarchy bootmenüjéből indítod. Indítsd inkább a számítógép saját bootmenüjéből. Lásd a [kettős rendszerindítás](04-dual-boot-install.md#turning-bitlocker-back-on) fejezetet.

### A Secure Boot beállítása sikertelen vagy hibát jelez

Lásd a [Secure Boot hibaelhárítási táblázatot](49-security.md#troubleshooting).

## Frissítések

### Egy frissítés tönkretette a rendszeremet

Állj vissza a frissítés előtt közvetlenül készült pillanatképre: lásd a [rendszer-pillanatképek](48-system-snapshots.md) fejezetet. Ha ez nem oldja meg, futtasd az `omarchy debug` parancsot, válaszd a _Log feltöltése_ lehetőséget, és oszd meg a linket az #omarchy-help csatornában a [Discordon](https://omarchy.org/discord). Végső megoldásként az `omarchy reinstall` visszaállít minden alapértelmezett csomagot és konfigurációt, és felülírja a saját konfigurációs módosításaidat. Lásd [a visszaállítást az alapértelmezettekre](44-dotfiles.md#resetting-to-the-defaults).

## Bejelentkezés

### A rendszer elutasítja a jelszavamat bejelentkezéskor vagy sudo esetén

Valószínűleg tízszer elgépelted, és kizártad magad. A kizárás két perc után magától megszűnik.

Ha van másik rendszergazdai fiókod, nyomd meg a `Ctrl + Alt + F2` billentyűkombinációt, hogy szöveges konzolon bejelentkezz vele, és futtasd a `sudo faillock --reset --user <your-username>` parancsot. Egyébként várd meg, amíg a kizárás megszűnik, mielőtt újra próbálkoznál.

### Elfogadja a jelszavamat, de visszakerülök a bejelentkezési képernyőre

Egy hibás munkamenet-környezetfájl megakadályozhatja az asztal indulását akkor is, ha a jelszavad helyes. Ezt különösen érdemes ellenőrizni, miután szerkesztetted a `~/.config/uwsm/env.d/` tartalmát.

Nyomd meg a `Ctrl + Alt + F2` billentyűkombinációt, jelentkezz be a szokásos felhasználóneveddel és jelszavaddal, és vizsgáld meg az aktuális rendszerindítás felhasználói naplóját:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Keresd azt a hibát, amely az egyik környezeti fájlodat nevezi meg, és helyezd át azt a fájlt az `env.d` könyvtárból, mielőtt újra megpróbálnál bejelentkezni. Ha például a hiba a `99-custom` fájlt nevezi meg:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Egy felülbírálat futása közben fellépő végzetes hiba megakadályozhatja az asztal indulását. A rendszer-pillanatkép visszaállítása ezeket a fájlokat a `/home` könyvtárban úgy hagyja, ahogy vannak.

Miután be tudsz jelentkezni, javítsd ki a mentett másolatot, mielőtt visszateszed. A `bash -n` elkapja a szintaktikai hibákat anélkül, hogy futtatná a fájlt. Tarts nyitva egy működő terminált a módosítások tesztelése közben.

### Az asztal nem indul, vagy a gépnek túl kevés a memóriája hozzá

A Tiny az Omarchy úgy, hogy az ablakkezelőn kívül mindent elvettek belőle. Megkapod a Hyprlandet a gyorsbillentyűiddel és valódi ablakokkal, egy kis állapotsávot a munkaterületekkel, órával és akkumulátorral, valamint egy kis indítót a `Super + Space` billentyűkombinációra, amely megnyitja az alkalmazásokat, és újraindít vagy leállít. A felső sáv, a panelek, az értesítések és az animációk kikapcsolva maradnak.

Két esetben akarnád: visszaútként, amikor a teljes asztal nem jön fel, vagy olyan gép futtatására, amelynek nagyon kevés a memóriája (egy 2 GB-os laptop, egy Raspberry Pi), vagy amelynek minden memóriáját egyetlen feladatnak kell adnia, például egy helyi modellnek.

Ha egyetlen rendszerindításra akarsz bejutni, amikor az asztal hibás:

1. Hozd elő a bootmenüt a számítógép indulása közben. systemd-boot esetén tartsd nyomva a `Space` billentyűt. Limine esetén nyomj meg egy billentyűt, amint megjelenik. (Az `omarchy boot backend` megmondta, melyik van neked, még amikor minden működött; ha nem tudod, próbáld ki mindkettőt.)
2. systemd-boot esetén válaszd a _Tiny Omarchy_ elemet. Limine esetén nyomj `e` billentyűt az Omarchy-bejegyzésen, és add hozzá az `omarchy.tiny` értéket a kernel parancssorának végéhez.
3. Jelentkezz be, nyiss egy terminált, és javítsd ki, ami elromlott. A következő rendszerindításkor újra a teljes asztal jön fel.

Hogy Tiny módban maradj, amíg másképp nem szólsz:

1. Nyisd meg a Rendszer menüt (`Super + Escape`), tartsd nyomva a `Ctrl` billentyűt, és az _Újraindítás_ ekkor _Újraindítás Tiny módban_ lesz. Vagy futtasd az `omarchy system tiny on` parancsot.
2. A visszatéréshez futtasd az `omarchy system tiny off` parancsot, amely újraindít a teljes asztalba.

Az `omarchy system tiny status` megmondja, melyikben vagy, és melyik lesz a következő rendszerindításkor.

Néhány dolog másként működik Tiny módban, mert azok a részek, amelyek normálisan végzik őket, nem futnak:

- A `Super + Ctrl + L` billentyűkombinációval való zárolás, a fedél lecsukása vagy a felfüggesztés kijelentkeztet a bejelentkezési képernyőre. Semmi nem zárol, amikor a gép tétlenül áll, de laptopon a képernyő tíz perc után kikapcsol gépelés vagy a mutató mozgatása nélkül (a görgetés, kattintás vagy érintés önmagában nem számít), és bármelyik billentyű visszakapcsolja. A videók és játékok bekapcsolva tartják.
- Nincsenek értesítések.
- A Wi-Fi és a Bluetooth terminálból állítható be: `nmtui` a Wi-Fihez, és `omarchy bluetooth start` a Bluetooth bekapcsolásához, mielőtt használnád az `omarchy bluetooth` parancsot.
- Mindenhez, ami egyébként jelszókérő ablakot dobna fel, helyette `sudo` kell egy terminálban.
- A témák az `omarchy theme set` paranccsal változtathatók.

## Billentyűzet és kijelző

### Minden Super gyorsbillentyűm leállt

Néhány ASUS ROG és TUF laptopon az `Fn + Super` egy könnyen észrevétlenül lenyomható akkord, amely egy firmware-szintű Windows-billentyűzárat kapcsol ki és be (játékhoz szánták, hogy ne lépj ki véletlenül egy játékból). Semmi nem jelzi a képernyőn, hogy megtörtént. Amíg a zár be van kapcsolva, a Super egyáltalán semmit nem küld, így minden Super billentyűt használó Omarchy-gyorsbillentyű egyszerűen leáll, és úgy tűnik, a Hyprland romlott el.

Nyomd meg egyszer az `Fn + Super` kombinációt, mielőtt belemerülnél a `~/.config/hypr/` tartalmába, és ha ez nem hozza vissza a Super billentyűt, nyomd meg újra, nehogy bekapcsolva hagyd a zárat. Ez nem az Fn-lock, amely csak azt változtatja meg, mit csinál az F-billentyűk sora.

### Néhány alkalmazás túl nagy vagy túl kicsi a kijelzőmön

A GTK- és X11-alkalmazások egyetlen méretezést használnak minden kijelzőn. Több csatlakoztatott képernyő esetén az alkalmazások kicsinek tűnhetnek a sűrűbbön. Ha az alkalmazások túl nagyok, ellenőrizd, nincs-e `GDK_SCALE` felülbírálat a `~/.config/hypr/monitors.lua` fájlban. Válassz méretezést a kijelződnek a kijelzőpanelen (`Super + Ctrl + D`), és indítsd újra az érintett alkalmazásokat. Lásd a [monitorok](34-monitors.md#when-some-apps-come-out-oversized) fejezetet.

Spotify esetén a `Ctrl + Minus` kombinációval kicsinyítheted a felületet (a `Ctrl + Plus` kombinációval pedig nagyobbra veheted).

## Hardver

### Minden hardverem működik?

Futtasd az `omarchy rollcall` parancsot egy terminálban. Ellenőrzi azokat a dolgokat, amelyek új vagy szokatlan hardveren hajlamosak hiányozni, és mindegyikhez sikeres, sikertelen vagy kihagyva eredményt mond, az okkal együtt:

| Ellenőrzés | Akkor sikeres, ha |
| --- | --- |
| `wifi` | A Wi-Fi-adapternek van drivere, és a NetworkManager tudja használni |
| `bluetooth` | A Bluetooth-vezérlőnek van drivere, és be van kapcsolva |
| `audio-output` | A hangszórók vagy fejhallgatók elérik a hangrendszert |
| `audio-input` | A beépített mikrofon is eléri (laptopok) |
| `panel` | A beépített képernyő csatlakoztatva van (laptopok) |
| `backlight` | A beépített képernyő fényereje beállítható (laptopok) |
| `touchpad` | A rendszer észleli a beépített érintőpadot (laptopok) |
| `graphics` | Az asztalt a GPU rajzolja, nem a CPU |
| `battery` | Az akkumulátor töltöttsége és állapota kiolvasható |
| `services` | Egyetlen rendszerszolgáltatás sem hibásodott meg |

Az olyan hardvert, amellyel a géped nem rendelkezik, kihagyja, és azt a rádiót is, amelyet te magad kapcsoltál ki. Az a hardver, amely jelen van, de nincs működő drivere, sikertelennek számít.

Nevezd meg a futtatandó ellenőrzéseket, ha csak néhányat akarsz, például `omarchy rollcall wifi bluetooth`. Nem változtat semmin, és nem kér jelszót.

A jelentés kihagy minden személyes dolgot, például a hálózatneveket, sorozatszámokat és a felhasználónevedet, így egyenesen bemásolhatod egy [GitHub-hibajegybe](https://github.com/omacom/omarchy/issues) vagy az #omarchy-help csatornába a Discordon.

### A Wi-Fi, a Bluetooth, a hang vagy az érintőpad egyszer csak leállt

Mielőtt újraindítanál, próbáld meg önmagában újraindítani a hibás részt. Az Omarchy menüben (`Super + Space`) a _Frissítés > Hardver_ alatt megtalálod a Wi-Fi, a Bluetooth, a Hang és az Érintőpad elemeket, és ezek egyikének újratöltése tisztázza az „öt perce még működött” helyzetek többségét: egy Bluetooth-headsetet, amely nem csatlakozik újra, egy érintőpadot, amely felfüggesztés után meghalt, vagy a hangot, amely eltűnt, amikor kihúztál egy monitort.

### A külső hangszóróim nem szólnak

Valószínűleg azért, mert nincsenek elsődleges kimenetként beállítva. Kattints a hangszóróikonra a felső sáv jobb oldalán, és megnyílik a hangerőpanel, ahol kiválaszthatod a kimeneti eszközt (és alkalmazásonként is keverheted a hangerőket).

### A laptopom hangszórói furcsán szólnak

Néhány laptopon az Omarchy automatikusan alkalmaz egy hangszóró-hangolást, amely korrigálja a beépített hangszórók frekvenciaválaszát. Az `omarchy audio tuning status` megmondja, aktív-e ilyen a gépeden, az `omarchy audio tuning off` pedig kikapcsolja, ha inkább nyersen hallanád a hangszórókat.

### A felfüggesztés vagy a hibernálás nem működik megbízhatóan

Nem minden hardver alszik jól. Elrejtheted a felfüggesztést az `omarchy toggle suspend` paranccsal, és eltávolíthatod a hibernálást az `omarchy hibernation remove` paranccsal. Lásd az [energia, alvás és hibernálás](37-system-sleep.md) fejezetet.

### Az Intel Mac kamerája nem jelenik meg

A firmware-je letöltődik, amint a Mac online lett. Lásd [a FaceTime HD kamerát](05-mac-support.md#the-facetime-hd-camera).

## Alkalmazások

### Az 1Password engedélykérői az SSH agenthez vagy a CLI-hez nem jelennek meg

Két lehetséges ok van:

1. A hardveres gyorsítás ki van kapcsolva. Ahhoz, hogy a részletes jóváhagyási kérés megjelenjen, az 1Passwordben be kell kapcsolni a _Beállítások > Speciális > Hardveres gyorsítás használata_ lehetőséget. Ennek működésbe lépéséhez újraindítás szükséges.
2. A rendszerindítás óta nem indítottad el az 1Password alkalmazást. Indítsd el, és a kérők megjelennek.

![Az 1Password Speciális beállításai a bejelölt Hardveres gyorsítás használata lehetőséggel](images/troubleshooting-1password.webp)
