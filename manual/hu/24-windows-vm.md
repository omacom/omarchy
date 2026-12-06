# Windows VM

Ha van egy Windows-program, amire feltétlenül szükséged van, mint például a Microsoft Office, futtathatod a Windows 11-et egy virtuális gépben (VM) közvetlenül az Omarchy asztalodon. Hétköznapi alkalmazásokhoz készült: nincs GPU passthrough, így játékra vagy videóvágásra nem alkalmas. Csak x86_64 gépeken érhető el.

## Telepítés

Mielőtt elkezded, ellenőrizz két dolgot:

- **Virtualizáció.** A gépednek szüksége van a KVM-re, a Linuxba beépített virtualizációra, amelyet a legtöbb gép támogat. Néha ki van kapcsolva a BIOS-ban, és a telepítő szólni fog, ha így van.
- **Lemezterület.** Annyira van szükséged, amennyit a Windowsnak adsz, plusz körülbelül 10GB magának az image-nek.

Ezután:

1. Válaszd az _Install > Windows_ elemet az Omarchy menüből (`Super + Space`).
2. Add meg, mennyi RAM-ot, hány CPU-magot és mennyi lemezterületet adsz át neki (64GB vagy több az ésszerű minimum).
3. Válassz egy Windows felhasználónevet és jelszót. Ha üresen hagyod őket, `docker` / `admin` lesz az eredmény.
4. Várj a letöltésre. 10-15 perc normális, és a folyamatot követheted a böngészőben a `http://127.0.0.1:8006` címen. A böngésző ugyanazt a felhasználónevet és jelszót kéri, mielőtt megnyitná a konzolt.

![Windows asztal nyitott Outlookkal, ablakban futva az Omarchy felületén](images/windows-vm.webp)

## Használat

Miután települt, indítsd el a _Windows_ elemet az Omarchy menüből (`Super + Space`). Ez elindítja a VM-et, ha még nem fut, és teljes képernyőn csatlakozik hozzá RDP-n keresztül, ami a Windows saját távoli asztal protokollja. Hidegindításkor adj neki 15-30 másodpercet.

A munkamenet átviszi a hangot, a mikrofonodat és egy megosztott vágólapot, így a szöveg másolása Linux és Windows között egyszerűen működik. A felbontás követi az ablakodat, és az Omarchy átadja a kijelződ méretezését, így HiDPI képernyőn sem lesz homályos katyvasz.

Amikor bezárod az ablakot, a VM automatikusan leáll. Ha inkább futva hagynád, mondjuk dolgozik ott bent valami, ehelyett a `omarchy windows vm launch --keep-alive` paranccsal indítsd el.

A többi vezérlő ugyanennél a parancsnál található:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Fájlok megosztása

A home könyvtáradban lévő `~/Windows` könyvtár automatikusan meg van osztva a VM-mel. Oda tegyél fájlokat, ha azt akarod, hogy a Windows hozzáférjen. A VM saját virtuális lemeze a `~/.windows` alatt található.

A Windows semmi máshoz nem fér hozzá a fájlrendszereden, így biztonságban vagy a Windows oldalán lévő bármilyen csúnyaságtól. A hálózatodon semmi sem érheti el a Windowst sem: a portjai csak localhoston válaszolnak, és a 8006-os porton lévő webes konzol a Windows felhasználónevet és jelszót kéri, így egy másik helyi fiók nem tudja vezérelni a VM-et.

Mindkét mappa lehet symlink saját tulajdonú könyvtárakra, ami hasznos, ha a virtuális lemezt egy nagyobb meghajtón akarod tartani. A telepítő azon a fájlrendszeren méri a szabad helyet, amely ténylegesen a `~/.windows` mappát tartalmazza. Tartsd a kettőt külön könyvtárként, és ne tedd egyiket a másikba: az eltávolítás kiüríti a lemezkönyvtárat, és megtartja a megosztottat, és az Omarchy nem hajlandó semmit eltávolítani, ha nem tudja megkülönböztetni a kettőt.

## Licencelés

A telepített verzió a Windows 11 Pro, aktiválatlanul. Saját licenckulcsra lesz szükséged a zárt funkciók használatához.

Ha ezt a számítógépet Windowsszal szállították, az OEM kulcs az Omarchy telepítése után is ott van a firmware-ben. Írasd ki a `omarchy windows key` paranccsal. Ez a kulcs ehhez a géphez kötött. Aktiválni fogja az erre a hardverre újratelepített Windowst, de a VM-et általában nem.

## Módosítás vagy eltávolítás

Ha később módosítanád az erőforrás-kiosztást, futtasd terminálban a `omarchy windows vm install` parancsot, amely a válaszaid alapján újraírja a VM konfigurációját.

A VM Docker Compose fájlja a `/var/lib/omarchy/windows/docker-compose.yml` helyen található, és a root tulajdonában van, így egy a te nevedben futó folyamat nem tudja újraírni. Ha kézzel kell szerkesztened (például egy USB eszköz csatlakoztatásához), a `sudo` segítségével szerkeszd, és nézd meg az összes lehetőséget [a Dockur Windows projekt oldalán](https://github.com/dockur/windows).

Ha az egésztől meg akarsz szabadulni, használd az _Remove > Windows_ elemet az Omarchy menüből. Ez törli a VM lemezét a `~/.windows` mappában, és mindent, ami a Windowsba telepítve van, ezért előbb másolj ki a VM-ből mindent, amire szükséged van. A megosztott `~/Windows` mappád érintetlen marad.
