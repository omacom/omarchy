# Instaliranje i uklanjanje softvera

Omarchy je izgrađen na Archu, koji ima nevjerojatno bogatstvo softvera zapakiranog i spremnog za instalaciju. Postoje dva izvora: službeni Arch repozitoriji i Arch User Repository (AUR), gdje zajednica pakira gotovo sve ostalo.

Sve ide preko Omarchy izbornika (`Super + Space`):

| Želite | Izbornik | Terminal |
| --- | --- | --- |
| Instalirati službeni paket | _Instaliraj > Paket_ | `omarchy pkg add [package]` |
| Instalirati iz AUR-a | _Instaliraj > AUR_ | |
| Ukloniti paket | _Ukloni > Paket_ | `omarchy pkg drop [package]` |

Svaki unos u izborniku otvara popis paketa i neizrazito ga filtrira dok tipkate. Za uklanjanje aplikacije koju možete vidjeti u mreži aplikacija postoji brži način: pogledajte [deinstalaciju aplikacije](#uninstalling-an-app). Uklanjanjem paketa uklanjaju se i konfiguracijske datoteke na razini sustava koje je instalirao te sve automatski instalirane ovisnosti koje nijedan drugi paket ne treba. Vaše vlastite postavke za njega, u vašem kućnom direktoriju, ostaju.

Samo zapamtite da AUR ne provjerava Arch tim. To je kao RubyGems ili npm. Svatko može nešto prenijeti.

Izbornik _Instaliraj_ ima i instalere jednim klikom za uobičajene odabire, postavljene tako da odgovaraju Omarchyju: pogledajte [preglednike](18-browsers.md), [razvojne alate](31-development-tools.md), [AI](32-ai.md), [komercijalne aplikacije i usluge](22-commercial-apps-services.md), [web aplikacije](19-web-apps.md) i [igranje](23-gaming.md). Za uklanjanje softvera s kojim je Omarchy došao, pogledajte [Česta pitanja](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy ne postavlja Flatpak iz kutije jer je gotovo sve već Arch ili AUR paket, a oni se održavaju aktualnima istim ažuriranjem kao i ostatak sustava. No neke aplikacije dolaze samo kao Flatpak, a za dodavanje je potrebna jedna naredba:

```
omarchy install flatpak
```

Nakon toga `flatpak install` radi kao i bilo gdje drugdje, a aplikacije se pojavljuju u Omarchy izborniku i mreži aplikacija pokraj svega ostalog. Omarchyjeva vlastita ažuriranja ih ne diraju, pa sami povremeno pokrenite `flatpak update`. NVIDIA GeForce NOW, pod _Instaliraj > Igranje_, dolazi kao Flatpak i postavlja to za vas.

## AppImages

AppImage je jedna datoteka koja je cijela aplikacija. Nema ničega za instalirati: učinite je izvršnom i pokrenite je.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Ako se žali na FUSE, pokrenite je s dodanim `--appimage-extract-and-run` ili instalirajte dio koji joj nedostaje s `omarchy pkg add fuse2`.

Neće biti u Omarchy izborniku ni u mreži aplikacija, a ažurira se sama ili se uopće ne ažurira. Ako je ista aplikacija u AUR-u, to je obično bolji put.

## Deinstalacija aplikacije

Najbrži način uklanjanja aplikacije je iz mreže aplikacija (`Super + Alt + Space`): desnom tipkom miša kliknite aplikaciju ili je odaberite i pritisnite `Delete`. To radi bez obzira na to je li došla iz paketa, kao Flatpak ili je jedna od vaših [web aplikacija](19-web-apps.md).

Većina onoga što instalirate preko izbornika _Instaliraj_ ima odgovarajući unos pod _Ukloni_, a _Ukloni > Paket_ rješava sve ostalo.
