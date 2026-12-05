# Hibaelhárítás

### Tönkrement a rendszerem egy frissítéstől!

Először próbáld meg [visszaállítani a rendszeredet](47-system-snapshots.md) a legutóbbi frissítésed előtti verzióra. Ha ez nem működik, használd az `omarchy-debug` parancsot, hogy megoszd a problémádat a #omarchy-help csatornán a Discordon. És ha minden kötél szakad, az `omarchy-reinstall` paranccsal újratelepítheted az alapértelmezett konfigurációkat és csomagokat.

### Miért olyan nagyok egyes alkalmazások a kijelzőmön?

Az Omarchy 2x-es, nagy felbontású kijelzőt feltételez a GTK és X11 alkalmazásokhoz, ezért a `GDK_SCALE` értékét 2-re állítja, amíg ki nem választasz egy méretezést a kijelzőpanelen (`Super + Ctrl + D`). Ha 1x-es kijelződ van, és a GTK vagy X11 alkalmazások túlméretezve jelennek meg, válaszd hozzá az 1x-et a kijelzőpanelen, vagy add hozzá a `hl.env("GDK_SCALE", "1")` sort a `~/.config/hypr/monitors.lua` fájlhoz (majd indítsd újra minden túlméretezett alkalmazást). Lásd [a monitorokról szóló kézikönyvet](33-monitors.md).

A Spotify esetében a `Ctrl + Minus` billentyűkombinációval kicsinyítheted a felületet (a `Ctrl + Plus` billentyűkombinációval pedig nagyobbra állíthatod).

### Miért szűnt meg működni az összes Super billentyűkombinációm?

Egyes ASUS ROG és TUF laptopokon a `Fn + Super` egy könnyen észrevétlenül lenyomható kombináció, amely egy firmware-szintű Windows-billentyűzárat kapcsol be és ki (játékhoz találták ki, hogy véletlenül se lépj ki egy játékból). A képernyőn semmi sem jelzi, hogy ez megtörtént. Amíg a zár be van kapcsolva, a Super egyáltalán semmit sem küld — így minden Omarchy-kombináció, amely Supert használ, egyszerűen leáll, és úgy tűnik, mintha a Hyprland romlott volna el.

Nyomd meg egyszer a `Fn + Super` kombinációt, mielőtt elkezdenél turkálni a `~/.config/hypr/` könyvtárban, és ha ez nem hozza vissza a Supert, nyomd meg újra, hogy ne hagyd bekapcsolva a zárat. Ez nem az Fn-lock, amely csak azt változtatja meg, hogyan működik az F-billentyűk sora.

### Éppen leállt a Wi-Fi, a Bluetooth, a hang vagy az érintőpadom

Mielőtt újraindítanád a gépet, próbáld meg önmagában újraindítani a problémás alrendszert. Az Omarchy menü _Update > Hardware_ pontjában megtalálod a Wi-Fi, a Bluetooth, az Audio és a Trackpad lehetőségeket, és ezek egyikének újratöltése megoldja az „öt perce még működött” helyzetek többségét — egy Bluetooth headsetet, amely nem hajlandó újracsatlakozni, egy érintőpadot, amely egy felfüggesztés után meghalt, vagy a hangot, amely eltűnt, amikor kihúztál egy monitort.

### Miért nem szólnak a külső hangszóróim?

Valószínűleg azért, mert nincsenek beállítva elsődleges kimenetként. Kattints a sáv jobb oldalán található hangszóró ikonra, és megnyílik a hangerő-felugró ablak, ahol kiválaszthatod a kimeneti eszközt (és alkalmazásonként is keverheted a hangerőket).

### Furcsán szólnak a laptopom hangszórói

Egyes laptopokon az Omarchy automatikusan alkalmaz egy hangszóró-hangolást, amely korrigálja a beépített hangszórók frekvenciaátvitelét. Az `omarchy audio tuning status` megmondja, aktív-e ilyen a gépeden, az `omarchy audio tuning off` pedig kikapcsolja, ha inkább nyersen szeretnéd hallani a hangszórókat.

### Miért nem tudok bejelentkezni vagy sudózni a jelszavammal?

Valószínűleg tízszer elgépelted, és kizártad magad. A kizárás két perc után magától megszűnik. Ha nem tudsz várni, és ez a zárolási képernyőn történik, a `CTRL + ALT + F2` billentyűkombinációval indíthatsz egy új TTY-t, ahol rootként bejelentkezhetsz, majd futtathatod a `faillock --reset --user [your-username]` parancsot. Ez visszaállítja a kizárást, és már mehetsz is tovább.

### Elfogadja a jelszavamat, de visszakerülök a bejelentkezési képernyőre

Egy hibás munkamenet-környezetfájl megakadályozhatja az asztal elindulását akkor is, ha a jelszavad helyes. Ezt különösen érdemes ellenőrizni a `~/.config/uwsm/env.d/` szerkesztése után.

Nyomd meg a `Ctrl + Alt + F2` billentyűkombinációt, jelentkezz be a szokásos felhasználóneveddel és jelszavaddal, és nézd meg az aktuális rendszerindítás felhasználói naplóját:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Keress olyan hibát, amely az egyik környezeti fájlodat nevezi meg, például `bad substitution`, közvetlenül azelőtt az üzenet előtt, hogy az env kimeneti jel nem található. Mielőtt újra megpróbálnál bejelentkezni, mozgasd ki azt a fájlt az `env.d` könyvtárból. Ha például a hiba a `99-custom` fájlt nevezi meg:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Az UWSM kihagyja a szintaktikai hibát tartalmazó fájlokat, de egy végzetes hiba, amely csak a fájl futása közben jelentkezik, mint a `bad substitution`, továbbra is megakadályozhatja az asztal elindulását. A rendszer-pillanatkép visszaállítása nem javítja ki ezeket a fájlokat, mert a `/home` nem kerül visszaállításra.

Amint be tudsz jelentkezni, javítsd ki a mentett másolatot, mielőtt visszateszed. Az `sh -n` a fájl futtatása nélkül elkapja a szintaktikai hibákat, de nem tud minden olyan hibát elkapni, amely a fájl betöltésekor lép fel. A változtatások tesztelése közben tarts nyitva egy működő terminált.

### Miért nem jelennek meg az 1Password engedélyezési kérései az 1Password SSH Agent / CLI számára?

Ez 2 okból történhet:

Ahhoz, hogy a részletes jóváhagyási kérés megjelenjen, a Settings > Advanced > Use Hardware Acceleration beállítást be kell kapcsolni. _Megjegyzés: Ennek működéséhez újraindítás szükséges._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Vagy ha a rendszerindítás óta nem indítottad el az 1Passwordot, a kérés nem fog megjelenni.
