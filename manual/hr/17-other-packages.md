# Instaliranje i uklanjanje softvera

Omarchy je izgrađen na Archu, koji ima nevjerojatno bogatstvo softvera zapakiranog i spremnog za instalaciju. Postoje dva izvora: službena Arch spremišta i Arch User Repository (AUR), gdje zajednica pakira gotovo sve ostalo.

Sve ide preko Omarchy izbornika (`Super + Space`):

| Želite | Izbornik | Terminal |
| --- | --- | --- |
| Instalirati službeni paket | _Install > Package_ | `omarchy pkg add [package]` |
| Instalirati iz AUR-a | _Install > AUR_ | |
| Ukloniti paket | _Remove > Package_ | `omarchy pkg drop [package]` |

Svaka stavka izbornika otvara popis paketa i neizrazito ga filtrira dok tipkate. Za uklanjanje aplikacije koju možete vidjeti u mreži aplikacija postoji brži način: pogledajte [deinstaliranje aplikacije](#uninstalling-an-app). Uklanjanjem paketa uklanjaju se i konfiguracijske datoteke za cijeli sustav koje je instalirao te sve automatski instalirane ovisnosti koje nijednom drugom paketu više ne trebaju. Vaše vlastite postavke za njega, u vašoj početnoj mapi, ostaju.

Samo zapamtite da AUR ne provjerava Arch tim. To je poput RubyGemsa ili npm-a. Svatko može prenijeti.

Izbornik _Install_ ima i instalere jednim klikom za uobičajene odabire, postavljene tako da odgovaraju Omarchyju: pogledajte [preglednike](18-browsers.md), [razvojne alate](31-development-tools.md), [AI](32-ai.md), [komercijalne aplikacije i usluge](22-commercial-apps-services.md), [web aplikacije](19-web-apps.md) i [gaming](23-gaming.md). Za uklanjanje softvera s kojim je Omarchy došao pogledajte [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy ne postavlja Flatpak odmah po instalaciji jer je gotovo sve već Arch ili AUR paket, a njih aktualnima održava isto ažuriranje kao i ostatak sustava. Ali neke aplikacije dolaze samo kao Flatpak, a za njegovo dodavanje potrebna je jedna naredba:

```
omarchy install flatpak
```

Nakon toga `flatpak install` radi kao i bilo gdje drugdje, a aplikacije se pojavljuju u Omarchy izborniku i u mreži aplikacija pokraj svega ostaloga. Omarchyjeva vlastita ažuriranja ne diraju ih, pa povremeno sami pokrenite `flatpak update`. NVIDIA GeForce NOW, pod _Install > Gaming_, dolazi kao Flatpak i postavlja to za vas.

## AppImages

AppImage je jedna datoteka koja je cijela aplikacija. Nema ničega za instalirati: učinite je izvršnom i pokrenite je.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Ako se žali na FUSE, pokrenite je s dodanim `--appimage-extract-and-run` ili instalirajte dio koji nedostaje s `omarchy pkg add fuse2`.

Neće biti u Omarchy izborniku ni u mreži aplikacija i ažurira se sama ili se uopće ne ažurira. Ako je ista aplikacija u AUR-u, to je obično bolji put.

## Deinstaliranje aplikacije

Najbrži način uklanjanja aplikacije je iz mreže aplikacija (`Super + Alt + Space`): kliknite aplikaciju desnom tipkom miša ili je odaberite i pritisnite `Delete`. To radi bez obzira na to je li došla iz paketa, Flatpaka ili je jedna od vaših [web aplikacija](19-web-apps.md).

Većina onoga što instalirate kroz izbornik _Install_ ima odgovarajuću stavku pod _Remove_, a _Remove > Package_ rješava sve ostalo. Deinstaliranje aplikacije traži vašu lozinku i obavještava vas kad je nestala.
