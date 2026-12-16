# Hibaelhárítás

Ez a fejezet arra való, amikor valami elromlott. Keresd meg alább a tünetedet. A „hogyan kell...” típusú kérdésekhez lásd [a GYIK-et](51-faq.md).

Ha a problémád nincs itt, futtasd az `omarchy debug` parancsot egy terminálban. Válaszd a _Napló feltöltése_ lehetőséget, és oszd meg a linket a #omarchy-help csatornán [Discordon](https://omarchy.org/discord). Ha offline vagy, válaszd a _Mentés az aktuális könyvtárba_ lehetőséget, és oszd meg a naplót, amikor újra online leszel.

## Telepítés és indítás

### Az USB-meghajtó nem indul el

Kapcsold ki a **Secure Boot** funkciót az UEFI-beállításokban (a firmware beállítási képernyőjén, amelyet BIOS-nak is hívnak), mielőtt elindítod a meghajtót, de a **TPM 2.0** funkciót hagyd bekapcsolva. A telepítő nem indul el bekapcsolt Secure Boot mellett. Az Omarchy telepítése után újra [beállítod a Secure Bootot](49-security.md#secure-boot). Lásd [az Omarchy telepítése](02-getting-started.md) című részt.

### Nem tudom beírni a lemez jelszavát induláskor

Valószínűleg Bluetooth billentyűzetet használsz. A lemez jelszavát induláskor nem lehet ilyen billentyűzetről megadni, ahogy PC-n sem lehet Bluetooth billentyűzettel belépni a BIOS-ba. Használj kábeles billentyűzetet vagy 2.4GHz-es adapterrel működő billentyűzetet. Lásd [az Omarchy telepítése](02-getting-started.md) című részt.

### A Windows eltűnt a rendszerindító menüből

Futtasd az `omarchy boot backend` parancsot, hogy lásd, melyik rendszerbetöltőd van. `systemd-boot` esetén a számítógép indulásakor tartsd lenyomva a `Space` billentyűt a menü megjelenítéséhez, és ha a Windows nincs a listában, válaszd inkább a Windows Boot Managert a számítógép saját rendszerindító menüjéből. `limine` esetén futtasd a `limine-scan` parancsot a Windows hozzáadásához. Lásd [a dual boot](04-dual-boot-install.md#choosing-your-os-at-boot) című részt.

### A Windows BitLocker helyreállítási kulcsot kér

Ez akkor történik, amikor a BitLockerrel védett Windowst az Omarchy rendszerindító menüjéből indítod. Indítsd inkább a számítógép saját rendszerindító menüjéből. Lásd [a dual boot](04-dual-boot-install.md#turning-bitlocker-back-on) című részt.

### A Secure Boot beállítása sikertelen vagy hibát jelez

Lásd a [Secure Boot hibaelhárítási táblázatot](49-security.md#troubleshooting).

## Frissítések

### Egy frissítés tönkretette a rendszeremet

Állj vissza a frissítés előtt készült pillanatképre: lásd [a rendszer-pillanatképek](48-system-snapshots.md) című részt. Ha ez nem oldja meg, futtasd az `omarchy debug` parancsot, válaszd a _Napló feltöltése_ lehetőséget, és oszd meg a linket a #omarchy-help csatornán [Discordon](https://omarchy.org/discord). Végső megoldásként az `omarchy reinstall` visszaállít minden alapértelmezett csomagot és konfigurációt, és felülírja a saját konfigurációs módosításaidat. Lásd [a visszaállítás az alapértelmezésekre](44-dotfiles.md#resetting-to-the-defaults) című részt.

## Bejelentkezés

### A jelszavamat elutasítja a bejelentkezés vagy a sudo

Valószínűleg tízszer elgépelted, és kizártad magad. A kizárás két perc után magától megszűnik.

Ha van másik rendszergazdai fiókod, nyomd meg a `Ctrl + Alt + F2` billentyűkombinációt, jelentkezz be vele egy szöveges konzolon, és futtasd a `sudo faillock --reset --user <your-username>` parancsot. Egyébként várd meg, amíg a kizárás megszűnik, és csak utána próbáld újra.

### A jelszavamat elfogadja, de visszakerülök a bejelentkezési képernyőre

Egy hibás munkamenet-környezeti fájl akkor is megakadályozhatja az asztal indulását, amikor a jelszavad helyes. Ezt különösen érdemes ellenőrizni a `~/.config/uwsm/env.d/` szerkesztése után.

Nyomd meg a `Ctrl + Alt + F2` billentyűkombinációt, jelentkezz be a szokásos felhasználóneveddel és jelszavaddal, és vizsgáld meg az aktuális indítás felhasználói naplóját:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Keresd azt a hibát, amely az egyik környezeti fájlodat nevezi meg, és a bejelentkezés újabb megpróbálása előtt helyezd át azt a fájlt az `env.d` könyvtárból. Ha például a hiba a `99-custom` fájlt nevezi meg:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Egy felülbírálás futása közben fellépő végzetes hiba megakadályozhatja az asztal indulását. A rendszer-pillanatképre való visszaállítás ezeket a fájlokat a `/home` könyvtárban változatlanul hagyja.

Amikor már be tudsz jelentkezni, javítsd ki a mentett másolatot, mielőtt visszateszed. A `bash -n` futtatás nélkül ellenőrzi a szintaktikai hibákat. Tarts nyitva egy működő terminált a módosítások tesztelése közben.

### Az asztal nem indul el, vagy túl kevés a gép memóriája hozzá

A Tiny az Omarchy úgy, hogy az ablakkezelőn kívül mindent kivettünk belőle. Megkapod a Hyprlandet a gyorsbillentyűiddel és valódi ablakokkal, egy kis állapotsávot a munkaterületekkel, az órával és az akkumulátorral, valamint egy kis indítót a `Super + Space` billentyűkombinációra, amely alkalmazásokat nyit meg, és újraindít vagy leállít. A felső sáv, a panelek, az értesítések és az animációk kikapcsolva maradnak.

Két esetben akarod majd: visszaútként, amikor a teljes asztal nem jön fel, vagy olyan gép futtatásához, amelynek nagyon kevés a memóriája (egy 2 GB-os laptop, egy Raspberry Pi), vagy amelynek minden memóriáját egyetlen feladatra kell adnia, például egy helyi modellre.

Egyetlen indításra így jutsz be, amikor az asztal hibás:

1. Hozd elő a rendszerindító menüt a számítógép indulásakor. systemd-boot esetén tartsd lenyomva a `Space` billentyűt. Limine esetén nyomj meg egy billentyűt, amint megjelenik. (Az `omarchy boot backend` megmondta, melyik van neked, még amikor minden működött; ha nem tudod, próbáld ki mindkettőt.)
2. systemd-boot esetén válaszd a _Tiny Omarchy_ lehetőséget. Limine esetén nyomd meg az `e` billentyűt az Omarchy bejegyzésen, és add hozzá az `omarchy.tiny` értéket a kernel parancssorának végéhez.
3. Jelentkezz be, nyiss meg egy terminált, és javítsd ki, ami elromlott. A következő indításkor újra a teljes asztal jön fel.

Így maradsz Tiny módban, amíg másként nem döntesz:

1. Nyisd meg a Rendszermenüt (`Super + Escape`), tartsd lenyomva a `Ctrl` billentyűt, és az _Újraindítás_ lehetőség _Újraindítás Tiny módban_ lehetőséggé változik. Vagy futtasd az `omarchy system tiny on` parancsot.
2. A visszatéréshez futtasd az `omarchy system tiny off` parancsot, amely újraindít a teljes asztalba.

Az `omarchy system tiny status` megmondja, éppen melyikben vagy, és melyik indul el a következő indításkor.

Néhány dolog másként működik Tiny módban, mert azok a részek, amelyek rendesen elvégzik őket, nem futnak:

- A `Super + Ctrl + L` billentyűkombinációval való zárolás, a fedél lecsukása vagy a felfüggesztés kijelentkeztet a bejelentkezési képernyőre. Semmi sem zárol, amikor a gép tétlenül áll, de laptopon a képernyő kikapcsol tíz perc után, ha nem gépelsz és nem mozgatod a mutatót (a görgetés, a kattintás vagy az érintés önmagában nem számít), és bármelyik billentyű visszakapcsolja. A videók és a játékok bekapcsolva tartják.
- Nincsenek értesítések.
- A Wi-Fi és a Bluetooth a terminálból állítható be: az `nmtui` a Wi-Fihez, az `omarchy bluetooth start` pedig a Bluetooth bekapcsolásához, mielőtt az `omarchy bluetooth` parancsot használod.
- Mindenhez, ami egyébként jelszót kérő ablakot jelenítene meg, ehelyett `sudo` kell egy terminálban.
- A témákat az `omarchy theme set` paranccsal váltod.

## Billentyűzet és kijelző

### Az összes Super gyorsbillentyűm leállt

Néhány ASUS ROG és TUF laptopon az `Fn + Super` egy könnyen észrevétlenül megnyomható billentyűkombináció, amely egy firmware-szintű Windows-billentyűzárt kapcsol ki és be (játékhoz találták ki, hogy véletlenül se lépj ki egy játékból). Semmi sem jelzi a képernyőn, hogy megtörtént. Amíg a zár be van kapcsolva, a Super egyáltalán semmit sem küld, ezért minden Omarchy gyorsbillentyű, amely Supert használ, egyszerűen leáll, és úgy tűnik, mintha a Hyprland romlott volna el.

Nyomd meg egyszer az `Fn + Super` billentyűkombinációt, mielőtt beleásol a `~/.config/hypr/` könyvtárba, és ha ez nem hozza vissza a Supert, nyomd meg újra, nehogy bekapcsolva hagyd a zárat. Ez nem az Fn-zár, amely csak azt változtatja meg, hogyan működik az F-billentyűk sora.

### Néhány alkalmazás hatalmas a kijelzőmön

A GTK és X11 alkalmazások alapból 2x kijelzőre rajzolva indulnak. Ha 1x kijelződ van, válaszd ki hozzá az 1x értéket a kijelzőpanelen (`Super + Ctrl + D`), majd indítsd újra minden túlméretes alkalmazást. Lásd [a monitorok](34-monitors.md#when-some-apps-come-out-oversized) című részt.

Spotify esetén a `Ctrl + Minus` billentyűkombinációval zsugoríthatod a felhasználói felületet (a `Ctrl + Plus` billentyűkombinációval pedig nagyobbá teheted).

## Hardver

### Minden hardverem működik?

Futtasd az `omarchy rollcall` parancsot egy terminálban. Ellenőrzi azokat a dolgokat, amelyek új vagy szokatlan hardveren hajlamosak hiányozni, és mindegyikhez sikeres, sikertelen vagy kihagyott eredményt mond, az okkal együtt:

| Ellenőrzés | Akkor sikeres, ha |
| --- | --- |
| `wifi` | A Wi-Fi adapternek van illesztőprogramja, és a NetworkManager tudja használni |
| `bluetooth` | A Bluetooth vezérlőnek van illesztőprogramja, és be van kapcsolva |
| `audio-output` | A hangszórók vagy a fejhallgató eléri a hangrendszert |
| `audio-input` | A beépített mikrofon is eléri (laptopok) |
| `panel` | A beépített képernyő csatlakoztatva van (laptopok) |
| `backlight` | A beépített képernyő fényereje beállítható (laptopok) |
| `touchpad` | A rendszer észleli a beépített érintőpadot (laptopok) |
| `graphics` | Az asztalt a GPU rajzolja, nem a CPU |
| `battery` | Az akkumulátor töltöttsége és állapota kiolvasható |
| `services` | Egyetlen rendszerszolgáltatás sem hibásodott meg |

Az a hardver kimarad, amely nincs a gépedben, és az a rádió is, amelyet te magad kapcsoltál ki. Az a hardver, amely megvan, de nincs hozzá működő illesztőprogram, hibának számít.

Nevezd meg az ellenőrzéseket, ha csak néhányat akarsz futtatni, például `omarchy rollcall wifi bluetooth`. Ez semmit sem változtat meg, és nem kér jelszót.

A jelentés kihagy minden személyes adatot, például a hálózatneveket, a sorozatszámokat és a felhasználónevedet, ezért egyenesen beillesztheted egy [GitHub-issue-ba](https://github.com/omacom/omarchy/issues) vagy a #omarchy-help csatornára Discordon.

### A Wi-Fi, a Bluetooth, a hang vagy az érintőpad egyszer csak leállt

Mielőtt újraindítanál, próbáld meg önmagában újraindítani a hibás részt. Az Omarchy menüben (`Super + Space`) a _Frissítés > Hardver_ alatt ott a Wi-Fi, a Bluetooth, a Hang és az Érintőpad, és ezek egyikének újratöltése tisztázza az „öt perce még működött” helyzetek többségét: egy Bluetooth headsetet, amely nem csatlakozik újra, egy érintőpadot, amely felfüggesztés után meghalt, vagy a hangot, amely eltűnt, amikor kihúztál egy monitort.

### A külső hangszóróim nem szólnak

Valószínűleg azért, mert nincsenek elsődleges kimenetként beállítva. Kattints a hangszóró ikonra a felső sáv jobb oldalán, és megnyílik a hangerőpanel, ahol kiválaszthatod a kimeneti eszközt (és alkalmazásonként is keverheted a hangerőket).

### A laptopom hangszórói rosszul szólnak

Néhány laptopon az Omarchy automatikusan alkalmaz egy hangszóróhangolást, amely korrigálja a beépített hangszórók frekvenciaátvitelét. Az `omarchy audio tuning status` megmondja, aktív-e ilyen a gépeden, az `omarchy audio tuning off` pedig kikapcsolja, ha inkább nyersen akarod hallani a hangszórókat.

### A felfüggesztés vagy a hibernálás nem működik megbízhatóan

Nem minden hardver alszik jól. A felfüggesztést az `omarchy toggle suspend` paranccsal rejtheted el, a hibernálást pedig az `omarchy hibernation remove` paranccsal távolíthatod el. Lásd [az energiaellátás, alvás és hibernálás](37-system-sleep.md) című részt.

### Az Intel Macem kamerája nem jelenik meg

A firmware-e akkor töltődik le, amikor a Mac már online volt. Lásd [a FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera) című részt.

## Alkalmazások

### Az 1Password engedélykérő ablakai az SSH agenthez vagy a CLI-hez nem jelennek meg

Ennek két oka lehet:

1. A hardveres gyorsítás ki van kapcsolva. Ahhoz, hogy a részletes jóváhagyási ablak megjelenjen, az 1Passwordben be kell kapcsolni a _Beállítások > Speciális > Hardveres gyorsítás használata_ lehetőséget. Ennek működéséhez újraindítás kell.
2. Indítás óta nem indítottad el az 1Passwordöt. Indítsd el, és az ablakok megjelennek.

![Az 1Password Speciális beállításai a Hardveres gyorsítás használata bejelölésével](images/troubleshooting-1password.webp)
