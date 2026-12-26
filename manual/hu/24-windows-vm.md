# Windows VM

Ha van egy Windows-program, amelyre feltétlenül szükséged van, például a Microsoft Office, a Windows 11-et virtuális gépben (VM) futtathatod közvetlenül az Omarchy asztalodon. Hétköznapi alkalmazásokhoz való: nincs GPU passthrough, ezért játékra és videószerkesztésre nem alkalmas. Elérhető x86_64 és aarch64 gépeken (aarch64-en a Windows 11 on Arm telepítésével, beleértve az Omarchy-t futtató Apple Silicon Mac gépeket is).

## Telepítés

Mielőtt elkezdenéd, ellenőrizz két dolgot:

- **Virtualizáció.** A gépednek szüksége van a KVM-re, a Linuxba beépített virtualizációra, amelyet a legtöbb gép támogat. x86_64-en ez néha ki van kapcsolva a BIOS-ban; aarch64-en a Linuxnak hypervisor módhoz (EL2) való hozzáféréssel kell elindulnia. A telepítő szólni fog, ha a KVM nem érhető el.
- **Lemezterület.** Annyira van szükséged, amennyit a Windowsnak adsz, plusz körülbelül 10GB-ra magának a lemezképnek.

Ezután:

1. Válaszd az _Install > Windows_ lehetőséget az Omarchy menüből (`Super + Space`).
2. Add meg, mennyi RAM-ot, hány CPU-magot és mennyi lemezterületet adsz át neki (ésszerű minimum a 64GB vagy több).
3. Válassz egy Windows-felhasználónevet és -jelszót. Ha üresen hagyod őket, a `docker` / `admin` párost kapod.
4. Várd meg a letöltést. A 10-15 perc normális, a folyamatot pedig a böngészőben követheted a `http://127.0.0.1:8006` címen. A böngésző ugyanazt a felhasználónevet és jelszót kéri, mielőtt megnyitná a konzolt.

![Windows-asztal az Outlookkal megnyitva, egy ablakban futva az Omarchy-n](images/windows-vm.webp)

## Használat

Ha telepítve van, indítsd el a _Windows_ elemet az Omarchy menüből (`Super + Space`). Ez elindítja a VM-et, ha még nem fut, és teljes képernyőn kapcsolódik hozzá RDP-n, a Windows saját távoli asztali protokollján keresztül. Hidegindításkor adj neki 15-30 másodpercet.

A munkamenet átviszi a hangot, a mikrofonodat és egy megosztott vágólapot, így a szöveg másolása Linux és Windows között egyszerűen működik. A felbontás követi az ablakodat, az Omarchy pedig átadja a kijelződ méretezését, így HiDPI képernyőn sem lesz belőle homályos katyvasz.

Amikor bezárod az ablakot, a VM automatikusan leáll. Ha inkább futva hagynád, mondjuk valami dolgozik benne a háttérben, akkor helyette az `omarchy windows vm launch --keep-alive` paranccsal indítsd el.

A többi vezérlés ugyanezen a parancson érhető el:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Fájlok megosztása

A home könyvtáradban lévő `~/Windows` könyvtár automatikusan meg van osztva a VM-mel. Tégy oda fájlokat, ha azt akarod, hogy a Windows hozzájuk férjen. A VM saját virtuális lemeze a `~/.windows` alatt található.

A Windows semmi máshoz nem fér hozzá a fájlrendszereden, így biztonságban vagy mindenféle windowsos undokságtól. A hálózatodon semmi sem érheti el a Windowst sem: a portjai csak localhoston válaszolnak, a 8006-os porton lévő webes konzol pedig kéri a Windows-felhasználónevet és -jelszót, így egy másik helyi fiók nem tudja vezérelni a VM-et.

Mindkét mappa lehet symlink a saját könyvtáraidra, ami hasznos, ha a virtuális lemezt egy nagyobb meghajtón akarod tartani. A telepítő azon a fájlrendszeren méri a szabad helyet, amelyen a `~/.windows` ténylegesen található. Tartsd a kettőt külön könyvtárként, és ne tedd egyiket a másikba: az eltávolítás kiüríti a lemezt tartalmazó könyvtárat, a megosztottat pedig meghagyja, az Omarchy pedig nem hajlandó bármit is eltávolítani, ha nem tudja megkülönböztetni a kettőt.

## Licencelés

A telepített verzió a Windows 11 Pro, aktiválatlanul. A saját licenckulcsodra lesz szükséged a licenchez kötött funkciók használatához.

Ha ez a számítógép Windowsszal érkezett, az OEM-kulcs az Omarchy telepítése után is ott marad a firmware-ben. Az `omarchy windows key` paranccsal írathatod ki. Ez a kulcs ehhez a géphez kötődik. Aktiválni fogja az erre a hardverre újratelepített Windowst, de a VM-et általában nem fogja aktiválni.

## Módosítás vagy eltávolítás

Az erőforrás-kiosztás későbbi módosításához futtasd terminálban az `omarchy windows vm install` parancsot, amely a válaszaid alapján újraírja a VM konfigurációját.

A VM Docker Compose fájlja a `/var/lib/omarchy/windows/docker-compose.yml` helyen található, és a root tulajdona, így egy a nevedben futó folyamat nem tudja átírni. Ha kézzel kell szerkesztened (például egy USB-eszköz csatlakoztatásához), `sudo` használatával szerkeszd, az összes lehetőséget pedig lásd [a Dockur Windows projekt](https://github.com/dockur/windows) oldalán.

Ha meg akarsz szabadulni az egésztől, használd a _Remove > Windows_ lehetőséget az Omarchy menüből. Ez törli a VM lemezét a `~/.windows` alatt és mindent, ami a Windowsban telepítve van, ezért előbb másolj ki a VM-ből mindent, amire szükséged van. A megosztott `~/Windows` mappádat békén hagyja.
