# Hibaelhárítás

Ez a fejezet arra való, amikor valami elromlott. Keresd meg alább a tünetedet. A „hogyan tudom...” jellegű kérdésekhez lásd [a GYIK-et](51-faq.md).

Ha a problémád nincs itt, futtasd az `omarchy debug` parancsot egy terminálban. Válaszd a _Napló feltöltése_ lehetőséget, és oszd meg a linket az #omarchy-help csatornán a [Discordon](https://omarchy.org/discord). Ha offline vagy, válaszd a _Mentés az aktuális könyvtárba_ lehetőséget, és oszd meg a naplót, amikor újra online leszel.

## Telepítés és indítás

### Nem indul el az USB-meghajtó

A meghajtó indítása előtt kapcsold ki a **Secure Boot** funkciót az UEFI-beállításokban (a firmware beállítási képernyőjén, amelyet BIOS-nak is neveznek), de a **TPM 2.0** funkciót hagyd bekapcsolva. A telepítő nem indul el bekapcsolt Secure Boot mellett. Az Omarchy telepítése után [újra beállítod a Secure Bootot](49-security.md#secure-boot). Lásd: [Omarchy telepítése](02-getting-started.md).

### Nem tudom beírni a lemezjelszót indításkor

Valószínűleg Bluetooth-billentyűzetet használsz. Indításkor nem lehet róla beírni a lemezjelszót, ahogyan PC-n sem lehet Bluetooth-billentyűzettel belépni a BIOS-ba. Használj kábeles billentyűzetet vagy 2,4 GHz-es vevőegységgel működőt. Lásd: [Omarchy telepítése](02-getting-started.md).

### Eltűnt a Windows a bootmenüből

Futtasd az `omarchy boot backend` parancsot, hogy megtudd, melyik rendszertöltőd van. `systemd-boot` esetén a számítógép indulásakor tartsd lenyomva a `Space` billentyűt a menü megjelenítéséhez, és ha a Windows nem szerepel a listán, helyette válaszd a Windows Boot Managert a számítógép saját bootmenüjéből. `limine` esetén futtasd a `limine-scan` parancsot a Windows hozzáadásához. Lásd: [kettős indítás](04-dual-boot-install.md#choosing-your-os-at-boot).

### A Windows BitLocker-helyreállítási kulcsot kér

Ez akkor történik, amikor a BitLockerrel védett Windowst az Omarchy bootmenüjéből indítják. Helyette indítsd a számítógép saját bootmenüjéből. Lásd: [kettős indítás](04-dual-boot-install.md#turning-bitlocker-back-on).

### A Secure Boot beállítása sikertelen vagy hibát jelez

Lásd a [Secure Boot hibaelhárítási táblázatát](49-security.md#troubleshooting).

## Frissítések

### Egy frissítés tönkretette a rendszeremet

Állj vissza a frissítés előtt készült pillanatképre: lásd a [rendszerpillanatképeket](48-system-snapshots.md). Ha ez nem oldja meg, futtasd az `omarchy debug` parancsot, válaszd a _Napló feltöltése_ lehetőséget, és oszd meg a linket az #omarchy-help csatornán a [Discordon](https://omarchy.org/discord). Végső megoldásként az `omarchy reinstall` visszaállít minden alapértelmezett csomagot és konfigurációt, és felülírja a saját konfigurációs módosításaidat. Lásd: [az alapértelmezések visszaállítása](44-dotfiles.md#resetting-to-the-defaults).

## Bejelentkezés

### Elutasítják a jelszavamat bejelentkezéskor vagy a sudo használatakor

Valószínűleg tízszer elgépelted, és kizárt a rendszer. A kizárás két perc elteltével magától megszűnik.

Ha van másik rendszergazdai fiókod, nyomd meg a `Ctrl + Alt + F2` billentyűkombinációt, jelentkezz be vele egy szöveges konzolon, és futtasd a `sudo faillock --reset --user <your-username>` parancsot. Egyébként várd meg, amíg a kizárás megszűnik, mielőtt újra próbálkozol.

### Elfogadja a jelszavamat, de visszadob a bejelentkezési képernyőre

Egy hibás munkamenet-környezeti fájl akkor is megakadályozhatja az asztal indulását, ha a jelszavad helyes. Ezt különösen érdemes ellenőrizni a `~/.config/uwsm/env.d/` szerkesztése után.

Nyomd meg a `Ctrl + Alt + F2` billentyűkombinációt, jelentkezz be a szokásos felhasználóneveddel és jelszavaddal, és vizsgáld meg az aktuális indítás felhasználói naplóját:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Keress olyan hibát, amely az egyik környezeti fájlodat nevezi meg, például `bad substitution`, közvetlenül egy olyan üzenet előtt, amely szerint nem található az env output jelölés. Mielőtt újra megpróbálnál bejelentkezni, helyezd át azt a fájlt az `env.d` könyvtárból. Ha például a hiba a `99-custom` fájlt nevezi meg:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Az UWSM, az asztalt elindító munkamenet-kezelő kihagyja a szintaktikai hibát tartalmazó fájlt, de egy csak a fájl futása közben jelentkező végzetes hiba, például a `bad substitution`, továbbra is megakadályozhatja az asztal indulását. A rendszerpillanatkép visszaállítása nem javítja ezeket a fájlokat, mert a `/home` nem kerül visszaállításra.

Miután be tudsz jelentkezni, javítsd ki a mentett másolatot, mielőtt visszateszed. Az `sh -n` futtatás nélkül ellenőrzi a szintaktikai hibákat, de nem tud minden olyan hibát megfogni, amely a fájl betöltésekor következik be. A módosítások tesztelése közben tarts nyitva egy működő terminált.

### Nem indul az asztal, vagy túl kevés a memória hozzá a gépben

A Tiny az Omarchy úgy, hogy az ablakkezelőn kívül mindent kivettünk belőle. Megkapod a Hyprlandet a gyorsbillentyűiddel és valódi ablakokkal, egy kis állapotsávot a munkaterületekkel, órával és akkumulátorral, valamint egy kis indítót a `Super + Space` billentyűkombináción, amely megnyitja az alkalmazásokat, és újraindít vagy leállít. A felső sáv, a panelek, az értesítések és az animációk kikapcsolva maradnak.

Két esetben akarod majd: visszaútként, amikor a teljes asztal nem jön fel, vagy nagyon kevés memóriával rendelkező gép futtatásához (egy 2 GB-os laptop, egy Raspberry Pi), vagy olyanéhoz, amelynek minden memóriáját egyetlen feladatnak kell adnia, például egy helyi modellnek.

Egyetlen indításhoz való belépéshez, amikor az asztal hibás:

1. Hozd elő a bootmenüt a számítógép indulásakor. systemd-boot esetén tartsd lenyomva a `Space` billentyűt. Limine esetén nyomj meg egy billentyűt, amint megjelenik. (Az `omarchy boot backend` megmondta, melyik van neked, még amikor minden működött; ha nem tudod, próbáld ki mindkettőt.)
2. systemd-boot esetén válaszd a _Tiny Omarchy_ lehetőséget. Limine esetén nyomd meg az `e` billentyűt az Omarchy bejegyzésen, és add hozzá az `omarchy.tiny` értéket a kernel parancssorának végéhez.
3. Jelentkezz be, nyiss egy terminált, és javítsd ki, ami elromlott. A következő indításkor ismét a teljes asztal fogad.

Ha a Tiny módban akarsz maradni, amíg másként nem döntesz:

1. Nyisd meg a Rendszer menüt (`Super + Escape`), tartsd lenyomva a `Ctrl` billentyűt, és az _Újraindítás_ lehetőség _Újraindítás Tiny módban_ lehetőséggé változik. Vagy futtasd az `omarchy system tiny on` parancsot.
2. A visszatéréshez futtasd az `omarchy system tiny off` parancsot, amely újraindít a teljes asztalba.

Az `omarchy system tiny status` megmondja, melyik módban vagy, és melyik lesz a következő indításkor.

Néhány dolog másként működik Tiny módban, mert az azokat általában végző részek nem futnak:

- A `Super + Ctrl + L` billentyűkombinációval való zárolás, a fedél lecsukása vagy a felfüggesztés kijelentkeztet a bejelentkezési képernyőre. Semmi sem zárolódik, amikor a gép tétlen, de laptopon a képernyő tíz perc elteltével kikapcsol gépelés vagy a mutató mozgatása nélkül (a görgetés, kattintás vagy érintés önmagában nem számít), és bármely billentyű visszakapcsolja. A videók és játékok bekapcsolva tartják.
- Nincsenek értesítések.
- A Wi-Fi és a Bluetooth a terminálból állítható be: a `nmtui` a Wi-Fihez, az `omarchy bluetooth start` pedig a Bluetooth bekapcsolásához, mielőtt használnád az `omarchy bluetooth` parancsot.
- Mindenhez, ami egyébként jelszókérést jelenítene meg, helyette `sudo` szükséges egy terminálban.
- A témák az `omarchy theme set` paranccsal változtathatók.

## Billentyűzet és kijelző

### Az összes Super gyorsbillentyűm leállt

Egyes ASUS ROG és TUF laptopokon az `Fn + Super` egy könnyen észrevétlenül lenyomható kombináció, amely egy firmware-szintű Windows-billentyűzárat kapcsol át (játékhoz szánták, hogy véletlenül ne lépj ki egy játékból). A képernyőn semmi sem jelzi, hogy megtörtént. Amíg a zár be van kapcsolva, a Super egyáltalán semmit sem küld, ezért minden Super billentyűt használó Omarchy-gyorsbillentyű egyszerűen leáll, és úgy tűnik, mintha a Hyprland romlott volna el.

Nyomd meg egyszer az `Fn + Super` kombinációt, mielőtt a `~/.config/hypr/` könyvtárban kezdenél ásni, és ha ez nem hozza vissza a Supert, nyomd meg újra, nehogy bekapcsolva hagyd a zárat. Ez nem az Fn-lock, amely csak azt változtatja meg, mit csinál az F-billentyűk sora.

### Egyes alkalmazások óriásiak a kijelzőmön

A GTK- és X11-alkalmazások kezdetben 2x-es kijelzőhöz rajzolódnak. Ha 1x-es kijelződ van, válaszd ki hozzá az 1x értéket a kijelzőpanelen (`Super + Ctrl + D`), majd indíts újra minden túlméretezett alkalmazást. Lásd: [monitorok](34-monitors.md#when-some-apps-come-out-oversized).

Spotify esetén a `Ctrl + Minus` kombinációval zsugoríthatod a felhasználói felületet (a `Ctrl + Plus` kombinációval pedig nagyobbá teheted).

## Hardver

### Minden hardverem működik?

Futtasd az `omarchy rollcall` parancsot egy terminálban. Ellenőrzi azokat a dolgokat, amelyek új vagy szokatlan hardveren hajlamosak hiányozni, és mindegyiknél sikeres, sikertelen vagy kihagyott eredményt mond, az okkal együtt:

| Ellenőrzés | Akkor sikeres, ha |
| --- | --- |
| `wifi` | A Wi-Fi-adapternek van illesztőprogramja, és a NetworkManager tudja használni |
| `bluetooth` | A Bluetooth-vezérlőnek van illesztőprogramja, és be van kapcsolva |
| `audio-output` | A hangszórók vagy a fejhallgató eléri a hangrendszert |
| `audio-input` | A beépített mikrofon is eléri (laptopok) |
| `panel` | A beépített képernyő csatlakoztatva van (laptopok) |
| `backlight` | Beállítható a beépített képernyő fényereje (laptopok) |
| `touchpad` | A rendszer észleli a beépített érintőpadot (laptopok) |
| `graphics` | Az asztalt a GPU rajzolja, nem a CPU |
| `battery` | Kiolvasható az akkumulátor töltöttsége és állapota |
| `services` | Egyetlen rendszerszolgáltatás sem hibásodott meg |

A gépedben nem található hardvert kihagyja, ahogyan azt a rádiót is, amelyet te magad kapcsoltál ki. A meglévő, de működő illesztőprogram nélküli hardver sikertelennek számít.

Nevezd meg az ellenőrzéseket, ha csak néhányat akarsz futtatni, például `omarchy rollcall wifi bluetooth`. Nem változtat meg semmit, és nem kér jelszót.

A jelentés kihagy minden személyes adatot, például a hálózatneveket, sorozatszámokat és a felhasználónevedet, így egyenesen beillesztheted egy [GitHub-hibajegybe](https://github.com/omacom/omarchy/issues) vagy az #omarchy-help csatornán a Discordon.

### A Wi-Fi, a Bluetooth, a hang vagy az érintőpad egyszer csak leállt

Mielőtt újraindítanál, próbáld meg önmagában újraindítani a problémás részt. Az Omarchy menü (`Super + Space`) _Frissítés > Hardver_ pontjában megtalálható a Wi-Fi, a Bluetooth, a Hang és az Érintőpad, és ezek egyikének újratöltése tisztázza az „öt perce még működött” helyzetek többségét: egy Bluetooth-headsetet, amely nem csatlakozik újra, egy felfüggesztés után meghalt érintőpadot, vagy a hangot, amely eltűnt, amikor kihúztál egy monitort.

### Nem szólnak a külső hangszóróim

Valószínűleg azért, mert nincsenek elsődleges kimenetként beállítva. Kattints a hangszóró ikonra a felső sáv jobb oldalán, és megnyílik a hangerőpanel, ahol kiválaszthatod a kimeneti eszközt (és alkalmazásonként is keverheted a hangerőket).

### Furcsán szólnak a laptop hangszórói

Egyes laptopokon az Omarchy automatikusan alkalmaz egy hangszóróhangolást, amely korrigálja a beépített hangszórók frekvenciaválaszát. Az `omarchy audio tuning status` megmondja, aktív-e ilyen a gépeden, az `omarchy audio tuning off` pedig kikapcsolja, ha inkább nyersen hallanád a hangszórókat.

### A felfüggesztés vagy a hibernálás nem működik megbízhatóan

Nem minden hardver alszik jól. A felfüggesztést az `omarchy toggle suspend` paranccsal rejtheted el, a hibernálást pedig az `omarchy hibernation remove` paranccsal távolíthatod el. Lásd: [energiaellátás, alvás és hibernálás](37-system-sleep.md).

### Nem jelenik meg az Intel Mac kamerája

A firmware-je akkor töltődik le, amikor a Mac már online volt. Lásd: [a FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera).

## Alkalmazások

### Nem jelennek meg a 1Password engedélyezési kérései az SSH agenthez vagy a CLI-hez

Ennek két oka lehet:

1. A hardveres gyorsítás ki van kapcsolva. Ahhoz, hogy a részletes jóváhagyási kérés megjelenjen, a 1Passwordben be kell kapcsolni a _Beállítások > Speciális > Hardveres gyorsítás használata_ lehetőséget. Ennek működéséhez újraindítás szükséges.
2. A rendszer indítása óta nem indítottad el a 1Passwordöt. Indítsd el, és megjelennek a kérések.

![A 1Password Speciális beállításai bejelölt Hardveres gyorsítás használata lehetőséggel](images/troubleshooting-1password.webp)
