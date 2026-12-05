# Hibaelhárítás

Ez a fejezet arra az esetre szól, amikor valami elromlott. Keresd ki alább a jelenséget. A „hogyan tudom...” kérdésekhez lásd [a GYIK-et](51-faq.md).

Ha a problémád nincs itt, futtasd az `omarchy debug` parancsot egy terminálban. Válaszd az _Upload log_ lehetőséget, és oszd meg a linket a #omarchy-help csatornán a [Discordon](https://omarchy.org/discord). Ha offline vagy, válaszd a _Save in current directory_ lehetőséget, és oszd meg a naplót, amikor újra online leszel.

## Telepítés és indítás

### Az USB-kulcsról nem indul a gép

Kapcsold ki a **Secure Boot** funkciót az UEFI-beállításokban (a firmware beállítási képernyőjén, amelyet BIOS-nak is hívnak), mielőtt a kulcsról indítanál, de hagyd bekapcsolva a **TPM 2.0**-t. A telepítő nem tud elindulni bekapcsolt Secure Boot mellett. Az Omarchy telepítése után újra [beállíthatod a Secure Bootot](49-security.md#secure-boot). Lásd: [Az Omarchy telepítése](02-getting-started.md).

### Nem tudom beírni a lemez jelszavát indításkor

Valószínűleg Bluetooth-billentyűzetet használsz. A lemez jelszavát indításkor nem lehet ilyen billentyűzetről beírni, ahogy PC-n a BIOS-ba sem lehet Bluetooth-billentyűzettel belépni. Használj kábeles billentyűzetet vagy 2.4GHz-es dongle-lel működőt. Lásd: [Az Omarchy telepítése](02-getting-started.md).

### A Windows eltűnt a bootmenüből

Futtasd az `omarchy boot backend` parancsot, hogy megtudd, melyik bootloadert használod. `systemd-boot` esetén indítás közben tartsd lenyomva a `Space` billentyűt a menü megjelenítéséhez, és ha a Windows nem szerepel a listában, válaszd helyette a Windows Boot Managert a számítógép saját bootmenüjéből. `limine` esetén futtasd a `limine-scan` parancsot a Windows hozzáadásához. Lásd: [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### A Windows BitLocker-helyreállítási kulcsot kér

Ez akkor történik, amikor a BitLockerrel védett Windowst az Omarchy bootmenüjéből indítod. Indítsd helyette a számítógép saját bootmenüjéből. Lásd: [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### A Secure Boot beállítása sikertelen, vagy hibát jelez

Lásd a [Secure Boot hibaelhárítási táblázatot](49-security.md#troubleshooting).

## Frissítések

### Egy frissítés tönkretette a rendszeremet

Állj vissza a frissítés előtt készült pillanatképre: lásd a [rendszer-pillanatképeket](48-system-snapshots.md). Ha ez nem oldja meg, futtasd az `omarchy debug` parancsot, válaszd az _Upload log_ lehetőséget, és oszd meg a linket a #omarchy-help csatornán a [Discordon](https://omarchy.org/discord). Végső megoldásként az `omarchy reinstall` visszaállít minden alapértelmezett csomagot és konfigurációt, és felülírja a saját konfigurációs módosításaidat. Lásd: [visszaállítás az alapértelmezésekre](44-dotfiles.md#resetting-to-the-defaults).

## Bejelentkezés

### A rendszer elutasítja a jelszavamat bejelentkezéskor vagy sudo esetén

Valószínűleg tízszer elgépelted, és kizártad magad. A kizárás két perc után magától megszűnik.

Ha van másik rendszergazdai fiókod, nyomd meg a `Ctrl + Alt + F2` billentyűkombinációt, jelentkezz be vele egy szöveges konzolon, és futtasd a `sudo faillock --reset --user <your-username>` parancsot. Egyébként várd meg, amíg a kizárás megszűnik, mielőtt újra próbálkozol.

### A rendszer elfogadja a jelszavamat, de visszakerülök a bejelentkezési képernyőre

Egy hibás munkamenet-környezeti fájl akkor is megakadályozhatja az asztali környezet indulását, ha a jelszavad helyes. Ezt különösen érdemes ellenőrizni a `~/.config/uwsm/env.d/` szerkesztése után.

Nyomd meg a `Ctrl + Alt + F2` billentyűkombinációt, jelentkezz be a szokásos felhasználóneveddel és jelszavaddal, és vizsgáld meg az aktuális indítás felhasználói naplóját:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Keress olyan hibát, amely az egyik környezeti fájlodat nevezi meg, például `bad substitution`, közvetlenül azelőtt az üzenet előtt, hogy az env kimeneti jelölője nem található. Mielőtt újra megpróbálnál bejelentkezni, mozgasd ki azt a fájlt az `env.d` könyvtárból. Ha például a hiba a `99-custom` fájlt nevezi meg:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Az UWSM, az asztali környezetet indító munkamenet-kezelő kihagy egy szintaktikai hibát tartalmazó fájlt, de egy végzetes hiba, amely csak a fájl futása közben jelentkezik, például a `bad substitution`, továbbra is megakadályozhatja az asztali környezet indulását. A rendszer-pillanatképre való visszaállítás nem javítja ezeket a fájlokat, mert a `/home` nem kerül visszaállításra.

Amint be tudsz jelentkezni, javítsd ki a mentett másolatot, mielőtt visszateszed. Az `sh -n` futtatás nélkül kiszűri a szintaktikai hibákat, de nem tud minden olyan hibát elkapni, amely a fájl beolvasztásakor következik be. Tarts nyitva egy működő terminált a módosítások tesztelése közben.

### Az asztali környezet nem indul, vagy a gépnek túl kevés a memóriája hozzá

A Tiny az Omarchy úgy, hogy az ablakkezelőn kívül mindent elvettek belőle. Megkapod a Hyprlandet a gyorsbillentyűiddel és valódi ablakokkal, egy kis állapotsávot a munkaterületekkel, az órával és az akkumulátorral, valamint egy kis indítót a `Super + Space` billentyűkombinációra, amely alkalmazásokat nyit meg, és újraindít vagy leállít. A felső sáv, a panelek, az értesítések és az animációk kikapcsolva maradnak.

Két esetben akarod majd: visszaútként, amikor a teljes asztali környezet nem indul el, vagy olyan gép futtatásához, amelynek nagyon kevés a memóriája (egy 2 GB-os laptop, egy Raspberry Pi), vagy amelynek minden memóriáját egyetlen feladatra kell fordítania, például egy helyi modellre.

Egyetlen indításra így jutsz be, amikor az asztali környezet hibás:

1. A számítógép indulásakor hozd elő a bootmenüt. systemd-boot esetén tartsd lenyomva a `Space` billentyűt. Limine esetén nyomj meg bármilyen billentyűt, amint megjelenik. (Az `omarchy boot backend` megmondta, melyiket használod, még amikor minden működött; ha nem tudod, próbáld mindkettőt.)
2. systemd-boot esetén válaszd a _Tiny Omarchy_ lehetőséget. Limine esetén nyomd meg az `e` billentyűt az Omarchy-bejegyzésen, és add hozzá az `omarchy.tiny` értéket a kernel parancssorának végéhez.
3. Jelentkezz be, nyiss egy terminált, és javítsd ki, ami elromlott. A következő indításkor újra a teljes asztali környezet fogad.

Így maradsz a Tinyban, amíg másképp nem döntesz:

1. Nyisd meg a Rendszer menüt (`Super + Escape`), tartsd lenyomva a `Ctrl` billentyűt, és a _Reboot_ lehetőség _Reboot into Tiny_ lehetőséggé változik. Vagy futtasd az `omarchy system tiny on` parancsot.
2. A visszatéréshez futtasd az `omarchy system tiny off` parancsot, amely újraindít a teljes asztali környezetbe.

Az `omarchy system tiny status` megmondja, melyikben vagy éppen, és melyik indul a következő indításkor.

Néhány dolog másképp működik a Tinyban, mert az azokat általában ellátó részek nem futnak:

- A `Super + Ctrl + L` billentyűkombinációval történő zárolás, a fedél lehajtása vagy a felfüggesztés kijelentkeztet a bejelentkezési képernyőre. Semmi sem zárol, amikor a gép tétlenül áll.
- Nincsenek értesítések.
- A Wi-Fi-t és a Bluetooth-t terminálból kell beállítani: az `nmtui` szolgál a Wi-Fi-hez, az `omarchy bluetooth start` pedig a Bluetooth bekapcsolására, mielőtt használnád az `omarchy bluetooth` parancsot.
- Mindenhez, ami egyébként jelszókérő ablakot jelenítene meg, helyette `sudo` szükséges egy terminálban.
- A témák az `omarchy theme set` paranccsal változtathatók.

## Billentyűzet és kijelző

### Az összes Super gyorsbillentyűm leállt

Egyes ASUS ROG és TUF laptopokon az `Fn + Super` egy könnyen észrevétlenül lenyomható kombináció, amely egy firmware-szintű Windows-billentyűzárat kapcsol át (játékhoz szánták, hogy véletlenül ne lépj ki egy játékból). A képernyőn semmi sem jelzi, hogy megtörtént. Amíg a zár be van kapcsolva, a Super egyáltalán semmit sem küld, ezért minden Super billentyűt használó Omarchy-gyorsbillentyű egyszerűen leáll, és úgy tűnik, mintha a Hyprland romlott volna el.

Nyomd meg egyszer az `Fn + Super` kombinációt, mielőtt elkezdenéd átnézni a `~/.config/hypr/` könyvtárat, és ha ez nem hozza vissza a Supert, nyomd meg újra, hogy ne hagyd bekapcsolva a zárat. Ez nem az Fn-lock, amely csak azt változtatja meg, hogyan működik az F-billentyűk sora.

### Egyes alkalmazások óriásiak a kijelzőmön

A GTK- és X11-alkalmazások kezdetben 2x kijelzőre rajzolva indulnak. Ha 1x kijelzőt használsz, válaszd ki hozzá az 1x értéket a kijelzőpanelen (`Super + Ctrl + D`), majd indítsd újra minden túlméretezett alkalmazást. Lásd: [monitorok](34-monitors.md#when-some-apps-come-out-oversized).

Spotify esetén a `Ctrl + Minus` billentyűkombinációval kicsinyítheted a felületet (a `Ctrl + Plus` kombinációval pedig nagyíthatod).

## Hardver

### Minden hardverem működik?

Futtasd az `omarchy rollcall` parancsot egy terminálban. Ellenőrzi azokat a dolgokat, amelyek új vagy szokatlan hardveren hajlamosak hiányozni, és mindegyikhez pass, fail vagy skip eredményt ad az okával együtt:

| Ellenőrzés | Akkor felel meg, amikor |
| --- | --- |
| `wifi` | A Wi-Fi-adapter rendelkezik illesztőprogrammal, és a NetworkManager tudja használni |
| `bluetooth` | A Bluetooth-vezérlő rendelkezik illesztőprogrammal, és be van kapcsolva |
| `audio-output` | A hangszórók vagy a fejhallgató eléri a hangrendszert |
| `audio-input` | A beépített mikrofon is eléri (laptopok) |
| `panel` | A beépített képernyő csatlakoztatva van (laptopok) |
| `backlight` | A beépített képernyő fényereje beállítható (laptopok) |
| `touchpad` | A rendszer észleli a beépített érintőpadot (laptopok) |
| `graphics` | Az asztali környezetet a GPU rajzolja, nem a CPU |
| `battery` | Az akkumulátor töltöttsége és állapota kiolvasható |
| `services` | Egyetlen rendszerszolgáltatás sem hibásodott meg |

Az a hardver kimarad, amellyel a géped nem rendelkezik, és az a rádió is, amelyet te magad kapcsoltál ki. Az a hardver, amely jelen van, de nincs hozzá működő illesztőprogram, hibának számít.

Nevezd meg az ellenőrzéseket, ha csak néhányat akarsz futtatni, például: `omarchy rollcall wifi bluetooth`. Nem változtat semmin, és nem kér jelszót.

A jelentés kihagy minden személyes adatot, például a hálózatneveket, a sorozatszámokat és a felhasználónevedet, így közvetlenül beillesztheted egy [GitHub-hibajegybe](https://github.com/omacom/omarchy/issues) vagy a Discordon a #omarchy-help csatornába.

### A Wi-Fi, a Bluetooth, a hang vagy az érintőpad egyszerűen leállt

Újraindítás előtt próbáld meg önmagában újraindítani a problémás részt. Az Omarchy menüben (`Super + Space`) az _Update > Hardware_ alatt megtalálod a Wi-Fi, Bluetooth, Audio és Trackpad lehetőségeket, és ezek egyikének újratöltése megoldja az „öt perce még működött” helyzetek többségét: egy Bluetooth-headsetet, amely nem hajlandó újracsatlakozni, egy felfüggesztés után meghalt érintőpadot, vagy egy monitorkihúzáskor eltűnt hangot.

### A külső hangszóróim nem szólnak

Valószínűleg azért, mert nincsenek elsődleges kimenetként beállítva. Kattints a felső sáv jobb oldalán lévő hangszóróikonra, és megnyílik a hangerőpanel, ahol kiválaszthatod a kimeneti eszközt (és alkalmazásonként is keverheted a hangerőket).

### A laptop hangszórói furcsán szólnak

Egyes laptopokon az Omarchy automatikusan alkalmaz egy hangszóróhangolást, amely korrigálja a beépített hangszórók frekvenciaválaszát. Az `omarchy audio tuning status` megmondja, aktív-e ilyen a gépeden, az `omarchy audio tuning off` pedig kikapcsolja, ha inkább nyersen akarod hallani a hangszórókat.

### A felfüggesztés vagy a hibernálás nem működik megbízhatóan

Nem minden hardver alszik jól. A felfüggesztést az `omarchy toggle suspend` paranccsal rejtheted el, a hibernálást pedig az `omarchy hibernation remove` paranccsal távolíthatod el. Lásd: [energiaellátás, alvás és hibernálás](37-system-sleep.md).

### Az Intel Mac kamerája nem jelenik meg

A firmware-je letöltődik, amint a Mac online állapotba kerül. Lásd: [a FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera).

## Alkalmazások

### Az 1Password SSH agenthez vagy CLI-hez tartozó engedélyezési kérései nem jelennek meg

Ennek két lehetséges oka van:

1. A hardveres gyorsítás ki van kapcsolva. Ahhoz, hogy a gazdag jóváhagyási kérés megjelenjen, az 1Passwordben be kell kapcsolni a _Settings > Advanced > Use Hardware Acceleration_ lehetőséget. Ennek működéséhez újraindítás szükséges.
2. A rendszerindítás óta nem indítottad el az 1Passwordöt. Indítsd el, és a kérések megjelennek.

![Az 1Password Advanced beállításai a bejelölt Use Hardware Acceleration lehetőséggel](images/troubleshooting-1password.webp)
